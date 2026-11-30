import 'package:mhad/l10n/app_localizations.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';
import 'pdf_helpers.dart';

/// Supplementary legal-information pages: key 20 Pa.C.S. Chapter 58
/// provisions that are NOT restated in the official form itself, grouped by
/// who they matter to. Every citation verified against the statute text
/// (2026-07-11 legal audit — see docs/PDF_AUDIT_2026-07-09.md).
///
/// In the reader's language ([l]; gap audit V5-C1): this page is for the
/// person, not part of the signed form.
List<pw.Page> buildSupplementaryPages(AppLocalizations l) {
  pw.Widget item(String header, String body) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 6),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            partHeader(header),
            pw.Text(body, style: bodyStyle()),
          ],
        ),
      );

  return [
    pw.MultiPage(
      pageFormat: kPageFormat,
      margin: pageMargins,
      header: keepFormLang((ctx) => pageHeader(l.pdfSuppHeader)),
      footer: keepFormLang((ctx) => pageFooter(l.pdfSuppFooter)),
      build: keepFormLang((ctx) => [
        sectionHeader(l.pdfSuppTitle),
        pw.SizedBox(height: 6),
        pw.Text(l.pdfSuppIntro, style: bodyStyle(fontSize: 8)),
        pw.SizedBox(height: 8),

        // ── 1 · Your rights and what providers must do ─────────────────
        sectionHeader(l.pdfSuppSectionRights),
        pw.SizedBox(height: 4),
        item(l.pdfSuppComplyTitle, l.pdfSuppComplyBody),
        item(l.pdfSuppAskTitle, l.pdfSuppAskBody),
        item(l.pdfSuppEmergencyTitle, l.pdfSuppEmergencyBody),
        item(l.pdfSuppCourtTitle, l.pdfSuppCourtBody),
        pw.SizedBox(height: 4),

        // ── 2 · Your agent ─────────────────────────────────────────────
        sectionHeader(l.pdfSuppSectionAgent),
        pw.SizedBox(height: 4),
        item(l.pdfSuppDecideTitle, l.pdfSuppDecideBody),
        item(l.pdfSuppRecordsTitle, l.pdfSuppRecordsBody),
        item(l.pdfSuppLimitsTitle, l.pdfSuppLimitsBody),
        item(l.pdfSuppRemoveTitle, l.pdfSuppRemoveBody),
        item(l.pdfSuppDivorceTitle, l.pdfSuppDivorceBody),
        item(l.pdfSuppGuardianTitle, l.pdfSuppGuardianBody),
        pw.SizedBox(height: 4),

        // ── 3 · Your directive's legal force ───────────────────────────
        sectionHeader(l.pdfSuppSectionForce),
        pw.SizedBox(height: 4),
        item(l.pdfSuppConflictTitle, l.pdfSuppConflictBody),
        item(l.pdfSuppOutOfStateTitle, l.pdfSuppOutOfStateBody),
        item(l.pdfSuppTamperTitle, l.pdfSuppTamperBody),
      ]),
    ),
  ];
}
