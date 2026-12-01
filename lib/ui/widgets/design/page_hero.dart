import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/art_image.dart';
import 'package:mhad/ui/widgets/design/reading_page.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';

/// How much room the hero's photo takes.
enum PageHeroSize {
  /// Overview screens (Home, Learn): a large photo beside the text on wide
  /// screens, a full-width banner above it on phones.
  large,

  /// Everything else: a medium photo beside the text on wide screens and a
  /// small rounded thumbnail beside the title on phones, so forms and lists
  /// below are not pushed down.
  compact,
}

/// One page intro for the whole app: eyebrow + title + lead + photo.
///
/// Replaces the per-screen hand-built intros (IllustratedIntro, BrandMotif
/// headers, hand-typed serif titles). Each screen keeps its own back / close
/// control above it — the hero never removes navigation.
///
/// The layout decision uses the hero's OWN width (it sits inside the page
/// column), which is right here: it only chooses where the photo goes, not
/// whether the desktop shell is active. In a [ReadingPage]'s side pane
/// ([IntroPane]) the photo goes full width under the text.
class PageHero extends StatelessWidget {
  final AppArt art;
  final String? eyebrow;

  /// The heading — usually an [EditorialHeading] or a styled [Text]. It is
  /// marked as a header for screen readers.
  final Widget title;

  /// Supporting sentence under the title.
  final String? lead;

  /// Optional widgets under the lead (e.g. a primary action row).
  final Widget? bottom;

  /// Shown above the whole intro (a status pill, a help button). It is part
  /// of the hero so it travels with it into a [ReadingPage]'s side pane.
  final Widget? above;
  final PageHeroSize size;

  /// Width at which the photo moves beside the text.
  static const double sideBySideAt = 640;

  /// In a side pane the photo grows to fill the pane, up to this height
  /// for its width (a portrait crop; taller would crop too much).
  static const double _paneMaxTallness = 1.3;

  const PageHero({
    required this.art,
    required this.title,
    this.eyebrow,
    this.lead,
    this.bottom,
    this.above,
    this.size = PageHeroSize.compact,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final hero = _hero(context);
    if (above == null) return hero;
    final inPane = IntroPane.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: inPane ? MainAxisSize.max : MainAxisSize.min,
      children: [
        // Its own accessibility node: a help button above the hero was
        // read out together with the whole intro without one.
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Semantics(container: true, child: above!),
        ),
        const SizedBox(height: DesignTokens.space12),
        // In the pane the hero fills the rest of the pane's height.
        if (inPane) Expanded(child: hero) else hero,
      ],
    );
  }

  Widget _hero(BuildContext context) {
    final theme = Theme.of(context);
    final p = theme.mhadPalette;

    Widget textColumn({bool withThumb = false}) {
      final heading = Semantics(header: true, child: title);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (eyebrow != null)
            SectionLabel(eyebrow!, padding: const EdgeInsets.only(bottom: 8)),
          if (withThumb)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: heading),
                const SizedBox(width: DesignTokens.space16),
                ArtImage(art,
                    width: 72, height: 72, radius: DesignTokens.cardRadius),
              ],
            )
          else
            heading,
          if (lead != null) ...[
            const SizedBox(height: DesignTokens.space12),
            Text(
              lead!,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: p.textMuted, height: MhadType.leadingParagraph,
              ),
            ),
          ],
          if (bottom != null) ...[
            const SizedBox(height: DesignTokens.space20),
            bottom!,
          ],
        ],
      );
    }

    if (IntroPane.of(context)) {
      // The side pane gives the intro the window's height: the photo takes
      // what the text leaves (never shorter than its own shape, at most a
      // portrait crop), so the pane isn't blank under it.
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          textColumn(),
          const SizedBox(height: DesignTokens.space24),
          Expanded(
            child: _FillHeight(
              aspectRatio: art.aspectRatio,
              maxTallness: _paneMaxTallness,
              child: ArtImage(art, expand: true, radius: DesignTokens.radiusLg),
            ),
          ),
        ],
      );
    }
    return LayoutBuilder(builder: (context, box) {
      final wide = box.maxWidth >= sideBySideAt;
      if (wide) {
        final fraction = size == PageHeroSize.large ? 0.44 : 0.34;
        final cap = size == PageHeroSize.large ? 480.0 : 300.0;
        final artWidth = math.min(box.maxWidth * fraction, cap);
        // The photo is as tall as the text beside it (never shorter than
        // its own shape), cropped to fit — a centred photo beside a taller
        // headline left blank bands above and below it (owner, 2026-11-30:
        // no empty space).
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: textColumn(),
                ),
              ),
              const SizedBox(width: DesignTokens.space32),
              SizedBox(
                width: artWidth,
                child: _FillHeight(
                  aspectRatio: art.aspectRatio,
                  child: ArtImage(art,
                      expand: true, radius: DesignTokens.radiusLg),
                ),
              ),
            ],
          ),
        );
      }
      if (size == PageHeroSize.large) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            ArtImage(art, height: 176, expand: true,
                radius: DesignTokens.radiusLg),
            const SizedBox(height: DesignTokens.space20),
            textColumn(),
          ],
        );
      }
      return textColumn(withThumb: true);
    });
  }
}

/// A photo that fills the height it's given: never shorter than its own
/// shape ([aspectRatio]), never taller than [maxTallness] × its width (the
/// rest of a taller slot stays below it). It reports only its own shape's
/// height as its intrinsic height, so an [IntrinsicHeight] parent sizes to
/// the text beside or above it without measuring the photo (ArtImage sizes
/// its decode with a LayoutBuilder, which can't report one).
class _FillHeight extends SingleChildRenderObjectWidget {
  const _FillHeight({
    required this.aspectRatio,
    this.maxTallness = double.infinity,
    required super.child,
  });

  final double aspectRatio;
  final double maxTallness;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderFillHeight(aspectRatio, maxTallness);

  @override
  void updateRenderObject(BuildContext context, _RenderFillHeight renderObject) =>
      renderObject
        ..aspectRatio = aspectRatio
        ..maxTallness = maxTallness;
}

class _RenderFillHeight extends RenderProxyBox {
  _RenderFillHeight(this._aspectRatio, this._maxTallness);

  double _aspectRatio;
  set aspectRatio(double value) {
    if (value == _aspectRatio) return;
    _aspectRatio = value;
    markNeedsLayout();
  }

  double _maxTallness;
  set maxTallness(double value) {
    if (value == _maxTallness) return;
    _maxTallness = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    final natural = width / _aspectRatio;
    final cap = math.max(natural, width * _maxTallness);
    final slot = constraints.hasBoundedHeight ? constraints.maxHeight : natural;
    final height = slot.clamp(natural, cap);
    child?.layout(BoxConstraints.tight(Size(width, height)));
    size = constraints.constrain(Size(width, height));
  }

  @override
  double computeMinIntrinsicHeight(double width) => width / _aspectRatio;

  @override
  double computeMaxIntrinsicHeight(double width) => width / _aspectRatio;

  @override
  double computeMinIntrinsicWidth(double height) => 0;

  @override
  double computeMaxIntrinsicWidth(double height) => 0;
}
