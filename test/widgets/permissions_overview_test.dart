import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mhad/data/app_data/app_data.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:mhad/ui/permissions/permissions_overview_screen.dart';

/// The Permissions page lists what PA MHAD asks the browser for, then ONE
/// "Not used by PA MHAD" card (2026-11-23). It follows the AI switch: the
/// copy-and-paste path reads the clipboard ("Paste the answer"); the hidden
/// API path has a camera button and no paste step.
void main() {
  late AppData saved;
  setUp(() => saved = AppData.instance);
  tearDown(() => AppData.instance = saved);

  Future<AppLocalizations> pump(WidgetTester tester,
      {required bool web, bool api = false}) async {
    AppData.instance = AppData.fromJson({
      'ai': {'apiModeVisible': api},
    });
    tester.view.physicalSize = const Size(1000, 6000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    await tester.pumpWidget(MaterialApp.router(
      routerConfig: GoRouter(routes: [
        GoRoute(
            path: '/',
            builder: (_, _) => PermissionsOverviewScreen(web: web)),
      ]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ));
    await tester.pumpAndSettle();
    return lookupAppLocalizations(const Locale('en'));
  }

  testWidgets('web, copy-and-paste: microphone + clipboard, then one card',
      (tester) async {
    final l = await pump(tester, web: true);
    expect(find.text(l.permissionsOverviewWebIntro), findsOneWidget);
    expect(find.text(l.permissionsOverviewMicrophone), findsOneWidget);
    expect(find.text(l.permissionsOverviewClipboard), findsOneWidget);
    // The four it never uses share ONE card (its title, once).
    expect(find.text(l.permissionsOverviewNotUsed), findsOneWidget);
    for (final t in [
      l.permissionsOverviewBiometrics,
      l.permissionsOverviewNotifications,
      l.permissionsOverviewCamera,
      l.permissionsOverviewContacts,
    ]) {
      expect(find.text(t), findsOneWidget, reason: t);
    }
    expect(find.text(l.permissionsOverviewCameraWebUsedFor), findsOneWidget);
    expect(find.text(l.permissionsOverviewCameraApiStatus), findsNothing);
  });

  testWidgets('web, API path shown: camera is used, no paste step',
      (tester) async {
    final l = await pump(tester, web: true, api: true);
    expect(find.text(l.permissionsOverviewWebIntroApi), findsOneWidget);
    expect(find.text(l.permissionsOverviewCameraApiStatus), findsOneWidget);
    expect(find.text(l.permissionsOverviewCameraApiUsedFor), findsOneWidget);
    expect(find.text(l.permissionsOverviewMicApiNote), findsOneWidget);
    expect(find.text(l.permissionsOverviewClipboard), findsNothing);
    expect(find.text(l.permissionsOverviewNotUsed), findsOneWidget);
    expect(find.text(l.permissionsOverviewCamera), findsOneWidget);
  });

  testWidgets('other builds keep a card per permission', (tester) async {
    final l = await pump(tester, web: false);
    for (final t in [
      l.permissionsOverviewBiometricsPasscode,
      l.permissionsOverviewNotifications,
      l.permissionsOverviewCamera,
      l.permissionsOverviewMicrophone,
      l.permissionsOverviewContacts,
    ]) {
      expect(find.text(t), findsOneWidget, reason: t);
    }
    expect(find.text(l.permissionsOverviewClipboard), findsNothing);
    expect(find.text(l.permissionsOverviewNotUsed), findsNothing);
  });
}
