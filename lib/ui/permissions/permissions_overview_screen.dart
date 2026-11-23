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
import 'package:mhad/ui/widgets/design/reading_width.dart';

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
  const PermissionsOverviewScreen({super.key, this.web = kIsWeb});

  /// The web layout (tests set it; `kIsWeb` is false under flutter_test).
  final bool web;

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final l = context.l10n;
    // Copy-and-paste AI (what people see) vs the hidden API path: the API
    // path has a camera button and no paste step (every paste flow is
    // `!apiModeVisible`), so the page follows the same switch.
    final api = appData.ai.apiModeVisible;
    final osManaged = platformIsMobile
        ? l.permissionsOverviewAvailableOsManaged
        : l.permissionsOverviewNotApplicableOnThisPlatform;

    // One definition per permission. Web: never a "native app" or a "later
    // release" (only the web app exists; user, 2026-11-23); native-only
    // promises would read as claims there, so web cards carry none.
    final biometrics = _Permission(
      icon: Icons.fingerprint,
      title: web
          ? l.permissionsOverviewBiometrics
          : l.permissionsOverviewBiometricsPasscode,
      usedFor: web
          ? l.permissionsOverviewBiometricsWebUsedFor
          : l.permissionsOverviewUnlockingEncryptedOnDeviceStorage,
      promises: web ? const [] : [
        l.permissionsOverviewUsedOnlyToVerifyYour,
        l.permissionsOverviewBiometricDataNeverLeavesThe,
        l.permissionsOverviewNoBiometricDataIsSent,
        l.permissionsOverviewFallsBackToAPasscode,
      ],
      statusLine: web ? l.permissionsOverviewNotUsed : osManaged,
      inUse: !web && platformIsMobile,
    );
    final notifications = _Permission(
      icon: Icons.notifications_outlined,
      title: l.permissionsOverviewNotifications,
      usedFor: web
          ? l.permissionsOverviewNotificationsWebUsedFor
          : l.permissionsOverviewRemindingYouAboutWitnessSigning,
      promises: web ? const [] : [
        l.permissionsOverviewYouChooseWhichRemindersTo,
        l.permissionsOverviewNotificationsAreScheduledLocallyOn,
        l.permissionsOverviewNoContentPiiDirectiveText,
        l.permissionsOverviewDisablePerCategoryInDevice,
      ],
      statusLine: web ? l.permissionsOverviewNotUsed : osManaged,
      inUse: !web && platformIsMobile,
    );
    // Copy-and-paste: photos are attached in the person's own AI. The API
    // path's Autofill has a "Take a photo" button (code review, 2026-11-23).
    final camera = _Permission(
      icon: Icons.camera_alt_outlined,
      title: l.permissionsOverviewCamera,
      usedFor: web
          ? (api
              ? l.permissionsOverviewCameraApiUsedFor
              : l.permissionsOverviewCameraWebUsedFor)
          : l.permissionsOverviewSnappingAPhotoOfYour,
      promises: web ? const [] : [
        l.permissionsOverviewPhotoIsSentToAi,
        l.permissionsOverviewPhotoIsDiscardedRightAfter,
        l.permissionsOverviewNothingIsSavedToYour,
        l.permissionsOverviewYouReviewEveryFieldBefore,
      ],
      statusLine: web
          ? (api
              ? l.permissionsOverviewCameraApiStatus
              : l.permissionsOverviewNotUsed)
          : l.permissionsOverviewNotYetWiredFeatureIn,
      inUse: web && api,
    );
    // The web app's dictation (voice_record_overlay) uses the browser's own
    // speech service — what the privacy policy says.
    final microphone = _Permission(
      icon: Icons.mic_outlined,
      title: l.permissionsOverviewMicrophone,
      usedFor: web
          ? l.permissionsOverviewMicWebUsedFor
          : l.permissionsOverviewSpeakingLongFormAnswersE,
      promises: web
          ? [
              l.permissionsOverviewMicWebAsksFirst,
              l.permissionsOverviewMicWebSpeechService,
              l.permissionsOverviewMicWebNothingKept,
              if (api) l.permissionsOverviewMicApiNote,
            ]
          : [
              l.permissionsOverviewAudioIsProcessedOnDevice,
              l.permissionsOverviewIfSentToAiFor,
              l.permissionsOverviewTranscriptStaysInYourSession,
              l.permissionsOverviewToggleOffAtAnyTime,
            ],
      statusLine: web
          ? l.permissionsOverviewMicWebStatus
          : l.permissionsOverviewNotYetWiredFeatureIn,
      inUse: web,
    );
    final contacts = _Permission(
      icon: Icons.contacts_outlined,
      title: l.permissionsOverviewContacts,
      usedFor: web
          ? l.permissionsOverviewContactsWebUsedFor
          : l.permissionsOverviewPickingAnAgentOrWitness,
      promises: web ? const [] : [
        l.permissionsOverviewWeNeverUploadYourContacts,
        l.permissionsOverviewSearchRunsLocallyOnThis,
        l.permissionsOverviewOnlyTheContactYouPick,
        l.permissionsOverviewYouCanRevokeAccessIn,
      ],
      statusLine: web
          ? l.permissionsOverviewNotUsed
          : l.permissionsOverviewNotYetWiredFeatureIn,
      inUse: false,
    );
    // "Paste the answer" reads the clipboard; Chrome / Edge ask first,
    // Firefox / Safari confirm the paste (code review, 2026-11-23).
    final clipboard = _Permission(
      icon: Icons.content_paste_outlined,
      title: l.permissionsOverviewClipboard,
      usedFor: l.permissionsOverviewClipboardWebUsedFor,
      promises: [
        l.permissionsOverviewClipboardOnlyOnTap,
        l.permissionsOverviewClipboardCleared,
        l.permissionsOverviewClipboardByHand,
      ],
      statusLine: l.permissionsOverviewClipboardStatus,
      inUse: true,
    );

    // Web: what PA MHAD asks for first (the intro names them), then ONE card
    // for everything it never uses — four separate "Not used" cards were most
    // of the page (2026-11-23). Other builds keep a card per permission.
    final List<_Permission> cards;
    final List<_Permission> notUsed;
    if (web) {
      cards = [microphone, if (api) camera else clipboard];
      notUsed = [biometrics, notifications, if (!api) camera, contacts];
    } else {
      cards = [biometrics, notifications, camera, microphone, contacts];
      notUsed = const [];
    }

    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      // Prototype ScrPermission (mobile-extra2.jsx L114-200) uses CrisisBar
      // + in-body back chevron. The 'Only what we need.' 30pt editorial
      // owns the header in the body.
      body: Column(children: [
        const BackLink(),
        Expanded(child: ListView(
        padding: readingPagePadding(context),
        children: [
          PageHero(
            art: AppArt.miscPrivacy,
            eyebrow: l.permissionsOverviewWhatThisAppMayAsk,
            title: EditorialHeading(
              text: l.permissionsOverviewOnlyWhatWeNeed,
            ),
            lead: web
                ? (api
                    ? l.permissionsOverviewWebIntroApi
                    : l.permissionsOverviewWebIntro)
                : l.permissionsOverviewPaMhadRequestsSystemPermissions,
          ),
          const SizedBox(height: 20),
          for (final (i, c) in cards.indexed) ...[
            if (i > 0) const SizedBox(height: 12),
            _PermissionCard(
              icon: c.icon,
              title: c.title,
              usedFor: c.usedFor,
              promises: c.promises,
              statusLine: c.statusLine,
              statusOk: c.inUse,
            ),
          ],
          if (notUsed.isNotEmpty) ...[
            const SizedBox(height: 12),
            _NotUsedCard(items: notUsed),
          ],
          const SizedBox(height: 20),
          InfoBanner(
            icon: Icons.settings_outlined,
            variant: InfoBannerVariant.info,
            text: web
                ? l.permissionsOverviewManagedByBrowser
                : l.permissionsOverviewPermissionsAreManagedByYour,
          ),
          const SizedBox(height: 12),
          InfoBanner(
            icon: Icons.shield_outlined,
            variant: InfoBannerVariant.success,
            text: l.permissionsOverviewNoAnalyticsNoTrackingPixels,
          ),
        ],
      )),
      ]),
    );
  }
}

/// One permission: what it's for, the promises, and whether PA MHAD uses it.
class _Permission {
  const _Permission({
    required this.icon,
    required this.title,
    required this.usedFor,
    required this.promises,
    required this.statusLine,
    required this.inUse,
  });

  final IconData icon;
  final String title;
  final String usedFor;
  final List<String> promises;
  final String statusLine;
  final bool inUse;
}

/// Web: every permission PA MHAD never asks for, in one card — each with
/// what happens instead (your own AI, typing the details, the passphrase).
class _NotUsedCard extends StatelessWidget {
  const _NotUsedCard({required this.items});

  final List<_Permission> items;

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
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
                child: Icon(Icons.block, size: 22, color: p.onPrimaryLight),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.permissionsOverviewNotUsed,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: p.text,
                  ),
                ),
              ),
            ],
          ),
          for (final item in items) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1, thickness: 1, color: p.border),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Same 44px column as the header's icon, so the names line
                // up with the title.
                SizedBox(
                  width: 44,
                  child: Icon(item.icon, size: 22, color: p.textMuted),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: p.text,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.usedFor,
                        style: TextStyle(
                          fontSize: 14,
                          color: p.text,
                          height: MhadType.leadingParagraph,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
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
