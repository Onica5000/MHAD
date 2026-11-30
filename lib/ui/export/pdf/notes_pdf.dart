import 'package:mhad/l10n/app_localizations.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';
import 'pdf_helpers.dart';

/// Builds a printable checklist and notes page with checkboxes and blank lines,
/// in the reader's language ([l]; gap audit V5-C1).
List<pw.Page> buildNotesPages(AppLocalizations l) {
  return [
    pw.Page(
      pageFormat: kPageFormat,
      margin: pageMargins,
      build: keepFormLang((context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pageHeader(l.pdfNotesHeader),
          sectionHeader(l.pdfNotesTitle),
          pw.SizedBox(height: 8),

          // Distribution checklist
          partHeader(l.pdfNotesDistribution),
          checkRow(l.pdfNotesAgent),
          checkRow(l.pdfNotesAlternate),
          checkRow(l.pdfNotesPhysician),
          checkRow(l.pdfNotesTherapist),
          checkRow(l.pdfNotesHospital),
          checkRow(l.pdfNotesFamily),
          checkRow(l.pdfNotesFriends),
          checkRow(l.pdfNotesClergy),
          checkRow(l.pdfNotesAttorney),
          checkRow(l.pdfNotesKeptCopy),
          pw.SizedBox(height: 8),

          // Storage
          partHeader(l.pdfNotesStorage),
          checkRow(l.pdfNotesOriginalSafe),
          checkRow(l.pdfNotesAgentsKnow),
          checkRow(l.pdfNotesNotDepositBox),
          checkRow(l.pdfNotesScanned),
          checkRow(l.pdfNotesCopies),
          pw.SizedBox(height: 8),

          // Capacity letter
          partHeader(l.pdfNotesCapacity),
          checkRow(l.pdfNotesCapacityLetter),
          pw.SizedBox(height: 8),

          // Discussion
          partHeader(l.pdfNotesDiscussions),
          checkRow(l.pdfNotesDiscussedAgent),
          checkRow(l.pdfNotesDiscussedPhysician),
          checkRow(l.pdfNotesDiscussedFamily),
          pw.SizedBox(height: 8),

          // Renewal
          partHeader(l.pdfNotesRenewal),
          checkRow(l.pdfNotesCalendar),
          checkRow(l.pdfNotesReexecute),
          pw.SizedBox(height: 10),

          // Notes section with blank lines
          partHeader(l.pdfNotesPersonal),
          ...List.generate(8, (_) => pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 2),
            child: pw.Container(
              width: double.infinity,
              decoration: const pw.BoxDecoration(
                border: pw.Border(
                  bottom: pw.BorderSide(color: kDarkGrey, width: 0.3),
                ),
              ),
              height: 18,
            ),
          )),

          pw.Spacer(),
          pageFooter(l.pdfNotesHeader),
        ],
      )),
    ),
  ];
}
