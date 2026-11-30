import 'package:flutter/material.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/theme/app_theme.dart';

/// Thin progress dots row, one bar per step. Filled bars = completed/current.
/// Matches the prototype's `StepDots`.
///
/// When [onStepTap] is provided the bars become tappable (and keyboard
/// focusable) jump targets, giving narrow/mobile layouts the same free step
/// navigation the desktop step rail has (2026-07-11 UX audit B7). The visual
/// bar stays [height] tall; the hit area grows to a centered 24px band (the
/// WCAG 2.2 minimum target size; gap audit V5-E1).
class StepDots extends StatelessWidget {
  final int current; // 1-based — the dot at position [current] is the last filled
  final int total;
  final double height;
  final EdgeInsetsGeometry padding;

  /// Called with the 0-based step index when a bar is tapped. Null = the
  /// row is purely decorative progress (previous behavior).
  final ValueChanged<int>? onStepTap;

  const StepDots({
    required this.current,
    required this.total,
    this.height = 3,
    this.padding = const EdgeInsets.fromLTRB(20, 12, 20, 0),
    this.onStepTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;

    Widget bar(int i) => Container(
          height: height,
          decoration: BoxDecoration(
            color: i < current ? p.primary : p.border,
            borderRadius: BorderRadius.circular(DesignTokens.radiusXs),
          ),
        );

    return Semantics(
      container: true,
      label: context.l10n.stepDotsStepOf(current, total),
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            for (int i = 0; i < total; i++) ...[
              Expanded(
                child: onStepTap == null
                    ? bar(i)
                    : Semantics(
                        button: true,
                        label: context.l10n.stepDotsGoToStepOf(i + 1, total),
                        child: InkWell(
                          onTap: () => onStepTap!(i),
                          borderRadius: BorderRadius.circular(DesignTokens.radiusXs),
                          child: SizedBox(
                            height: 24,
                            child: Center(child: bar(i)),
                          ),
                        ),
                      ),
              ),
              if (i < total - 1) const SizedBox(width: 4),
            ],
          ],
        ),
      ),
    );
  }
}
