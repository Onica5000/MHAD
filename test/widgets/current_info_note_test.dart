import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/data/app_data/app_data.dart';
import 'package:mhad/data/educational_content.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:mhad/ui/education/education_article_detail.dart';
import 'package:mhad/ui/theme/app_theme.dart';

import '../support/real_fonts.dart';

/// A booklet section whose facts have changed since 2005 keeps the booklet's
/// text and shows a "Current information" note under it, in the reader's
/// language, on a desktop and on a phone; a section without notes shows none.
void main() {
  setUpAll(() async {
    await loadRealFonts();
    AppData.instance = AppData.fromJson(
        jsonDecode(File('assets/data/app_data.json').readAsStringSync())
            as Map<String, dynamic>);
  });
  tearDown(EducationalContent.debugClearTranslations);

  Future<void> pump(WidgetTester tester, String lang, String id, double width) async {
    tester.view.physicalSize = Size(width, 5000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    if (lang != 'en') {
      await tester.runAsync(() => EducationalContent.loadLanguage(lang));
    }
    final section =
        EducationalContent.sectionsFor(lang).firstWhere((s) => s.id == id);
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        locale: Locale(lang),
        theme: buildMhadTheme(ThemePalette.navy, Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ArticleDetailScreen(section: section),
      ),
    ));
    await tester.pumpAndSettle();
  }

  for (final width in [1000.0, 390.0]) {
    testWidgets('English contacts article at ${width.toInt()}px: booklet text '
        'kept, current names and numbers noted', (tester) async {
      await pump(tester, 'en', 'intro_contacts', width);
      expect(find.textContaining('1-800-88PMHCA'), findsWidgets,
          reason: 'the booklet text stays');
      expect(find.text('Current information'), findsOneWidget);
      expect(find.textContaining('is now Disability Rights Pennsylvania'),
          findsOneWidget);
      expect(find.textContaining('717-221-1022'), findsOneWidget);
      expect(find.text('Checked November 29, 2026'), findsOneWidget);
      expect(find.text('disabilityrightspa.org'), findsOneWidget);
      expect(find.text('pmhca.org'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Spanish overview article at ${width.toInt()}px: the note is '
        'in Spanish', (tester) async {
      await pump(tester, 'es', 'intro_overview', width);
      expect(find.text('Información actual'), findsOneWidget);
      expect(find.textContaining('se firmó el 30 de noviembre de 2004'),
          findsOneWidget);
      expect(find.text('Comprobado el 29 de noviembre de 2026'), findsOneWidget);
      expect(find.text('palegis.us'), findsOneWidget,
          reason: 'two notes, one source page: linked once');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('an article without notes shows no note', (tester) async {
    await pump(tester, 'en', 'glossary_pmhca', 1000);
    expect(find.text('Current information'), findsNothing);
    expect(find.textContaining('717-221-1022'), findsOneWidget,
        reason: 'the app’s own text was corrected instead');
  });
}
