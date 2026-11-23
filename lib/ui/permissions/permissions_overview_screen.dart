import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mhad/data/app_data/app_data.dart' show appData;
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/widgets/design/design_card.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/info_banner.dart';
import 'package:mhad/utils/platform_utils.dart';

/// In-app privacy & permissions overview.
///
/// The OS-native permission dialog the prototype shows (`ScrPermission`,
/// mobile-extra2.jsx L114-200) is shipped by iOS / Android, not by Flutter
/// — we can't customize it. What we CAN build, and what the user actually
/// benefits from, is a plain-language explainer of which permissions this
/// app may request, why, and how to manage them in device Settings.
///
/// Each permission row carries:
///   - the prototype's "What we use it for" 4-check list pattern
///   - a clear "We never upload / We discard right after / Nothing stored"
///     transparency block
///   - a "Status" hint (best-effort static, since plugging the actual
///     permission_handler in is deferred to a later batch)
///
/// Reachable from Settings → AI & Privacy → "Privacy & permissions".
class PermissionsOverviewScreen extends StatelessWidget {
  const PermissionsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      // Prototype ScrPermission (mobile-extra2.jsx L114-200) uses CrisisBar
      // + in-body back chevron. The 'Only what we need.' 30pt editorial
      // owns the header in the body.
      body: Column(children: [
        const BackLink(),
        Expanded(child: ListView(
        padding: DesignTokens.pagePadding,
        children: [
          PageHero(
            art: AppArt.miscPrivacy,
            eyebrow: context.l10n.permissionsOverviewWhatThisAppMayAsk,
            title: EditorialHeading(
              text: context.l10n.permissionsOverviewOnlyWhatWeNeed,
            ),
            lead: kIsWeb
                ? context.l10n.permissionsOverviewWebIntro
                : context.l10n.permissionsOverviewPaMhadRequestsSystemPermissions,
          ),
          const SizedBox(height: 20),
          _PermissionCard(
            icon: Icons.fingerprint,
            title: kIsWeb
                ? context.l10n.permissionsOverviewBiometrics
                : context.l10n.permissionsOverviewBiometricsPasscode,
            // Web: what PA MHAD does and doesn't do — never a "native app" or a
            // "later release" (only the web app exists; user, 2026-11-23).
            usedFor: kIsWeb
                ? context.l10n.permissionsOverviewBiometricsWebUsedFor
                : context.l10n.permissionsOverviewUnlockingEncryptedOnDeviceStorage,
            // Native-only promises would read as claims on the web.
            promises: kIsWeb ? const <String>[] : [
              context.l10n.permissionsOverviewUsedOnlyToVerifyYour,
              context.l10n.permissionsOverviewBiometricDataNeverLeavesThe,
              context.l10n.permissionsOverviewNoBiometricDataIsSent,
              context.l10n.permissionsOverviewFallsBackToAPasscode,
            ],
            statusLine: kIsWeb
                ? context.l10n.permissionsOverviewNotUsed
                : platformIsMobile
                    ? context.l10n.permissionsOverviewAvailableOsManaged
                    : context.l10n.permissionsOverviewNotApplicableOnThisPlatform,
            statusOk: !kIsWeb && platformIsMobile,
          ),
          const SizedBox(height: 12),
          _PermissionCard(
            icon: Icons.notifications_outlined,
            title: context.l10n.permissionsOverviewNotifications,
            usedFor: kIsWeb
                ? context.l10n.permissionsOverviewNotificationsWebUsedFor
                : context.l10n.permissionsOverviewRemindingYouAboutWitnessSigning,
            promises: kIsWeb ? const <String>[] : [
              context.l10n.permissionsOverviewYouChooseWhichRemindersTo,
              context.l10n.permissionsOverviewNotificationsAreScheduledLocallyOn,
              context.l10n.permissionsOverviewNoContentPiiDirectiveText,
              context.l10n.permissionsOverviewDisablePerCategoryInDevice,
            ],
            statusLine: kIsWeb
                ? context.l10n.permissionsOverviewNotUsed
                : platformIsMobile
                    ? context.l10n.permissionsOverviewAvailableOsManaged
                    : context.l10n.permissionsOverviewNotApplicableOnThisPlatform,
            statusOk: !kIsWeb && platformIsMobile,
          ),
          const SizedBox(height: 12),
          _PermissionCard(
            icon: Icons.camera_alt_outlined,
            title: context.l10n.permissionsOverviewCamera,
            // Copy-and-paste AI (what people see): PA MHAD never uses the
            // camera — photos are attached in the person's own AI. If the
            // hidden API path is shown again, Autofill has a "Take a photo"
            // button, and the card says so (code review, 2026-11-23).
            usedFor: kIsWeb
                ? (appData.ai.apiModeVisible
                    ? context.l10n.permissionsOverviewCameraApiUsedFor
                    : context.l10n.permissionsOverviewCameraWebUsedFor)
                : context.l10n.permissionsOverviewSnappingAPhotoOfYour,
            promises: kIsWeb ? const <String>[] : [
              context.l10n.permissionsOverviewPhotoIsSentToAi,
              context.l10n.permissionsOverviewPhotoIsDiscardedRightAfter,
              context.l10n.permissionsOverviewNothingIsSavedToYour,
              context.l10n.permissionsOverviewYouReviewEveryFieldBefore,
            ],
            statusLine: kIsWeb
                ? (appData.ai.apiModeVisible
                    ? context.l10n.permissionsOverviewCameraApiStatus
                    : context.l10n.permissionsOverviewNotUsed)
                : context.l10n.permissionsOverviewNotYetWiredFeatureIn,
            statusOk: kIsWeb && appData.ai.apiModeVisible,
          ),
          const SizedBox(height: 12),
          _PermissionCard(
            icon: Icons.mic_outlined,
            title: context.l10n.permissionsOverviewMicrophone,
            // The web app's dictation (voice_record_overlay) uses the
            // browser's own speech service — what the privacy policy says.
            usedFor: kIsWeb
                ? context.l10n.permissionsOverviewMicWebUsedFor
                : context.l10n.permissionsOverviewSpeakingLongFormAnswersE,
            promises: kIsWeb
                ? [
                    context.l10n.permissionsOverviewMicWebAsksFirst,
                    context.l10n.permissionsOverviewMicWebSpeechService,
                    context.l10n.permissionsOverviewMicWebNothingKept,
                    if (appData.ai.apiModeVisible)
                      context.l10n.permissionsOverviewMicApiNote,
                  ]
                : [
                    context.l10n.permissionsOverviewAudioIsProcessedOnDevice,
                    context.l10n.permissionsOverviewIfSentToAiFor,
                    context.l10n.permissionsOverviewTranscriptStaysInYourSession,
                    context.l10n.permissionsOverviewToggleOffAtAnyTime,
                  ],
            statusLine: kIsWeb
                ? context.l10n.permissionsOverviewMicWebStatus
                : context.l10n.permissionsOverviewNotYetWiredFeatureIn,
            statusOk: kIsWeb,
          ),
          const SizedBox(height: 12),
          _PermissionCard(
            icon: Icons.contacts_outlined,
            title: context.l10n.permissionsOverviewContacts,
            usedFor: kIsWeb
                ? context.l10n.permissionsOverviewContactsWebUsedFor
                : context.l10n.permissionsOverviewPickingAnAgentOrWitness,
            promises: kIsWeb ? const <String>[] : [
              context.l10n.permissionsOverviewWeNeverUploadYourContacts,
              context.l10n.permissionsOverviewSearchRunsLocallyOnThis,
              context.l10n.permissionsOverviewOnlyTheContactYouPick,
              context.l10n.permissionsOverviewYouCanRevokeAccessIn,
            ],
            statusLine: kIsWeb
                ? context.l10n.permissionsOverviewNotUsed
                : context.l10n.permissionsOverviewNotYetWiredFeatureIn,
            statusOk: false,
          ),
          // "Paste the answer" reads the clipboard; Chrome / Edge ask first,
          // Firefox / Safari confirm the paste (code review, 2026-11-23).
          if (kIsWeb) ...[
            const SizedBox(height: 12),
            _PermissionCard(
              icon: Icons.content_paste_outlined,
              title: context.l10n.permissionsOverviewClipboard,
              usedFor: context.l10n.permissionsOverviewClipboardWebUsedFor,
              promises: [
                context.l10n.permissionsOverviewClipboardOnlyOnTap,
                context.l10n.permissionsOverviewClipboardCleared,
                context.l10n.permissionsOverviewClipboardByHand,
              ],
              statusLine: context.l10n.permissionsOverviewClipboardStatus,
              statusOk: true,
            ),
          ],
          const SizedBox(height: 20),
          InfoBanner(
            icon: Icons.settings_outlined,
            variant: InfoBannerVariant.info,
            text: kIsWeb
                ? context.l10n.permissionsOverviewManagedByBrowser
                : context.l10n.permissionsOverviewPermissionsAreManagedByYour,
          ),
          const SizedBox(height: 12),
          InfoBanner(
            icon: Icons.shield_outlined,
            variant: InfoBannerVariant.success,
            text:
                context.l10n.permissionsOverviewNoAnalyticsNoTrackingPixels,
          ),
        ],
      )),
      ]),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String usedFor;
  final List<String> promises;
  final String statusLine;
  final bool statusOk;

  const _PermissionCard({
    required this.icon,
    required this.title,
    required this.usedFor,
    required this.promises,
    required this.statusLine,
    required this.statusOk,
  });

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final okText =
        dark ? SemanticColors.successTextDark : SemanticColors.successTextLight;
    final mutedText = p.textMuted;
    final statusColor = statusOk ? okText : mutedText;

    return DesignCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: p.primaryLight,
                  borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 22, color: p.onPrimaryLight),
              ),
              const SizedBox(width: 12),
              Expanded(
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
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            statusLine,
                            style: TextStyle(
                              fontSize: 12, letterSpacing: MhadType.trackingLabel,
                              color: statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            usedFor,
            style: TextStyle(
              fontSize: 14,
              color: p.text, height: MhadType.leadingParagraph,
            ),
          ),
          // Promises block — the prototype's "What we use it for" 4-check list.
          // Only when it has lines: on the web the native-only cards have none,
          // and an empty box showed as a stray pale circle (visual review).
          if (promises.isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: p.surface,
              borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final line in promises)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check, size: 13, color: okText),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            line,
                            style: TextStyle(
                              fontSize: 12, height: MhadType.leadingParagraph,
                              color: p.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          ],
        ],
      ),
    );
  }
}
