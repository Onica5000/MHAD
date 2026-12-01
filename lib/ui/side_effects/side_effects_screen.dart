import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:mhad/ui/ai/ai_handoff_panel.dart';
import 'package:mhad/services/openfda_service.dart';
import 'package:mhad/data/app_data/app_data.dart' show appData;
import 'package:mhad/ai/handoff/handoff_task.dart';
import 'dart:async';
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/widgets/design/design_card.dart';
import 'package:mhad/ui/widgets/design/status_views.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mhad/ai/gemini_api_assistant.dart';
import 'package:mhad/ai/interaction_note.dart';
import 'package:mhad/ai/side_effect_item.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/providers/app_providers.dart';
import 'package:mhad/providers/assistant_providers.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/ui/widgets/design/info_banner.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:mhad/ui/widgets/fda_label_dialog.dart';
import 'package:mhad/ui/widgets/design/photo_action_card.dart';
import 'package:mhad/ui/widgets/design/reading_page.dart';

/// "Are you experiencing these side effects?" — for the user's CURRENT
/// medications the AI lists common, well-documented side effects; the user
/// checks which they actually experience. Confirmed items (especially ones
/// that affect daily activities, or that the AI flags as serious) are saved so
/// the care team can handle them appropriately.
///
/// Informational only — the AI never recommends or changes medications and
/// never says how to treat a side effect (see ai_clinical_policy.dart). The
/// checklist is stored as JSON in `directive_prefs.side_effects_json`.
class SideEffectsScreen extends ConsumerStatefulWidget {
  final int directiveId;
  const SideEffectsScreen({required this.directiveId, super.key});

  @override
  ConsumerState<SideEffectsScreen> createState() => _SideEffectsScreenState();
}

class _SideEffectsScreenState extends ConsumerState<SideEffectsScreen> {
  List<SideEffectItem> _items = [];
  List<InteractionNote> _interactions = [];
  List<String> _currentMeds = [];

  /// Medications that get an FDA label card: currently taken plus those
  /// accepted with limits. (Refused and preferred-if-treated meds don't.)
  List<String> _labelMeds = [];
  bool _loading = true;
  bool _generating = false;
  String? _error;

  /// The Medications step of this directive's form (null if it has none).
  int? _medsStep;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final repo = ref.read(directiveRepositoryProvider);
    final pref = await repo.getPreferences(widget.directiveId);
    final meds = await repo.getMedications(widget.directiveId);
    final directive = await repo.getDirectiveById(widget.directiveId);
    if (!mounted) return;
    final medsStep = formTypeFromName(directive?.formType)
            ?.steps
            .indexOf(WizardStep.medications) ??
        -1;
    // "Currently taking" = the medications the user is currently on
    // (entryType 'current'). Preferred meds are ones they'd want IF treated,
    // not ones they take now; avoid/limitation entries aren't taken either —
    // none of those belong in a side-effect check of current medications.
    final names = meds
        .where((m) => m.entryType == MedicationEntryType.current.name)
        .map((m) => m.medicationName.trim())
        .where((n) => n.isNotEmpty)
        .toSet()
        .toList();
    final labelNames = <String>{
      ...names,
      ...meds
          .where((m) => m.entryType == MedicationEntryType.limitation.name)
          .map((m) => m.medicationName.trim())
          .where((n) => n.isNotEmpty),
    }.toList();
    final raw = pref?.sideEffectsJson ?? '';
    var items = <SideEffectItem>[];
    var interactions = <InteractionNote>[];
    if (raw.isNotEmpty) {
      try {
        final m = jsonDecode(raw) as Map<String, dynamic>;
        items = ((m['items'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(SideEffectItem.fromJson)
            .toList();
        interactions = ((m['interactions'] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(InteractionNote.fromJson)
            .toList();
      } catch (_) {
        /* ignore malformed */
      }
    }
    setState(() {
      _medsStep = medsStep >= 0 ? medsStep : null;
      _currentMeds = names;
      _labelMeds = labelNames;
      _items = items;
      _interactions = interactions;
      _loading = false;
    });
    if (!appData.ai.apiModeVisible) unawaited(_prepareHandoff());
  }

  /// Copy-and-paste instructions for the side-effects checklist: the SAME
  /// prompts as the API path (shared builders), grounded in the official FDA
  /// label text MHAD fetches here (free, no key). With two or more meds and
  /// interaction labels, one answer carries both lists ("items" and
  /// "interactions").
  String? _handoffInstructions;

  Future<void> _prepareHandoff() async {
    final cleaned = _currentMeds
        .map((m) => m.trim())
        .where((m) => m.isNotEmpty)
        .toSet()
        .toList();
    if (cleaned.isEmpty) return;
    Future<Map<String, String>> labels(
        Future<String?> Function(String) fetch) async {
      final got = await Future.wait(
          cleaned.map((m) async => MapEntry(m, await fetch(m))));
      return {
        for (final e in got)
          if (e.value != null && e.value!.isNotEmpty) e.key: e.value!,
      };
    }

    var instructions = LlmAssistant.sideEffectsPrompt(
        cleaned, await labels(OpenFdaService.adverseReactions));
    if (cleaned.length >= 2) {
      final interactionLabels = await labels(OpenFdaService.drugInteractions);
      if (interactionLabels.isNotEmpty) {
        final interactions = LlmAssistant.interactionsPrompt(
                cleaned, interactionLabels)
            .replaceAll('{"items": [{"meds"', '{"interactions": [{"meds"')
            .replaceAll('{"items": []}', '{"interactions": []}');
        // ONE answer shape: each part's own "Return ONLY a JSON object" line
        // becomes "its list looks like", and the single object is named last
        // (two code blocks used to lose a part — prompt-hardening P-19).
        String part(String t) => t.replaceAll(
            'Return ONLY a JSON object:', 'Its list looks like this:');
        instructions = 'This has TWO parts.\n\nPART 1 — COMMON SIDE EFFECTS\n'
            '${part(instructions)}\n\nPART 2 — POSSIBLE INTERACTIONS\n'
            '${part(interactions)}\n\n'
            'Answer BOTH parts in ONE JSON object: PART 1\'s list under '
            '"items" and PART 2\'s list under "interactions" — '
            '{"items": [...], "interactions": [...]}. "serious" is JSON true '
            'or false, never a string.';
      }
    }
    if (mounted) setState(() => _handoffInstructions = instructions);
  }

  /// Keeps what the person already ticked when a new list arrives.
  List<SideEffectItem> _keepChecked(List<SideEffectItem> found) {
    final priorChecked = {
      for (final p in _items.where((p) => p.experiencing)) '${p.med}|${p.effect}',
    };
    for (final f in found) {
      if (priorChecked.contains('${f.med}|${f.effect}')) f.experiencing = true;
    }
    return found;
  }

  /// A pasted copy-and-paste answer → the same checklist the API fills.
  Future<bool> _useHandoffAnswer(Map<String, dynamic> json) async {
    final found = LlmAssistant.parseSideEffects(json);
    final interactions = json['interactions'] is List
        ? LlmAssistant.parseInteractions({'items': json['interactions']})
        : const <InteractionNote>[];
    if (found.isEmpty) {
      setState(() => _error = context.l10n.sideEffectsNoneFound);
      return true;
    }
    setState(() {
      _items = _keepChecked(found);
      _interactions = interactions;
      _error = null;
    });
    await _persist();
    return true;
  }

  Future<void> _persist() async {
    final json = jsonEncode({
      'items': _items.map((i) => i.toJson()).toList(),
      'interactions': _interactions.map((i) => i.toJson()).toList(),
      'generatedForMeds': _currentMeds,
    });
    await ref
        .read(directiveRepositoryProvider)
        .upsertPreferences(
          DirectivePrefsCompanion(
            directiveId: Value(widget.directiveId),
            sideEffectsJson: Value(json),
          ),
        );
  }

  Future<void> _generate() async {
    final assistant = ref.read(aiAssistantProvider);
    if (assistant is! GeminiApiAssistant) return;
    setState(() {
      _generating = true;
      _error = null;
    });
    try {
      // Run the two grounded lookups together: common side effects (per med)
      // and possible interactions BETWEEN the current meds. Interactions need
      // 2+ meds and degrade silently to [] otherwise.
      final results = await Future.wait([
        assistant.generateSideEffects(_currentMeds),
        assistant.generateInteractionNotes(_currentMeds),
      ]);
      final found = results[0] as List<SideEffectItem>;
      final interactions = results[1] as List<InteractionNote>;
      if (!mounted) return;
      if (found.isEmpty) {
        setState(() => _error = context.l10n.sideEffectsNoneFound);
      } else {
        // Preserve any previously-checked items that match.
        setState(() => _items = _keepChecked(found));
      }
      setState(() => _interactions = interactions);
      await _persist();
    } catch (e) {
      if (mounted) {
        setState(() => _error = context.l10n.sideEffectsGenerateError);
      }
    } finally {
      if (mounted) setState(() => _generating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final hasKey = ref.watch(apiKeyProvider).value?.isNotEmpty == true;

    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      body: _loading
          ? const Column(children: [
              BackLink(),
              Expanded(child: PageLoading()),
            ])
          : ReadingPage(
            top: const BackLink(),
            intro: PageHero(
              art: AppArt.flowSideEffects,
              eyebrow: context.l10n.sideEffectsOptionalAddOn,
              title: EditorialHeading(text: context.l10n.medsStepSideEffectsTitle),
              lead: context.l10n.sideEffectsForTheMedicationsYouRe,
            ),
            introGap: 16,
            children: [
              if (_labelMeds.isEmpty)
                _noMedsCard(p)
              else ...[
                // The AI checklist covers medications taken now; a
                // list with only limited meds still gets the labels.
                if (_currentMeds.isNotEmpty) _generateBar(p, hasKey),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  InfoBanner(
                    icon: Icons.info_outline,
                    variant: InfoBannerVariant.warning,
                    text: _error!,
                  ),
                ],
                if (_items.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  ..._buildGroupedItems(p),
                  const SizedBox(height: 16),
                  InfoBanner(
                    icon: Icons.medical_information_outlined,
                    variant: InfoBannerVariant.info,
                    text: context
                        .l10n
                        .sideEffectsBringAnythingYouCheckAnd,
                  ),
                ],
                if (_interactions.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  SectionLabel(
                    context.l10n.sideEffectsAskYourDoctorOrPharmacist,
                  ),
                  const SizedBox(height: 8),
                  ..._interactions.map((n) => _interactionCard(p, n)),
                  const SizedBox(height: 6),
                  InfoBanner(
                    icon: Icons.info_outline,
                    variant: InfoBannerVariant.info,
                    text: context
                        .l10n
                        .sideEffectsTheseArePossibleInteractionsDrawn,
                  ),
                ],
                // AI-free: the official FDA label for every current
                // medication, with or without an AI key. The AI
                // checklist above is an optional summary of these.
                const SizedBox(height: 24),
                SectionLabel(
                  context.l10n.sideEffectsOfficialLabelsHeading,
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.sideEffectsOfficialLabelsIntro,
                  style: TextStyle(
                    fontSize: 14, height: MhadType.leadingParagraph,
                    color: p.textMuted,
                  ),
                ),
                const SizedBox(height: 8),
                for (final med in _labelMeds)
                  FdaLabelCard(medName: med),
              ],
            ],
          ),

    );
  }

  /// Nothing to check yet: say why, with the way to the Medications step
  /// (when this form has one).
  Widget _noMedsCard(MhadPalette p) {
    final step = _medsStep;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _emptyState(step),
        const SizedBox(height: DesignTokens.space24),
        SectionLabel(l.sideEffectsPreviewHeading),
        const SizedBox(height: DesignTokens.space8),
        EqualHeightGrid(
          columns: 3,
          minColumnWidth: 200,
          children: [
            _PreviewCard(
              icon: Icons.description_outlined,
              title: l.sideEffectsOfficialLabelsHeading,
              body: l.sideEffectsOfficialLabelsIntro,
            ),
            _PreviewCard(
              icon: Icons.checklist_outlined,
              title: l.sideEffectsChecklistOptionalTitle,
              body: l.sideEffectsPreviewChecklistBody,
            ),
            _PreviewCard(
              icon: Icons.forum_outlined,
              title: l.sideEffectsAskYourDoctorOrPharmacist,
              body: l.sideEffectsPreviewInteractionsBody,
            ),
          ],
        ),
      ],
    );
  }

  Widget _emptyState(int? step) {
    return EmptyState(
      icon: Icons.medication_outlined,
      art: AppArt.stepMedications,
      title: context.l10n.sideEffectsNoMedsTitle,
      message: context.l10n.sideEffectsAddTheMedicationsYouRe,
      action: step == null
          ? null
          : FilledButton.icon(
              onPressed: () => context
                  .go(AppRoutes.wizardStepRoute(widget.directiveId, step)),
              icon: const Icon(Icons.medication_outlined),
              label: Text(context.l10n.sideEffectsGoToMedications),
            ),
    );
  }

  /// Copy-and-paste version of the checklist bar.
  Widget _handoffBar(MhadPalette p) {
    final ready = _handoffInstructions != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _items.isEmpty
              ? context.l10n.sideEffectsCheckingCovers(_currentMeds.join(', '))
              : context.l10n.sideEffectsReCheckFor(_currentMeds.join(', ')),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        if (!ready)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(context.l10n.sideEffectsGettingLabels,
                      style: Theme.of(context).textTheme.bodySmall),
                ),
              ],
            ),
          ),
        AiHandoffPanel(
          kind: HandoffTaskKind.sideEffects,
          title: context.l10n.sideEffectsHandoffTitle,
          subtitle: context.l10n.sideEffectsHandoffSubtitle,
          enabled: ready,
          buildTask: (_) => HandoffTask(
            kind: HandoffTaskKind.sideEffects,
            instructions: _handoffInstructions ?? '',
            ref: directiveHandoffRef(widget.directiveId),
          ),
          onAnswer: _useHandoffAnswer,
        ),
      ],
    );
  }

  Widget _generateBar(MhadPalette p, bool hasKey) {
    if (!appData.ai.apiModeVisible) return _handoffBar(p);
    if (!hasKey) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: p.primaryTint,
          borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
          border: Border.all(color: p.primaryLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.sideEffectsChecklistOptionalTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: p.text,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.sideEffectsChecklistOptionalBody,
              style: TextStyle(
                fontSize: 14, height: MhadType.leadingParagraph,
                color: p.textMuted,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => context.push(AppRoutes.aiSetup),
              icon: const Icon(Icons.auto_awesome, size: 16),
              label: Text(context.l10n.pipelineSetupAi),
            ),
          ],
        ),
      );
    }
    // Stacked (Column) rather than Row + Expanded. On the deployed --release
    // web build the Row's Expanded was collapsing to ~0 width, wrapping the
    // "Checking covers:" text one character per line (vertical). A Column with
    // a plain Text has no flex child to collapse, so it lays out horizontally
    // regardless of the renderer's flex quirks.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _items.isEmpty
              ? context.l10n.sideEffectsCheckingCovers(_currentMeds.join(', '))
              : context.l10n.sideEffectsReCheckFor(_currentMeds.join(', ')),
          style: TextStyle(
            fontSize: 14,
            color: p.textMuted,
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _generating ? null : _generate,
          icon: _generating
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.auto_awesome, size: 16),
          label: Text(
            _items.isEmpty
                ? context.l10n.sideEffectsCheckSideEffects
                : context.l10n.sideEffectsReCheck,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildGroupedItems(MhadPalette p) {
    final byMed = <String, List<SideEffectItem>>{};
    for (final i in _items) {
      byMed.putIfAbsent(i.med, () => []).add(i);
    }
    final widgets = <Widget>[];
    byMed.forEach((med, items) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(
            med,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: p.text,
            ),
          ),
        ),
      );
      for (final item in items) {
        widgets.add(
          _SideEffectRow(
            item: item,
            onChanged: (v) async {
              setState(() => item.experiencing = v);
              await _persist();
            },
          ),
        );
      }
    });
    return widgets;
  }

  /// A single possible-interaction note: the meds involved + a plain-language
  /// question to ask a doctor or pharmacist. Informational only.
  Widget _interactionCard(MhadPalette p, InteractionNote note) {
    return DesignCard(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      radius: DesignTokens.inputRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            note.meds.join(' + '),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: p.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            note.note,
            style: TextStyle(
              fontSize: 14, height: MhadType.leadingParagraph,
              color: p.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _SideEffectRow extends StatelessWidget {
  final SideEffectItem item;
  final ValueChanged<bool> onChanged;
  const _SideEffectRow({required this.item, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final seriousColor = dark
        ? SemanticColors.errorAccentDark
        : SemanticColors.errorAccentLight;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: p.card,
        border: Border.all(
          color: item.serious ? seriousColor.withValues(alpha: 0.5) : p.border,
        ),
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: item.experiencing,
            onChanged: (v) => onChanged(v ?? false),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    item.effect,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: p.text,
                    ),
                  ),
                ),
                if (item.adlImpact.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      context.l10n.sideEffectsMayAffect(item.adlImpact),
                      style: TextStyle(
                        fontSize: 12, height: MhadType.leadingUi,
                        color: p.textMuted,
                      ),
                    ),
                  ),
                if (item.serious)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(
                      children: [
                        Icon(
                          Icons.priority_high,
                          size: 14,
                          color: seriousColor,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            context
                                .l10n
                                .sideEffectsWorthDiscussingWithYourDoctor,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: seriousColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


/// One thing the side-effects page shows once medications are listed.
class _PreviewCard extends StatelessWidget {
  const _PreviewCard(
      {required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final text = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(DesignTokens.space16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: p.primary),
            const SizedBox(height: DesignTokens.space8),
            Text(title, style: text.titleSmall),
            const SizedBox(height: DesignTokens.space4),
            Text(body, style: text.bodySmall?.copyWith(color: p.textMuted)),
          ],
        ),
      ),
    );
  }
}
