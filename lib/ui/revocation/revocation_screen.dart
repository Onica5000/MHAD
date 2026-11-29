import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mhad/ui/widgets/design/design_card.dart';
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/providers/app_providers.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/info_banner.dart';
import 'package:mhad/ui/widgets/design/status_pill.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:mhad/ui/widgets/design/reading_width.dart';

/// Revocation flow (v2 prototype `m-revoke`, v3 canonical PA statutory
/// wording).
///
/// Per 20 Pa.C.S. §§ 5825 (declaration) and 5839 (power of attorney):
/// revocation is effective when communicated to the attending
/// physician/provider, either by the principal or by a witness, **and only
/// while the principal has capacity**. The app records the revocation
/// locally (status → revoked); the user is responsible for actually
/// communicating it. (§ 5808 — cited here previously — is "Combining mental
/// health instruments", not revocation; corrected 2026-07-11 legal audit.)
///
/// Per Decision 26 / v3 spec: two provider lists (specific + generic
/// categories); explicit per-row notification opt-in (no batch sends).
class RevocationScreen extends ConsumerStatefulWidget {
  final int directiveId;
  const RevocationScreen({required this.directiveId, super.key});

  @override
  ConsumerState<RevocationScreen> createState() => _RevocationScreenState();
}

class _RevocationScreenState extends ConsumerState<RevocationScreen> {
  final _confirmCtrl = TextEditingController();
  final Set<String> _notifyPicked = {};
  bool _busy = false;

  static List<String> _genericNotifyCategories(BuildContext context) => [
    context.l10n.revocationNotifyPrimaryCareDoctor,
    context.l10n.revocationNotifyPsychiatristTherapist,
    context.l10n.revocationNotifyNearestHospitalEr,
    context.l10n.revocationNotifyPharmacy,
    context.l10n.revocationNotifyLocalRightsAdvocate,
  ];

  @override
  void dispose() {
    _confirmCtrl.dispose();
    super.dispose();
  }

  /// The typed confirmation word: the localized one shown in the prompt
  /// (e.g. REVOCAR in Spanish), or REVOKE. Checking only the English literal
  /// made revocation impossible in any other language.
  bool _confirmed() {
    final typed = _confirmCtrl.text.trim().toUpperCase();
    return typed == 'REVOKE' ||
        typed == context.l10n.revocationRevoke.toUpperCase();
  }

  Future<void> _revoke() async {
    if (!_confirmed()) return;
    setState(() => _busy = true);
    final repo = ref.read(directiveRepositoryProvider);
    await repo.updateStatus(widget.directiveId, DirectiveStatus.revoked);
    if (!mounted) return;
    setState(() => _busy = false);
    // Use the picked recipients in the follow-up dialog so the choice is
    // not silently discarded. Previously `_notifyPicked` was captured but
    // never read, and the snackbar promised a revocation PDF the app did
    // not yet generate — honest copy now, with a per-recipient checklist
    // the user works from.
    final picked = _notifyPicked.toList();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.revocationMarkedRevokedOnThisDevice),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.revocationPer20PaCS,
            ),
            if (picked.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(context.l10n.revocationYouPickedTheseRecipientsTo,
                  style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              for (final cat in picked) Text('• $cat'),
            ],
            const SizedBox(height: 12),
            Text(
              context.l10n.revocationContactEachRecipientYourselfCall,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.l10n.exampleTextGotIt),
          ),
        ],
      ),
    );
    if (!mounted) return;
    unawaited(Navigator.of(context).maybePop());
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      // Prototype ScrRevoke (mobile-extra.jsx L1551-1656) opens with
      // CrisisBar + a thin in-body back row, then the editorial 'Are you
      // sure?' headline. No Material AppBar.
      body: Column(children: [
        const BackLink(),
        Expanded(child: ListView(
        padding: readingPagePadding(context),
        children: [
          // Editorial 'PERMANENT ACTION' pill replaces what was the
          // AppBar's title. The 38pt 'Are you sure?' headline below
          // matches the prototype L1568 wording exactly.
          StatusPill(
            label: context.l10n.revocationPermanentAction,
            foreground: cs.onErrorContainer,
            background: cs.errorContainer,
          ),
          const SizedBox(height: 12),
          // Photo header (an open door): 'Are you sure?' + what revoking
          // means. The red PERMANENT ACTION pill above keeps the weight.
          PageHero(
            art: AppArt.flowRevocation,
            title: EditorialHeading(
                text: context.l10n.revocationAreYouSure,),
            lead: context.l10n.revocationYourDirectiveWillNoLonger,
          ),

          const SizedBox(height: 16),
          // Plain-language "how it works" steps (artboard WebRevoke) — sits
          // above the verbatim statutory statement as an actionable summary.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionLabel(context.l10n.revocationHowRevocationWorksInPa, padding: const EdgeInsets.only(bottom: 8)),
                  SizedBox(height: 12),
                  _RevokeStep(
                    n: 1,
                    text: context.l10n.revocationPutItInWritingSign,
                  ),
                  _RevokeStep(
                    n: 2,
                    text: context.l10n.revocationTellYourAgentYourProviders,
                  ),
                  _RevokeStep(
                    n: 3,
                    text: context.l10n.revocationDestroyOldCopiesOrClearly,
                    last: true,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionLabel(context.l10n.revocationStatutoryRevocationStatement, padding: const EdgeInsets.only(bottom: 8)),
                  const SizedBox(height: 6),
                  Text(
                    context.l10n.revocationThisDeclarationMayBeRevoked,
                    style: MhadText.serifAccent(context, size: 14, color: p.text, height: MhadType.leadingParagraph).copyWith(fontStyle: FontStyle.normal),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          SectionLabel(context.l10n.revocationWhoToNotifyOptIn),
          const SizedBox(height: 4),
          Text(
            context.l10n.revocationNoBatchSendsPickEach,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          // Specific list: agents + preferred doctor (loaded via repository
          // would require additional plumbing; we surface the categories the
          // user manually picks).
          // One framed list, checkbox first, like every other tick list in
          // the app (the box sat at the far right — visual review).
          DesignCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            radius: DesignTokens.inputRadius,
            hoverLift: false,
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                children: [
                  for (final (i, cat)
                      in _genericNotifyCategories(context).indexed) ...[
                    if (i > 0)
                      Divider(
                          height: 1,
                          thickness: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Theme.of(context).mhadPalette.border),
                    CheckboxListTile(
                      title: Text(cat),
                      subtitle: Text(
                        _notifyPicked.contains(cat)
                            ? context.l10n.revocationWillBeReferencedInYour
                            : context.l10n.revocationTapToInclude,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      value: _notifyPicked.contains(cat),
                      onChanged: (v) => setState(() {
                        if (v == true) {
                          _notifyPicked.add(cat);
                        } else {
                          _notifyPicked.remove(cat);
                        }
                      }),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ],
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Card(
            color: cs.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.revocationTypeRevokeToConfirm,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: cs.onErrorContainer,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _confirmCtrl,
                    decoration: InputDecoration(
                      hintText: context.l10n.revocationRevoke,
                      filled: true,
                      fillColor: cs.surface,
                      border: const OutlineInputBorder(),
                    ),
                    textCapitalization: TextCapitalization.characters,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _confirmed() && !_busy
                        ? _revoke
                        : null,
                    icon: const Icon(Icons.delete_forever_outlined),
                    label: Text(_busy ? context.l10n.revocationRevoking : context.l10n.revocationRevokeNow),
                    style: FilledButton.styleFrom(
                      backgroundColor: cs.error,
                      foregroundColor: cs.onError,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          InfoBanner(
            icon: Icons.info_outline,
            variant: InfoBannerVariant.info,
            text:
                context.l10n.revocationIfYouHaveAnyFurther,
          ),
        ],
      )),
      ]),
    );
  }
}

/// One numbered step in the "How revocation works in PA" card (artboard
/// WebRevoke) — a small primary numeral chip beside the step text.
class _RevokeStep extends StatelessWidget {
  final int n;
  final String text;
  final bool last;
  const _RevokeStep({required this.n, required this.text, this.last = false});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: p.primaryTint,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              '$n',
              style: TextStyle(
                fontFamily: kMonoFamily,
                fontFamilyFallback: kMonoFallbacks,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: p.primary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14, height: MhadType.leadingParagraph,
                  color: p.text,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
