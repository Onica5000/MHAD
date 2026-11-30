/// Attachment pages appended after the official form content — clearly
/// labeled additions carrying data the app captures that the official 2005
/// booklet has no section for (2026-07-09 PDF audit, defects #1-#3):
/// allergies & adverse reactions, the structured crisis plan, and the
/// self-binding (Ulysses) acknowledgment. Rendered ONLY when data exists, so
/// blank forms and directives without this data are unchanged.
///
/// They form part of the signed directive, so they stay English like the
/// form; the Spanish reference copy (`inFormLang(FormLang.es)`) builds them
/// again in Spanish through `tr(en, es)` (gap audit V5-C1).
library;

import 'dart:convert';

import 'package:mhad/data/database/app_database.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';
import 'pdf_helpers.dart';

/// Whether any attachment content exists for this data set.
bool hasAttachmentContent({
  required List<DirectiveAllergy> allergies,
  required DirectivePref? prefs,
}) =>
    allergies.isNotEmpty ||
    _parseCrisisPlan(prefs?.crisisPlanJson).isNotEmpty ||
    (prefs?.selfBindingEnabled ?? false);

/// The crisis-plan lists in display order, parsed from `crisisPlanJson`
/// (same keys the crisis-plan screen persists). Empty on missing/malformed.
List<(String, List<String>)> _parseCrisisPlan(String? raw) {
  if (raw == null || raw.isEmpty) return const [];
  final labels = [
    ('earlyWarning', tr('Early warning signs', 'Señales de alerta temprana')),
    ('triggers', tr('Things that trigger or worsen a crisis',
        'Lo que desencadena o empeora una crisis')),
    ('helps', tr('What helps during a crisis', 'Lo que ayuda durante una crisis')),
    ('sayToMe', tr('Things to say to me', 'Cosas que me pueden decir')),
    ('dontDo', tr('Things NOT to do', 'Lo que NO se debe hacer')),
  ];
  try {
    final m = jsonDecode(raw) as Map<String, dynamic>;
    final out = <(String, List<String>)>[];
    for (final (key, label) in labels) {
      final items = ((m[key] as List?) ?? const [])
          .map((e) => e.toString().trim())
          .where((s) => s.isNotEmpty)
          .toList();
      if (items.isNotEmpty) out.add((label, items));
    }
    return out;
  } catch (_) {
    return const [];
  }
}

/// A stored allergy kind / severity (enum names: drug, food, material,
/// other; mild, moderate, severe) as written on the page — unchanged in
/// English, translated in the Spanish reference copy.
String _allergyWord(String stored) => tr(
    stored,
    switch (stored) {
      'drug' => 'medicamento',
      'food' => 'alimento',
      'material' => 'material',
      'other' => 'otro',
      'mild' => 'leve',
      'moderate' => 'moderada',
      'severe' => 'grave',
      _ => stored,
    });

String _capitalize(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

/// Builds the attachment pages. Returns an empty list when there is nothing
/// to attach.
List<pw.Page> buildAttachmentPages({
  required Directive directive,
  required List<DirectiveAllergy> allergies,
  required DirectivePref? prefs,
  DraftMode draftMode = DraftMode.finalCopy,
}) {
  final crisisPlan = _parseCrisisPlan(prefs?.crisisPlanJson);
  final selfBinding = prefs?.selfBindingEnabled ?? false;
  if (allergies.isEmpty && crisisPlan.isEmpty && !selfBinding) {
    return const [];
  }

  final label = draftLabel(draftMode);
  // Spanish uses the style guide's DASM: the full name ran into the header
  // band's own title.
  final title = tr('Attachments to My Mental Health Advance Directive',
      'Anexos de mi DASM');
  final formTitle = label.isEmpty ? title : '$title  ·  $label';
  final whose = directive.fullName.isNotEmpty
      ? tr('the Mental Health Advance Directive of ${directive.fullName}',
          'la Directiva Anticipada de Salud Mental de ${directive.fullName}')
      : tr('my Mental Health Advance Directive',
          'mi Directiva Anticipada de Salud Mental');
  var attachmentNo = 0;
  String nextLabel() {
    attachmentNo++;
    final letter = String.fromCharCode(64 + attachmentNo);
    return tr('Attachment $letter', 'Anexo $letter');
  }

  return [
    pw.MultiPage(
      pageTheme: pw.PageTheme(
        pageFormat: kPageFormat,
        margin: pageMargins,
        buildBackground: (ctx) => draftWatermark(draftMode),
      ),
      header: keepFormLang((ctx) => pageHeader(formTitle)),
      footer: keepFormLang((ctx) => pageFooter(tr(
          'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
          'Página ${ctx.pageNumber} de ${ctx.pagesCount}'))),
      build: keepFormLang((ctx) => [
        pw.Center(
          child: pw.Text(
            tr('ATTACHMENTS', 'ANEXOS'),
            style: boldStyle(fontSize: 13),
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          tr(
              'The following pages accompany and form part of $whose. They record '
              'information I provided for my care team; where they state a '
              'preference, it carries the same intent as the instructions in the '
              'form itself.',
              'Las páginas siguientes acompañan a $whose y forman parte de ella. '
              'Recogen información que proporcioné para mi equipo de atención; '
              'cuando expresan una preferencia, esta tiene la misma intención que '
              'las instrucciones del propio formulario.'),
          style: bodyStyle(),
        ),
        pw.SizedBox(height: 10),

        // ── Allergies & adverse reactions ─────────────────────────────
        if (allergies.isNotEmpty) ...[
          sectionHeader('${nextLabel()}: ${tr('Allergies and Adverse Reactions', 'Alergias y reacciones adversas')}'),
          pw.SizedBox(height: 4),
          pw.Text(
            tr(
                'Known allergies, sensitivities, and past adverse reactions. '
                'Please check this list before administering any medication or '
                'treatment.',
                'Alergias, sensibilidades y reacciones adversas previas conocidas. '
                'Revise esta lista antes de administrar cualquier medicamento o '
                'tratamiento.'),
            style: bodyStyle(),
          ),
          pw.SizedBox(height: 6),
          for (final a in allergies) ...[
            pw.Text(
              '${a.substance}'
              '${a.kind.isNotEmpty ? ' (${_allergyWord(a.kind)})' : ''}'
              ' · ${tr('severity', 'gravedad')}: ${_allergyWord(a.severity)}',
              style: boldStyle(),
            ),
            if (a.reactions.isNotEmpty)
              pw.Text('${tr('Reactions', 'Reacciones')}: ${a.reactions}', style: bodyStyle()),
            if (a.notes.isNotEmpty)
              pw.Text('${tr('Notes', 'Notas')}: ${a.notes}', style: bodyStyle()),
            pw.SizedBox(height: 5),
          ],
          pw.SizedBox(height: 6),
        ],

        // ── Crisis plan ───────────────────────────────────────────────
        if (crisisPlan.isNotEmpty) ...[
          sectionHeader('${nextLabel()}: ${tr('Crisis Plan', 'Plan de crisis')}'),
          pw.SizedBox(height: 4),
          pw.Text(
            tr(
                'My personal crisis plan. These points help my care team '
                'recognize, avoid, and de-escalate a crisis in the way that '
                'works for me.',
                'Mi plan personal de crisis. Estos puntos ayudan a mi equipo de '
                'atención a reconocer, evitar y calmar una crisis de la forma que '
                'me funciona.'),
            style: bodyStyle(),
          ),
          pw.SizedBox(height: 6),
          for (final (heading, items) in crisisPlan) ...[
            pw.Text('$heading:', style: boldStyle()),
            for (final item in items)
              pw.Padding(
                padding: const pw.EdgeInsets.only(left: 10),
                child: pw.Text('· ${_capitalize(item)}', style: bodyStyle()),
              ),
            pw.SizedBox(height: 5),
          ],
          pw.SizedBox(height: 6),
        ],

        // ── Self-binding (Ulysses) acknowledgment ─────────────────────
        if (selfBinding) ...[
          sectionHeader('${nextLabel()}: ${tr('Self-Binding Acknowledgment', 'Reconocimiento de autovinculación (Ulises)')}'),
          pw.SizedBox(height: 4),
          pw.Text(
            tr(
                'I acknowledge and intend that, under the Pennsylvania Mental '
                'Health Advance Directive Act (Act 194 of 2004, 20 Pa.C.S. '
                'Ch. 58), the instructions in my directive remain in effect '
                'during a period in which I am incapable of making mental health '
                'care decisions, even if I object at that time. I have made this '
                'choice deliberately, while having the capacity to do so.',
                'Reconozco, y es mi intención, que conforme a la Ley de '
                'Directivas Anticipadas de Salud Mental de Pensilvania (Ley 194 '
                'de 2004 (Act 194), 20 Pa.C.S. cap. 58), las instrucciones de mi '
                'directiva siguen vigentes durante un período en el que yo sea '
                'incapaz de tomar decisiones de atención de salud mental, aunque '
                'en ese momento me oponga. He tomado esta decisión de forma '
                'deliberada, teniendo la capacidad para hacerlo.'),
            style: bodyStyle(),
          ),
          pw.SizedBox(height: 6),
        ],
      ]),
    ),
  ];
}
