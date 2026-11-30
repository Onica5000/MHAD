import 'package:flutter/material.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/data/app_data/app_data.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:mhad/utils/launch_utils.dart';

/// True while the crisis sheet is on screen. Guards against stacking multiple
/// copies when the 988 / "Get help" box is tapped repeatedly (each tap would
/// otherwise push another identical bottom sheet).
bool _crisisSheetOpen = false;

/// Shows the crisis resources bottom sheet (988, Crisis Text Line, SAMHSA,
/// Disability Rights Pennsylvania). Mirrors the prototype's `ScrCrisis`. A no-op if
/// the sheet is already open, so repeated taps only ever show one.
Future<void> showCrisisSheet(BuildContext context) async {
  if (_crisisSheetOpen) return;
  _crisisSheetOpen = true;
  try {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _CrisisSheet(),
    );
  } finally {
    _crisisSheetOpen = false;
  }
}

class _CrisisSheet extends StatelessWidget {
  const _CrisisSheet();

  Future<void> _launch(BuildContext context, String uri,
          {String? copyValue}) =>
      launchOrCopy(context, uri, copyValue: copyValue);

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return DraggableScrollableSheet(
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) => Container(
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: const BorderRadius.vertical(
              top: Radius.circular(DesignTokens.sheetRadius)),
        ),
        child: SafeArea(
          top: false,
          child: ListView(
            controller: scrollController,
            padding: DesignTokens.pagePadding,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: p.border,
                    borderRadius: BorderRadius.circular(DesignTokens.chipRadius),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: SemanticColors.errorAccent(Theme.of(context).brightness),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    context.l10n.crisisSheet247FreeConfidential,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700, letterSpacing: MhadType.trackingEyebrow,
                      // the light-mode red was ~3.1:1 on the dark sheet
                      color: Theme.of(context).brightness == Brightness.dark
                          ? SemanticColors.errorTextDark
                          : SemanticColors.errorAccentLight,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              EditorialHeading(
                text: context.l10n.crisisSheetYouAreNotAlone,
              ),
              const SizedBox(height: 8),
              Text(
                context.l10n.crisisSheetRealPeopleAreStandingBy,
                style: TextStyle(
                  fontSize: 14,
                  color: p.textMuted, height: MhadType.leadingParagraph,
                ),
              ),
              const SizedBox(height: 20),
              _CrisisRow(
                name: context.l10n.legalSheet988SuicideCrisisLifeline,
                // 988 answers in Spanish too (press 2 / text AYUDA) — said in
                // the reader's own language (gap audit V5-C2).
                detail: '${context.l10n.legalSheetCallOrText988} · '
                    '${context.l10n.crisisSheet988Spanish}',
                icon: Icons.phone_outlined,
                accent: true,
                // First action gets initial keyboard/screen-reader focus
                // when the sheet opens (UX audit A3).
                autofocus: true,
                onTap: () => _launch(context, 'tel:${appData.phoneOf('crisis988')}',
                    copyValue: appData.phoneOf('crisis988')),
              ),
              _CrisisRow(
                name: 'Crisis Text Line',
                detail: context.l10n.crisisSheetTextHomeTo(appData.phoneOf('crisisTextLine')),
                icon: Icons.sms_outlined,
                onTap: () => _launch(
                    context, 'sms:${appData.phoneOf('crisisTextLine')}?body=HOME',
                    copyValue: appData.phoneOf('crisisTextLine')),
              ),
              _CrisisRow(
                name: 'SAMHSA National Helpline',
                detail: context.l10n.crisisSheetTreatmentReferrals(appData.phoneOf('samhsa')),
                icon: Icons.favorite_border,
                onTap: () => _launch(context, 'tel:${appData.phoneOf('samhsa')}',
                    copyValue: appData.phoneOf('samhsa')),
              ),
              _CrisisRow(
                name: appData.nameOf('paProtectionAdvocacy'),
                detail: context.l10n.crisisSheetKnowYourRights(appData.phoneOf('paProtectionAdvocacy')),
                icon: Icons.shield_outlined,
                onTap: () => _launch(context,
                    'tel:${appData.phoneOf('paProtectionAdvocacy')}',
                    copyValue: appData.phoneOf('paProtectionAdvocacy')),
              ),
              _CrisisRow(
                name: 'Veterans Crisis Line',
                detail: context.l10n.crisisSheetCall988Press1,
                icon: Icons.military_tech_outlined,
                onTap: () => _launch(context, 'tel:${appData.phoneOf('veteransCrisis')}',
                    copyValue: appData.phoneOf('veteransCrisis')),
              ),
              _CrisisRow(
                name: context.l10n.crisisSheetTrevorProjectName,
                detail: context.l10n.crisisSheetCallTextChat,
                icon: Icons.diversity_1_outlined,
                onTap: () => _launch(context, 'tel:${appData.phoneOf('trevorProject')}',
                    copyValue: appData.phoneOf('trevorProject')),
              ),
              const SizedBox(height: 12),
              // Immediate-danger callout (artboard WebCrisis). 911 is the right
              // escalation when someone is in physical danger right now — kept
              // visually distinct from the 24/7 support lines above.
              const _Emergency911Callout(),
              const SizedBox(height: 12),
              SectionLabel(context.l10n.crisisSheetWhyTheseNumbers),
              const SizedBox(height: 4),
              Text(
                context.l10n.crisisSheetCalling988ConnectsYouTo,
                style: TextStyle(
                  fontSize: 12,
                  color: p.textMuted, height: MhadType.leadingParagraph,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(context.l10n.close),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Immediate-danger callout — "If you or someone else is in immediate danger,
/// call 911." Mirrors the artboard `WebCrisis` primary-tinted card. On
/// mobile it dials; elsewhere it copies 911 to the clipboard.
class _Emergency911Callout extends StatelessWidget {
  const _Emergency911Callout();

  Future<void> _call(BuildContext context) =>
      launchOrCopy(context, 'tel:911', copyValue: '911');

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return Material(
      color: p.primaryLight,
      borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
      child: InkWell(
        onTap: () => _call(context),
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.favorite, size: 18, color: p.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                          text: context.l10n.crisisSheetIfYouOrSomeoneElse),
                      TextSpan(
                        text: '911',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: p.primary,
                        ),
                      ),
                      const TextSpan(text: '.'),
                    ],
                  ),
                  style: TextStyle(
                    fontSize: 14, height: MhadType.leadingParagraph,
                    color: p.onPrimaryLight,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CrisisRow extends StatelessWidget {
  final String name;
  final String detail;
  final IconData icon;
  final bool accent;
  final VoidCallback onTap;
  final bool autofocus;

  const _CrisisRow({
    required this.name,
    required this.detail,
    required this.icon,
    required this.onTap,
    this.accent = false,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = accent
        ? (dark ? SemanticColors.errorBgDark : SemanticColors.errorBgLight)
        : p.surface;
    final border = accent
        ? (dark
            ? SemanticColors.errorBorderDark
            : SemanticColors.errorBorderLight)
        : p.border;
    final iconBg = accent
        ? (dark
            ? SemanticColors.errorAccentDark
            : SemanticColors.errorAccentLight)
        : p.primaryLight;
    final iconFg = accent
        ? Theme.of(context).colorScheme.onError
        : p.onPrimaryLight;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        child: InkWell(
          onTap: onTap,
          autofocus: autofocus,
          borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 20, color: iconFg),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: accent
                              ? (dark
                                  ? SemanticColors.errorTextDark
                                  : SemanticColors.errorTextLight)
                              : p.text,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        detail,
                        style: TextStyle(
                          fontSize: 12,
                          color: accent
                              ? (dark
                                  ? SemanticColors.errorTextDark
                                  : SemanticColors.errorTextLight)
                                  .withValues(alpha: 0.85)
                              : p.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: accent
                      ? (dark
                          ? SemanticColors.errorAccentDark
                          : SemanticColors.errorAccentLight)
                      : p.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
