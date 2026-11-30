import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/ui/widgets/keep_focus_visible.dart';

/// Focus that lands on a control scrolled out of view (Flutter web's
/// accessibility tree moves focus without scrolling) is brought into view
/// while the keyboard is in use — and only then (gap audit V5-E3).
void main() {
  late List<FocusNode> nodes;
  late ScrollController controller;

  Future<void> pumpList(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 300);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    nodes = List.generate(30, (i) => FocusNode(debugLabel: 'item $i'));
    addTearDown(() {
      for (final n in nodes) {
        n.dispose();
      }
    });
    controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ListView(
          controller: controller,
          children: [
            for (var i = 0; i < 30; i++)
              SizedBox(
                height: 60,
                child: TextButton(
                  focusNode: nodes[i],
                  onPressed: () {},
                  child: Text('Item $i'),
                ),
              ),
          ],
        ),
      ),
    ));
    KeepFocusVisible.install();
  }

  tearDown(() {
    FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic;
  });

  testWidgets('keyboard focus on an off-screen control scrolls it into view',
      (tester) async {
    await pumpList(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    expect(controller.offset, 0);
    // Item 7 is at 420-480 px: built (inside the list's cache area, where
    // the accessibility tree can focus it) but below the 300 px view.
    nodes[7].requestFocus();
    await tester.pumpAndSettle();
    final rect = tester.getRect(find.text('Item 7'));
    expect(rect.top, greaterThanOrEqualTo(0));
    expect(rect.bottom, lessThanOrEqualTo(300));
    // As little scroll as needed: the item ends at the bottom edge.
    expect(controller.offset, 480 - 300);
    // Back up to the top: scrolls the other way, as little as needed.
    nodes[1].requestFocus();
    await tester.pumpAndSettle();
    final top = tester.getRect(find.text('Item 1'));
    expect(top.top, greaterThanOrEqualTo(0));
  });

  testWidgets('a control already on screen does not move the page',
      (tester) async {
    await pumpList(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    nodes[2].requestFocus();
    await tester.pumpAndSettle();
    expect(controller.offset, 0);
  });

  testWidgets('touch use never scrolls the page for focus', (tester) async {
    await pumpList(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTouch;
    nodes[7].requestFocus();
    await tester.pumpAndSettle();
    expect(controller.offset, 0);
  });
}
