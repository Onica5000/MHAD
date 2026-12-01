import 'package:flutter/material.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/utils/date_format.dart';

/// Prototype `ScrHome` active-directive hero card. Shows the most-recent
/// draft directive with form type, last-edited stamp, progress bar, and a
/// "Continue where you left off" CTA pointing at the wizard route.
///
/// Pure visual addition — does not replace the per-directive cards below.
class ActiveDirectiveHero extends StatelessWidget {
  final Directive directive;
  const ActiveDirectiveHero({required this.directive, super.key});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final formType = FormType.values.firstWhere(
      (e) => e.name == directive.formType,
      orElse: () => FormType.combined,
    );
    final totalSteps = formType.steps.length;
    final currentStep =
        (directive.lastStepIndex + 1).clamp(1, totalSteps);
    final pct = (currentStep / totalSteps).clamp(0.0, 1.0);
    final pctLabel = context.l10n.homeHeroPercentComplete((pct * 100).round());
    final remaining = totalSteps - currentStep;
    final remainingLabel = remaining <= 0
        ? context.l10n.homeHeroReadyToReviewSign
        : context.l10n.homeHeroMoreSteps(remaining);
    final updated = DateTime.fromMillisecondsSinceEpoch(directive.updatedAt);
    final lastEdited = relativeTime(updated, l10n: context.l10n);
    final formLabel = switch (formType) {
      FormType.combined => context.l10n.eduBrowseCombinedForm,
      FormType.declaration => context.l10n.quizLegendDeclaration,
      FormType.poa => context.l10n.formTypeShortPoa,
    };
    final headline = directive.fullName.trim().isNotEmpty
        ? context.l10n.homeHeroNamedMhad(directive.fullName.split(' ').first)
        : context.l10n.homeHeroYourMhad;

    return Semantics(
      button: true,
      label:
          context.l10n.homeDirectiveHeroContinueYourLastEdited(formLabel, pctLabel, lastEdited),
      child: Material(
        color: p.primary,
        borderRadius: BorderRadius.circular(DesignTokens.cardRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () =>
              context.go(AppRoutes.wizardRoute(directive.id)),
          child: Stack(
            children: [
              // Decorative oversized italic numeral matching the prototype.
              Positioned(
                right: -10,
                top: -28,
                child: Text(
                  '$currentStep',
                  style: MhadText.serifAccent(context, size: 180, color: p.onPrimary.withValues(alpha: 0.10), height: 1),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: p.onPrimary.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(DesignTokens.chipRadius),
                          ),
                          child: Text(
                            context.l10n.homeDirectiveHeroDraft,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: p.onPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          context.l10n.homeDirectiveHeroStepOf(currentStep, totalSteps),
                          style: TextStyle(
                            fontSize: 12,
                            color: p.onPrimary.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      headline,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700, letterSpacing: MhadType.trackingTitle,
                        color: p.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.homeDirectiveHeroLastEdited(formLabel, lastEdited),
                      style: TextStyle(
                        fontSize: 14, height: MhadType.leadingParagraph,
                        color: p.onPrimary.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(DesignTokens.chipRadius),
                      // The card's label already says how far along it is;
                      // the bar's own value made screen readers announce the
                      // whole card as a progress bar instead of a button.
                      child: SizedBox(
                        height: 4,
                        child: ExcludeSemantics(
                          child: LinearProgressIndicator(
                            value: pct,
                            backgroundColor:
                                p.onPrimary.withValues(alpha: 0.20),
                            valueColor:
                                AlwaysStoppedAnimation(p.onPrimary),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            pctLabel,
                            style: TextStyle(
                              fontSize: 12,
                              color:
                                  p.onPrimary.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                        Text(
                          remainingLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: p.onPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 40,
                      child: FilledButton.icon(
                        onPressed: () => context
                            .go(AppRoutes.wizardRoute(directive.id)),
                        icon: Icon(Icons.arrow_forward,
                            size: 16, color: p.primaryDark),
                        label: Text(
                          context.l10n.homeDirectiveHeroContinueWhereYouLeftOff,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: p.primaryDark,
                          ),
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          iconAlignment: IconAlignment.end,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
