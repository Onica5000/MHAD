/// Generates a credit-card-sized (3.375" x 2.125") printable wallet card
/// matching the official PA MHAD booklet front-page card format.
library;

import 'dart:typed_data';

import 'package:mhad/data/app_data/app_data.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';
import 'pdf_helpers.dart';
import 'pdf_theme.dart';

/// Credit-card dimensions: 3.375 x 2.125 inches at 72 DPI.
const _cardWidth = 3.375 * PdfPageFormat.inch;
const _cardHeight = 2.125 * PdfPageFormat.inch;

const _cardFormat = PdfPageFormat(_cardWidth, _cardHeight);

/// Generates a single-page wallet-card PDF from directive data.
///
/// Matches the official PA MHAD booklet cover card:
/// "I, [name], have executed an advance directive..."
///
/// The card is read by hospital staff, so the person picks its language
/// (owner, 2026-11-30: both options): [lang] English (the booklet's own card
/// text) or Spanish (translated with docs/SPANISH_STYLE.md terms). Names and
/// phone numbers stay as written.
class WalletCardGenerator {
  const WalletCardGenerator();

  Future<Uint8List> generate({
    required Directive directive,
    required List<Agent> agents,
    FormLang lang = FormLang.en,
  }) async {
    final theme = await loadEditorialTheme();
    return inPersonLang(lang, () => _build(directive, agents, theme));
  }

  Future<Uint8List> _build(
      Directive directive, List<Agent> agents, pw.ThemeData? theme) {
    final pdf = pw.Document(
      title: tr('PA MHAD Wallet Card', 'Tarjeta de billetera de la DASM de PA'),
      author: directive.fullName,
      subject: tr('PA Mental Health Advance Directive — Wallet Card',
          'Directiva Anticipada de Salud Mental de PA — tarjeta de billetera'),
      // Same embedded editorial typefaces as the forms (audit defect #10 —
      // the card previously always fell back to Helvetica).
      theme: theme,
    );

    final primaryAgent = agents.primaryAgent;
    final agentPhone = primaryAgent?.bestPhone ?? '';

    // Format phone for display: xxx-xxx-xxxx
    final phoneDisplay = agentPhone.isNotEmpty
        ? agentPhone
        : '___-___-____';
    final agentName = primaryAgent?.fullName ?? '________________________';
    final principal = directive.fullName.isNotEmpty
        ? directive.fullName
        : '_____________________';
    // The official card's advocacy sentence with the organization's current
    // name (user, 2026-11-29); name and number come from the contacts.
    final advocacy = appData.nameOf('paProtectionAdvocacy');
    final advocacyPhone = appData.phoneOf('paProtectionAdvocacy');

    pdf.addPage(
      pw.Page(
        pageFormat: _cardFormat,
        margin: const pw.EdgeInsets.all(6),
        build: keepFormLang((pw.Context context) {
          return pw.Container(
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: kTeal, width: 1.5),
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
            ),
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Header
                pw.Container(
                  width: double.infinity,
                  color: kTeal,
                  padding: const pw.EdgeInsets.symmetric(
                      horizontal: 6, vertical: 3),
                  child: pw.Center(
                    child: pw.Text(
                      tr('MENTAL HEALTH ADVANCE DIRECTIVE',
                          'DIRECTIVA ANTICIPADA DE SALUD MENTAL'),
                      style: pw.TextStyle(
                        fontSize: 7,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.white,
                      ),
                    ),
                  ),
                ),
                pw.SizedBox(height: 4),

                // Official card text matching the PA MHAD booklet
                pw.Text(
                  tr(
                      'I, $principal, have executed an advance directive '
                          'specifying my decisions about my mental health care.',
                      'Yo, $principal, he firmado una directiva anticipada '
                          'que indica mis decisiones sobre mi atención de '
                          'salud mental.'),
                  style: pw.TextStyle(fontSize: 6.5, height: 1.3),
                ),
                pw.SizedBox(height: 3),

                pw.Text(
                  tr('My Mental Health Care Agent is $agentName.',
                      'Mi agente de atención de salud mental es $agentName.'),
                  style: pw.TextStyle(
                      fontSize: 6.5,
                      fontWeight: pw.FontWeight.bold,
                      height: 1.3),
                ),
                pw.SizedBox(height: 2),

                pw.Text(
                  tr(
                      'If I am hospitalized, my Agent should be immediately '
                          'contacted at $phoneDisplay.',
                      'Si me hospitalizan, deben comunicarse de inmediato con '
                          'mi agente al $phoneDisplay.'),
                  style: pw.TextStyle(fontSize: 6.5, height: 1.3),
                ),

                pw.Spacer(),

                // Advocacy contact (see [advocacy]).
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.symmetric(vertical: 2),
                  child: pw.Text(
                    tr(
                        'If the hospital has questions about its legal '
                            'responsibilities to honor my decisions, it '
                            'should contact $advocacy at: $advocacyPhone',
                        'Si el hospital tiene preguntas sobre su '
                            'responsabilidad legal de respetar mis '
                            'decisiones, debe comunicarse con $advocacy al: '
                            '$advocacyPhone'),
                    style: pw.TextStyle(
                      fontSize: 5.5,
                      fontStyle: pw.FontStyle.italic,
                      color: kDarkGrey,
                      height: 1.2,
                    ),
                  ),
                ),

                pw.SizedBox(height: 2),

                // Footer with dates and legal reference
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      tr('PA Act 194 of 2004', 'Ley 194 de 2004 de PA'),
                      style: pw.TextStyle(fontSize: 5, color: kDarkGrey),
                    ),
                    if (directive.executionDate != null)
                      pw.Text(
                        tr('Executed: ', 'Firmada: ') +
                            _fmtDate(directive.executionDate!),
                        style: pw.TextStyle(fontSize: 5, color: kDarkGrey),
                      ),
                    if (directive.expirationDate != null)
                      pw.Text(
                        tr('Expires: ', 'Vence: ') +
                            _fmtDate(directive.expirationDate!),
                        style: pw.TextStyle(fontSize: 5, color: kDarkGrey),
                      ),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );

    return pdf.save();
  }

  /// 6/1/2024 in English; "1 de junio de 2024" in Spanish
  /// (docs/SPANISH_STYLE.md).
  static String _fmtDate(int ms) {
    final d = DateTime.fromMillisecondsSinceEpoch(ms);
    return tr('${d.month}/${d.day}/${d.year}',
        '${d.day} de ${monthName(d.month)} de ${d.year}');
  }
}
