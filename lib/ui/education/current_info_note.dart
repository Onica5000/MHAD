import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' show LaunchMode;
import 'package:mhad/data/app_data/app_data.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/ui/theme/app_theme.dart';
import 'package:mhad/utils/launch_utils.dart';

/// "Current information" under a Learn section: where today's facts differ
/// from the official 2005 booklet (app_data.json `bookletUpdates`). The
/// booklet's own text above it stays as written — the English booklet is
/// canon (user, 2026-11-29) — and this note says what has changed since, in
/// the reader's language, with when it was checked and where. A section
/// without notes shows nothing.
class CurrentInfoNote extends StatelessWidget {
  final String sectionId;

  const CurrentInfoNote({required this.sectionId, super.key});

  @override
  Widget build(BuildContext context) {
    final notes = appData.bookletUpdatesFor(sectionId);
    if (notes.isEmpty) return const SizedBox.shrink();
    final p = Theme.of(context).mhadPalette;
    final locale = Localizations.localeOf(context);
    final fg = p.onPrimaryLight;
    // Several notes can share a page; each page is linked once.
    final sources = <String>{for (final n in notes) n.source};
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: BoxDecoration(
        color: p.primaryLight,
        borderRadius: BorderRadius.circular(DesignTokens.inputRadius),
        border: Border.all(color: p.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(child: Icon(Icons.update, size: 18, color: fg)),
              const SizedBox(width: 8),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(context.l10n.learnCurrentInfoTitle,
                      style: MhadText.eyebrow(fg)),
                ),
              ),
            ],
          ),
          for (final n in notes) ...[
            const SizedBox(height: 8),
            Text(
              appData.bookletUpdateText(n, locale.languageCode),
              style: TextStyle(
                fontSize: 16,
                height: MhadType.leadingParagraph,
                color: fg,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            context.l10n.learnCurrentInfoChecked(appData.dateFactFor(
                'bookletUpdatesChecked', locale.toLanguageTag())),
            style: TextStyle(fontSize: 12, color: fg),
          ),
          Wrap(
            children: [
              for (final s in sources) _SourceLink(url: s, color: fg),
            ],
          ),
        ],
      ),
    );
  }
}

/// One source page, named by its site ("palegis.us"), opened outside the app.
class _SourceLink extends StatelessWidget {
  final String url;
  final Color color;

  const _SourceLink({required this.url, required this.color});

  @override
  Widget build(BuildContext context) {
    final site = Uri.parse(url).host.replaceFirst(RegExp(r'^www\.'), '');
    return Tooltip(
      message: context.l10n.learnCurrentInfoOpenSource(site),
      child: TextButton.icon(
        onPressed: () =>
            launchOrCopy(context, url, mode: LaunchMode.externalApplication),
        icon: Icon(Icons.open_in_new, size: 16, color: color),
        label: Text(site),
        style: TextButton.styleFrom(
          foregroundColor: color,
          padding: const EdgeInsets.symmetric(horizontal: 4),
        ),
      ),
    );
  }
}
