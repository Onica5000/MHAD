import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/reading_width.dart';

/// Width of the side pane's gap to the content.
const double _kPaneGap = DesignTokens.space48;

/// The side pane's narrowest and widest.
const double _kPaneMin = 300;
const double _kPaneMax = 520;

/// The content column's narrowest in two panes; its widest is the reading
/// measure (720px of text, [kReadingMaxWidth] less the gutters).
const double _kContentMin = 600;
const double _kContentMax = kReadingMaxWidth - 2 * DesignTokens.pageGutter;

/// Where the two panes go in a content area [width] wide, or null when it
/// is too narrow for them (then the page is one column, as on phones).
@visibleForTesting
({double outer, double pane, double content})? readingPanesFor(double width) {
  const g = DesignTokens.pageGutter;
  final usable = width - 2 * g;
  if (usable < _kPaneMin + _kPaneGap + _kContentMin) return null;
  final pane = (usable - _kPaneGap - _kContentMax).clamp(_kPaneMin, _kPaneMax);
  final content = math.min(usable - pane - _kPaneGap, _kContentMax);
  final outer = (usable - pane - _kPaneGap - content) / 2;
  return (outer: outer, pane: pane, content: content);
}

/// True inside a [ReadingPage]'s side pane: [PageHero] then shows its photo
/// full width under the text instead of beside it.
class IntroPane extends InheritedWidget {
  const IntroPane({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<IntroPane>() != null;

  @override
  bool updateShouldNotify(IntroPane oldWidget) => false;
}

/// A reading page (Settings, Privacy, the add-ons, Sign, …) that never
/// leaves the sides of a wide window empty (owner, 2026-11-30: "NOT a fan of
/// empty space" — spacing is fine).
///
/// Wide content areas: the page's [intro] (its [PageHero]) sits in a side
/// pane and stays in view while [children] scroll beside it in the reading
/// column, so lines of text keep their reading length. The content's scroll
/// view runs to the window edge (scrollbar there), and the mouse wheel over
/// the side pane scrolls the content too. Narrower (tablets in portrait,
/// phones, small windows): one column — [top], [intro], then [children] —
/// exactly as before, centred by the shell's [ReadingInset].
///
/// [intro] must be the page's [PageHero] itself (put a status pill or help
/// button in its `above` slot): in the pane it fills the window's height.
/// [top] (usually a [BackLink]) stays above both panes, lined up with them.
/// [bottom] (a pinned action bar) sits under the content column.
class ReadingPage extends StatefulWidget {
  const ReadingPage({
    super.key,
    required this.intro,
    required this.children,
    this.top,
    this.bottom,
    this.introGap = DesignTokens.space20,
    this.controller,
  });

  final Widget intro;
  final List<Widget> children;
  final Widget? top;
  final Widget? bottom;

  /// Space between the intro and the content in one column.
  final double introGap;

  /// The content's scroll controller (one is made when null).
  final ScrollController? controller;

  @override
  State<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage> {
  ScrollController? _own;
  ScrollController get _controller =>
      widget.controller ?? (_own ??= ScrollController());

  @override
  void dispose() {
    _own?.dispose();
    super.dispose();
  }

  /// The wheel over the side pane scrolls the content, as it would over any
  /// other part of the page. The pane's own scroll view (only scrollable
  /// when the intro is taller than the window) gets first claim.
  void _forwardWheel(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || !_controller.hasClients) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (e) {
      final position = _controller.position;
      if (position is ScrollPositionWithSingleContext) {
        position.pointerScroll((e as PointerScrollEvent).scrollDelta.dy);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, box) {
      final panes = readingPanesFor(box.maxWidth);
      if (panes == null) return _oneColumn(context);
      return _twoPanes(context, panes);
    });
  }

  /// The page's content, built all at once (these pages are short): a lazy
  /// list leaves controls far down the page out of the accessibility tree
  /// until they're scrolled near, so a screen reader couldn't find them.
  Widget _scroll({required EdgeInsets padding, required List<Widget> children}) =>
      SingleChildScrollView(
        controller: _controller,
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      );

  Widget _oneColumn(BuildContext context) {
    final list = _scroll(
      padding: readingPagePadding(context),
      children: [
        widget.intro,
        SizedBox(height: widget.introGap),
        ...widget.children,
      ],
    );
    if (widget.top == null && widget.bottom == null) return list;
    return Column(children: [
      if (widget.top != null) widget.top!,
      Expanded(child: list),
      if (widget.bottom != null) ReadingColumn(child: widget.bottom!),
    ]);
  }

  Widget _twoPanes(BuildContext context,
      ({double outer, double pane, double content}) panes) {
    const g = DesignTokens.pageGutter;
    final side = g + panes.outer;
    final content = _scroll(
      padding: EdgeInsets.fromLTRB(
          _kPaneGap, DesignTokens.pageTop, side, DesignTokens.pageBottom),
      children: widget.children,
    );
    return Column(children: [
      // Lines the back link up with the panes (it reads the inset).
      if (widget.top != null)
        ReadingInset(inset: panes.outer, child: widget.top!),
      Expanded(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: side + panes.pane,
              child: Listener(
                onPointerSignal: _forwardWheel,
                // At least the pane's height, so the intro's photo can grow
                // into it (PageHero); taller intros scroll on their own.
                child: LayoutBuilder(
                  builder: (context, pane) => SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(side, DesignTokens.pageTop, 0,
                        DesignTokens.pageBottom),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: math.max(
                            0,
                            pane.maxHeight -
                                DesignTokens.pageTop -
                                DesignTokens.pageBottom),
                      ),
                      child: IntrinsicHeight(
                        child: IntroPane(child: widget.intro),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: widget.bottom == null
                  ? content
                  : Column(children: [
                      Expanded(child: content),
                      Padding(
                        padding: EdgeInsets.only(left: _kPaneGap, right: side),
                        child: widget.bottom!,
                      ),
                    ]),
            ),
          ],
        ),
      ),
    ]);
  }
}
