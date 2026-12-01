import 'package:mhad/utils/file_names.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/l10n/model_labels.dart';
import 'package:mhad/ui/widgets/design/design_card.dart';
import 'package:mhad/ui/widgets/design/status_views.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/utils/date_format.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/providers/app_providers.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/action_row.dart';
import 'package:mhad/ui/widgets/design/dashed_divider.dart';
import 'package:mhad/ui/widgets/design/directive_status_style.dart';
import 'package:mhad/ui/widgets/design/info_banner.dart';
import 'package:mhad/ui/widgets/design/status_pill.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:mhad/ui/widgets/design/reading_page.dart';
import 'package:mhad/ui/progress/progress_gate.dart';

/// Past directive detail (v2 prototype `m-past`).
///
/// Per v3: the "Who had a copy" share-log is PRIVATE MODE ONLY. In public
/// mode, the section shows a clear note that no history is kept. Each row
/// has a Redact control (since recipient PII is sensitive).
class PastDirectiveDetailScreen extends ConsumerWidget {
  final int directiveId;
  const PastDirectiveDetailScreen({required this.directiveId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = Theme.of(context).mhadPalette;
    final isPrivate =
        ref.watch(privacyModeNotifierProvider).isPrivate;
    final directiveAsync = ref.watch(directiveByIdProvider(directiveId));
    final back = BackLink(label: context.l10n.homePastDirectives);
    // Loading, errors and "not found" sit under the back link; a loaded
    // directive's page places it itself (ReadingPage lines it up with its
    // panes on a wide window).
    Widget underBack(Widget child) =>
        Column(children: [back, Expanded(child: child)]);

    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      // Prototype ScrPastDetail (mobile-extra.jsx L186-193) uses CrisisBar
      // compact + an in-body 'Past directives' back link, not a Material
      // AppBar.
      body: directiveAsync.when(
              loading: () => underBack(PageLoading(
                  label: context.l10n.pastDirectiveDetailLoadingThisDirective)),
              // A plain-language failure with a way forward — never the raw
              // exception text (it showed "Unable to load: <stack-ish dump>").
              error: (e, _) {
                debugPrint('Past directive $directiveId failed to load: $e');
                return underBack(Center(
                  child: EmptyState(
                    icon: Icons.error_outline,
                    title: context.l10n.wizardUnableToLoad,
                    announce: true,
                    action: Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => ref
                              .invalidate(directiveByIdProvider(directiveId)),
                          icon: const Icon(Icons.refresh),
                          label: Text(context.l10n.retry),
                        ),
                        FilledButton.icon(
                          onPressed: () => context.go(AppRoutes.home),
                          icon: const Icon(Icons.home_outlined),
                          label: Text(context.l10n.wizardBackToHome),
                        ),
                      ],
                    ),
                  ),
                ));
              },
              data: (d) {
                if (d == null) {
                  return underBack(Center(
                      child: Text(context.l10n.wizardDirectiveNotFound)));
                }
                return _Body(directive: d, isPrivate: isPrivate, top: back);
              },
            ),
    );
  }
}

class _Body extends ConsumerWidget {
  final Directive directive;
  final bool isPrivate;
  const _Body(
      {required this.directive, required this.isPrivate, required this.top});

  /// The page's back link, placed by the [ReadingPage].
  final Widget top;

  /// "Copy to a new directive": a new editable DRAFT with these answers.
  /// restoreFromSnapshot never carries over signatures, witnesses, dates or
  /// status, so the copy must be signed again (the snackbar says so). It used
  /// to be a dead row promising it would come "with the renewal flow".
  Future<void> _copyToNew(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    if (!await ensureProgressChoice()) return;
    final repo = ref.read(directiveRepositoryProvider);
    final snap = await repo.snapshotDirective(directive.id, full: true);
    if (snap.isEmpty) return;
    final id = await repo.restoreFromSnapshot(snap);
    if (!context.mounted) return;
    context.go(AppRoutes.wizardRoute(id));
    messenger.showSnackBar(SnackBar(
      content: Text(l10n.pastDirectiveDetailCopiedAsDraft),
      duration: const Duration(seconds: 7),
    ));
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final cs = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.pastDirectiveDetailDeleteFromThisDevice),
        content: Text(
          context.l10n.pastDirectiveDetailThisRemovesTheSavedDirective,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(context.l10n.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: cs.error,
              foregroundColor: cs.onError,
            ),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await ref
        .read(directiveRepositoryProvider)
        .deleteDirective(directive.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.pastDirectiveDetailDirectiveDeletedFromThisDevice)),
    );
    unawaited(Navigator.of(context).maybePop());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = directiveStatusLabel(directive.status, context.l10n);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final statusColor = directiveStatusColor(directive.status, dark: dark);

    return ReadingPage(
      top: top,
      // Editorial title — prototype uses "Directive · <YEAR>" with the
      // year in primary color. Year comes from executionDate if set,
      // otherwise createdAt as a fallback. When the user's stored name
      // is on file it goes into the subtitle line for context.
      // Photo header (a folder from an archive shelf): the title and
      // the form / signed / expires line, unchanged.
      intro: PageHero(
        above: StatusPill(
          label: status,
          foreground: statusColor,
          background: statusColor.withValues(alpha: 0.15),
        ),
        art: AppArt.flowPast,
        title: _PastDetailTitle(directive: directive),
        lead: [
          FormType.values
              .firstWhere((e) => e.name == directive.formType,
                  orElse: () => FormType.combined)
              .label(context.l10n),
          if (directive.executionDate != null)
            context.l10n.pastDirectiveSignedOn(formatShortDate(DateTime.fromMillisecondsSinceEpoch(directive.executionDate!))),
          if (directive.expirationDate != null)
            directive.status == DirectiveStatus.expired.name
                ? context.l10n.pastDirectiveExpiredOn(formatShortDate(DateTime.fromMillisecondsSinceEpoch(directive.expirationDate!)))
                : context.l10n.pastDirectiveExpiresOn(formatShortDate(DateTime.fromMillisecondsSinceEpoch(directive.expirationDate!))),
          ].join(' · '),
      ),
      introGap: 16,
      children: [
        // Editorial document-preview card — matches prototype ScrPastDetail
        // L204-231 with the FileText icon + filename + "N pages · ~X MB"
        // caption + ghost Preview button, then a 3-column dashed-divider
        // grid for Signed by / Witness 1 / Witness 2. Page count / size
        // are estimates since the PDF is generated on demand rather than
        // stored. Witnesses pull from the Witnesses table; if none are
        // recorded (e.g. directives signed under the new wet-ink-only
        // model where witness names aren't captured in-app) we render an
        // em-dash to match the prototype's "no data" treatment.
        _DocPreviewCard(directive: directive),
        const SizedBox(height: 20),
        SectionLabel(context.l10n.pastDirectiveDetailWhoHadACopy),
        const SizedBox(height: 6),
        if (!isPrivate)
          InfoBanner(
            icon: Icons.privacy_tip_outlined,
            variant: InfoBannerVariant.info,
            text:
                context.l10n.pastDirectiveDetailNoShareHistoryIsKept,
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.pastDirectiveDetailNoShareLogEntriesYet,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.l10n.pastDirectiveDetailWeDonTTrackDelivery,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(height: 16),
        SectionLabel(context.l10n.pastDirectiveDetailActions),
        const SizedBox(height: 6),
        // Editorial action rows — matches prototype ScrPastDetail L267-292.
        // Tone variants drive icon-tile color: primary for the recommended
        // "Copy to new directive" CTA, danger for "Delete from this
        // device", neutral for the rest.
        ActionRow(
          tone: ActionRowTone.primary,
          icon: Icons.swap_vert,
          title: context.l10n.pastDirectiveDetailCopyToANewDirective,
          subtitle: context.l10n.pastDirectiveDetailStartWithTheseAnswers,
          onTap: () => _copyToNew(context, ref),
        ),
        const SizedBox(height: 8),
        ActionRow(
          icon: Icons.open_in_new,
          title: context.l10n.pastDirectiveDetailOpenThePdf,
          subtitle: context.l10n.pastDirectiveDetailPrintOrSaveForYour,
          onTap: () =>
              context.push(AppRoutes.exportRoute(directive.id)),
        ),
        const SizedBox(height: 8),
        ActionRow(
          tone: ActionRowTone.danger,
          icon: Icons.delete_outline,
          title: context.l10n.pastDirectiveDetailDeleteFromThisDevice2,
          subtitle: context.l10n.pastDirectiveDetailDeleteOnlyAppCopy,
          onTap: () => _confirmDelete(context, ref),
        ),
      ],
    );
  }
}

/// Editorial "Directive · YEAR" title where the year is tinted primary.
/// Falls back to the directive's full name if no execution / created date
/// is available (e.g. an in-progress draft).
class _PastDetailTitle extends StatelessWidget {
  final Directive directive;
  const _PastDetailTitle({required this.directive});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final ts = directive.executionDate ?? directive.createdAt;
    final year = DateTime.fromMillisecondsSinceEpoch(ts).year.toString();
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: context.l10n.pastDirectiveDetailDirective),
          TextSpan(
            text: year,
            style: TextStyle(color: p.primary),
          ),
        ],
      ),
      style: EditorialHeading.styleFor(context, HeadingLevel.page),
    );
  }
}

/// Document-preview card with filename, page-count caption, ghost
/// "Preview" button, and a 3-column "Signed by / Witness 1 / Witness 2"
/// grid separated from the header by a dashed divider.
///
/// Witness data is pulled from the Witnesses table; if the directive was
/// signed under the new wet-ink-only model (no in-app witness capture),
/// those columns render an em-dash.
class _DocPreviewCard extends ConsumerWidget {
  final Directive directive;
  const _DocPreviewCard({required this.directive});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = Theme.of(context).mhadPalette;
    final principal = directive.fullName.trim().isEmpty
        ? context.l10n.assistantSenderYou
        : directive.fullName.trim().split(RegExp(r'\s+')).first;
    final filename = mhadFileName([
      kFileNamePrefix,
      directive.fullName,
      DateTime.fromMillisecondsSinceEpoch(
              directive.executionDate ?? directive.createdAt)
          .year,
    ]);

    return FutureBuilder<List<WitnessesData>>(
      // Cached via the provider so this doesn't re-query on every rebuild.
      future: ref.watch(witnessesProvider(directive.id).future),
      builder: (context, snapshot) {
        final witnesses = snapshot.data ?? const <WitnessesData>[];
        String witnessShort(int n) {
          final matches = witnesses.where((w) => w.witnessNumber == n);
          if (matches.isEmpty) return '—';
          final match = matches.first;
          if (match.fullName.trim().isEmpty) return '—';
          final parts = match.fullName.trim().split(RegExp(r'\s+'));
          if (parts.length == 1) return parts.first;
          return '${parts.first[0]}. ${parts.last}';
        }

        return DesignCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.description_outlined,
                      size: 20, color: p.textMuted),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          filename,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: p.text,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          context.l10n.pastDirectiveDetailGeneratedOnDemand6Pages,
                          style: TextStyle(
                            fontSize: 12,
                            color: p.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => context
                        .push(AppRoutes.exportRoute(directive.id)),
                    icon: const Icon(Icons.visibility_outlined, size: 14),
                    label: Text(context.l10n.wizardPreview),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      minimumSize: const Size(0, 28),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Dashed-style divider — drawn as a custom painted line
              // since Flutter has no built-in dashed Divider widget.
              DashedDivider(color: p.border),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _SigCol(label: context.l10n.pastDirectiveDetailSignedBy, value: principal)),
                  Expanded(
                      child: _SigCol(
                          label: context.l10n.pastDirectiveDetailWitness1, value: witnessShort(1))),
                  Expanded(
                      child: _SigCol(
                          label: context.l10n.pastDirectiveDetailWitness2, value: witnessShort(2))),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SigCol extends StatelessWidget {
  final String label;
  final String value;
  const _SigCol({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12, letterSpacing: MhadType.trackingLabel,
            color: p.textMuted,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: p.text,
          ),
        ),
      ],
    );
  }
}

