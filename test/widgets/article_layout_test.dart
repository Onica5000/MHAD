import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/data/educational_content.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:mhad/ui/education/education_article_detail.dart';
import 'package:mhad/ui/theme/app_theme.dart';

/// A Learn article is a ReadingPage (owner, 2026-11-30: no empty space): on
/// a wide window the photo and title sit beside the text, on a phone above
/// it — and neither size overflows.
void main() {
  final article = EducationalContent.sections
      .firstWhere((s) => s.category != EducationCategory.glossary);

  Future<void> pump(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        theme: buildMhadTheme(ThemePalette.navy, Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ArticleDetailScreen(section: article),
      ),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  /// The first line of the article's text.
  Finder body() => find.textContaining(
      article.content.split('\n').first.replaceAll('**', '').trim().substring(0, 20),
      findRichText: true);

  testWidgets('wide: the title beside the text', (tester) async {
    await pump(tester, const Size(1440, 900));
    final title = tester.getTopLeft(find.text(article.title));
    final text = tester.getTopLeft(body().first);
    expect(text.dx, greaterThan(title.dx + 300));
  });

  testWidgets('phone: the title above the text', (tester) async {
    await pump(tester, const Size(390, 844));
    final title = tester.getTopLeft(find.text(article.title));
    final text = tester.getTopLeft(body().first);
    expect(text.dy, greaterThan(title.dy));
  });
}
