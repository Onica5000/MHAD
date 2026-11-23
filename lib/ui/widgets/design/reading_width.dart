import 'package:flutter/widgets.dart';
import 'package:mhad/ui/theme/app_theme.dart';

/// Reading measure for single-column pages — prose, forms, flow, detail
/// screens: the column is 760px wide, its text 720px (about 70 characters a
/// line) inside the page gutters. Mirrors the prototype's 620–720px column.
const double kReadingMaxWidth = 760;

/// Space on each side of a [maxWidth] column centred in [width].
double readingInsetFor(double width, {double maxWidth = kReadingMaxWidth}) =>
    width > maxWidth ? (width - maxWidth) / 2 : 0;

/// Reading pages on a desktop (Settings, Privacy, Get help, the add-ons …)
/// span the whole content area, so their scrollbar sits at the window edge
/// and the mouse wheel scrolls anywhere — they used to sit in a 760px box,
/// with the scrollbar mid-screen and dead margins (visual review,
/// 2026-11-23). Their content keeps the same centred reading column through
/// this inset, which the shell provides; phones, narrow windows and the
/// fill pages (Home, Learn, the wizard) get 0.
class ReadingInset extends InheritedWidget {
  const ReadingInset({super.key, required this.inset, required super.child});

  /// Extra space on each side of the reading column.
  final double inset;

  static double of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ReadingInset>()?.inset ?? 0;

  @override
  bool updateShouldNotify(ReadingInset oldWidget) => oldWidget.inset != inset;
}

/// The padding for a reading page's main scroll view:
/// [DesignTokens.pagePadding] plus the reading inset on each side.
EdgeInsets readingPagePadding(BuildContext context) =>
    DesignTokens.pagePadding +
    EdgeInsets.symmetric(horizontal: ReadingInset.of(context));

/// Keeps a whole page in the centred reading column — for the few pages
/// whose Material app bar would otherwise stretch across the content area.
class ReadingColumn extends StatelessWidget {
  const ReadingColumn({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final inset = ReadingInset.of(context);
    if (inset == 0) return child;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: inset),
      // The inset is used up here; nothing inside adds it again.
      child: ReadingInset(inset: 0, child: child),
    );
  }
}
