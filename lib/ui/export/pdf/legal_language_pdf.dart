import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:pdf/widgets.dart' as pw;
import 'form_lang.dart';
import 'pdf_helpers.dart';

/// Informational "legal-language" (statutory-voice) rendering of the directive.
///
/// This is NOT the signed/valid document — the official PA Act 194 form (the
/// canonical PDF) is the authoritative directive that gets signed and used.
/// This version restates the same data in formal 20 Pa.C.S. Ch. 58 voice for
/// convenience/reference only. The prose mirrors the vetted on-screen
/// Plain⇄Legal toggle. In the reader's language ([l]; gap audit V5-C1).
List<pw.Page> buildLegalLanguagePages({
  required Directive directive,
  required List<Agent> agents,
  required AppLocalizations l,
  DraftMode draftMode = DraftMode.finalCopy,
}) {
  final primary = agents.primaryAgent;
  final alternate = agents.alternateAgent;
  final name = directive.fullName.trim().isEmpty
      ? l.pdfLegalLangNamePlaceholder
      : directive.fullName.toUpperCase();

  String agentClause(Agent a) {
    final addr = a.fullAddress.isEmpty ? l.pdfLegalLangAddressPlaceholder : a.fullAddress;
    final agentName = a.fullName.toUpperCase();
    return a.relationship.trim().isEmpty
        ? l.pdfLegalLangAgentClause(agentName, addr)
        : l.pdfLegalLangAgentClauseWithRelationship(agentName, a.relationship, addr);
  }

  final paras = <String>[
    l.pdfLegalLangIntro(name),
    l.pdfLegalLangEffective,
    if (directive.effectiveCondition.trim().isNotEmpty)
      l.pdfLegalLangCondition(directive.effectiveCondition.trim()),
    if (primary != null && primary.fullName.trim().isNotEmpty)
      l.pdfLegalLangAgent(agentClause(primary)),
    if (alternate != null && alternate.fullName.trim().isNotEmpty)
      l.pdfLegalLangAlternate(agentClause(alternate)),
    l.pdfLegalLangTermination,
    l.pdfLegalLangPreferences,
  ];

  return [
    pw.MultiPage(
      // Draft watermark applied like the form pages (audit defect #9 — this
      // path previously skipped it, so a draft printed clean).
      pageTheme: pw.PageTheme(
        pageFormat: kPageFormat,
        margin: pageMargins,
        buildBackground: keepFormLang((ctx) => draftWatermark(draftMode)),
      ),
      header: keepFormLang((_) => pageHeader(l.pdfLegalLangHeader)),
      footer: keepFormLang((_) => pageFooter(l.pdfLegalLangFooter)),
      build: keepFormLang((context) => [
        sectionHeader(l.pdfLegalLangTitle),
        pw.SizedBox(height: 6),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(8),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: kBlack, width: 0.8),
          ),
          child: pw.Text(l.pdfLegalLangNotice, style: boldStyle(fontSize: 9)),
        ),
        pw.SizedBox(height: 12),
        for (final para in paras) ...[
          pw.Text(para, style: bodyStyle()),
          pw.SizedBox(height: 12),
        ],
        pw.SizedBox(height: 8),
        pw.Text(l.pdfLegalLangFootnote, style: smallBodyStyle()),
      ]),
    ),
  ];
}
