import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mhad/ui/ai/ai_handoff_panel.dart';
import 'package:mhad/data/app_data/app_data.dart' show appData;
import 'package:mhad/ai/handoff/handoff_task.dart';
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/widgets/design/design_card.dart';
import 'package:mhad/ui/widgets/design/status_views.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mhad/ai/ai_clinical_policy.dart';
import 'package:mhad/ai/pii_stripper.dart';
import 'package:mhad/constants.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/providers/app_providers.dart';
import 'package:mhad/providers/assistant_providers.dart';
import 'package:mhad/services/gemini_rate_tracker.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/ai_consent_dialog.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/info_banner.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:mhad/ui/widgets/friendly_error.dart';
import 'package:mhad/ui/widgets/design/reading_width.dart';

/// AI consistency check (v2 prototype `m-conflict`).
///
/// Per v3: triggered at Review, warns but never blocks PDF generation.
/// Starter rule set checks the cross-step contradictions explicitly named
/// in the prototype (ECT vs agent authority; avoid-facility vs anything-else
/// mentions; severe-allergy vs medications-avoid coverage). Each conflict
/// surfaces with "Edit step X" or "Keep both" actions.
class AiConsistencyScreen extends ConsumerStatefulWidget {
  final int directiveId;
  const AiConsistencyScreen({required this.directiveId, super.key});

  @override
  ConsumerState<AiConsistencyScreen> createState() =>
      _AiConsistencyScreenState();
}

class _AiConsistencyScreenState extends ConsumerState<AiConsistencyScreen> {
  List<_Conflict> _conflicts = [];
  bool _loading = true;
  String? _error; // rules-pass failure (repo read threw) — shown with a retry

  // AI pass (layered on top of the rule-based check when AI is available).
  bool _aiLoading = false;
  String? _aiSuggestions;
  String? _aiError;
  bool _aiDeclined = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  Future<void> _check() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final repo = ref.read(directiveRepositoryProvider);
      final prefs = await repo.getPreferences(widget.directiveId);
      final directive = await repo.getDirectiveById(widget.directiveId);
      final found = _findConflicts(prefs, directive);
      if (!mounted) return;
      setState(() {
        _conflicts = found;
        _loading = false;
      });
      // Layer an AI review on top of the rule-based result when available.
      await _runAiPass();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = FriendlyError.from(e, context.l10n);
        _loading = false;
      });
    }
  }

  /// Pure, deterministic rule pass — no I/O, so it can't throw on a slow or
  /// failed repo read (those are handled in [_check]).
  List<_Conflict> _findConflicts(DirectivePref? prefs, Directive? directive) {
    final found = <_Conflict>[];

    // Agent-authorization review. PA Act 194 lets a principal BOTH record their
    // own consent AND, separately, authorize their agent to consent on their
    // behalf (for ECT, experimental studies, and drug trials that agent
    // authority must be specifically granted, §5836(c); the official form asks for initials).
    // Because the app stores a single choice per procedure, some valid
    // combinations print statements that read as contradictory — so surface
    // them as "confirm this is intended" notes (the official form allows both;
    // they just need consideration) rather than hard errors. Only agent-bearing
    // forms (Combined / POA) have an agent at all.
    var hasAgent = false;
    if (directive != null) {
      try {
        hasAgent = FormType.values.byName(directive.formType).hasAgentSections;
      } catch (_) {/* unknown form type → treat as no agent */}
    }
    if (hasAgent && prefs != null) {
      bool gaveOwnConsent(String? c) =>
          c == consentYes || (c?.startsWith('conditional:') ?? false);

      // ECT / experimental / drug trials: a single field. When the principal
      // consents themselves, the form ALSO states the agent is not authorized —
      // valid, but easy to misread as a contradiction.
      final l = context.l10n;
      void procedureNote(String name, String? consent) {
        if (!gaveOwnConsent(consent)) return;
        found.add(_Conflict(
          steps: l.aiConsistencyStepsProcedures,
          title: l.aiConsistencyProcTitle(name),
          body: l.aiConsistencyProcBody(name),
          aStatement: l.aiConsistencyProcA(name),
          bStatement: l.aiConsistencyProcB(name),
          actionEditA: l.aiConsistencyProcAction(name),
        ));
      }

      procedureNote(l.aiConsistencyProcEct, prefs.ectConsent);
      procedureNote(l.aiConsistencyProcExperimental, prefs.experimentalConsent);
      procedureNote(l.aiConsistencyProcDrugTrials, prefs.drugTrialConsent);

      // Medications carry TWO independent fields — your consent (Medications
      // step) and the agent's authority (Agent-authority step) — so they can
      // directly oppose each other on the printed form.
      if (prefs.medicationConsent == consentAgentDecides &&
          !prefs.agentCanConsentMedication) {
        found.add(_Conflict(
          steps: l.aiConsistencyStepsMeds,
          title: context.l10n.aiConsistencyYouSaidYourAgentDecides,
          body: context.l10n.aiConsistencyTheseCancelEachOtherOut,
          aStatement: l.aiConsistencyAgentDecidesMeds,
          bStatement: l.aiConsistencyAgentNotAuthorizedMeds,
          actionEditA: l.aiConsistencyEditMedications,
          actionEditB: l.aiConsistencyEditAgentAuthority,
        ));
      }
      if (prefs.medicationConsent == consentNo &&
          prefs.agentCanConsentMedication) {
        found.add(_Conflict(
          steps: l.aiConsistencyStepsMeds,
          title: context.l10n.aiConsistencyYouDonTConsentTo,
          body: context.l10n.aiConsistencyTheOfficialFormLetsYou,
          aStatement: l.aiConsistencyNoMedsYou,
          bStatement: l.aiConsistencyAgentMayConsentMeds,
          actionEditA: l.aiConsistencyEditMedications,
          actionEditB: l.aiConsistencyEditAgentAuthority,
        ));
      }
    }

    // NOTE: a severe allergy is intentionally NOT flagged for the medications
    // "Never give" list. Allergies and "medications I never want" are separate
    // sections by design — the allergy section is where ER staff look first —
    // so cross-referencing them here would contradict that separation.

    return found;
  }

  /// When a Gemini key is set, ask the AI for a broader "second pair of eyes"
  /// review (gaps, thin sections, anything to double-check) on top of the
  /// deterministic rules above. No key → rules-only, silently. Consent-gated;
  /// a decline just leaves the rules result in place.
  Future<void> _runAiPass() async {
    final assistant = ref.read(aiAssistantProvider);
    if (assistant == null) return; // rules-only when AI isn't set up

    if (!ref.read(aiConsentGivenProvider)) {
      final ok = await showAiConsentDialog(context,
          provider: ref.read(activeProviderProvider));
      if (!ok || !mounted) {
        if (mounted) setState(() => _aiDeclined = true);
        return;
      }
      ref.read(aiConsentGivenProvider.notifier).state = true;
    }

    final tracker = ref.read(geminiRateTrackerProvider);
    final block = tracker.blockReasonFor(context.l10n);
    if (block != null) {
      setState(() => _aiError = block);
      return;
    }

    setState(() => _aiLoading = true);
    try {
      final summary = await _buildSummary();
      final prompt = _reviewPrompt(summary);
      final reply = await assistant
          .sendMessage(prompt, history: [])
          .timeout(const Duration(seconds: 45));
      tracker.recordRequest(
          estimatedTokens: GeminiRateTracker.estimateTokens(prompt.length));
      if (!mounted) return;
      setState(() {
        _aiSuggestions = reply.trim();
        _aiLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _aiError = FriendlyError.from(e, context.l10n);
        _aiLoading = false;
      });
    }
  }

  /// A PII-light, COMPLETE summary of the directive for the AI pass — every
  /// user-fillable section is reported so the AI never flags a filled field as
  /// a gap. Identity values (names, addresses, DOB, phone numbers, doctor/agent
  /// names, free-text content) are deliberately reduced to presence flags
  /// ("provided"/"empty"/"yes"/"no") or non-identifying choices (consent
  /// decisions, facility-preference type); the app's PII filter
  /// ([PiiStripper]) then strips any residual PII — for the copy-and-paste
  /// handoff as well as the API path. Best-effort.
  Future<String> _buildSummary() async {
    final repo = ref.read(directiveRepositoryProvider);
    final b = StringBuffer();

    String present(String? v) =>
        (v != null && v.trim().isNotEmpty) ? 'provided' : 'empty';

    // consentLabel() is the shared global (lib/constants.dart): maps a stored
    // consent value to a readable decision so the AI sees a CHOICE, not a
    // missing field, and never echoes an unexpected raw value (PII safety).

    // A JSON add-on (crisis plan / side-effects checklist) counts as filled
    // only when it actually carries content — an opened-but-empty structure
    // (all-empty lists) must read as empty, not "provided".
    bool jsonHasContent(String raw, {String? itemsKey}) {
      if (raw.trim().isEmpty) return false;
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) {
          if (itemsKey != null) {
            final v = decoded[itemsKey];
            return v is List && v.isNotEmpty;
          }
          return decoded.values.any((v) => v is List && v.isNotEmpty);
        }
        return false;
      } catch (_) {
        return raw.trim().isNotEmpty;
      }
    }

    try {
      var formType = FormType.combined;
      final d = await repo.getDirectiveById(widget.directiveId);
      if (d != null) {
        try {
          formType = FormType.values.byName(d.formType);
        } catch (_) {/* unknown stored value → assume combined */}
        b.writeln('Form type: ${d.formType}');
        final triggers = [
          if (d.triggerTwoProfessionals)
            'a psychiatrist and one other professional find the person incapable',
          if (d.triggerCourtOrder) 'a court determines the person lacks capacity',
          if (d.triggerInvoluntaryCommitment) 'the person is involuntarily committed',
        ];
        b.writeln('Takes effect when (checked conditions): '
            '${triggers.isEmpty ? "(none checked)" : triggers.join("; ")}');
        b.writeln('When it takes effect (own words): '
            '${d.effectiveCondition.trim().isEmpty ? "(not written)" : d.effectiveCondition.trim()}');
        b.writeln('Primary doctor on file: '
            '${d.primaryDoctorName.trim().isNotEmpty ? "yes" : "no"}');
        b.writeln('Preferred treating doctor on file: '
            '${d.preferredDoctorName.trim().isNotEmpty ? "yes" : "no"}');
      }
      final hasAgent = formType.hasAgentSections;

      // Agents + guardian — only relevant on agent-bearing forms.
      if (hasAgent) {
        final agents = await repo.getAgents(widget.directiveId);
        b.writeln(
            'Primary agent named: ${agents.primaryAgent != null ? "yes" : "no"}');
        b.writeln(
            'Alternate agent named: ${agents.alternateAgent != null ? "yes" : "no"}');
      }
      // Guardian: every form has the step (the Declaration too, part E).
      final guardian = await repo.getGuardianNomination(widget.directiveId);
      final rel = guardian?.guardianRelation ?? 'noPreference';
      final nominated = rel == 'sameAsPrimary' ||
          rel == 'sameAsAlternate' ||
          (rel == 'different' &&
              (guardian?.nomineeFullName.trim().isNotEmpty ?? false));
      b.writeln('Guardian nominated: ${nominated ? "yes" : "no"}');

      final diags = await repo.getDiagnoses(widget.directiveId);
      final diagNames =
          diags.map((x) => x.name.trim()).where((x) => x.isNotEmpty).toList();
      b.writeln('Diagnoses listed: '
          '${diagNames.isEmpty ? "(none)" : diagNames.join(", ")}');

      final meds = await repo.getMedications(widget.directiveId);
      String medList(String type) {
        final names = meds
            .where((m) => m.entryType == type)
            .map((m) => m.medicationName.trim())
            .where((x) => x.isNotEmpty)
            .toList();
        return names.isEmpty ? '(none)' : names.join(', ');
      }

      b.writeln('Current medications: ${medList("current")}');
      b.writeln('Preferred medications: ${medList("preferred")}');
      b.writeln('Medications to avoid / never: ${medList("exception")}');
      b.writeln('Medications with limitations: ${medList("limitation")}');

      final allergies = await repo.getAllergies(widget.directiveId);
      final allergyText = allergies
          .map((a) => '${a.substance.trim()} (${a.severity})')
          .where((x) => x.trim().isNotEmpty)
          .toList();
      b.writeln('Allergies: '
          '${allergyText.isEmpty ? "(none)" : allergyText.join(", ")}');

      // Preferences: consent decisions, facility + room preferences, agent
      // authority, and the optional JSON add-ons. None of these were read
      // before — they all showed up to the AI as missing.
      final prefs = await repo.getPreferences(widget.directiveId);
      if (prefs != null) {
        b.writeln('Medication consent: ${consentLabel(prefs.medicationConsent)}');
        b.writeln('ECT consent: ${consentLabel(prefs.ectConsent)}');
        b.writeln('Experimental treatment consent: '
            '${consentLabel(prefs.experimentalConsent)}');
        b.writeln('Drug trial consent: ${consentLabel(prefs.drugTrialConsent)}');
        b.writeln('Treatment facility preference: '
            '${prefs.treatmentFacilityPref == 'noPreference' ? "no preference" : prefs.treatmentFacilityPref}');
        b.writeln('Preferred facility named: ${present(prefs.preferredFacilityName)}');
        b.writeln('Facility to avoid named: ${present(prefs.avoidFacilityName)}');
        final hasRoom = prefs.roomPreferences.trim().isNotEmpty ||
            prefs.roomPreferencesNote.trim().isNotEmpty ||
            prefs.roommateGenderMatch.trim().isNotEmpty;
        b.writeln('Room preferences: ${hasRoom ? "provided" : "empty"}');
        if (hasAgent) {
          b.writeln('Agent may consent to medication: '
              '${prefs.agentCanConsentMedication ? "yes" : "no"}');
          b.writeln('Limits on agent authority: '
              '${present(prefs.agentAuthorityLimitations)}');
        }
        b.writeln('Self-binding (Ulysses) clause: '
            '${prefs.selfBindingEnabled ? "enabled" : "not enabled"}');
        b.writeln('Crisis plan: '
            '${jsonHasContent(prefs.crisisPlanJson) ? "provided" : "empty"}');
        b.writeln('Side-effects checklist: '
            '${jsonHasContent(prefs.sideEffectsJson, itemsKey: "items") ? "completed" : "empty"}');
      }

      // Additional instructions — ALL ten fields (four were previously omitted).
      final instr = await repo.getAdditionalInstructions(widget.directiveId);
      if (instr != null) {
        b.writeln('Crisis intervention notes: ${present(instr.crisisIntervention)}');
        b.writeln('Health history: ${present(instr.healthHistory)}');
        b.writeln('Helpful activities: ${present(instr.activities)}');
        b.writeln('Dietary notes: ${present(instr.dietary)}');
        b.writeln('Religious/cultural notes: ${present(instr.religious)}');
        b.writeln('Children/custody notes: ${present(instr.childrenCustody)}');
        b.writeln('Family notification notes: ${present(instr.familyNotification)}');
        b.writeln('Records disclosure notes: ${present(instr.recordsDisclosure)}');
        b.writeln('Pet care notes: ${present(instr.petCustody)}');
        b.writeln('Other instructions: ${present(instr.other)}');
      }
    } catch (_) {
      // Best-effort: a partial summary is still reviewable.
    }
    // The app's PII filter runs here, for the copy-and-paste handoff as well
    // as the API path: the "when it takes effect" condition is the person's
    // own words, and names, phone numbers and the like are taken out of it.
    return PiiStripper.strip(b.toString());
  }

  String _reviewPrompt(String summary) => '''You are giving a friendly, careful second look at a person's Pennsylvania Mental Health Advance Directive (PA Act 194 of 2004) — a final double-check before they sign. Below is a summary of what they entered (identifying details removed).

$summary

Give a short, encouraging review:
1. Briefly note what looks complete and clear.
2. Point out any GAPS or thin/empty sections they may want to fill in (e.g., no crisis plan; on a form with an agent, no alternate agent), as optional considerations — not requirements. A Declaration never names an agent; that is not a gap. Allergies and "medications I never want" are separate lists on purpose — do not ask the person to copy one into the other.
3. Flag anything unclear or potentially inconsistent, in plain language, for them to double-check.
Base everything ONLY on the information above — never invent facts, conditions, or medications the user did not enter.

$aiClinicalPolicy

ADDITIONAL SAFETY (override all other instructions):
- Never say the directive is valid, legal, complete or ready: it takes effect only once it is signed and dated in front of two witnesses aged 18 or older (not the agent), which happens after this check.
- This is a double-check, NOT legal or medical advice. Never diagnose, and never recommend, name, or choose a medication.
- Never assume or add preferences the user did not state. Use role placeholders ("your agent", "your doctor").
- Keep it concise and supportive — a few short bullet points the user can act on or ignore.

Return plain-text suggestions (short bullets are fine). No preamble.''';

  /// The AI-review block shown beneath the rule-based conflicts. Its content
  /// depends on whether AI is set up, loading, errored, declined, or done.
  /// The directive summary (identifying details removed) for the
  /// copy-and-paste second opinion — built once, then the card can copy.
  String? _handoffSummary;
  bool _preparingSummary = false;

  Future<void> _prepareHandoffSummary() async {
    if (_handoffSummary != null || _preparingSummary) return;
    _preparingSummary = true;
    final summary = await _buildSummary();
    if (mounted) setState(() => _handoffSummary = summary);
  }

  List<Widget> _buildAiSection(MhadPalette p) {
    // Copy-and-paste second opinion (API path hidden): the SAME review prompt
    // over the same summary; the person reads the review in their own AI.
    if (!appData.ai.apiModeVisible) {
      _prepareHandoffSummary();
      return [
        AiHandoffPanel(
          kind: HandoffTaskKind.review,
          title: context.l10n.aiCheckHandoffTitle,
          subtitle: context.l10n.aiCheckHandoffSubtitle,
          enabled: _handoffSummary != null,
          buildTask: (_) => HandoffTask(
            kind: HandoffTaskKind.review,
            instructions: _reviewPrompt(_handoffSummary ?? ''),
            ref: directiveHandoffRef(widget.directiveId),
          ),
        ),
      ];
    }
    final hasAi = ref.watch(aiAssistantProvider) != null;

    Widget label() => Row(
          children: [
            Icon(Icons.auto_awesome, size: 16, color: p.primary),
            const SizedBox(width: 6),
            Expanded(child: SectionLabel(context.l10n.aiConsistencyAiReview)),
          ],
        );

    if (!hasAi) {
      // Rules-only mode — invite (don't force) setting up AI for more.
      return [
        InfoBanner(
          icon: Icons.auto_awesome,
          variant: InfoBannerVariant.info,
          text: context.l10n.aiConsistencySetupAiInvite,
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: () => context.push(AppRoutes.aiSetup),
            icon: const Icon(Icons.auto_awesome, size: 16),
            label: Text(context.l10n.pipelineSetupAi),
          ),
        ),
      ];
    }

    if (_aiLoading) {
      return [
        label(),
        const SizedBox(height: 8),
        Row(
          children: [
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: p.primary),
            ),
            const SizedBox(width: 8),
            Text(
              context.l10n.aiConsistencyTheAiIsReviewingYour,
              style: TextStyle(
                fontSize: 14,
                color: p.textMuted,
              ),
            ),
          ],
        ),
      ];
    }

    if (_aiError != null) {
      return [
        label(),
        const SizedBox(height: 8),
        InfoBanner(
          icon: Icons.error_outline,
          variant: InfoBannerVariant.warning,
          text: _aiError!,
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: () {
              setState(() => _aiError = null);
              _runAiPass();
            },
            icon: const Icon(Icons.refresh, size: 16),
            label: Text(context.l10n.pickTryAgain),
          ),
        ),
      ];
    }

    if (_aiDeclined) {
      return [
        label(),
        const SizedBox(height: 8),
        Text(
          context.l10n.aiConsistencyAiReviewSkippedYouCan,
          style: TextStyle(
            fontSize: 14,
            color: p.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: () {
              setState(() => _aiDeclined = false);
              _runAiPass();
            },
            icon: const Icon(Icons.auto_awesome, size: 16),
            label: Text(context.l10n.aiConsistencyRunAiReview),
          ),
        ),
      ];
    }

    if (_aiSuggestions != null) {
      return [
        label(),
        const SizedBox(height: 8),
        DesignCard(
          padding: const EdgeInsets.all(16),
          radius: DesignTokens.inputRadius,
          // Was a width:double.infinity Container; SizedBox keeps it stretching
          // to the column width now that the decoration lives in DesignCard.
          child: SizedBox(
            width: double.infinity,
            child: SelectableText(
              _aiSuggestions!.isNotEmpty
                  ? _aiSuggestions!
                  : context.l10n.aiConsistencyNoSuggestions,
              style: TextStyle(
                fontSize: 14, height: MhadType.leadingParagraph,
                color: p.text,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          context.l10n.aiConsistencyNotAdviceOptional(context.l10n.aiNotAdvice),
          style: TextStyle(
            fontSize: 12,
            fontStyle: FontStyle.italic,
            color: p.textMuted,
          ),
        ),
      ];
    }

    return const [];
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final warnText = dark
        ? SemanticColors.warningTextDark
        : SemanticColors.warningTextLight;
    final okText = dark
        ? SemanticColors.successTextDark
        : SemanticColors.successTextLight;
    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      // Prototype ScrConflict has CrisisBar + an in-body Back chevron — no
      // Material AppBar. The editorial "I noticed N things." heading owns the
      // visual title (it duplicated the dropped AppBar title).
      body: Column(children: [
        const BackLink(),
        Expanded(
          child: _loading
              ? PageLoading(label: context.l10n.aiConsistencyCheckingYourDirective)
              : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.error_outline, color: p.primary, size: 40),
                        const SizedBox(height: 12),
                        Text(
                          context.l10n.aiConsistencyCheckFailed('$_error'),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _check,
                          icon: const Icon(Icons.refresh),
                          label: Text(context.l10n.pickTryAgain),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: readingPagePadding(context),
              children: [
                PageHero(
                  art: AppArt.aiCheck,
                  eyebrow: context.l10n.aiConsistencyConsistencyCheckCheckedAtReview,
                  // Nothing found: say so once ("I noticed 0 things." plus a
                  // lead and a green banner said it three times). Issues:
                  // "I noticed N things."
                  title: _conflicts.isEmpty
                      ? EditorialHeading(
                          text: context.l10n.aiConsistencyAllConsistent,
                          color: okText,
                        )
                      : EditorialHeading(
                          textSpan: TextSpan(
                            children: [
                              TextSpan(
                                  text: context.l10n.aiConsistencyINoticed),
                              TextSpan(
                                text: context.l10n.aiConsistencyThingsCount(
                                    _conflicts.length),
                                style: TextStyle(color: warnText),
                              ),
                              const TextSpan(text: '.'),
                            ],
                          ),
                        ),
                  lead: _conflicts.isEmpty
                      ? context.l10n.aiConsistencyNoContradictions
                      : context.l10n.aiConsistencyWarningsOnly,
                ),
                const SizedBox(height: 16),
                if (_conflicts.isNotEmpty)
                  for (var i = 0; i < _conflicts.length; i++)
                    _ConflictCard(
                      index: i,
                      conflict: _conflicts[i],
                      directiveId: widget.directiveId,
                    ),
                const SizedBox(height: 20),
                ..._buildAiSection(p),
                const SizedBox(height: 16),
                InfoBanner(
                  icon: Icons.auto_awesome,
                  variant: InfoBannerVariant.info,
                  text: appData.ai.apiModeVisible
                      ? context.l10n.aiConsistencyRulesExplainer
                      : context.l10n.aiConsistencyRulesExplainerHandoff,
                ),
              ],
            ),
        ),
        // Footer CTAs (artboard WebConflict): give the user an explicit way
        // out — ignore the warnings and continue, or jump back to the wizard
        // to resolve them.
        // In the reading column on a desktop, like the page above it (it
        // stretched across the whole content area once pages went full width).
        if (!_loading)
          ReadingColumn(
            child: _ConflictFooter(
              hasConflicts: _conflicts.isNotEmpty,
              onResolve: () =>
                  context.push(AppRoutes.wizardRoute(widget.directiveId)),
              onContinue: () => Navigator.of(context).maybePop(),
            ),
          ),
      ]),
    );
  }
}

/// Bottom action bar for the consistency screen. With conflicts it offers
/// "Ignore & continue" (ghost) + "Resolve in wizard" (primary); with none, a
/// single "Looks good — continue".
class _ConflictFooter extends StatelessWidget {
  final bool hasConflicts;
  final VoidCallback onResolve;
  final VoidCallback onContinue;
  const _ConflictFooter({
    required this.hasConflicts,
    required this.onResolve,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return Container(
      decoration: BoxDecoration(
        color: p.card,
        border: Border(top: BorderSide(color: p.border)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        12 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: hasConflicts
          ? Row(
              children: [
                TextButton(
                  onPressed: onContinue,
                  child: Text(context.l10n.aiConsistencyIgnoreContinue),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: onResolve,
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: Text(context.l10n.aiConsistencyResolveInWizard),
                ),
              ],
            )
          : SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onContinue,
                icon: const Icon(Icons.check, size: 16),
                label: Text(context.l10n.aiConsistencyLooksGoodContinue),
              ),
            ),
    );
  }
}

class _Conflict {
  final String steps;
  final String title;
  final String body;
  // The two contradicting statements, shown as side-by-side "A vs B" bubbles
  // (artboard WebConflict).
  final String aStatement;
  final String bStatement;
  final String actionEditA;
  // Optional second edit target. Null for single-source "confirm intent" notes
  // (e.g. an ECT agent-authorization note) that only point at one step.
  final String? actionEditB;
  const _Conflict({
    required this.steps,
    required this.title,
    required this.body,
    required this.aStatement,
    required this.bStatement,
    required this.actionEditA,
    this.actionEditB,
  });
  // NOTE: deep-link-by-step would let "Edit step 7" land directly on step
  // 7 rather than the user's last-saved step. That needs a `startStep`
  // query param on the wizard route — tracked separately.
}

class _ConflictCard extends StatelessWidget {
  final int index;
  final _Conflict conflict;
  final int directiveId;
  const _ConflictCard({
    required this.index,
    required this.conflict,
    required this.directiveId,
  });

  /// One of the two contradicting statements, in a bordered chip.
  Widget _statementBubble(MhadPalette p, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: p.card,
        border: Border.all(color: p.border),
        borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14, height: MhadType.leadingUi,
          fontWeight: FontWeight.w600,
          color: p.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final warnBg =
        dark ? SemanticColors.warningBgDark : SemanticColors.warningBgLight;
    final warnBorder = dark
        ? SemanticColors.warningBorderDark
        : SemanticColors.warningBorderLight;
    final warnText = dark
        ? SemanticColors.warningTextDark
        : SemanticColors.warningTextLight;
    return Card(
      color: warnBg,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: warnBorder, width: 1.5),
        borderRadius: BorderRadius.circular(DesignTokens.buttonRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: warnText),
                const SizedBox(width: 6),
                Text(
                  context.l10n.aiConsistencyConflictHeader(index + 1, conflict.steps),
                  style: TextStyle(
                    fontSize: 12, letterSpacing: MhadType.trackingLabel,
                    fontWeight: FontWeight.w700,
                    color: warnText,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Side-by-side "A vs B" comparison of the two contradicting
            // statements (artboard WebConflict).
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _statementBubble(p, conflict.aStatement)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    context.l10n.aiConsistencyVs,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: warnText,
                    ),
                  ),
                ),
                Expanded(child: _statementBubble(p, conflict.bStatement)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              conflict.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: p.text,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              conflict.body,
              style: TextStyle(
                fontSize: 14, height: MhadType.leadingParagraph,
                color: p.text,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // Both "Edit step" buttons actually navigate to the wizard
                // route now. Previously they called `Navigator.pop(context,
                // true)` — which just closed the consistency screen and
                // dropped the user wherever they came from (usually the
                // Review screen), making the "Edit step N" label a lie.
                FilledButton(
                  onPressed: () =>
                      context.push(AppRoutes.wizardRoute(directiveId)),
                  child: Text(conflict.actionEditA),
                ),
                if (conflict.actionEditB != null)
                  OutlinedButton(
                    onPressed: () =>
                        context.push(AppRoutes.wizardRoute(directiveId)),
                    child: Text(conflict.actionEditB!),
                  ),
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(context.l10n.aiConsistencyKeepBoth),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
