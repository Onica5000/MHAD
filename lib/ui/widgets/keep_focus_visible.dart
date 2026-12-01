import 'package:flutter/widgets.dart';

/// Keeps keyboard focus on screen (WCAG 2.4.7 Focus Visible, 2.4.11 Focus
/// Not Obscured; gap audit V5-E3).
///
/// With Flutter web's accessibility tree on, Tab moves the browser's focus
/// through that tree, and a control scrolled out of view took focus without
/// scrolling back: on every desktop wizard step the AI panel's suggested
/// questions got focus above the window, and on phones cards and links did
/// (keyboard walk, 2026-11-30). Flutter's own Tab handling scrolls, but it is
/// not the only way focus moves.
///
/// Whenever the primary focus changes while the keyboard is in use
/// ([FocusHighlightMode.traditional]), the newly focused control is scrolled
/// into view, by the least amount. Touch and mouse use never scroll here.
abstract final class KeepFocusVisible {
  static FocusNode? _last;
  static bool _installed = false;

  /// Call once at startup (main.dart).
  static void install() {
    if (_installed) return;
    _installed = true;
    FocusManager.instance.addListener(_onFocusChange);
  }

  static void _onFocusChange() {
    final node = FocusManager.instance.primaryFocus;
    if (node == null || identical(node, _last)) return;
    _last = node;
    if (FocusManager.instance.highlightMode != FocusHighlightMode.traditional) {
      return;
    }
    // After the frame that applies the focus change, so the target's layout
    // (and any scroll view it sits in) is current.
    WidgetsBinding.instance.addPostFrameCallback((_) => reveal(node));
  }

  /// Scrolls [node]'s widget fully into view in every scroll view around it,
  /// moving as little as possible. Public for tests.
  static void reveal(FocusNode node) {
    final context = node.context;
    if (context == null || !context.mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final scrollable = Scrollable.maybeOf(context);
    if (scrollable == null) return;
    final viewport = scrollable.context.findRenderObject();
    if (viewport is! RenderBox || !viewport.hasSize) return;
    final vertical = scrollable.position.axis == Axis.vertical;
    double along(Offset o) => vertical ? o.dy : o.dx;
    double extent(Size s) => vertical ? s.height : s.width;
    // Where the control sits in its scroll view, and on the screen (an outer
    // scroll view can hide what the inner one shows).
    final start = along(box.localToGlobal(Offset.zero, ancestor: viewport));
    final end = start + extent(box.size);
    final screen = MediaQuery.maybeSizeOf(context);
    final onScreenStart = along(box.localToGlobal(Offset.zero));
    final onScreenEnd = onScreenStart + extent(box.size);
    final shown = start >= 0 &&
        end <= extent(viewport.size) &&
        (screen == null || (onScreenStart >= 0 && onScreenEnd <= extent(screen)));
    // Already fully visible: leave the page where the person put it.
    if (shown) return;
    Scrollable.ensureVisible(
      context,
      alignmentPolicy: start < 0 || onScreenStart < 0
          ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
          : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
  }
}
