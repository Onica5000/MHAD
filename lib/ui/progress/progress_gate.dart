import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mhad/data/app_data/app_data.dart' show appData;
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/providers/app_providers.dart';
import 'package:mhad/services/directive_export_service.dart';
import 'package:mhad/services/locked_progress/lock_crypto.dart';
import 'package:mhad/services/locked_progress/locked_format.dart';
import 'package:mhad/services/locked_progress/locked_progress_store.dart';
import 'package:mhad/services/locked_progress/progress_autosave.dart';
import 'package:mhad/services/passphrase/passphrase_lists.dart';
import 'package:mhad/services/passphrase/passphrase_strength.dart';
import 'package:mhad/ui/progress/passphrase_form.dart';
import 'package:mhad/ui/progress/progress_screens.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/utils/file_names.dart';
import 'package:share_plus/share_plus.dart';

/// Asks how to keep the work — once per tab, before anything is started or
/// opened (user decision 2026-11-18: "at the start"). True once the person
/// has chosen; false when they backed out (start nothing then), or when a
/// locked copy is waiting — the resume page opens instead. Always true off
/// the web.
Future<bool> ensureProgressChoice() async {
  if (!kIsWeb) return true;
  final store = lockedProgress;
  if (store.mode == ProgressMode.tabOnly) return true;
  if (store.mode == ProgressMode.locked && store.hasPassphrase) return true;
  if (store.savedCopy != null) {
    await appRouter.push(AppRoutes.resumeProgress);
    return false;
  }
  final nav = rootNavigatorKey.currentState;
  if (nav == null) return false;
  final chose = await nav.push<bool>(MaterialPageRoute(
    fullscreenDialog: true,
    builder: (_) => const ProgressChoiceScreen(),
  ));
  return chose == true;
}

/// A new directive of [type], after the choice. Null when the person backed
/// out.
Future<int?> startDirective(WidgetRef ref, FormType type) async {
  if (!await ensureProgressChoice()) return null;
  return ref.read(directiveRepositoryProvider).createDirective(type);
}

/// Downloads directive [directiveId] as a locked file (no expiry), with this
/// tab's passphrase — asking for one first when the person keeps nothing on
/// this device. Warns when the passphrase is weak or fair.
Future<void> downloadLockedProgress(
    BuildContext context, WidgetRef ref, int directiveId) async {
  final l = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  // Read everything up front: the widget behind [ref] may be gone after
  // the awaits below.
  final store = ref.read(lockedProgressProvider);
  final autosave = ref.read(progressAutosaveProvider.notifier);
  final service = DirectiveExportService(ref.read(directiveRepositoryProvider));
  if (!store.hasPassphrase) {
    final chosen = await Navigator.of(context).push<ChosenPassphrase>(
      MaterialPageRoute(
        builder: (_) => PassphraseSetupScreen(
          actionLabel: l.passphraseLockAndDownload,
          use: PassphraseUse.document,
        ),
      ),
    );
    if (chosen == null) return;
    await store.setDownloadPassphrase(chosen.passphrase);
    autosave.noteStrength(chosen.estimate);
  }
  try {
    final wrapped = await service.buildFilePayload(directiveId,
        nowMillis: DateTime.now().millisecondsSinceEpoch);
    final text = await store.lockForDownload(wrapped);
    if (text == null) return;
    final name = mhadFileName([
      kFileNamePrefix,
      'progress',
      DateFormat('yyyy-MM-dd').format(DateTime.now()),
    ], extension: DirectiveExportService.fileExtension);
    await SharePlus.instance.share(ShareParams(
      files: [
        XFile.fromData(Uint8List.fromList(utf8.encode(text)),
            mimeType: 'application/octet-stream', name: name)
      ],
      subject: l.exportShareSubjectEditable,
    ));
    final strength = autosave.passphraseStrength;
    final weak = strength != null &&
        strength.strength.index <= PassphraseStrength.fair.index;
    messenger.showSnackBar(SnackBar(
      duration: const Duration(seconds: 8),
      content: Text(weak
          ? l.progressDownloadWeakWarning(
              crackTimeLabel(l, strength.crackTime))
          : l.progressDownloadedLocked),
    ));
  } catch (e) {
    debugPrint('Locked download failed: $e');
    messenger.showSnackBar(
        SnackBar(content: Text(l.exportCouldnTSaveTheFile)));
  }
}

/// Asks for a locked file's passphrase until it opens (or the person
/// cancels). Returns the opened payload, or null. No try limit: a file can
/// be copied and guessed at elsewhere anyway. Shown on the root navigator,
/// so it doesn't depend on the page that started the import.
Future<Object?> openLockedFile(WidgetRef ref, LockedBlob blob) async {
  final store = ref.read(lockedProgressProvider);
  final autosave = ref.read(progressAutosaveProvider.notifier);
  final context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) return null;
  final opened = await showDialog<_Opened>(
    context: context,
    builder: (_) => _FilePassphraseDialog(
      open: (passphrase) async {
        try {
          return _Opened(await store.openFile(blob, passphrase), passphrase);
        } on LockOpenException {
          return null;
        }
      },
    ),
  );
  if (opened == null) return null;
  noteStrengthOf(autosave, opened.passphrase);
  return opened.payload;
}

/// A file the dialog opened, and the passphrase that opened it.
class _Opened {
  const _Opened(this.payload, this.passphrase);
  final Object? payload;
  final String passphrase;
}

/// Remembers how strong [passphrase] is (never the passphrase itself), for
/// the warning when a weak one locks a download.
void noteStrengthOf(ProgressAutosave autosave, String passphrase) {
  PassphraseLists.load().then(
      (lists) => autosave.noteStrength(estimatePassphrase(passphrase, lists)));
}

/// After a locked file opened, before it is restored: if this tab hasn't
/// chosen yet, offer to keep a locked copy with the file's own passphrase (or
/// keep nothing).
Future<void> offerKeepCopyAfterFile(WidgetRef ref) async {
  final store = ref.read(lockedProgressProvider);
  final autosave = ref.read(progressAutosaveProvider.notifier);
  final context = rootNavigatorKey.currentContext;
  if (store.mode != ProgressMode.undecided || context == null) return;
  final l = context.l10n;
  final keep = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dctx) => AlertDialog(
      title: Text(l.progressChoiceTitle),
      content: Text(l.importKeepCopyBody(appData.config.progressWindowMinutes)),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(dctx, false),
            child: Text(l.importKeepCopyNo)),
        FilledButton(
            onPressed: () => Navigator.pop(dctx, true),
            child: Text(l.importKeepCopyYes)),
      ],
    ),
  );
  if (keep == true) {
    store.startLockedWithOpenedFile();
  } else {
    store.startTabOnly();
  }
  autosave.choiceChanged();
}

/// The passphrase of a downloaded file ([PassphraseUse.document]). Stays
/// open until [open] succeeds (null = wrong passphrase) or the person
/// cancels. A password manager can fill the field, and is asked to save it
/// only when the person ticked [SavePassphraseChoice] and the file opened.
class _FilePassphraseDialog extends StatefulWidget {
  const _FilePassphraseDialog({required this.open});
  final Future<_Opened?> Function(String passphrase) open;

  @override
  State<_FilePassphraseDialog> createState() => _FilePassphraseDialogState();
}

/// The passphrase dialog's content width cap.
const double _dialogMaxWidth = 520;

class _FilePassphraseDialogState extends State<_FilePassphraseDialog> {
  final _field = TextEditingController();
  bool _show = false;
  bool _save = false;
  bool _wrong = false;
  bool _busy = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final passphrase = _field.text;
    if (passphrase.isEmpty || _busy) return;
    setState(() => _busy = true);
    final opened = await widget.open(passphrase);
    if (!mounted) return;
    if (opened == null) {
      setState(() {
        _busy = false;
        _wrong = true;
      });
      return;
    }
    finishPassphraseAutofill(save: _save);
    Navigator.pop(context, opened);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final field = TextField(
      controller: _field,
      obscureText: !_show,
      autofocus: true,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.visiblePassword,
      autofillHints: const [AutofillHints.password],
      onSubmitted: (_) => _submit(),
      decoration: InputDecoration(
        labelText: l.passphraseFieldLabel,
        errorText: _wrong ? l.importLockedWrong : null,
        errorMaxLines: 3,
        suffixIcon: IconButton(
          tooltip: _show ? l.passphraseHide : l.passphraseShow,
          icon: Icon(_show
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined),
          onPressed: () => setState(() => _show = !_show),
        ),
      ),
    );
    return AlertDialog(
      title: Text(l.importLockedTitle),
      // A dialog's width follows its widest line: without a cap the save
      // choice's help text stretched it across a desktop window.
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _dialogMaxWidth),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.importLockedBody),
              const SizedBox(height: 12),
              // Closing the dialog never saves by itself (_submit decides).
              AutofillGroup(
                onDisposeAction: AutofillContextAction.cancel,
                child: field,
              ),
              const SizedBox(height: 8),
              SavePassphraseChoice(
                value: _save,
                onChanged: (v) => setState(() => _save = v),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: _busy ? null : () => Navigator.pop(context),
            child: Text(l.cancel)),
        FilledButton(
            onPressed: _busy ? null : _submit,
            child: Text(l.importLockedOpen)),
      ],
    );
  }
}
