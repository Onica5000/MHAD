import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mhad/constants.dart';
import 'package:mhad/providers/assistant_providers.dart';
import 'package:mhad/services/admin_backup_store.dart';
import 'package:mhad/services/admin_update_service.dart';
import 'package:mhad/services/federal_register_service.dart';
import 'package:mhad/services/ai_model_catalog_service.dart';
import 'package:mhad/services/gemini_model_service.dart';
import 'package:mhad/services/model_upkeep_service.dart';
import 'package:mhad/ai/ai_provider.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/utils/launch_utils.dart';
import 'package:mhad/ui/widgets/design/reading_width.dart';

/// Hidden, non-user-facing admin tool: the AI drafts updates to the app's
/// dynamic data (app_data.json) WITH sources, a human approves a per-field diff,
/// and the screen emits the updated JSON to commit to the repo. Nothing is
/// mutated at runtime; legal/educational ("verify") changes never pre-approve.
///
/// Reached only via a hidden long-press on Settings → About, behind a
/// passphrase. The passphrase is obscurity (keeps casual users out), NOT a
/// security boundary — the tool only produces text for a human to commit.
class AdminUpdateScreen extends ConsumerStatefulWidget {
  const AdminUpdateScreen({super.key});

  /// Change this before shipping. Obscurity gate, not security.
  static const passphrase = '0000';

  @override
  ConsumerState<AdminUpdateScreen> createState() => _AdminUpdateScreenState();
}

enum _Stage { gate, draft, review, output }

class _AdminUpdateScreenState extends ConsumerState<AdminUpdateScreen> {
  _Stage _stage = _Stage.gate;
  final _passCtrl = TextEditingController();
  final _requestCtrl = TextEditingController();
  final _focusCtrl = TextEditingController();
  // AI provider to draft with + its model and API key (admin-only; the key is
  // entered here, ephemeral to this screen, and never persisted).
  AdminAiProvider _provider = AdminAiProvider.gemini;
  String _model = AdminAiProvider.gemini.currentDefault;
  // Live model ids for the SELECTED provider, fetched on demand to refresh the
  // dropdown from the real catalog (null = not fetched; falls back to the
  // curated enum list). Reset when the provider changes.
  List<String>? _liveModels;
  final _keyCtrl = TextEditingController();
  AdminDataTarget _target = AdminDataTarget.appData;
  Map<String, dynamic> _base = const {};
  Map<String, dynamic> _backup = const {};
  List<ProposedChange> _changes = const [];
  String _output = '';
  bool _loading = false;
  bool _isRevert = false;
  String? _error;

  @override
  void dispose() {
    _passCtrl.dispose();
    _requestCtrl.dispose();
    _focusCtrl.dispose();
    _keyCtrl.dispose();
    super.dispose();
  }

  Future<void> _unlock() async {
    if (_passCtrl.text.trim() != AdminUpdateScreen.passphrase) {
      setState(() => _error = 'Incorrect passphrase.');
      return;
    }
    setState(() {
      _error = null;
      _stage = _Stage.draft;
    });
  }

  Future<void> _draft() async {
    // A key typed here wins; otherwise use the app's saved key FOR THE
    // SELECTED provider (never the active provider's key — that could send an
    // Anthropic/OpenAI key to Google, or vice versa).
    final typedKey = _keyCtrl.text.trim();
    final key = typedKey.isNotEmpty
        ? typedKey
        : (ref.read(aiPrefsProvider).value?.keys[_provider] ?? '').trim();
    if (key.isEmpty) {
      setState(() => _error =
          'Enter the ${_provider.label} API key first (${_provider.keyHint}).');
      return;
    }
    if (_provider == AdminAiProvider.gemini && !isLikelyGeminiKey(key)) {
      setState(() => _error =
          'That doesn\'t look like a Gemini key — it should start with "AIza".');
      return;
    }
    if (_provider != AdminAiProvider.gemini && !_provider.looksLikeKey(key)) {
      setState(() => _error =
          'That doesn\'t look like a ${_provider.label} key (${_provider.keyHint}).');
      return;
    }
    if (_requestCtrl.text.trim().isEmpty) {
      setState(() => _error =
          'Describe the update you want first — type it in the “Describe the '
          'update” box, then tap Draft with AI.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _isRevert = false;
    });
    try {
      // Load the base for the SELECTED target so paths + emitted file match.
      _base = await AdminUpdateService.currentData(_target);
      final raw = await AdminUpdateService(
        apiKey: key,
        provider: _provider,
        model: _model,
      ).draftRaw(
        _requestCtrl.text.trim(),
        _base,
        target: _target,
        focusArea: _focusCtrl.text.trim(),
      );
      final changes =
          AdminUpdateService.parseProposal(raw, _base, target: _target);
      if (!mounted) return;
      setState(() {
        _changes = changes;
        _loading = false;
        _stage = _Stage.review;
        if (changes.isEmpty) {
          _error = 'The AI proposed no usable changes (it should refuse when unsure; '
              'proposals for fields that don\'t exist are dropped).';
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Draft failed: $e';
      });
    }
  }

  /// Refresh the model dropdown from the SELECTED provider's live catalog —
  /// the "check the newest models" capability, for any provider. Gemini uses the
  /// curated free-tier filter; the others list every model the key can reach.
  /// Falls back to the curated enum list if never run. The key used is that
  /// provider's saved key (so a key is never sent to the wrong provider), or the
  /// one typed on this screen.
  Future<void> _refreshModels() async {
    final p = _provider;
    final savedKey =
        (ref.read(aiPrefsProvider).value?.keys[p] ?? '').trim();
    final key = savedKey.isNotEmpty ? savedKey : _keyCtrl.text.trim();
    if (key.isEmpty) {
      setState(() => _error =
          'Need a ${p.label} API key (${p.keyHint}) to refresh the model list.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final ids = p == AdminAiProvider.gemini
          ? await GeminiModelService(key).freeModelIds()
          : await AiModelCatalogService().fetchModelIds(p, key);
      if (!mounted) return;
      setState(() {
        _loading = false;
        _liveModels = ids;
        if (ids.isEmpty) {
          _error = 'No models returned by the API.';
        } else if (!ids.contains(_model)) {
          _model = ids.first;
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Refresh failed: $e';
        });
      }
    }
  }

  /// Research the live Gemini catalog and propose switching `ai.model` to the
  /// best available model. Grounds the choice in the ListModels API + a real
  /// test call — so an older model never stays pinned when a better one exists.
  /// Flash is recommended (the app's tier); Pro is offered for accuracy.
  Future<void> _checkGeminiModel() async {
    // Prefer the app's saved Gemini key (correct provider); fall back to a key
    // typed here. Avoids accidentally using an Anthropic/OpenAI key.
    // Gemini-specific key (NOT the active provider's) — these call Google's
    // ListModels, so an Anthropic/OpenAI key must never be sent here.
    final savedKey =
        (ref.read(aiPrefsProvider).value?.keys[AdminAiProvider.gemini] ??
                '')
            .trim();
    final key = savedKey.isNotEmpty ? savedKey : _keyCtrl.text.trim();
    if (key.isEmpty) {
      setState(() => _error =
          'Need a Gemini API key (AIza…) — save one in the app or type it above.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _isRevert = false;
    });
    try {
      final base = await AdminUpdateService.currentData(AdminDataTarget.appData);
      final current = ((base['ai'] as Map?)?['model'] ?? '').toString();
      final svc = GeminiModelService(key);
      final rec = await svc.recommend(current);
      if (!mounted) return;
      setState(() => _loading = false);
      if (rec.bestLite == null && rec.bestFlash == null && rec.bestPro == null) {
        setState(() => _error = 'No usable text models returned by the API.');
        return;
      }
      final chosen = await _pickModel(rec);
      if (chosen == null || !mounted) return;
      if (chosen.id == current) {
        setState(() => _error = 'Already on $current — nothing to switch.');
        return;
      }
      // Validate the pick with a real call before proposing it.
      setState(() => _loading = true);
      final ok = await svc.validate(chosen.id);
      if (!mounted) return;
      setState(() => _loading = false);
      if (!ok) {
        setState(() =>
            _error = '${chosen.id} failed a test call — not proposing it.');
        return;
      }
      setState(() {
        _target = AdminDataTarget.appData;
        _base = base;
        _changes = [
          ProposedChange(
            path: 'ai.model',
            oldValue: current.isEmpty ? null : current,
            newValue: chosen.id,
            autonomy: 'auto',
            source:
                'Gemini ListModels API (generativelanguage.googleapis.com/v1beta/models) + live generateContent test',
            rationale: _modelReason(rec, chosen),
            approved: true,
          ),
        ];
        _stage = _Stage.review;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Model check failed: $e';
        });
      }
    }
  }

  /// Human-readable reasons for the proposed switch (shown for approval).
  String _modelReason(ModelRecommendation rec, GeminiModel chosen) {
    final tier = chosen.isLite
        ? 'Flash-Lite'
        : (chosen.isFlash ? 'Flash' : (chosen.isPro ? 'Pro' : 'model'));
    final tokens =
        'context ${chosen.inputTokenLimit} in / ${chosen.outputTokenLimit} out tokens';
    final alt = chosen.isLite
        ? ' Recommended default: highest free-tier daily quota (~500/day).'
        : chosen.isFlash
            ? ' WARNING: full Flash allows only ~20 free requests/day — free '
                'users can run out within one session. Also update '
                'ai.freeTierRpdByModel/ai.rpd.'
                '${rec.bestLite != null ? ' Flash-Lite option: ${rec.bestLite!.id}.' : ''}'
            : (chosen.isPro
                ? ' WARNING: Pro usually needs a paid plan — this breaks the '
                    'free-for-users model.'
                : '');
    return 'Best available $tier model per the live catalog (was ${rec.currentModel}). '
        '$tokens.$alt';
  }

  /// Present the recommended Flash model and the Pro alternative with their
  /// details, returning the maintainer's pick (or null if cancelled).
  Future<GeminiModel?> _pickModel(ModelRecommendation rec) {
    Widget option(String tag, GeminiModel m, String note) => SimpleDialogOption(
          onPressed: () => Navigator.pop(context, m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$tag — ${m.id}',
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              Text(
                context.l10n.adminUpdateContextInOut(m.displayName, note, m.inputTokenLimit, m.outputTokenLimit),
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        );
    return showDialog<GeminiModel>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(context.l10n.adminUpdateBestGeminiModelNow(rec.currentModel)),
        children: [
          if (rec.bestLite != null)
            option('RECOMMENDED · Flash-Lite', rec.bestLite!,
                'Highest free-tier daily quota (~500/day) — fits a full session.'),
          if (rec.bestFlash != null)
            option('Alternative · Flash', rec.bestFlash!,
                'More capable, but only ~20 free requests/day.'),
          if (rec.bestPro != null)
            option('Alternative · Pro', rec.bestPro!,
                'Most capable — but Pro usually needs a PAID plan (not free '
                'tier). Pick only if Flash accuracy is insufficient.'),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, null),
            child: Text(context.l10n.cancel),
          ),
        ],
      ),
    );
  }

  /// Model upkeep for ALL providers: check every provider's curated list
  /// (`ai.providerModels.<provider>`) against its live catalog, using the app's
  /// saved key for that provider (or the key typed here, for the provider
  /// selected above). Retired models are flagged for removal; new ones can be
  /// ticked to add. The result goes through the normal review → build flow.
  Future<void> _checkAllModels() async {
    setState(() {
      _loading = true;
      _error = null;
      _isRevert = false;
    });
    try {
      final base = await AdminUpdateService.currentData(AdminDataTarget.appData);
      final ai = (base['ai'] as Map?)?.cast<String, dynamic>() ?? const {};
      final lists =
          (ai['providerModels'] as Map?)?.cast<String, dynamic>() ?? const {};
      final saved = ref.read(aiPrefsProvider).value?.keys ?? const {};
      final typed = _keyCtrl.text.trim();
      final svc = ModelUpkeepService();
      final audits = await Future.wait([
        for (final p in AiProvider.values)
          svc.check(
            p,
            (p == _provider && typed.isNotEmpty) ? typed : (saved[p] ?? ''),
            [
              for (final m in (lists[p.name] as List?) ?? const [])
                m.toString(),
            ],
          ),
      ]);
      if (!mounted) return;
      setState(() => _loading = false);
      final picks = await _showModelAudits(audits);
      if (picks == null || !mounted) return;

      final changes = <ProposedChange>[];
      final today = DateTime.now().toIso8601String().substring(0, 10);
      for (final a in audits) {
        final next = ModelUpkeepService.proposedList(a, picks[a.provider] ?? {});
        if (next == null || !lists.containsKey(a.provider.name)) continue;
        final added = next.where((m) => !a.current.contains(m)).toList();
        changes.add(ProposedChange(
          path: 'ai.providerModels.${a.provider.name}',
          oldValue: jsonEncode(a.current),
          newValue: jsonEncode(next),
          autonomy: 'auto',
          source: '${a.provider.label} live model list (${a.provider.host}), '
              'checked $today',
          rationale: [
            if (a.retired.isNotEmpty)
              'Remove retired: ${a.retired.join(', ')}.',
            if (added.isNotEmpty) 'Add: ${added.join(', ')}.',
            if (a.retired.contains(a.current.first))
              'Default was retired — new default: ${next.first}.',
            if (a.provider == AiProvider.gemini && added.isNotEmpty)
              'Add any new Gemini model to ai.freeTierRpdByModel (by hand) '
                  'so its daily cap is right.',
          ].join(' '),
          approved: true,
        ));
        // The Gemini default lives in ai.model; keep it on a served model.
        final geminiModel = (ai['model'] ?? '').toString();
        if (a.provider == AiProvider.gemini &&
            a.retired.contains(geminiModel)) {
          changes.add(ProposedChange(
            path: 'ai.model',
            oldValue: geminiModel,
            newValue: next.first,
            autonomy: 'auto',
            source: 'Gemini ListModels API, checked $today',
            rationale: '$geminiModel is no longer served — switch the app '
                'default to ${next.first}.',
            approved: true,
          ));
        }
      }
      if (changes.isEmpty) {
        setState(() => _error = 'Nothing to change — every checked list is '
            'current (see the dialog for providers that could not be checked).');
        return;
      }
      setState(() {
        _target = AdminDataTarget.appData;
        _base = base;
        _changes = changes;
        _stage = _Stage.review;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Model check failed: $e';
        });
      }
    }
  }

  /// Per-provider results with tick boxes for new models. Returns the picks
  /// (provider → models to add), or null if cancelled.
  Future<Map<AiProvider, Set<String>>?> _showModelAudits(
      List<ModelAudit> audits) {
    final picks = {for (final a in audits) a.provider: <String>{}};
    final warn = SemanticColors.warningText(Theme.of(context).brightness);
    return showDialog<Map<AiProvider, Set<String>>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(context.l10n.adminUpdateModelCheckTitle),
          content: SizedBox(
            width: 560,
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final a in audits) ...[
                  Text(a.provider.label,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  if (!a.checked)
                    Text(a.problem!,
                        style: TextStyle(fontSize: 12, color: warn))
                  else ...[
                    Text(
                      a.retired.isEmpty
                          ? 'All ${a.current.length} listed models are available.'
                          : 'Retired (will be removed): ${a.retired.join(', ')}',
                      style: TextStyle(
                          fontSize: 12,
                          color: a.retired.isEmpty ? null : warn),
                    ),
                    if (a.newcomers.isEmpty)
                      const Text('No new models to add.',
                          style: TextStyle(fontSize: 12))
                    else
                      for (final m in a.newcomers)
                        CheckboxListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Text('Add $m',
                              style: const TextStyle(fontSize: 14)),
                          value: picks[a.provider]!.contains(m),
                          onChanged: (v) => setLocal(() => v == true
                              ? picks[a.provider]!.add(m)
                              : picks[a.provider]!.remove(m)),
                        ),
                  ],
                  const Divider(),
                ],
                const Text(
                  'Only models the provider lists for your key are shown. '
                  'Newest first; nothing is added unless ticked.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(context.l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, picks),
              child: Text(context.l10n.adminUpdateModelCheckPropose),
            ),
          ],
        ),
      ),
    );
  }

  /// Deterministic, keyless watch over the Federal Register for the FEDERAL
  /// rules the app references (HIPAA, 42 CFR Part 2, advance directives, 988).
  /// Surfaces recent hits with citable URLs so the maintainer can update the
  /// verify-tier `legal`/`dated` facts from an authoritative source. (PA Act
  /// 194 is STATE law and won't appear here.)
  Future<void> _checkFederalRegister() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final svc = FederalRegisterService();
    try {
      final docs = await svc.recentRelevant();
      if (!mounted) return;
      setState(() => _loading = false);
      if (docs.isEmpty) {
        setState(() => _error =
            'No recent Federal Register documents found (or the lookup was '
            'unreachable). This watch covers FEDERAL rules only — PA Act 194 '
            'is state law and is not in the Federal Register.');
        return;
      }
      await _showFederalRegister(docs);
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = 'Federal Register check failed: $e';
        });
      }
    } finally {
      svc.dispose();
    }
  }

  /// List the Federal Register hits; each row opens or copies its citable URL
  /// for use as a verify-tier `source`.
  Future<void> _showFederalRegister(List<FederalRegisterDoc> docs) {
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.adminUpdateFederalRegisterRelevantFederalRules),
        content: SizedBox(
          width: 520,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.adminUpdateFederalRulesTheAppReferences,
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: docs.length,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (_, i) {
                    final d = docs[i];
                    final meta = [d.type, d.agencies, d.publicationDate]
                        .where((s) => s.isNotEmpty)
                        .join(' · ');
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d.title,
                            style:
                                const TextStyle(fontWeight: FontWeight.w700)),
                        if (meta.isNotEmpty)
                          Text(meta,
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                        if (d.abstract.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              d.abstract,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                        Row(
                          children: [
                            TextButton.icon(
                              onPressed: () => launchOrCopy(ctx, d.url),
                              icon: const Icon(Icons.open_in_new, size: 14),
                              label: Text(context.l10n.adminUpdateOpen),
                            ),
                            TextButton.icon(
                              onPressed: () async {
                                await Clipboard.setData(
                                    ClipboardData(text: d.url));
                                if (ctx.mounted) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                    SnackBar(
                                        content: Text(ctx.l10n.adminUpdateSourceLinkCopied)),
                                  );
                                }
                              },
                              icon: const Icon(Icons.copy, size: 14),
                              label: Text(context.l10n.adminUpdateCopyLink),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.l10n.close),
          ),
        ],
      ),
    );
  }

  Future<void> _build() async {
    final updated = _isRevert
        ? AdminUpdateService.applyRestore(_base, _backup, _changes)
        : AdminUpdateService.applyApproved(_base, _changes);
    // Append the pre-change version to the per-target backup history so this
    // (and any future) change can be rolled back. Snapshots are kept a year,
    // then gzip-archived (see AdminBackupStore). The files are committed to the
    // repo; this is the in-app safety net.
    try {
      await AdminBackupStore.append(
        _target.name,
        AdminUpdateService.prettyJson(_base),
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (_) {
      // Non-fatal: a missing backup just means revert is unavailable.
    }
    setState(() {
      _output = AdminUpdateService.prettyJson(updated);
      _stage = _Stage.output;
    });
  }

  /// Start a roll-back: let the maintainer pick WHICH saved snapshot to restore
  /// from (the backup history, newest first; archived ones decompress on
  /// demand), then diff it against the live file so they can pick WHICH
  /// field(s) to roll back. Admin-only (behind the gate), never user-facing.
  Future<void> _revert() async {
    final backups = await AdminBackupStore.list(_target.name);
    if (backups.isEmpty) {
      setState(() => _error =
          'No backups for ${_target.label} yet — one is saved each time you '
          'build an update for this file.');
      return;
    }
    final chosen = await _pickBackup(backups);
    if (chosen == null) return; // cancelled
    try {
      final json = await AdminBackupStore.read(_target.name, chosen.ts);
      if (json == null) {
        setState(() => _error = 'That backup could not be read.');
        return;
      }
      _backup = jsonDecode(json) as Map<String, dynamic>;
      _base = await AdminUpdateService.currentData(_target); // live version
      final diff = AdminUpdateService.diffForRestore(_base, _backup,
          target: _target);
      if (diff.isEmpty) {
        setState(() => _error =
            'The live ${_target.assetPath} already matches that backup — '
            'nothing to restore.');
        return;
      }
      setState(() {
        _error = null;
        _changes = diff;
        _isRevert = true;
        _stage = _Stage.review;
      });
    } catch (e) {
      setState(() => _error = 'Could not read the backup: $e');
    }
  }

  /// Modal list of saved snapshots (newest first; archived ones tagged) so the
  /// maintainer chooses which version to roll back to. Returns null if cancelled.
  Future<BackupEntry?> _pickBackup(List<BackupEntry> backups) {
    return showDialog<BackupEntry>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(context.l10n.adminUpdateRestoreFromWhichBackup),
        children: [
          for (final b in backups)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, b),
              child: Row(
                children: [
                  const Icon(Icons.history, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b.label)),
                  if (b.archived)
                    const Text('archived',
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Owner-only tool: the whole page stays in the reading column.
    return ReadingColumn(child: Scaffold(
      appBar: AppBar(title: Text(context.l10n.adminUpdateAdminDataUpdate)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: switch (_stage) {
          _Stage.gate => _buildGate(),
          _Stage.draft => _buildDraft(),
          _Stage.review => _buildReview(),
          _Stage.output => _buildOutput(),
        },
      ),
    ));
  }

  Widget _error_(String? e) => e == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Text(e,
              style: TextStyle(
                  color: SemanticColors.errorText(
                      Theme.of(context).brightness))),
        );

  Widget _buildGate() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.adminUpdateEnterTheAdminPassphrase),
        const SizedBox(height: 12),
        TextField(
          controller: _passCtrl,
          obscureText: true,
          decoration: InputDecoration(
              border: OutlineInputBorder(), labelText: context.l10n.adminUpdatePassphrase),
          onSubmitted: (_) => _unlock(),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: _unlock, child: Text(context.l10n.adminUpdateUnlock)),
        _error_(_error),
      ],
    );
  }

  Widget _buildDraft() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              context.l10n.adminUpdateDescribeTheUpdateTheAi),
          const SizedBox(height: 12),
          // Which dynamic-data file to edit.
          DropdownButtonFormField<AdminDataTarget>(
            initialValue: _target,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: context.l10n.adminUpdateWhatToUpdate,
            ),
            items: [
              for (final t in AdminDataTarget.values)
                DropdownMenuItem(value: t, child: Text(t.label)),
            ],
            onChanged: (t) =>
                setState(() => _target = t ?? AdminDataTarget.appData),
          ),
          const SizedBox(height: 12),
          // AI provider — Gemini (bundled), Anthropic Claude, or OpenAI GPT.
          // Admin-only; switching providers just changes which API is called.
          DropdownButtonFormField<AdminAiProvider>(
            initialValue: _provider,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: context.l10n.adminUpdateAiProvider,
            ),
            items: [
              for (final p in AdminAiProvider.values)
                DropdownMenuItem(value: p, child: Text(p.label)),
            ],
            onChanged: (p) => setState(() {
              _provider = p ?? AdminAiProvider.gemini;
              // Reset to the new provider's default model; live list is
              // per-provider, so drop it until refreshed for the new one.
              _model = _provider.currentDefault;
              _liveModels = null;
            }),
          ),
          const SizedBox(height: 12),
          // Model for the chosen provider. The refresh button pulls the live
          // model list from the selected provider's API (Gemini = curated
          // free-tier; others = every model the key can reach). Falls back to
          // the curated enum list until refreshed.
          Builder(builder: (_) {
            final isGemini = _provider == AdminAiProvider.gemini;
            final live = _liveModels ?? const <String>[];
            final opts = [
              ...(live.isNotEmpty ? live : _provider.availableModels),
            ];
            if (!opts.contains(_model)) opts.insert(0, _model);
            return Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _model,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText: context.l10n.adminUpdateModel,
                      helperText: live.isNotEmpty
                          ? 'Live ${_provider.label} models'
                              '${isGemini ? ' (free tier)' : ''} — from the API'
                          : null,
                    ),
                    items: [
                      for (final m in opts)
                        DropdownMenuItem(value: m, child: Text(m)),
                    ],
                    onChanged: (m) =>
                        setState(() => _model = m ?? _provider.currentDefault),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: context.l10n.adminUpdateCheckTheNewestModelsLive(_provider.label),
                  onPressed: _loading ? null : _refreshModels,
                  icon: const Icon(Icons.refresh),
                ),
              ],
            );
          }),
          const SizedBox(height: 12),
          TextField(
            controller: _keyCtrl,
            obscureText: true,
            autofillHints: const [],
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: context.l10n.adminUpdateApiKey(_provider.label),
              hintText: _provider.keyHint,
              helperText: context.l10n.adminUpdateBlankUseTheAppS,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _requestCtrl,
            maxLines: 4,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: context.l10n.adminUpdateDescribeTheUpdate,
              hintText: context.l10n.adminUpdateEGTheTrevorProject,
              helperText: context.l10n.adminUpdateRequiredWhatShouldTheAi,
            ),
          ),
          const SizedBox(height: 12),
          // Optional: point the AI at a specific area/path not otherwise
          // called out (the maintainer can scope the proposal themselves).
          TextField(
            controller: _focusCtrl,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: context.l10n.adminUpdateFocusAreaPathOptional,
              helperText: context.l10n.adminUpdateRestrictTheAiToOne,
            ),
          ),
          const SizedBox(height: 16),
          // PRIMARY action — initiate the AI-drafted update. Full-width so it is
          // unmistakable and can never be clipped by a Row overflow on web.
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _loading ? null : _draft,
              icon: _loading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.auto_awesome),
              label: Text(_loading ? context.l10n.adminUpdateDrafting : context.l10n.adminUpdateStartUpdateWithAi),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Secondary actions — wrap (never overflow) on a narrow window.
          // "Check best Gemini model" is a separate maintenance action: it
          // researches the live catalog and proposes switching ai.model to the
          // best free-tier model. It does NOT start a data update.
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _loading ? null : _revert,
                icon: const Icon(Icons.history),
                label: Text(context.l10n.adminUpdateRevert),
              ),
              OutlinedButton.icon(
                onPressed: _loading ? null : _checkAllModels,
                icon: const Icon(Icons.fact_check_outlined),
                label: Text(context.l10n.adminUpdateCheckAllModels),
              ),
              OutlinedButton.icon(
                onPressed: _loading ? null : _checkGeminiModel,
                icon: const Icon(Icons.model_training),
                label: Text(context.l10n.adminUpdateCheckBestGeminiModel),
              ),
              OutlinedButton.icon(
                onPressed: _loading ? null : _checkFederalRegister,
                icon: const Icon(Icons.gavel),
                label: Text(context.l10n.adminUpdateCheckFederalRegister),
              ),
            ],
          ),
          _error_(_error),
        ],
      ),
    );
  }

  Widget _buildReview() {
    final verifyCount = _changes.where((c) => c.isVerify && !c.approved).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_isRevert
            ? context.l10n.adminUpdateRestoreFromBackupFieldS(_changes.length, _target.assetPath)
            : context.l10n.adminUpdateProposedChangeSReviewEach(_changes.length)),
        _error_(_error),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            itemCount: _changes.length,
            separatorBuilder: (_, _) => const Divider(),
            itemBuilder: (_, i) => _changeTile(_changes[i]),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                verifyCount > 0
                    ? context.l10n.adminUpdateVerifyTierChangeSNot(verifyCount)
                    : context.l10n.adminUpdateReady,
                style: TextStyle(
                    color: verifyCount > 0
                        ? SemanticColors.warningText(
                            Theme.of(context).brightness)
                        : SemanticColors.successText(
                            Theme.of(context).brightness)),
              ),
            ),
            // Back to the draft form (keeps the request text) — otherwise an
            // empty or unusable proposal strands the maintainer here.
            TextButton(
              onPressed: () => setState(() {
                _error = null;
                _stage = _Stage.draft;
              }),
              child: Text(context.l10n.back),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _changes.any((c) => c.approved) ? _build : null,
              child: Text(_isRevert ? context.l10n.adminUpdateBuildRestoredJson : context.l10n.adminUpdateBuildUpdatedJson),
            ),
          ],
        ),
      ],
    );
  }

  Widget _changeTile(ProposedChange c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: c.isVerify
                    ? SemanticColors.warningBg(Theme.of(context).brightness)
                    : SemanticColors.successBg(Theme.of(context).brightness),
                borderRadius: BorderRadius.circular(DesignTokens.radiusXs),
              ),
              child: Text(c.autonomy.toUpperCase(),
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(c.path,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            Checkbox(
              value: c.approved,
              onChanged: (v) => setState(() => c.approved = v ?? false),
            ),
          ],
        ),
        Text('${c.oldValue ?? "(none)"}  →  ${c.newValue}'),
        if (c.source.isNotEmpty)
          Text(context.l10n.adminUpdateSource(c.source),
              style: const TextStyle(fontSize: 12, color: Colors.blue)),
        if (c.rationale.isNotEmpty)
          Text(c.rationale,
              style:
                  const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
      ],
    );
  }

  Widget _buildOutput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_isRevert)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: SemanticColors.warningBg(Theme.of(context).brightness),
              borderRadius: BorderRadius.circular(DesignTokens.radiusXs),
            ),
            child: Text(
              context.l10n.adminUpdateRestoredTheSelectedFieldS(_target.assetPath),
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: SemanticColors.warningText(
                      Theme.of(context).brightness)),
            ),
          ),
        Text(
            context.l10n.adminUpdateUpdatedReplaceThatFileWith(_target.assetPath)),
        const SizedBox(height: 8),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
            child: SingleChildScrollView(
              child: SelectableText(_output,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            FilledButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: _output));
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.l10n.adminUpdateCopiedUpdatedJson)),
                  );
                }
              },
              icon: const Icon(Icons.copy),
              label: Text(context.l10n.adminUpdateCopyJson),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () => setState(() => _stage = _Stage.draft),
              child: Text(context.l10n.adminUpdateAnotherUpdate),
            ),
          ],
        ),
      ],
    );
  }
}
