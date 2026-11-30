import 'package:flutter/material.dart';
import 'package:mhad/ui/education/current_info_note.dart';
import 'package:mhad/ui/education/learn_links.dart';
import 'package:mhad/ui/ai/ai_step_helper.dart' show showAiSheet;
import 'package:mhad/ui/ai/ai_question_handoff.dart';
import 'package:mhad/ai/gemini_api_assistant.dart';
import 'package:mhad/ai/handoff/ai_handoff_data.dart';
import 'package:mhad/ui/widgets/design/back_link.dart';
import 'package:mhad/ui/widgets/design/editorial_heading.dart';
import 'package:mhad/ui/widgets/design/pills.dart';
import 'package:mhad/ui/widgets/rich_content_text.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/data/app_data/app_data.dart';
import 'package:mhad/data/educational_content.dart';
import 'package:mhad/ui/router.dart';
import 'package:mhad/ui/theme/app_art.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/ui/widgets/design/art_image.dart';
import 'package:mhad/ui/widgets/design/reading_width.dart';

/// The ONE article-detail screen for [EducationSection]s (2026-07-11 UX
/// audit C4). Previously the same content rendered through two different
/// screens depending on entry path — the editorial `_SectionDetailRoute`
/// (grid tiles, search) vs a plain Material `_SectionDetailScreen`
/// (Browse-by-topic rows). This merges them: editorial layout (source
/// line, serif headline, Try-it CTA) plus the P&A contact footer the
/// Material variant carried.
class ArticleDetailScreen extends StatelessWidget {
  final EducationSection section;

  /// The article's AI help in a sheet: three questions about it, the
  /// question box and the copy-and-paste card; the AI is told which article
  /// the person is reading (ai_handoff.json "articleContext").
  void _askAboutArticle(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final articleLine = AiHandoffData.instance
        .text(lang, 'articleContext')
        .replaceAll('{title}', section.title);
    final t = Theme.of(context).textTheme;
    showAiSheet(
      context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.learnAskAiTitle, style: t.titleMedium),
          const SizedBox(height: 4),
          Text(section.title, style: t.bodySmall),
          const SizedBox(height: 16),
          AiQuestionHandoff(
            suggestions: [
              context.l10n.articleAskAiQ1,
              context.l10n.articleAskAiQ2,
              context.l10n.articleAskAiQ3,
            ],
            ref: 'learn',
            panelTitle: context.l10n.askAiPanelTitle,
            panelSubtitle: context.l10n.askAiPanelSubtitle,
            // The article's own title leads the relevance, so its text is in.
            instructions: (q) => '${LlmAssistant.systemPromptFor(null,
                question: '${section.title} $q',
                referenceBudget: LlmAssistant.handoffReferenceChars)}\n'
                '$articleLine',
          ),
        ],
      ),
    );
  }
  const ArticleDetailScreen({required this.section, super.key});

  /// Another article (a related one, or a glossary entry) on top.
  void _open(BuildContext context, EducationSection target) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ArticleDetailScreen(section: target),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final terms = glossaryTermsIn(section, all: learnSections(context));
    final related = relatedSections(section, all: learnSections(context));
    final source = section.category == EducationCategory.supplementary
        ? context.l10n.educationSourceBeyondBooklet
        : context.l10n.educationSourceOfficialBooklet;
    // A translated article says so (the booklet itself is in English).
    final translated = EducationalContent.isTranslated(
        Localizations.localeOf(context).languageCode);
    return Scaffold(
      // The reading column (kReadingMaxWidth): the article is pushed over
      // Learn's FILL layout, so it centres itself — with the padding, not a
      // box, so the scrollbar stays at the window edge — and hands the same
      // inset to "‹ Back", which now lines up with the text.
      body: LayoutBuilder(
        builder: (context, box) {
          final inset = readingInsetFor(box.maxWidth);
          final side = DesignTokens.pageGutter + inset;
          return ReadingInset(
            inset: inset,
            child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const BackLink(),
          Expanded(
            child: ListView(
        padding: EdgeInsets.fromLTRB(side, 20, side, 32),
        children: [
          // Category photo header (one definition: EducationCategoryArt).
          ArtImage(
            section.category.art,
            height: 180,
            expand: true,
            radius: DesignTokens.radiusLg,
          ),
          const SizedBox(height: 20),
          // Source line (artboard WebArticle) + reading time.
          Text(
            [
              source,
              if (translated)
                context.l10n.educationSourceTranslated.toUpperCase(),
              context.l10n
                  .readingTimeMinutes(readingMinutes(section.content))
                  .toUpperCase(),
            ].join(' · '),
            style: TextStyle(
              fontSize: 12, letterSpacing: MhadType.trackingLabel,
              fontWeight: FontWeight.w700,
              color: p.textMuted,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            section.title,
            style: EditorialHeading.styleFor(context, HeadingLevel.page),
          ),
          const SizedBox(height: 12),
          // Real bold + indented lists instead of raw `**` markers.
          RichContentText(
            section.content,
            style: const TextStyle(
              fontSize: 16, height: MhadType.leadingParagraph,
            ),
          ),
          // Today's facts where they differ from the 2005 booklet; the
          // booklet's text above stays as written (it is canon).
          CurrentInfoNote(sectionId: section.id),
          const SizedBox(height: 24),
          // Glossary words this article uses: tap one for its meaning.
          if (terms.isNotEmpty) ...[
            Text(context.l10n.learnWordsUsedHere, style: MhadText.eyebrow(p.textMuted)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final g in terms)
                  ActionPill(
                    icon: Icons.menu_book_outlined,
                    label: glossaryMatchTerms(g.title).first,
                    tooltip: context.l10n
                        .learnShowMeaning(glossaryMatchTerms(g.title).first),
                    onPressed: () => showGlossaryTerm(context, g,
                        onOpen: (e) => _open(context, e)),
                  ),
              ],
            ),
            const SizedBox(height: 24),
          ],
          // Keep reading: the nearest articles in the booklet's order.
          if (related.isNotEmpty) ...[
            Text(context.l10n.learnRelatedReading, style: MhadText.eyebrow(p.textMuted)),
            const SizedBox(height: 8),
            for (final r in related)
              _RelatedRow(section: r, onTap: () => _open(context, r)),
            const SizedBox(height: 24),
          ],
          // Ask AI about this article (copy-and-paste handoff) — on phones
          // too, where Learn had no AI entry before. API path hidden only;
          // with it shown, Learn's chat panel covers this.
          if (!appData.ai.apiModeVisible) ...[
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: () => _askAboutArticle(context),
                icon: const Icon(Icons.auto_awesome, size: 18),
                label: Text(context.l10n.articleAskAiButton),
              ),
            ),
            const SizedBox(height: 24),
          ],
          // "TRY IT — Ready to write yours?" inline CTA (artboard WebArticle).
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: p.primaryTint,
              border: Border.all(color: p.primaryLight),
              borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.educationArticleDetailTryIt,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700, letterSpacing: MhadType.trackingLabel,
                    color: p.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.l10n.educationArticleDetailReadyToWriteYours,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: p.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.educationArticleDetailTheGuidedWizardTakesAbout,
                  style: TextStyle(
                    fontSize: 14, height: MhadType.leadingParagraph,
                    color: p.textMuted,
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  // Close this article, then start the new-directive flow.
                  // (The detail route is pushed imperatively, so pop first —
                  // same pattern as the snap-to-fill → AI-setup hop.)
                  onPressed: () {
                    Navigator.of(context).pop();
                    appRouter.go(AppRoutes.home);
                  },
                  icon: const Icon(Icons.arrow_forward, size: 16),
                  label: Text(context.l10n.educationArticleDetailStartMyDirective),
                  style: FilledButton.styleFrom(
                    iconAlignment: IconAlignment.end,
                  ),
                ),
              ],
            ),
          ),
          // Advocacy contact footer (carried over from the retired Material
          // detail screen).
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 8),
          Text(
            context.l10n.questionsContactOrg(
                appData.nameOf('paProtectionAdvocacy'),
                appData.phoneOf('paProtectionAdvocacy')),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 24),
        ],
            ),
          ),
        ],
            ),
          );
        },
      ),
    );
  }
}

/// One "Related reading" row: title and a two-line preview.
class _RelatedRow extends StatelessWidget {
  final EducationSection section;
  final VoidCallback onTap;
  const _RelatedRow({required this.section, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).mhadPalette;
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: p.card,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: p.border),
          borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(section.title, style: t.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        plainExcerpt(section.content, maxChars: 110),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: t.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, color: p.textMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
