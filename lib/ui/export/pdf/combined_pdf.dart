/// Combined Mental Health Declaration and Power of Attorney — ordering
/// manifest over the shared section builders (`pdf_form_sections.dart`) and
/// per-form prose (`pdf_form_text.dart`).
/// Matches the official PA MHAD form pages 25-32 (Disabilities Law Project 2005).
library;

import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';

import 'pdf_form_sections.dart';
import 'pdf_form_text.dart';
import 'pdf_helpers.dart';

List<pw.Page> buildCombinedPages({
  required Directive directive,
  required List<Agent> agents,
  required DirectivePref? prefs,
  required AdditionalInstructionsTableData? additional,
  required GuardianNomination? guardian,
  required List<MedicationEntry> medications,
  required List<WitnessesData> witnesses,
  List<DiagnosisEntry> diagnoses = const [],
  DraftMode draftMode = DraftMode.finalCopy,
}) {
  const ft = FormText(FormType.combined);

  // Draft indicator: appended to the header-bar form title (not the big
  // page-1 form title) so an unsigned export is unmistakable when printed.
  // Driven by the chosen print type (draftMode), NOT the saved status.
  final label = draftLabel(draftMode);
  final formTitle =
      label.isEmpty ? ft.headerTitle : '${ft.headerTitle}  ·  $label';

  final primaryAgent = agents.primaryAgent;
  final altAgent = agents.alternateAgent;
  final (:current, :exceptions, :limitations, :preferred) =
      categorizeMedications(medications);
  final parsed = additional != null
      ? parseOtherField(additional.other)
      : const ParsedOtherContent();
  final w1 = witnesses.where((w) => w.witnessNumber == 1).firstOrNull;
  final w2 = witnesses.where((w) => w.witnessNumber == 2).firstOrNull;
  final dateStr = formatExecDate(directive.executionDate);
  final name = declarantNameOrBlank(directive);

  return [
    pw.MultiPage(
      pageTheme: pw.PageTheme(
        pageFormat: kPageFormat,
        margin: pageMargins,
        buildBackground: keepFormLang((ctx) => draftWatermark(draftMode)),
      ),
      header: keepFormLang((ctx) => pageHeader(formTitle)),
      footer: keepFormLang((ctx) => pageFooter(tr(
          'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
          'Página ${ctx.pageNumber} de ${ctx.pagesCount}'))),
      build: keepFormLang((ctx) => [
        // Spanish reference copy only: what this copy is (V5-C3).
        if (isReferenceCopy) ...referenceCopyNotice(),
        // ---- Part I (Introduction) ----
        ...formTitleBlock(ft.titleLines),
        sectionHeader(tr('Part I. Introduction', 'Parte I. Introducción')),
        pw.SizedBox(height: 4),
        ...introBlock(ft.introParagraphs(name)),
        ...dobBlock(directive),
        ...diagnosesDoctorBlock(directive, diagnoses,
            includePrimaryDoctor: true),

        ...effectiveTimeSection(
          header: ft.effectiveHeader,
          leadIn: ft.effectiveLeadIn,
          directive: directive,
        ),
        pw.SizedBox(height: 6),

        ...revocationSection(
          header: ft.revocationHeader,
          revocation: ft.revocationParagraph,
          amendments: ft.amendmentsParagraph,
        ),
        ...terminationSection(
          header: ft.terminationHeader,
          paragraph: ft.terminationParagraph,
        ),
        pw.SizedBox(height: 8),

        // ---- Part II — Treatment Preferences ----
        sectionHeader(tr('Part II. Mental Health Declaration', 'Parte II. Declaración de Salud Mental')),
        pw.SizedBox(height: 4),
        partHeader(tr('A. Treatment preferences', 'A. Preferencias de tratamiento')),
        pw.SizedBox(height: 4),

        pw.Text(tr('1. Choice of treatment facility.', '1. Elección del centro de tratamiento.'), style: boldStyle()),
        pw.SizedBox(height: 4),
        ...facilitySection(prefs),
        pw.SizedBox(height: 8),
        ...roomPreferencesBlock(prefs),
        if (formatRoomPreferences(prefs) != null) pw.SizedBox(height: 8),

        pw.Text(
          tr('2. Preferences regarding medications for psychiatric treatment', '2. Preferencias sobre los medicamentos para el tratamiento psiquiátrico'),
          style: boldStyle(),
        ),
        pw.SizedBox(height: 4),
        ...currentMedsBlock(current),
        ...medicationPreferencesSection(
          prefs: prefs,
          exceptions: exceptions,
          limitations: limitations,
          preferred: preferred,
          variant: MedsSectionVariant.combined,
        ),
        pw.SizedBox(height: 8),

        ...procedureConsentSection(
          header: tr('3. Preferences for electroconvulsive therapy (ECT)', '3. Preferencias sobre la terapia electroconvulsiva (TEC)'),
          kind: ProcedureKind.ect,
          prefs: prefs,
          withDesignatedAgentRow: true,
        ),
        pw.SizedBox(height: 6),
        ...procedureConsentSection(
          header: tr('4. Preferences for experimental studies', '4. Preferencias sobre estudios experimentales'),
          kind: ProcedureKind.experimental,
          prefs: prefs,
          withDesignatedAgentRow: true,
        ),
        pw.SizedBox(height: 6),
        ...procedureConsentSection(
          header: tr('5. Preferences for drug trials', '5. Preferencias sobre ensayos de medicamentos'),
          kind: ProcedureKind.drugTrial,
          prefs: prefs,
          withDesignatedAgentRow: true,
        ),
        pw.SizedBox(height: 6),

        ...additionalInstructionsSection(
          additional: additional,
          parsed: parsed,
          sideEffectsJson: prefs?.sideEffectsJson,
        ),
        pw.SizedBox(height: 8),

        // ---- Part III — Power of Attorney ----
        sectionHeader(tr('Part III. Mental Health Care Power of Attorney', 'Parte III. Poder de Atención de Salud Mental')),
        pw.SizedBox(height: 4),
        pw.Text(ft.poaPartIntro(name)!, style: bodyStyle()),
        pw.SizedBox(height: 8),

        ...agentDesignationSection(
          primaryAgent: primaryAgent,
          declarantName: directive.fullName,
          preamble: ft.agentDesignationPreamble,
        ),
        pw.SizedBox(height: 8),
        ...alternateAgentSection(
          altAgent: altAgent,
          declarantName: directive.fullName,
          gapBeforeAcceptance: 4,
        ),
        pw.SizedBox(height: 8),

        // ---- Part III C (Authority) ----
        partHeader(tr('C. Authority granted to my mental health care agent', 'C. Autoridad otorgada a mi agente de atención de salud mental')),
        pw.Text(ft.authorityPreamble, style: bodyStyle()),
        pw.SizedBox(height: 6),
        if (prefs != null) ...[
          ...medicationAuthorityBlock(prefs),
          ...procedureAgentAuthoritySection(
            header: tr('2. Preferences regarding electroconvulsive therapy (ECT).', '2. Preferencias sobre la terapia electroconvulsiva (TEC).'),
            kind: ProcedureKind.ect,
            prefs: prefs,
            gapAfterHeader: 2,
          ),
          pw.SizedBox(height: 4),
          ...procedureAgentAuthoritySection(
            header: tr('3. Preferences for experimental studies.', '3. Preferencias sobre estudios experimentales.'),
            kind: ProcedureKind.experimental,
            prefs: prefs,
            gapAfterHeader: 2,
          ),
          pw.SizedBox(height: 4),
          ...procedureAgentAuthoritySection(
            header: tr('4. Preferences regarding drug trials.', '4. Preferencias sobre ensayos de medicamentos.'),
            kind: ProcedureKind.drugTrial,
            prefs: prefs,
            gapAfterHeader: 2,
          ),
          ...agentLimitationsBlock(prefs),
        ],
        pw.SizedBox(height: 8),

        // ---- Part IV — Guardian ----
        sectionHeader(tr('PART IV. Nominating a Guardian', 'PARTE IV. Nominación de un tutor')),
        pw.SizedBox(height: 4),
        partHeader(tr('A. Preference as to a court-appointed guardian', 'A. Preferencia en cuanto a un tutor nombrado por el tribunal')),
        ...guardianSection(
          guardian: guardian,
          agents: agents,
          docNoun: ft.guardianDocNoun,
        ),
        pw.SizedBox(height: 8),

        // ---- Part V — Execution ----
        sectionHeader(tr('PART V. Execution', 'PARTE V. Firma')),
        pw.SizedBox(height: 6),
        ...executionSection(
          directive: directive,
          makingSentence: ft.executionSentence(dateStr),
          signatureLabel: ft.signatureLabel,
          signOnBehalfNoun: ft.signOnBehalfNoun,
          w1: w1,
          w2: w2,
          extraGapAfterSentence: true,
          withWitnessLabel: true,
        ),
      ]),
    ),
  ];
}
