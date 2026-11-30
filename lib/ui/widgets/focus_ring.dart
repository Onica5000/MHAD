import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// A visible ring around whatever has keyboard focus (WCAG 2.4.7 Focus
/// Visible; gap audit V5-E3).
///
/// A keyboard walk (2026-11-30) found controls that showed no focus at all:
/// an [InkWell] paints its focus highlight on the [Material] beneath it, so a
/// row inside a colored panel (the wizard's step list) hid it, and Material's
/// 12% grey overlay barely shows on a white button over navy ("Continue
/// where you left off") or on the navy progress card. This draws one ring
/// for every control, above the page, in two tones — dark outside, light
/// inside — so it shows on light and dark surfaces alike.
///
/// Only while the keyboard is in use ([FocusHighlightMode.traditional]);
/// text fields keep their own caret and border instead.
class FocusRing extends StatefulWidget {
  const FocusRing({super.key, required this.child});

  final Widget child;

  /// The ring's rectangle in this widget's coordinates, or null when none is
  /// shown. For tests.
  @visibleForTesting
  static Rect? debugRect;

  @override
  State<FocusRing> createState() => _FocusRingState();
}

class _FocusRingState extends State<FocusRing> {
  Rect? _rect;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_remeasure);
    FocusManager.instance.addHighlightModeListener(_onModeChange);
    // Scrolling and animations move a control without a focus change, so
    // re-measure after every frame the app draws anyway (this schedules no
    // frames of its own; a changed ring asks for one more).
    SchedulerBinding.instance.addPersistentFrameCallback(_afterFrame);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_remeasure);
    FocusManager.instance.removeHighlightModeListener(_onModeChange);
    FocusRing.debugRect = null;
    super.dispose();
  }

  void _onModeChange(FocusHighlightMode _) => _remeasure();

  void _afterFrame(Duration _) {
    if (mounted) _remeasure();
  }

  void _remeasure() {
    if (!mounted) return;
    final rect = _measure();
    if (rect == _rect) return;
    // Not during a build or layout of this frame: apply on the next one.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted || rect == _rect) return;
      setState(() => _rect = rect);
    });
    SchedulerBinding.instance.ensureVisualUpdate();
  }

  Rect? _measure() {
    if (FocusManager.instance.highlightMode != FocusHighlightMode.traditional) {
      return null;
    }
    final node = FocusManager.instance.primaryFocus;
    if (node == null || node is FocusScopeNode) return null;
    final focused = node.context;
    if (focused == null || !focused.mounted) return null;
    // Text fields show focus with their caret and border.
    if (focused.findAncestorWidgetOfExactType<EditableText>() != null) {
      return null;
    }
    final box = focused.findRenderObject();
    final me = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    if (me is! RenderBox || !me.hasSize) return null;
    final rect = box.localToGlobal(Offset.zero, ancestor: me) & box.size;
    // A focus node around a whole page or panel is not a control.
    final area = me.size.width * me.size.height;
    if (rect.isEmpty || rect.width * rect.height > area * 0.5) return null;
    return rect;
  }

  @override
  Widget build(BuildContext context) {
    FocusRing.debugRect = _rect;
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children: [
        widget.child,
        if (_rect != null)
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _RingPainter(
                  rect: _rect!,
                  outer: scheme.primary,
                  inner: scheme.surface,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.rect, required this.outer, required this.inner});

  final Rect rect;
  final Color outer;
  final Color inner;

  @override
  void paint(Canvas canvas, Size size) {
    final ring = RRect.fromRectAndRadius(rect.inflate(2), const Radius.circular(10));
    canvas.drawRRect(
        ring,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = inner);
    canvas.drawRRect(
        ring.inflate(2),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..color = outer);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.rect != rect || old.outer != outer || old.inner != inner;
}
