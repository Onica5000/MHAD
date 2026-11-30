import 'package:flutter/material.dart';

/// App-wide font family constants.
const kSansFamily = 'DM Sans';
const kMonoFamily = 'JetBrains Mono';
/// Display serif for editorial headlines (italic accents, big numerals).
const kSerifFamily = 'Instrument Serif';
// Dyslexia-friendly font, applied app-wide when the accessibility toggle is on.
const kDyslexiaFamily = 'Atkinson Hyperlegible';

/// The bundled symbol fonts (pubspec `MHAD Symbols 2` / `MHAD Symbols` /
/// `MHAD Math`): the few signs the app shows that its text fonts lack
/// (☐ ✓ ● ○ ⚠ → ⋮ ⋯ ⌘). Every fallback list ends with them, so Flutter web finds
/// those glyphs in the app itself instead of fetching Noto fonts from
/// Google's servers (gap audit V5-D1). `tool/web_smoke.py` fails if a page
/// load contacts any outside host.
const kSymbolFallbacks = ['MHAD Symbols 2', 'MHAD Symbols', 'MHAD Math'];
const kSerifFallbacks = ['Georgia', 'serif', ...kSymbolFallbacks];
const kMonoFallbacks = [
  'Consolas',
  'Menlo',
  'Courier New',
  'monospace',
  ...kSymbolFallbacks,
];

/// Shared styles for dense chrome that has no `textTheme` slot. One
/// definition each, so a restyle happens in one place.
///
/// They set NO `fontFamily`: the text inherits the theme family, which keeps
/// the dyslexia-font accessibility setting working (hand-typed DM Sans / mono
/// styles silently ignored it).
abstract final class MhadText {
  /// Uppercase section / eyebrow label ("YOUR DIRECTIVE", "STEP 3 OF 11").
  /// DM Sans small caps replaced the JetBrains Mono eyebrow in the 2026-11
  /// redesign: mono read as a developer tool rather than a calm, professional
  /// service.
  static TextStyle eyebrow(Color color, {double size = MhadType.caption}) =>
      TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: MhadType.trackingEyebrow,
        height: 1.3,
        color: color,
      );

  /// The editorial serif voice at a free size, for ACCENTS that are not
  /// headings: numerals, pull-quotes, the brand mark, the wallet-card
  /// monogram, the statutory revocation text. (Headings use
  /// [EditorialHeading] levels instead.) Follows the theme's display face, so
  /// it turns upright with the dyslexia-friendly font like the headings do.
  static TextStyle serifAccent(BuildContext context,
      {required double size, Color? color, double? height}) {
    final display = Theme.of(context).textTheme.displayLarge!;
    final editorial = display.fontFamily == kSerifFamily;
    return display.copyWith(
      fontSize: editorial ? size : (size * 0.82).roundToDouble(),
      color: color,
      height: height ?? (size <= 18 ? MhadType.leadingParagraph : MhadType.leadingTitle),
      letterSpacing: size >= 28 ? MhadType.trackingDisplay : 0,
    );
  }
}

/// The type ramp — ONE size per role (2026-11 overhaul: page titles had six
/// sizes for the same job, 26–38). The theme's [TextTheme] is built from
/// these; screens use `Theme.of(context).textTheme.<role>` (or
/// [EditorialHeading] for the serif display levels), never a raw size.
///
/// | Role | Size | TextTheme slot |
/// |---|---|---|
/// | Hero title (Home, Learn, the two welcome screens) | 42 serif | displayLarge |
/// | Page title (every other page) | 34 serif | displayMedium |
/// | Sub-title (sheets, dialogs, cards) | 28 serif | displaySmall |
/// | Section title | 20 bold | titleLarge |
/// | Card / item title | 16 semibold | titleMedium |
/// | Body text, leads, paragraphs | 16 | bodyLarge |
/// | Secondary text, help, captions under fields | 14 | bodyMedium / bodySmall |
/// | Labels, small meta, eyebrows | 12 | labelMedium / labelSmall |
abstract final class MhadType {
  static const double display = 42;
  static const double pageTitle = 34;
  static const double subTitle = 28;
  static const double section = 20;
  static const double cardTitle = 16;
  static const double body = 16;
  static const double secondary = 14;
  static const double caption = 12;

  /// Letter-spacing: four values instead of 23.
  static const double trackingDisplay = -0.6;
  static const double trackingTitle = -0.2;
  static const double trackingLabel = 0.5;
  static const double trackingEyebrow = 1.1;

  /// Line heights: three values instead of 14.
  static const double leadingTitle = 1.08;
  static const double leadingUi = 1.35;
  static const double leadingParagraph = 1.5;
}

/// Design tokens — single source of truth for radii, spacing, shadows used
/// throughout the MHAD redesign. Keep in sync with the prototype.
class DesignTokens {
  // ── Radius scale ──────────────────────────────────────────────────────────
  // Six steps, nothing between them. Screens had drifted to 18 distinct radii
  // (7, 9, 11 sitting beside 8, 10, 12), which reads as sloppy rather than
  // deliberate at a glance. Snap to the nearest step instead of inventing one.
  static const cardRadius = 16.0;
  static const buttonRadius = 14.0;
  static const inputRadius = 12.0;
  static const chipRadius = 100.0;
  static const sheetRadius = 20.0;
  static const iconTileRadius = 12.0;

  /// Small radius — inline pills, progress tracks, thumbnails, tight tiles.
  static const radiusSm = 8.0;
  /// Extra-small radius — hairline accents, tiny swatches, dot indicators.
  static const radiusXs = 4.0;
  /// Large radius — hero panels, full-bleed feature surfaces, overlays.
  static const radiusLg = 24.0;

  static const buttonHeightMd = 52.0;
  static const buttonHeightSm = 40.0;
  static const buttonHeightLg = 56.0;

  static const cardElevation = 1.0;
  static const sectionLabelLetterSpacing = 1.2;

  // ── Spacing scale (8-pt rhythm) ───────────────────────────────────────────
  // Additive: a single vertical/space scale so screens share one rhythm.
  static const space2 = 2.0;
  static const space4 = 4.0;
  static const space6 = 6.0;
  static const space8 = 8.0;
  static const space12 = 12.0;
  static const space16 = 16.0;
  static const space20 = 20.0;
  static const space24 = 24.0;
  static const space32 = 32.0;
  static const space40 = 40.0;
  static const space48 = 48.0;
  static const space64 = 64.0;

  // ── Page gutter ───────────────────────────────────────────────────────────
  /// Horizontal inset for a screen's primary scroll view. Every screen used to
  /// pick its own (8/14/16/18/20/22/24), so moving between tabs nudged content
  /// sideways a few pixels — subtle, but it reads as "unfinished". One value.
  static const pageGutter = 20.0;
  /// Top inset for a screen's primary scroll view.
  static const pageTop = 16.0;
  /// Bottom inset — clears the floating bottom nav / action bars.
  static const pageBottom = 40.0;

  /// Standard page padding for a screen's primary [ListView]/[SingleChildScrollView].
  static const pagePadding = EdgeInsets.fromLTRB(
      pageGutter, pageTop, pageGutter, pageBottom);

  // ── Type scale ────────────────────────────────────────────────────────────
  // Prefer `Theme.of(context).textTheme` over a raw size. These exist for the
  // dense, non-body chrome (meta rows, pills, captions) that has no textTheme
  // slot. The half-point sizes screens had drifted to (9.5/10.5/11.5/12.5/
  // 13.5/14.5) are gone — they never rendered as a distinct step anyway, they
  // just made two adjacent labels look accidentally misaligned.
  /// Dense caption / meta line under a title.
  static const fontCaption = 12.0;
  /// Dense row title (list rows, compact tiles).
  static const fontRowTitle = 14.0;
  /// Smallest legible label — mono status strings, badge text.
  static const fontMicro = 12.0;

  /// Rendered size of a text field's label. Every field keeps its label
  /// floated (`FloatingLabelBehavior.always`), and Flutter draws a floated
  /// label at [flutterFloatingLabelScale] of its style size — so the style
  /// must be set to `fieldLabelSize / flutterFloatingLabelScale` to actually
  /// render at this size. (A 13px style rendered at ~9.75px: the "tiny field
  /// labels" older users struggled with.)
  static const fieldLabelSize = 14.0;

  /// Mirrors Flutter's private `_kFinalLabelScale` in
  /// `material/input_decorator.dart` (0.75 as of Flutter 3.47).
  static const flutterFloatingLabelScale = 0.75;

  /// Helper and error text under a field wrap to this many lines instead of
  /// being cut off with "…" (Flutter's default is a single line).
  static const fieldMessageMaxLines = 3;

  /// Resting card depth — a soft two-layer shadow so cards read as objects, not
  /// just outlined rectangles. Subtle in light, lifted in dark.
  static List<BoxShadow> cardShadow(Brightness b) {
    final dark = b == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: dark ? 0.26 : 0.05),
        blurRadius: 2,
        offset: const Offset(0, 1),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: dark ? 0.20 : 0.04),
        blurRadius: 12,
        offset: const Offset(0, 6),
      ),
    ];
  }

  /// Raised depth — for hover-lift on web and for hero/feature cards.
  static List<BoxShadow> raisedShadow(Brightness b) {
    final dark = b == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: dark ? 0.34 : 0.08),
        blurRadius: 24,
        offset: const Offset(0, 12),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: dark ? 0.24 : 0.05),
        blurRadius: 4,
        offset: const Offset(0, 2),
      ),
    ];
  }
}

/// Status/semantic colors shared across palettes (light & dark variants tuned
/// to pass WCAG AA against their backgrounds).
class SemanticColors {
  // Warning
  static const warningBgLight = Color(0xFFFFF8E1);
  static const warningBorderLight = Color(0xFFFFE082);
  static const warningTextLight = Color(0xFFB45309);
  static const warningBgDark = Color(0xFF3A2F0C);
  static const warningBorderDark = Color(0xFF8B6B1A);
  static const warningTextDark = Color(0xFFFBC67A);

  // Error / crisis
  static const errorBgLight = Color(0xFFFDF2F2);
  static const errorBorderLight = Color(0xFFF5C6C6);
  static const errorTextLight = Color(0xFF922B21);
  static const errorAccentLight = Color(0xFFC0392B);
  static const errorBgDark = Color(0xFF3A1B17);
  static const errorBorderDark = Color(0xFF8B3A32);
  static const errorTextDark = Color(0xFFF5B5AF);
  static const errorAccentDark = Color(0xFFE06B5D);

  // Success
  static const successBgLight = Color(0xFFF0FBF4);
  static const successBorderLight = Color(0xFFBBF7D0);
  static const successTextLight = Color(0xFF15803D);
  static const successBgDark = Color(0xFF0F2A19);
  static const successBorderDark = Color(0xFF2F6B46);
  static const successTextDark = Color(0xFF7CD9A1);

  // Purple (POA accent)
  static const purpleText = Color(0xFF6D28D9);
  static const purpleBg = Color(0xFFF5F3FF);

  // Brightness-aware resolvers for single-color icon/text usages (replaces
  // hardcoded Colors.orange/green/red that ignored the active theme).
  static Color warningText(Brightness b) =>
      b == Brightness.dark ? warningTextDark : warningTextLight;
  static Color errorText(Brightness b) =>
      b == Brightness.dark ? errorTextDark : errorTextLight;
  static Color errorAccent(Brightness b) =>
      b == Brightness.dark ? errorAccentDark : errorAccentLight;
  static Color successText(Brightness b) =>
      b == Brightness.dark ? successTextDark : successTextLight;
  static Color warningBg(Brightness b) =>
      b == Brightness.dark ? warningBgDark : warningBgLight;
  static Color successBg(Brightness b) =>
      b == Brightness.dark ? successBgDark : successBgLight;
  static Color errorBg(Brightness b) =>
      b == Brightness.dark ? errorBgDark : errorBgLight;
}

/// A full palette = primary family + supporting surface/text tokens for a
/// single brightness. Each palette in [ThemePalette] resolves to a pair
/// (light + dark).
class MhadPalette {
  final Color primary;
  final Color primaryMid;
  final Color primaryDark;
  final Color primaryLight;
  final Color primaryTint;

  final Color surface;
  final Color card;
  final Color border;
  final Color text;
  final Color textMuted;

  final Color scaffoldBackground;

  /// Foreground color to use when drawing on top of [primary]. In light-mode
  /// palettes the primary is dark enough for white; in dark-mode palettes the
  /// primary becomes a light tint, so `onPrimary` flips to a deep color to
  /// preserve WCAG-AA contrast.
  final Color onPrimary;

  /// Foreground color for content on top of [primaryLight]. In light mode the
  /// primaryLight is very pale, so the deep primaryDark reads well; in dark
  /// mode primaryLight is itself dark-tinted and needs a light foreground.
  final Color onPrimaryLight;

  const MhadPalette({
    required this.primary,
    required this.primaryMid,
    required this.primaryDark,
    required this.primaryLight,
    required this.primaryTint,
    required this.surface,
    required this.card,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.scaffoldBackground,
    required this.onPrimary,
    required this.onPrimaryLight,
  });

  /// Soft brand wash for hero / landing backgrounds — a barely-there tint→
  /// surface diagonal. Calm enough to sit behind text without hurting contrast.
  LinearGradient get heroWash => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primaryTint, surface],
      );

  /// Tonal brand gradient for feature/hero CARDS and decorative motifs (the
  /// "bold" accent moments). Pairs the light tint with the mid tone.
  LinearGradient get brandGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primaryLight, primaryTint],
      );

  /// Saturated gradient for primary CTAs / emphasis chips (use sparingly).
  LinearGradient get ctaGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primaryMid],
      );

  /// Floating-overlay decoration shared by the autocomplete dropdowns
  /// (diagnoses / allergies search). A bordered card with a soft drop shadow.
  BoxDecoration get dropdownDecoration => BoxDecoration(
        color: card,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      );

  // ─── Warm Teal ─────────────────────────────────────────────────────────
  static const tealLight = MhadPalette(
    primary: Color(0xFF1A7A6E),
    primaryMid: Color(0xFF20A090),
    primaryDark: Color(0xFF125A52),
    primaryLight: Color(0xFFE6F4F2),
    primaryTint: Color(0xFFF0F9F7),
    surface: Color(0xFFF6FAF8),
    card: Color(0xFFFFFFFF),
    border: Color(0xFFE2EDEA),
    text: Color(0xFF1A2E2B),
    textMuted: Color(0xFF4C6763),
    scaffoldBackground: Color(0xFFF6FAF8),
    onPrimary: Color(0xFFFFFFFF),
    onPrimaryLight: Color(0xFF0A2E2A),
  );

  static const tealDark = MhadPalette(
    primary: Color(0xFF4ABFB1),
    primaryMid: Color(0xFF20A090),
    primaryDark: Color(0xFF125A52),
    primaryLight: Color(0xFF1B3330),
    primaryTint: Color(0xFF142524),
    surface: Color(0xFF0F1A18),
    card: Color(0xFF172622),
    border: Color(0xFF26342F),
    text: Color(0xFFE8F2EF),
    textMuted: Color(0xFFBCD0CB),
    scaffoldBackground: Color(0xFF0A1413),
    onPrimary: Color(0xFF04201C),
    onPrimaryLight: Color(0xFFE8F2EF),
  );

  // ─── Deep Navy ─────────────────────────────────────────────────────────
  static const navyLight = MhadPalette(
    primary: Color(0xFF1E3A8A),
    primaryMid: Color(0xFF3B5BD9),
    primaryDark: Color(0xFF152A66),
    primaryLight: Color(0xFFE6EBF7),
    primaryTint: Color(0xFFF0F3FB),
    surface: Color(0xFFF7F9FC),
    card: Color(0xFFFFFFFF),
    border: Color(0xFFE0E5F0),
    text: Color(0xFF111A2E),
    textMuted: Color(0xFF52607A),
    scaffoldBackground: Color(0xFFF7F9FC),
    onPrimary: Color(0xFFFFFFFF),
    onPrimaryLight: Color(0xFF101D3B),
  );

  static const navyDark = MhadPalette(
    primary: Color(0xFF8B9EE3),
    primaryMid: Color(0xFF6B82D9),
    primaryDark: Color(0xFF152A66),
    primaryLight: Color(0xFF1C2442),
    primaryTint: Color(0xFF151C33),
    surface: Color(0xFF0D1220),
    card: Color(0xFF151B2E),
    border: Color(0xFF232B3E),
    text: Color(0xFFE5EAF5),
    textMuted: Color(0xFFBDC6DD),
    scaffoldBackground: Color(0xFF0A0F1B),
    onPrimary: Color(0xFF0A0F1B),
    onPrimaryLight: Color(0xFFE5EAF5),
  );

  // ─── Sage Green ────────────────────────────────────────────────────────
  static const sageLight = MhadPalette(
    primary: Color(0xFF4A7A5C),
    primaryMid: Color(0xFF6BA07F),
    primaryDark: Color(0xFF2F5A40),
    primaryLight: Color(0xFFEAF3ED),
    primaryTint: Color(0xFFF1F8F3),
    surface: Color(0xFFF7FAF8),
    card: Color(0xFFFFFFFF),
    border: Color(0xFFDDE8E0),
    text: Color(0xFF1E2E23),
    textMuted: Color(0xFF4F6C59),
    scaffoldBackground: Color(0xFFF7FAF8),
    onPrimary: Color(0xFFFFFFFF),
    onPrimaryLight: Color(0xFF112618),
  );

  static const sageDark = MhadPalette(
    primary: Color(0xFF9BC5A9),
    primaryMid: Color(0xFF7AB38B),
    primaryDark: Color(0xFF2F5A40),
    primaryLight: Color(0xFF1E2F24),
    primaryTint: Color(0xFF17231B),
    surface: Color(0xFF0F1811),
    card: Color(0xFF172218),
    border: Color(0xFF243025),
    text: Color(0xFFE5F0E8),
    textMuted: Color(0xFFBDD3C4),
    scaffoldBackground: Color(0xFF0A130C),
    onPrimary: Color(0xFF0A130C),
    onPrimaryLight: Color(0xFFE5F0E8),
  );
}

/// Selectable color palettes exposed to users via Settings.
enum ThemePalette {
  teal(
    label: 'Warm Teal',
    description: 'Balanced, calm, professional.',
    light: MhadPalette.tealLight,
    dark: MhadPalette.tealDark,
  ),
  navy(
    label: 'Deep Navy',
    description: 'Formal, steady, high-contrast.',
    light: MhadPalette.navyLight,
    dark: MhadPalette.navyDark,
  ),
  sage(
    label: 'Sage Green',
    description: 'Soft, natural, approachable.',
    light: MhadPalette.sageLight,
    dark: MhadPalette.sageDark,
  );

  final String label;
  final String description;
  final MhadPalette light;
  final MhadPalette dark;
  const ThemePalette({
    required this.label,
    required this.description,
    required this.light,
    required this.dark,
  });

  MhadPalette forBrightness(Brightness b) =>
      b == Brightness.dark ? dark : light;
}

/// Extension holding our palette tokens on [ThemeData] so any widget can do
/// `Theme.of(context).mhadPalette` to pull the exact colors used in the
/// prototype without re-deriving them.
extension MhadThemeX on ThemeData {
  MhadPalette get mhadPalette {
    // We stash the palette in [extensions] so it's available from any
    // `Theme.of(context)` call.
    return extension<_MhadPaletteExt>()?.palette ??
        MhadPalette.navyLight;
  }
}

class _MhadPaletteExt extends ThemeExtension<_MhadPaletteExt> {
  final MhadPalette palette;
  const _MhadPaletteExt(this.palette);

  @override
  ThemeExtension<_MhadPaletteExt> copyWith({MhadPalette? palette}) =>
      _MhadPaletteExt(palette ?? this.palette);

  @override
  ThemeExtension<_MhadPaletteExt> lerp(
      covariant ThemeExtension<_MhadPaletteExt>? other, double t) {
    if (other is! _MhadPaletteExt) return this;
    // Lerp isn't really meaningful for a packed palette; snap halfway.
    return t < 0.5 ? this : other;
  }
}

/// Disables route transition animations (used when "reduce motion" is on).
class _NoPageTransitionsBuilder extends PageTransitionsBuilder {
  const _NoPageTransitionsBuilder();
  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context,
          Animation<double> animation, Animation<double> secondaryAnimation,
          Widget child) =>
      child;
}

/// The ONE page transition, on every platform: a short fade-in of the
/// incoming page over the outgoing one. (Platform defaults differed — zoom on
/// Windows/Android, a Cupertino slide on macOS browsers.)
///
/// It checks `MediaQuery.disableAnimations` at transition time, which
/// main.dart sets from BOTH the in-app reduce-motion setting and the
/// OS/browser `prefers-reduced-motion` — the theme flag alone only knew the
/// in-app one (review R10).
class _FadePageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadePageTransitionsBuilder();
  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context,
      Animation<double> animation, Animation<double> secondaryAnimation,
      Widget child) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
      child: child,
    );
  }
}

/// Builds a Material 3 ThemeData from a [MhadPalette] and [Brightness].
///
/// Accessibility flags adjust the result app-wide:
/// - [highContrast] forces pure black/white text and stronger outlines;
/// - [boldText] raises body font weights;
/// - [dyslexiaFont] swaps the sans family to Atkinson Hyperlegible;
/// - [reduceMotion] removes route transition animations.
ThemeData buildMhadTheme(
  ThemePalette palette,
  Brightness brightness, {
  bool highContrast = false,
  bool boldText = false,
  bool dyslexiaFont = false,
  bool reduceMotion = false,
}) {
  final p = palette.forBrightness(brightness);
  final dark = brightness == Brightness.dark;
  final family = dyslexiaFont ? kDyslexiaFamily : kSansFamily;
  // High contrast: max-separation text + outlines over the palette's softer tones.
  final textColor = highContrast ? (dark ? Colors.white : Colors.black) : p.text;
  final mutedColor = highContrast
      ? (dark ? Colors.white70 : Colors.black87)
      : p.textMuted;
  final outlineColor =
      highContrast ? (dark ? Colors.white : Colors.black) : p.border;

  // Input fields read as "type here": a faint tinted fill distinct from the
  // card, plus a clearly visible resting border. Older-adult usability fix —
  // the default subtle 1.5px border on a card-colored fill was easy to miss.
  // See [[visual-accessibility-older-users]].
  final fieldFill = highContrast
      ? p.card
      : Color.alphaBlend(p.primary.withValues(alpha: 0.05), p.card);
  final fieldBorderColor = highContrast
      ? outlineColor
      : Color.alphaBlend(p.textMuted.withValues(alpha: 0.60), p.border);

  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: p.primary,
    onPrimary: p.onPrimary,
    primaryContainer: p.primaryLight,
    onPrimaryContainer: p.onPrimaryLight,
    secondary: p.primaryMid,
    onSecondary: p.onPrimary,
    secondaryContainer: p.primaryTint,
    onSecondaryContainer: p.onPrimaryLight,
    // Amber that reads on THIS brightness (the light-mode amber was used in
    // dark mode too: ~3.4:1 on the dark card).
    tertiary: SemanticColors.warningText(brightness),
    onTertiary: dark ? const Color(0xFF2A2102) : Colors.white,
    tertiaryContainer: brightness == Brightness.dark
        ? SemanticColors.warningBgDark
        : SemanticColors.warningBgLight,
    onTertiaryContainer: brightness == Brightness.dark
        ? SemanticColors.warningTextDark
        : SemanticColors.warningTextLight,
    error: brightness == Brightness.dark
        ? SemanticColors.errorAccentDark
        : SemanticColors.errorAccentLight,
    // Dark text on the dark-mode red (#E06B5D): white on it is ~3.3:1.
    onError: dark ? const Color(0xFF2A0B07) : Colors.white,
    errorContainer: brightness == Brightness.dark
        ? SemanticColors.errorBgDark
        : SemanticColors.errorBgLight,
    onErrorContainer: brightness == Brightness.dark
        ? SemanticColors.errorTextDark
        : SemanticColors.errorTextLight,
    surface: p.card,
    onSurface: textColor,
    surfaceContainerHighest: p.primaryTint,
    onSurfaceVariant: mutedColor,
    outline: outlineColor,
    outlineVariant: outlineColor,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: brightness == Brightness.dark ? p.card : p.text,
    onInverseSurface: brightness == Brightness.dark ? p.text : Colors.white,
    inversePrimary: brightness == Brightness.dark
        ? palette.light.primary
        : palette.dark.primary,
  );

  final textTheme =
      _buildTextTheme(textColor, mutedColor, family: family, bold: boldText);

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: p.scaffoldBackground,
    fontFamily: family, // falls back to platform sans-serif if unavailable
    // Styles with their own list (serif, mono) end with these too.
    fontFamilyFallback: kSymbolFallbacks,
    textTheme: textTheme,
    primaryTextTheme: textTheme,
    extensions: [_MhadPaletteExt(p)],
    // Every TargetPlatform (fuchsia used to fall back to the zoom default).
    pageTransitionsTheme: PageTransitionsTheme(builders: {
      for (final platform in TargetPlatform.values)
        platform: reduceMotion
            ? const _NoPageTransitionsBuilder()
            : const _FadePageTransitionsBuilder(),
    }),

    appBarTheme: AppBarTheme(
      backgroundColor: p.card,
      foregroundColor: p.text,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: false,
      titleTextStyle: textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: p.text,
        fontSize: 17,
      ),
      iconTheme: IconThemeData(color: p.primary),
      actionsIconTheme: IconThemeData(color: p.primary),
    ),

    cardTheme: CardThemeData(
      color: p.card,
      elevation: DesignTokens.cardElevation,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.cardRadius),
        side: BorderSide(color: p.border, width: 1),
      ),
      shadowColor: Colors.black.withValues(alpha: 0.04),
      surfaceTintColor: Colors.transparent,
    ),

    // Material 3 overlay alpha defaults are tuned for low-contrast surfaces;
    // on the navy primary they're nearly invisible. We over-ride hover /
    // focus / pressed overlays with explicit alpha values so desktop users
    // (Windows + Chrome/Edge web) get unambiguous visual feedback when
    // moving the cursor over a button or tabbing to it.
    //
    // FilledButton: overlay is the foreground color (onPrimary = white in
    // light navy), which lightens the primary background. Outlined and Text
    // buttons sit on a neutral surface, so we tint with primary itself.
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: p.primary,
        foregroundColor: p.onPrimary,
        disabledBackgroundColor: p.border,
        disabledForegroundColor: p.textMuted,
        minimumSize: const Size.fromHeight(DesignTokens.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.buttonRadius),
        ),
        textStyle: TextStyle(
          fontFamily: family,
          fontFamilyFallback: kSymbolFallbacks,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return p.onPrimary.withValues(alpha: 0.16);
          }
          if (states.contains(WidgetState.focused)) {
            return p.onPrimary.withValues(alpha: 0.14);
          }
          if (states.contains(WidgetState.hovered)) {
            return p.onPrimary.withValues(alpha: 0.10);
          }
          return null;
        }),
        mouseCursor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return SystemMouseCursors.basic;
          }
          return SystemMouseCursors.click;
        }),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: p.primary,
        foregroundColor: p.onPrimary,
        minimumSize: const Size.fromHeight(DesignTokens.buttonHeightMd),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.buttonRadius),
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return p.onPrimary.withValues(alpha: 0.16);
          }
          if (states.contains(WidgetState.focused)) {
            return p.onPrimary.withValues(alpha: 0.14);
          }
          if (states.contains(WidgetState.hovered)) {
            return p.onPrimary.withValues(alpha: 0.10);
          }
          return null;
        }),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: p.primary,
        minimumSize: const Size.fromHeight(DesignTokens.buttonHeightMd),
        side: BorderSide(color: p.primary, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.buttonRadius),
        ),
        textStyle: TextStyle(
          fontFamily: family,
          fontFamilyFallback: kSymbolFallbacks,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return p.primary.withValues(alpha: 0.16);
          }
          if (states.contains(WidgetState.focused)) {
            return p.primary.withValues(alpha: 0.14);
          }
          if (states.contains(WidgetState.hovered)) {
            return p.primary.withValues(alpha: 0.08);
          }
          return null;
        }),
        mouseCursor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return SystemMouseCursors.basic;
          }
          return SystemMouseCursors.click;
        }),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: p.primary,
        textStyle: TextStyle(
          fontFamily: family,
          fontFamilyFallback: kSymbolFallbacks,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return p.primary.withValues(alpha: 0.16);
          }
          if (states.contains(WidgetState.focused)) {
            return p.primary.withValues(alpha: 0.14);
          }
          if (states.contains(WidgetState.hovered)) {
            return p.primary.withValues(alpha: 0.08);
          }
          return null;
        }),
        mouseCursor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return SystemMouseCursors.basic;
          }
          return SystemMouseCursors.click;
        }),
      ),
    ),

    // InputDecoration: labels are 13/600 DM Sans textMuted sitting ABOVE the
    // field (not Material's floating-label-when-focused) — so we pin
    // floatingLabelBehavior to `always`. Fields use a faint tinted fill +
    // visible resting border so it's unmistakable where to type (older-adult
    // usability fix), a 2px focus ring, and roomier 16px vertical padding.
    // This applies project-wide without touching individual TextFormFields.
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: fieldFill,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        borderSide: BorderSide(color: fieldBorderColor, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        borderSide: BorderSide(color: fieldBorderColor, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        borderSide: BorderSide(color: p.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        borderSide: BorderSide(color: colorScheme.error, width: 1.5),
      ),
      // A field that is both focused AND invalid used to fall back to the
      // plain focused border, hiding the error state while typing.
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        borderSide: BorderSide(color: colorScheme.error, width: 2),
      ),
      // Helper / error text wraps instead of being cut off with "…".
      helperMaxLines: DesignTokens.fieldMessageMaxLines,
      errorMaxLines: DesignTokens.fieldMessageMaxLines,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      labelStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: mutedColor,
        fontSize: 16,
      ),
      // Sized so the always-floated label RENDERS at fieldLabelSize (see
      // DesignTokens.fieldLabelSize), in the text color for legibility.
      floatingLabelStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: textColor,
        fontSize: DesignTokens.fieldLabelSize /
            DesignTokens.flutterFloatingLabelScale,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: mutedColor,
        fontSize: 16,
      ),
      helperStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: mutedColor,
        fontSize: 14,
        height: 1.35,
      ),
      errorStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: colorScheme.error,
        fontSize: 14,
        height: 1.35,
      ),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: p.primaryLight,
      side: BorderSide.none,
      labelStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: p.onPrimaryLight,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      shape: const StadiumBorder(),
    ),

    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: p.primary,
      linearTrackColor: p.border,
    ),

    // Off is a grey thumb in an outlined track and on carries a check mark, so
    // the state never relies on colour alone. (The old off state — a white
    // thumb on a pale grey track, no outline — was nearly invisible: below the
    // 3:1 contrast UI controls need.)
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? Colors.white : p.textMuted),
      trackColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? p.primary : p.card),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? Colors.transparent
              : p.textMuted),
      thumbIcon: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected)
              ? Icon(Icons.check, size: 14, color: p.primary)
              : null),
    ),

    dividerTheme: DividerThemeData(
      color: p.border,
      thickness: 1,
      space: 1,
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: p.text,
      contentTextStyle: TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        color: brightness == Brightness.dark ? p.card : Colors.white,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.inputRadius)),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: p.card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignTokens.sheetRadius),
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: p.primary,
      foregroundColor: p.onPrimary,
    ),

    listTileTheme: ListTileThemeData(
      iconColor: p.primary,
      textColor: p.text,
    ),

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: p.card,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
            top: Radius.circular(DesignTokens.sheetRadius)),
      ),
    ),
  );
}

TextTheme _buildTextTheme(Color text, Color muted,
    {String family = kSansFamily, bool bold = false}) {
  // The three display slots are the editorial serif headlines — italic
  // Instrument Serif normally; with the dyslexia-friendly font on, that font
  // UPRIGHT and bold instead (italic serif is the hardest style for dyslexic
  // readers, and the old EditorialHeading ignored the setting). It runs wide,
  // so it is set a little smaller.
  final editorial = family == kSansFamily;
  TextStyle display(double size) => editorial
      ? TextStyle(
          fontFamily: kSerifFamily,
          fontFamilyFallback: kSerifFallbacks,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w400,
          fontSize: size,
          height: MhadType.leadingTitle,
          letterSpacing: MhadType.trackingDisplay,
          color: text,
        )
      : TextStyle(
          fontFamily: family,
          fontFamilyFallback: kSymbolFallbacks,
          fontWeight: FontWeight.w700,
          fontSize: (size * 0.82).roundToDouble(),
          height: MhadType.leadingTitle + 0.1,
          letterSpacing: MhadType.trackingTitle,
          color: text,
        );
  TextStyle sans(double size, FontWeight weight,
          {Color? color, double? height, double? tracking}) =>
      TextStyle(
        fontFamily: family,
        fontFamilyFallback: kSymbolFallbacks,
        fontSize: size,
        fontWeight: weight,
        color: color ?? text,
        height: height,
        letterSpacing: tracking,
      );
  final t = TextTheme(
    // See [MhadType] for the role of each slot.
    displayLarge: display(MhadType.display),
    displayMedium: display(MhadType.pageTitle),
    displaySmall: display(MhadType.subTitle),
    headlineLarge: sans(24, FontWeight.w700, tracking: MhadType.trackingTitle),
    headlineMedium: sans(22, FontWeight.w700, tracking: MhadType.trackingTitle),
    headlineSmall:
        sans(MhadType.section, FontWeight.w700, tracking: MhadType.trackingTitle),
    titleLarge: sans(MhadType.section, FontWeight.w700,
        height: MhadType.leadingUi, tracking: MhadType.trackingTitle),
    titleMedium: sans(MhadType.cardTitle, FontWeight.w600,
        height: MhadType.leadingUi),
    titleSmall: sans(MhadType.secondary, FontWeight.w600,
        height: MhadType.leadingUi),
    bodyLarge: sans(MhadType.body, FontWeight.w400,
        height: MhadType.leadingParagraph),
    bodyMedium: sans(MhadType.secondary, FontWeight.w400,
        height: MhadType.leadingParagraph),
    bodySmall: sans(MhadType.secondary, FontWeight.w400,
        color: muted, height: MhadType.leadingParagraph),
    labelLarge: sans(MhadType.secondary, FontWeight.w600),
    labelMedium: sans(MhadType.caption, FontWeight.w600),
    labelSmall: sans(MhadType.caption, FontWeight.w700,
        color: muted, tracking: MhadType.trackingEyebrow),
  );
  // Bold-text accessibility: shift every weight up two steps (w400 → w600).
  // TextStyle.apply supports fontWeightDelta; TextTheme.apply does not, so map.
  if (!bold) return t;
  TextStyle? b(TextStyle? s) => s?.apply(fontWeightDelta: 2);
  return TextTheme(
    displayLarge: b(t.displayLarge),
    displayMedium: b(t.displayMedium),
    displaySmall: b(t.displaySmall),
    headlineLarge: b(t.headlineLarge),
    headlineMedium: b(t.headlineMedium),
    headlineSmall: b(t.headlineSmall),
    titleLarge: b(t.titleLarge),
    titleMedium: b(t.titleMedium),
    titleSmall: b(t.titleSmall),
    bodyLarge: b(t.bodyLarge),
    bodyMedium: b(t.bodyMedium),
    bodySmall: b(t.bodySmall),
    labelLarge: b(t.labelLarge),
    labelMedium: b(t.labelMedium),
    labelSmall: b(t.labelSmall),
  );
}
