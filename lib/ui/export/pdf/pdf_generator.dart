import 'dart:typed_data';
import 'dart:ui' show Locale;

import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/l10n/app_localizations.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'attachments_pdf.dart';
import 'combined_pdf.dart';
import 'pdf_helpers.dart';
import 'declaration_pdf.dart';
import 'form_lang.dart';
import 'legal_language_pdf.dart';
import 'notes_pdf.dart';
import 'pdf_theme.dart';
import 'poa_pdf.dart';
import 'supplementary_pdf.dart';

/// Generates a PA MHAD PDF document from user data.
class PdfGenerator {
  /// Which form types to include in the generated PDF.
  final bool includeCombined;
  final bool includeDeclaration;
  final bool includePoa;
  final bool includeSupplementary;
  final bool includeNotes;

  /// Draft watermark mode applied to the form pages.
  final DraftMode draftMode;

  /// When true, produce the informational legal-language (statutory-voice)
  /// rendering instead of the official form. NOT the signed document — the
  /// canonical form is authoritative.
  final bool legalLanguage;

  /// Append a Spanish copy of the filled-in form(s), for reference only —
  /// the English form stays the legal document (V5-C3, owner 2026-11-29).
  final bool includeSpanishReference;

  /// The reader's app language ('en' / 'es'). The pages PA MHAD writes for
  /// the person — the legal summary, the checklist, the legal-language
  /// version and the file's title — follow it (gap audit V5-C1). The
  /// official form and its attachments stay English: they are the signed
  /// document ([includeSpanishReference] adds a Spanish copy of both).
  final String languageCode;

  const PdfGenerator({
    required this.includeCombined,
    required this.includeDeclaration,
    required this.includePoa,
    this.includeSupplementary = false,
    this.includeNotes = false,
    this.draftMode = DraftMode.finalCopy,
    this.legalLanguage = false,
    this.includeSpanishReference = false,
    this.languageCode = 'en',
  });

  Future<Uint8List> generate({
    required Directive directive,
    required List<Agent> agents,
    required DirectivePref? prefs,
    required AdditionalInstructionsTableData? additional,
    required GuardianNomination? guardian,
    required List<MedicationEntry> medications,
    required List<WitnessesData> witnesses,
    List<DiagnosisEntry> diagnoses = const [],
    // Allergies print as a labeled attachment (2026-07-09 PDF audit,
    // defect #1 — an entire wizard step previously never reached print).
    List<DirectiveAllergy> allergies = const [],
  }) async {
    final theme = await loadEditorialTheme();
    final l = lookupAppLocalizations(Locale(
        AppLocalizations.supportedLocales
                .any((s) => s.languageCode == languageCode)
            ? languageCode
            : 'en'));
    // The pages written for the person are built in their language (header
    // band, captions and dates follow it too) — not marked as a translation.
    final personLang = l.localeName.startsWith('es') ? FormLang.es : FormLang.en;

    // Metadata marker follows the chosen print type (draftMode), so a "Final
    // copy" export has clean metadata even while the directive is a draft.
    final label = draftLabel(draftMode);
    final subjectSuffix = label.isEmpty ? '' : ' ($label)';

    final pdf = pw.Document(
      title: '${l.pdfMetaTitle}$subjectSuffix',
      author: directive.fullName.isEmpty ? 'PA MHAD App' : directive.fullName,
      subject: '${l.pdfMetaSubject}$subjectSuffix',
      // Strengthened metadata for search/index/accessibility:
      keywords: 'PA MHAD, Pennsylvania, Mental Health Advance Directive, '
          'Act 194 of 2004, 20 Pa.C.S. Ch. 58, '
          '${_formTypeLabel(directive.formType)}',
      creator: 'PA MHAD App (Flutter) — https://github.com/Onica5000/MHAD',
      producer: 'pdf (Dart) via PA MHAD App',
      // Default to showing the document outline in viewers — most PA forms
      // are page-by-page, but the outline mode helps long Combined PDFs.
      pageMode: PdfPageMode.outlines,
      theme: theme,
    );

    final pages = <pw.Page>[];

    // Legal-language (informational) rendering replaces the form entirely —
    // the user picked it as an alternate view, not the signable document.
    if (legalLanguage) {
      pages.addAll(inPersonLang(personLang, () => buildLegalLanguagePages(
            directive: directive,
            agents: agents,
            l: l,
            draftMode: draftMode,
          )));
      for (final page in pages) {
        pdf.addPage(page);
      }
      return pdf.save();
    }

    if (includeCombined) {
      pages.addAll(buildCombinedPages(
        directive: directive,
        agents: agents,
        prefs: prefs,
        additional: additional,
        guardian: guardian,
        medications: medications,
        witnesses: witnesses,
        diagnoses: diagnoses,
        draftMode: draftMode,
      ));
    }

    if (includeDeclaration) {
      pages.addAll(buildDeclarationPages(
        directive: directive,
        prefs: prefs,
        additional: additional,
        guardian: guardian,
        medications: medications,
        witnesses: witnesses,
        diagnoses: diagnoses,
        draftMode: draftMode,
      ));
    }

    if (includePoa) {
      pages.addAll(buildPoaPages(
        directive: directive,
        agents: agents,
        prefs: prefs,
        additional: additional,
        guardian: guardian,
        medications: medications,
        witnesses: witnesses,
        diagnoses: diagnoses,
        draftMode: draftMode,
      ));
    }

    // Attachments (allergies / crisis plan / self-binding acknowledgment)
    // follow the form pages whenever any of that data exists — they are part
    // of the signed packet, ahead of the informational supplementary pages.
    if (includeCombined || includeDeclaration || includePoa) {
      pages.addAll(buildAttachmentPages(
        directive: directive,
        allergies: allergies,
        prefs: prefs,
        draftMode: draftMode,
      ));
    }

    if (includeSupplementary) {
      pages.addAll(inPersonLang(personLang, () => buildSupplementaryPages(l)));
    }

    if (includeNotes) {
      pages.addAll(inPersonLang(personLang, () => buildNotesPages(l)));
    }

    // The Spanish reference copy of the filled-in form(s), after everything
    // else: built in Spanish, marked on every page, with no signature lines.
    if (includeSpanishReference &&
        (includeCombined || includeDeclaration || includePoa)) {
      inFormLang(FormLang.es, () {
        if (includeCombined) {
          pages.addAll(buildCombinedPages(
            directive: directive,
            agents: agents,
            prefs: prefs,
            additional: additional,
            guardian: guardian,
            medications: medications,
            witnesses: witnesses,
            diagnoses: diagnoses,
            draftMode: draftMode,
          ));
        }
        if (includeDeclaration) {
          pages.addAll(buildDeclarationPages(
            directive: directive,
            prefs: prefs,
            additional: additional,
            guardian: guardian,
            medications: medications,
            witnesses: witnesses,
            diagnoses: diagnoses,
            draftMode: draftMode,
          ));
        }
        if (includePoa) {
          pages.addAll(buildPoaPages(
            directive: directive,
            agents: agents,
            prefs: prefs,
            additional: additional,
            guardian: guardian,
            medications: medications,
            witnesses: witnesses,
            diagnoses: diagnoses,
            draftMode: draftMode,
          ));
        }
        // The attachments are part of the signed packet too (V5-C1).
        pages.addAll(buildAttachmentPages(
          directive: directive,
          allergies: allergies,
          prefs: prefs,
          draftMode: draftMode,
        ));
      });
    }

    for (final page in pages) {
      pdf.addPage(page);
    }

    return pdf.save();
  }

  static String _formTypeLabel(String formType) =>
      formTypeFromName(formType)?.displayName ?? formType;
}
