import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:mhad/services/locked_progress/key_value_store.dart';
import 'package:mhad/services/locked_progress/lock_crypto.dart';
import 'package:mhad/services/locked_progress/locked_format.dart';
import 'package:mhad/services/locked_progress/locked_progress_store.dart';
import 'package:mhad/services/locked_progress/progress_autosave.dart';
import 'package:mhad/services/passphrase/passphrase_lists.dart';
import 'package:mhad/ui/progress/passphrase_form.dart';
import 'package:mhad/ui/progress/progress_gate.dart';
import 'package:mhad/ui/router.dart';

/// Opening a downloaded locked file (gap audit V5-E2; owner, 2026-11-30):
/// a password manager can fill the passphrase (`current-password`), and is
/// asked to save it only when the person ticked the choice AND the file
/// opened — so the file can also be used without the passphrase being saved
/// on the machine. A wrong passphrase keeps the dialog open.
void main() {
  const right = 'Blue horse tea!';
  final l = lookupAppLocalizations(const Locale('en'));

  LockedProgressStore store() => LockedProgressStore(
        device: MemoryKeyValueStore(),
        tab: MemoryKeyValueStore(),
        crypto: createLockCrypto(),
        window: () => const Duration(minutes: 30),
        iterations: 1000,
        tabId: 'test',
      );

  Future<LockedBlob> lockedFile(WidgetTester tester) async {
    late String text;
    await tester.runAsync(() async {
      final s = store();
      await s.setDownloadPassphrase(right);
      text = (await s.lockForDownload({'data': 1}))!;
    });
    return LockedBlob.tryParse(text)!;
  }

  /// Shows the dialog; returns a getter for what openLockedFile returned.
  Future<Object? Function()> open(WidgetTester tester, LockedBlob blob) async {
    PassphraseLists.debugUseLists(PassphraseLists.fromJson(
        File('assets/data/passphrase_lists.json').readAsStringSync()));
    Object? result = #pending;
    await tester.pumpWidget(ProviderScope(
      overrides: [lockedProgressProvider.overrideWithValue(store())],
      child: MaterialApp(
        navigatorKey: rootNavigatorKey,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Consumer(
          builder: (context, ref, _) => TextButton(
            onPressed: () async => result = await openLockedFile(ref, blob),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return () => result;
  }

  /// Types [passphrase], presses Open and lets the decryption finish.
  Future<void> submit(WidgetTester tester, String passphrase) async {
    await tester.enterText(find.byType(TextField), passphrase);
    await tester.tap(find.text(l.importLockedOpen));
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  List<Object?> finishCalls(WidgetTester tester) => [
        for (final c in tester.testTextInput.log)
          if (c.method == 'TextInput.finishAutofillContext') c.arguments,
      ];

  testWidgets('a password manager can fill the field; closing never saves',
      (tester) async {
    final result = await open(tester, await lockedFile(tester));
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.autofillHints, [AutofillHints.password]);
    final group = tester.widget<AutofillGroup>(find.byType(AutofillGroup));
    expect(group.onDisposeAction, AutofillContextAction.cancel);
    expect(
        tester.widget<SavePassphraseChoice>(find.byType(SavePassphraseChoice))
            .value,
        isFalse,
        reason: 'off by default');

    await submit(tester, 'Wrong horse tea!');
    expect(find.text(l.importLockedWrong), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget,
        reason: 'a wrong passphrase keeps the dialog open');

    await submit(tester, right);
    expect(find.byType(AlertDialog), findsNothing);
    expect(result(), {'data': 1});
    expect(finishCalls(tester), isNot(contains(true)),
        reason: 'not ticked: the browser is never asked to save it');
  });

  testWidgets('ticked, the browser is asked to save it once the file opened',
      (tester) async {
    final result = await open(tester, await lockedFile(tester));
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    await submit(tester, 'Wrong horse tea!');
    expect(finishCalls(tester), isNot(contains(true)),
        reason: 'never for a wrong passphrase');

    await submit(tester, right);
    expect(result(), {'data': 1});
    expect(finishCalls(tester).first, true);
  });
}
