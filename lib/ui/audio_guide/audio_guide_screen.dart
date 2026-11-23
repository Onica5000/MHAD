import 'package:mhad/data/app_data/app_data.dart' show appData;
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/utils/file_names.dart';
import 'package:flutter/material.dart';
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/page_hero.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/widgets/design/design_card.dart';
import 'package:mhad/data/audio_questionnaire_content.dart';
import 'package:mhad/ui/export/pdf/questionnaire_pdf.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/info_banner.dart';
import 'package:mhad/ui/widgets/design/section_label.dart';
import 'package:printing/printing.dart';
import 'package:mhad/ui/widgets/design/reading_width.dart';

/// The voice questionnaire, online and printable: how to record, then the
/// read-aloud script — one section per wizard step, grouped into the three
/// recordings. [form] (from `?form=` when opened for a directive) shows only
/// that form's steps, numbered as in the app.
class AudioGuideScreen extends StatelessWidget {
  const AudioGuideScreen({super.key, this.form});

  final FormType? form;

  Future<void> _printQuestionnaire(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      final bytes = await buildAudioQuestionnairePdf(l10n, form: form);
      await Printing.layoutPdf(
        onLayout: (_) async => bytes,
        name: mhadFileName([kFileNamePrefix, 'voice-questionnaire']),
      );
    } catch (e) {
      debugPrint('Audio questionnaire print failed: $e');
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.audioGuideCouldnTOpenTheQuestionnaire)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final l = context.l10n;
    final q = AudioQuestionnaire(l, form: form);
    return Scaffold(
      backgroundColor: p.scaffoldBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const BackLink(),
          Expanded(
            child: ListView(
              padding: readingPagePadding(context),
              children: [
                PageHero(
                  art: AppArt.flowAudio,
                  title: EditorialHeading(text: l.audioGuideRecordYourWishesByVoice),
                  lead: appData.ai.apiModeVisible
                      ? l.audioGuideDescribeYourWishesOutLoud
                      : l.audioGuideDescribeYourWishesOutLoudHandoff,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _printQuestionnaire(context),
                    icon: const Icon(Icons.print_outlined, size: 18),
                    label: Text(l.audioGuidePrintTheQuestionnaire),
                  ),
                ),
                const SizedBox(height: 6),
                Text(l.audioGuidePrintItToReadAloud,
                    style: TextStyle(fontSize: 12, color: p.textMuted)),
                const SizedBox(height: 20),

                // ── How to record ──
                SectionLabel(l.audioGuideHowToRecord),
                const SizedBox(height: 8),
                _tip(p, Icons.high_quality_outlined, l.audioGuideTipQualityDoesnTMatterAny),
                _tip(
                    p,
                    Icons.timer_outlined,
                    appData.ai.apiModeVisible
                        ? l.audioGuideTipKeepEachClipShortUnder
                        : l.audioGuideTipKeepEachClipShortUnderHandoff),
                _tip(p, Icons.spellcheck_outlined, l.audioGuideTipSayMedicationAndDoctorNames),
                const SizedBox(height: 12),
                InfoBanner(
                  icon: Icons.privacy_tip_outlined,
                  variant: InfoBannerVariant.warning,
                  text: appData.ai.apiModeVisible
                      ? l.audioGuideToTranscribeYourRecordingIncluding
                      : l.audioGuideToTranscribeYourRecordingIncludingHandoff,
                ),
                const SizedBox(height: 24),

                // ── The questionnaire ──
                Row(
                  children: [
                    Expanded(child: SectionLabel(q.title)),
                    TextButton.icon(
                      onPressed: () => _printQuestionnaire(context),
                      icon: const Icon(Icons.print_outlined, size: 16),
                      label: Text(l.audioGuidePrint),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(q.intro,
                    style: TextStyle(
                        fontSize: 14, height: MhadType.leadingParagraph, color: p.textMuted)),
                const SizedBox(height: 8),
                Text(q.formNote,
                    style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        height: MhadType.leadingParagraph,
                        color: p.text)),
                const SizedBox(height: 16),
                for (final part in q.parts) ...[
                  _partHeader(p, q.partTitle(part), q.partHow(part)),
                  const SizedBox(height: 8),
                  for (final s in q.sectionsIn(part)) _section(context, p, q, s),
                  const SizedBox(height: 12),
                ],

                SectionLabel(l.audioGuideWhatTheRecordingCanT),
                const SizedBox(height: 4),
                Text(l.audioGuideSetTheseInTheApp,
                    style: TextStyle(fontSize: 14, color: p.textMuted)),
                const SizedBox(height: 6),
                for (final item in q.cantDo) _bullet(p, item, muted: true),
                const SizedBox(height: 16),
                Text(q.closing,
                    style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        height: MhadType.leadingParagraph,
                        color: p.text)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _partHeader(MhadPalette p, String title, String how) => Semantics(
        header: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: p.primary)),
            const SizedBox(height: 2),
            Text(how, style: TextStyle(fontSize: 14, color: p.textMuted)),
          ],
        ),
      );

  Widget _tip(MhadPalette p, IconData icon, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 16, color: p.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text,
                  style: TextStyle(
                      fontSize: 14, height: MhadType.leadingParagraph, color: p.text)),
            ),
          ],
        ),
      );

  Widget _bullet(MhadPalette p, String text, {bool muted = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('•  ',
                style: TextStyle(fontSize: 14, color: muted ? p.textMuted : p.text)),
            Expanded(
              child: Text(text,
                  style: TextStyle(
                      fontSize: 14,
                      height: MhadType.leadingParagraph,
                      color: muted ? p.textMuted : p.text)),
            ),
          ],
        ),
      );

  Widget _section(BuildContext context, MhadPalette p, AudioQuestionnaire q, AudioQSection s) {
    final stepLabel = q.stepLabel(s);
    final formsLabel = q.formsLabel(s);
    return DesignCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      radius: DesignTokens.inputRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(s.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: p.text)),
              ),
              if (stepLabel != null) ...[
                const SizedBox(width: 8),
                Text(stepLabel.toUpperCase(),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: MhadType.trackingLabel,
                        color: p.textMuted)),
              ],
            ],
          ),
          if (formsLabel != null) ...[
            const SizedBox(height: 2),
            Text(formsLabel,
                style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: p.textMuted)),
          ],
          const SizedBox(height: 8),
          for (final prompt in s.prompts) _bullet(p, prompt.text),
          if (s.example != null) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
              ),
              child: Text(context.l10n.audioGuideExample(s.example!),
                  style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      height: MhadType.leadingParagraph,
                      color: p.textMuted)),
            ),
          ],
          if (s.note != null) ...[
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 14, color: p.textMuted),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(s.note!,
                      style: TextStyle(
                          fontSize: 12, height: MhadType.leadingParagraph, color: p.textMuted)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
