import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/ui/widgets/design/art_image.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/widgets/design/reading_page.dart';

/// ReadingPage (owner, 2026-11-30: "NOT a fan of empty space"): on a wide
/// window the intro sits in a side pane beside the content, which keeps its
/// reading measure; narrower it is one column, as before.
void main() {
  test('pane geometry', () {
    // 1440px window less the 232px sidebar: the pane takes what the 720px
    // reading measure leaves.
    final wide = readingPanesFor(1208)!;
    expect(wide.content, 720);
    expect(wide.pane, 400);
    expect(wide.outer, 0);
    // 1280px window: the pane at its narrowest, the content a little less.
    final mid = readingPanesFor(1048)!;
    expect(mid.pane, 300);
    expect(mid.content, 660);
    // Very wide: both capped, the rest split evenly at the sides.
    final huge = readingPanesFor(1688)!;
    expect(huge.pane, 520);
    expect(huge.content, 720);
    expect(huge.outer, greaterThan(0));
    // Tablets in portrait, small windows: one column.
    expect(readingPanesFor(900), isNull);
  });

  Future<ScrollController> pump(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ReadingPage(
          controller: controller,
          top: const Text('top'),
          intro: const PageHero(
            art: AppArt.flowCrisisPlan,
            title: Text('Intro title'),
            lead: 'Intro lead',
          ),
          children: [
            for (var i = 0; i < 40; i++)
              SizedBox(height: 80, child: Text('item $i')),
          ],
        ),
      ),
    ));
    await tester.pump();
    return controller;
  }

  testWidgets('wide: the intro beside the content, the photo under it',
      (tester) async {
    await pump(tester, 1208);
    final intro = tester.getTopLeft(find.text('Intro title'));
    final first = tester.getTopLeft(find.text('item 0'));
    expect(first.dx, greaterThan(intro.dx + 300),
        reason: 'the content sits beside the intro');
    expect((first.dy - intro.dy).abs(), lessThan(40),
        reason: 'both start at the top');
    final photo = tester.getTopLeft(find.byType(ArtImage));
    expect(photo.dy, greaterThan(tester.getBottomLeft(find.text('Intro lead')).dy),
        reason: 'in the side pane the photo goes under the text');
    expect(tester.getTopLeft(find.text('top')).dy, lessThan(intro.dy));
  });

  testWidgets('wide: the wheel over the intro scrolls the content',
      (tester) async {
    final controller = await pump(tester, 1208);
    final at = tester.getCenter(find.text('Intro title'));
    tester.binding.handlePointerEvent(PointerScrollEvent(
        position: at, scrollDelta: const Offset(0, 300)));
    await tester.pump();
    expect(controller.offset, greaterThan(0));
  });

  testWidgets('narrow: one column, intro first', (tester) async {
    await pump(tester, 700);
    final intro = tester.getTopLeft(find.text('Intro title'));
    final first = tester.getTopLeft(find.text('item 0'));
    expect(first.dy, greaterThan(intro.dy));
    expect((first.dx - intro.dx).abs(), lessThan(1));
  });
}
