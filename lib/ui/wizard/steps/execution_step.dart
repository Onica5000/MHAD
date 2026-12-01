import 'package:flutter/material.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:mhad/ui/wizard/widgets/wizard_help_button.dart';
import 'package:mhad/ui/wizard/wizard_mixins.dart';
import 'package:mhad/ui/widgets/design/reading_page.dart';

/// "Make it legal — with a pen." — the prototype `ScrSign` print-and-sign
/// instructions screen (mobile.jsx::ScrSign L884-980), adopted per user
/// decision (2026-06-02) as the canonical sign step.
///
/// **Behavioral change from the prior witness-entry form.** This step no
/// longer captures witness names / phones / addresses in the app. Under
/// PA Act 194 the directive is only valid when the principal and two
/// qualified witnesses sign the *same paper document*, together — so the
/// signing happens on paper, not in the app. The witnesses' names get
/// written by the witnesses themselves on the printed copy.
///
/// What this step does:
///   1. Renders editorial step-by-step instructions for how to sign on
///      paper (print packet → gather two qualified witnesses → everyone
///      signs together).
///   2. Stamps nothing: the signing date is written on the printed form.
///   3. Offers a "Download signing packet (PDF)" CTA that jumps to the
///      Export screen so the user can print.
///
/// The underlying `Witnesses` table stays in the schema for backward
/// compatibility with PDF generation paths that still reference it; any
/// rows previously created stay on disk untouched.
class ExecutionStep extends ConsumerStatefulWidget {
  final int directiveId;
  final FormType formType;
  final bool embedded;

  /// Above the page (Sign's "Back to review"), lined up with its panes.
  final Widget? top;
  const ExecutionStep({
    required this.directiveId,
    required this.formType,
    this.embedded = false,
    this.top,
    super.key,
  });

  @override
  ConsumerState<ExecutionStep> createState() => _ExecutionStepState();
}

class _ExecutionStepState extends ConsumerState<ExecutionStep>
    with WizardStepMixin {
  @override
  Future<bool> validateAndSave() async {
    // Nothing to save: witnesses and the signing date are written on the
    // printed form, and no date is stamped in the app (user decision
    // 2026-11-18 — the person dates the form when they sign it).
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final warnBg =
        dark ? SemanticColors.warningBgDark : SemanticColors.warningBgLight;
    final warnBorder = dark
        ? SemanticColors.warningBorderDark
        : SemanticColors.warningBorderLight;
    final warnText = dark
        ? SemanticColors.warningTextDark
        : SemanticColors.warningTextLight;

    // Photo header: signing with two witnesses.
    final intro = PageHero(
      above: WizardHelpButton(
        helpText: context.l10n.executionHelpText,
        stepId: 'execution',
      ),
      art: AppArt.flowSign,
      eyebrow: context.l10n.executionFinalStepLabel,
      title: EditorialHeading(
        text: context.l10n.executionHeading,
      ),
      lead: context.l10n.executionIntro,
    );
    final children = <Widget>[
        // Why not sign in the app — info pill.
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: p.surface,
            border: Border.all(color: p.border),
            borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, size: 16, color: p.textMuted),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      color: p.textMuted, height: MhadType.leadingParagraph,
                    ),
                    children: [
                      TextSpan(
                        text: context.l10n.executionWhyNotAppLead,
                        style: TextStyle(
                          color: p.text,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(text: context.l10n.executionWhyNotAppBody),
                      TextSpan(
                        text: context.l10n.executionSamePaperDocument,
                        style: TextStyle(
                          color: p.text,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      TextSpan(text: context.l10n.executionWhyNotAppTail),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // A3 / F19: reassure that any correctly-executed document is valid —
        // the PA forms are recommended, not mandatory; content controls.
        Text(
          context.l10n.executionAnyFormValid,
          style: TextStyle(
            fontSize: 12,
            color: p.textMuted, height: MhadType.leadingParagraph,
          ),
        ),
        const SizedBox(height: 24),
        _SignStep(
          n: 1,
          title: context.l10n.executionStep1Title,
          body: context.l10n.executionStep1Body,
        ),
        _SignStep(
          n: 2,
          title: context.l10n.executionStep2Title,
          body: context.l10n.executionStep2Body,
        ),
        _SignStep(
          n: 3,
          title: context.l10n.executionStep3Title,
          body: context.l10n.executionStep3Body,
          last: true,
        ),
        const SizedBox(height: 8),
        // Witness eligibility warning.
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: warnBg,
            border: Border.all(color: warnBorder),
            borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.warning_amber_rounded,
                  size: 16, color: warnText),
              const SizedBox(width: 8),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      color: warnText, height: MhadType.leadingParagraph,
                    ),
                    children: [
                      TextSpan(text: context.l10n.executionWitnessLead),
                      TextSpan(
                        text: context.l10n.executionWitnessCannot,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(
                        text: context.l10n.executionWitnessRest,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SectionLabel(context.l10n.executionInYourPacket),
        const SizedBox(height: 8),
        _PacketRow(
          icon: Icons.description_outlined,
          title: context.l10n.executionPacketMhadTitle,
          sub: context.l10n.executionPacketMhadSub,
        ),
        const SizedBox(height: 8),
        _PacketRow(
          icon: Icons.draw_outlined,
          title: context.l10n.executionPacketSignatureTitle,
          sub: context.l10n.executionPacketSignatureSub,
        ),
        const SizedBox(height: 8),
        _PacketRow(
          icon: Icons.people_outlined,
          title: context.l10n.executionPacketWitnessTitle,
          sub: context.l10n.executionPacketWitnessSub,
        ),
        const SizedBox(height: 8),
        _PacketRow(
          icon: Icons.checklist_outlined,
          title: context.l10n.executionPacketAfterTitle,
          sub: context.l10n.executionPacketAfterSub,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () =>
                context.push(AppRoutes.exportRoute(widget.directiveId)),
            icon: const Icon(Icons.visibility_outlined, size: 18),
            label: Text(context.l10n.executionPreviewPacket),
            style: FilledButton.styleFrom(
              minimumSize:
                  const Size.fromHeight(DesignTokens.buttonHeightLg),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(DesignTokens.buttonRadius),
              ),
            ),
          ),
        ),
        // The "Continue to summary" fork was removed here: the packet-ready
        // summary now follows the export screen (Sign → preview/download →
        // Continue → summary), so there's a single forward path.
        const SizedBox(height: 12),
        // Validity status (artboard WebSign) — the generated PDF is NOT a
        // legal document until it's printed and wet-signed by the principal
        // plus two qualified witnesses.
        Center(
          child: Text(
            context.l10n.executionNotYetValid,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12, letterSpacing: MhadType.trackingLabel, height: MhadType.leadingParagraph,
              color: p.textMuted,
            ),
          ),
        ),
    ];
    if (widget.embedded) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        children: [intro, const SizedBox(height: 16), ...children],
      );
    }
    // The Sign page: the help and photo intro in the side pane on a wide
    // window (ReadingPage), the steps in the reading column beside it.
    return ReadingPage(
      top: widget.top,
      intro: intro,
      introGap: 16,
      children: children,
    );
  }
}

/// One row of the numbered "how to sign" timeline. Italic serif numeral
/// in a primary-filled circle + bold step title + body. Connector line
/// painted on all but the last row, matching prototype `ScrSign` L887-902.
class _SignStep extends StatelessWidget {
  final int n;
  final String title;
  final String body;
  final bool last;
  const _SignStep({
    required this.n,
    required this.title,
    required this.body,
    this.last = false,
  });

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Numeral circle + connector
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: p.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$n',
                  style: MhadText.serifAccent(context, size: 16, color: p.onPrimary),
                ),
              ),
              if (!last)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: p.border,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20, top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: p.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body,
                    style: TextStyle(
                      fontSize: 14,
                      color: p.textMuted, height: MhadType.leadingParagraph,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PacketRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  const _PacketRow({
    required this.icon,
    required this.title,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: p.card,
        border: Border.all(color: p.border),
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
      ),
      child: Row(
        children: [
          // The 36px tinted tile the app's other lists use (a bare 16px icon
          // looked unfinished beside them — visual review).
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: p.primaryLight,
              borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
            ),
            child: Icon(icon, size: 20, color: p.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: p.text,
                  ),
                ),
                Text(
                  sub,
                  style: TextStyle(
                    fontSize: 12,
                    color: p.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
