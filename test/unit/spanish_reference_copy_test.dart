import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/ui/export/pdf/form_lang.dart';
import 'package:mhad/ui/export/pdf/pdf_form_text.dart';
import 'package:mhad/ui/export/pdf/pdf_layout.dart';

/// The Spanish reference copy of the official form (gap audit V5-C3, owner
/// decision 2026-11-29): the English form stays the legal document; the
/// Spanish copy is a translation of it, built inside [inFormLang] and marked
/// as a reference translation. The English pages must not change — that is
/// guarded pixel-for-pixel by test/render_pdf_tool_test.dart +
/// tool/pdf_compare.py; this file checks the switch itself.
void main() {
  test('tr is English outside the Spanish copy, Spanish inside it', () {
    expect(tr('Address', 'Dirección'), 'Address');
    expect(isReferenceCopy, isFalse);
    inFormLang(FormLang.es, () {
      expect(tr('Address', 'Dirección'), 'Dirección');
      expect(isReferenceCopy, isTrue);
    });
    expect(tr('Address', 'Dirección'), 'Address');
  });

  test('pages for the person are Spanish without the reference marks (V5-C1)',
      () {
    inPersonLang(FormLang.es, () {
      expect(tr('Address', 'Dirección'), 'Dirección');
      expect(isReferenceCopy, isFalse);
      // Draft marks in Spanish, not "reference translation".
      expect(draftLabel(DraftMode.draftGeneral), 'BORRADOR — SIN FIRMAR');
      expect(draftLabel(DraftMode.finalCopy), '');
      expect(monthName(11), 'noviembre');
    });
    inPersonLang(FormLang.en, () {
      expect(tr('Address', 'Dirección'), 'Address');
      expect(draftLabel(DraftMode.draftGeneral), 'DRAFT — UNSIGNED');
    });
  });

  test('a page callback keeps the language it was made in', () {
    final callback =
        inFormLang(FormLang.es, () => keepFormLang((int _) => tr('Page', 'Página')));
    // Called later, outside the zone (as the PDF library does at save time).
    expect(callback(1), 'Página');
    expect(keepFormLang((int _) => tr('Page', 'Página'))(1), 'Page');
  });

  test('every form has Spanish for every statutory paragraph', () {
    for (final form in FormType.values) {
      final en = FormText(form);
      final strings = <String>[
        ...en.titleLines,
        en.headerTitle,
        ...en.introParagraphs('X'),
        en.effectiveHeader,
        en.effectiveLeadIn,
        en.revocationHeader,
        en.revocationParagraph,
        en.amendmentsParagraph,
        en.terminationHeader,
        en.terminationParagraph,
        en.agentDesignationPreamble,
        en.authorityPreamble,
        en.guardianDocNoun,
        en.executionSentence('D'),
        en.signatureLabel,
        en.signOnBehalfNoun,
      ];
      final es = inFormLang(FormLang.es, () => <String>[
            ...en.titleLines,
            en.headerTitle,
            ...en.introParagraphs('X'),
            en.effectiveHeader,
            en.effectiveLeadIn,
            en.revocationHeader,
            en.revocationParagraph,
            en.amendmentsParagraph,
            en.terminationHeader,
            en.terminationParagraph,
            en.agentDesignationPreamble,
            en.authorityPreamble,
            en.guardianDocNoun,
            en.executionSentence('D'),
            en.signatureLabel,
            en.signOnBehalfNoun,
          ]);
      expect(es.length, strings.length, reason: form.name);
      for (var i = 0; i < es.length; i++) {
        expect(es[i].trim(), isNotEmpty, reason: '${form.name} #$i');
        expect(es[i], isNot(strings[i]), reason: '${form.name} #$i untranslated');
      }
      // Terms the 2008 PA DHS edition got wrong never appear (comparison
      // report, 2026-11-29): no "poder notarial", no "médico de cabecera".
      final all = es.join(' ').toLowerCase();
      expect(all, isNot(contains('poder notarial')));
      expect(all, isNot(contains('médico de cabecera')));
      expect(all, isNot(contains('compromiso')));
    }
  });

  test('the Spanish copy writes dates and labels the Spanish way', () {
    final ms = DateTime(2026, 11, 29).millisecondsSinceEpoch;
    expect(formatExecDate(ms), '29 day of November, 2026');
    expect(inFormLang(FormLang.es, () => formatExecDate(ms)),
        'día 29 de noviembre de 2026');
    expect(draftLabel(DraftMode.finalCopy), '');
    expect(inFormLang(FormLang.es, () => draftLabel(DraftMode.finalCopy)),
        'TRADUCCIÓN DE REFERENCIA');
  });
}
