import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/ui/widgets/focus_ring.dart';

/// Every control shows keyboard focus with the same visible ring (gap audit
/// V5-E3: the wizard's step list, white-on-navy buttons and the progress
/// card showed none). Text fields keep their own caret and border; touch
/// and mouse use never show it.
void main() {
  late FocusNode buttonNode;
  late FocusNode fieldNode;

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(600, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    buttonNode = FocusNode(debugLabel: 'button');
    fieldNode = FocusNode(debugLabel: 'field');
    addTearDown(buttonNode.dispose);
    addTearDown(fieldNode.dispose);
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => FocusRing(child: child!),
      home: Scaffold(
        body: Column(
          children: [
            const SizedBox(height: 40),
            // Like the wizard's step list: an InkWell row on a colored panel.
            ColoredBox(
              color: Colors.white,
              child: InkWell(
                focusNode: buttonNode,
                onTap: () {},
                child: const SizedBox(width: 200, height: 40, child: Text('Step 2')),
              ),
            ),
            TextField(focusNode: fieldNode),
          ],
        ),
      ),
    ));
  }

  tearDown(() {
    FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic;
  });

  testWidgets('a focused control gets the ring while the keyboard is in use',
      (tester) async {
    await pumpApp(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    buttonNode.requestFocus();
    await tester.pumpAndSettle();
    expect(FocusRing.debugRect, tester.getRect(find.byType(InkWell)));
  });

  testWidgets('text fields keep their own focus look', (tester) async {
    await pumpApp(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    fieldNode.requestFocus();
    await tester.pumpAndSettle();
    expect(FocusRing.debugRect, isNull);
  });

  testWidgets('no ring for touch or mouse use', (tester) async {
    await pumpApp(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTouch;
    buttonNode.requestFocus();
    await tester.pumpAndSettle();
    expect(FocusRing.debugRect, isNull);
  });

  testWidgets('the ring follows focus and goes when it does', (tester) async {
    await pumpApp(tester);
    FocusManager.instance.highlightStrategy =
        FocusHighlightStrategy.alwaysTraditional;
    buttonNode.requestFocus();
    await tester.pumpAndSettle();
    expect(FocusRing.debugRect, isNotNull);
    buttonNode.unfocus();
    await tester.pumpAndSettle();
    expect(FocusRing.debugRect, isNull);
  });
}
