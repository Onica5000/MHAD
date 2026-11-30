/// Parameterized section builders shared by the three form renderers.
///
/// Each builder returns the EXACT widget sequence the pre-globalization
/// renderers produced (verified pixel-identical via tool/pdf_compare.py) —
/// the three renderer files are now thin ordering manifests over these.
/// Form-specific wording comes from [FormText]; everything here is either
/// identical across forms or parameterized by explicit arguments.
library;

import 'package:mhad/constants.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:mhad/domain/model/records_disclosure.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';
import 'pdf_helpers.dart';

/// The blank rule printed where the declarant's name goes when empty.
const String nameBlank = '___________________________________________';

String declarantNameOrBlank(Directive d) =>
    d.fullName.isNotEmpty ? d.fullName : nameBlank;

// ─── Title & introduction ───────────────────────────────────────────────────

List<pw.Widget> formTitleBlock(List<String> lines) => [
      pw.Center(
        child: lines.length == 1
            ? pw.Text(lines.first, style: boldStyle(fontSize: 13))
            : pw.Column(children: [
                for (final l in lines)
                  pw.Text(l, style: boldStyle(fontSize: 13)),
                pw.SizedBox(height: 8),
              ]),
      ),
      if (lines.length == 1) pw.SizedBox(height: 8),
    ];

List<pw.Widget> introBlock(List<String> paragraphs) => [
      for (var i = 0; i < paragraphs.length; i++) ...[
        pw.Text(paragraphs[i], style: bodyStyle()),
        if (i < paragraphs.length - 1) pw.SizedBox(height: 4),
      ],
    ];

List<pw.Widget> dobBlock(Directive directive) => [
      if (directive.dateOfBirth.isNotEmpty)
        dataLine(tr('Date of Birth', 'Fecha de nacimiento'), directive.dateOfBirth),
      pw.SizedBox(height: 6),
    ];

List<pw.Widget> diagnosesDoctorBlock(
  Directive directive,
  List<DiagnosisEntry> diagnoses, {
  required bool includePrimaryDoctor,
}) =>
    [
      if (diagnoses.isNotEmpty) diagnosisList(diagnoses),
      if (includePrimaryDoctor &&
          (directive.primaryDoctorName.isNotEmpty ||
              directive.primaryDoctorPhone.isNotEmpty))
        dataLine(
          tr('Primary Care Doctor', 'Médico de atención primaria'),
          [
            directive.primaryDoctorName,
            if (directive.primaryDoctorSpecialty.isNotEmpty)
              '(${directive.primaryDoctorSpecialty})',
            directive.primaryDoctorPhone,
          ].where((s) => s.isNotEmpty).join(' · '),
        ),
    ];

// ─── Effective time (incl. the statutory trigger checkboxes) ────────────────

List<pw.Widget> effectiveTimeSection({
  required String header,
  required String leadIn,
  required Directive directive,
}) =>
    [
      partHeader(header),
      pw.Text(leadIn, style: bodyStyle()),
      pw.SizedBox(height: 4),
      checkRow(
        tr('When I am deemed incapable of making mental health care decisions. I would '
        'prefer the following doctor(s) to evaluate me for my ability to make mental '
        'health decisions:', 'Cuando se me considere incapaz de tomar decisiones de atención de salud mental. Preferiría que el siguiente médico (o médicos) evaluara mi capacidad para tomar decisiones de salud mental:'),
        checked: directive.effectiveCondition.isEmpty,
      ),
      if (directive.effectiveCondition.isEmpty) ...[
        dataLine(tr('Name of Doctor', 'Nombre del médico'), directive.preferredDoctorName),
        dataLine(tr('Address/Phone Number', 'Dirección/número de teléfono'), directive.preferredDoctorContact),
      ],
      pw.SizedBox(height: 4),
      checkRow(
        tr('When the following condition is met:', 'Cuando se cumpla la siguiente condición:'),
        checked: directive.effectiveCondition.isNotEmpty,
      ),
      if (directive.effectiveCondition.isNotEmpty)
        dataLine(tr('Condition', 'Condición'), directive.effectiveCondition),
      if (directive.triggerTwoProfessionals ||
          directive.triggerCourtOrder ||
          directive.triggerInvoluntaryCommitment) ...[
        pw.SizedBox(height: 4),
        pw.Text(tr('This directive also takes effect when:', 'Esta directiva también entra en vigor cuando:'), style: boldStyle()),
        if (directive.triggerTwoProfessionals)
          checkRow(
            tr('A psychiatrist and one other qualified professional find '
            'that I lack capacity to make mental health treatment '
            'decisions.', 'Un psiquiatra y otro profesional calificado determinan que no tengo capacidad para tomar decisiones sobre mi tratamiento de salud mental.'),
            checked: true,
          ),
        if (directive.triggerCourtOrder)
          checkRow(tr('A court determines that I lack capacity.', 'Un tribunal determina que no tengo capacidad.'), checked: true),
        if (directive.triggerInvoluntaryCommitment)
          checkRow(tr('I am involuntarily committed.', 'Se me interna de manera involuntaria.'), checked: true),
      ],
    ];

// ─── Revocation / Amendments / Termination ──────────────────────────────────

List<pw.Widget> revocationSection({
  required String header,
  required String revocation,
  required String amendments,
}) =>
    [
      partHeader(header),
      pw.Text(revocation, style: bodyStyle()),
      pw.SizedBox(height: 4),
      pw.Text(amendments, style: bodyStyle()),
      pw.SizedBox(height: 6),
    ];

List<pw.Widget> terminationSection({
  required String header,
  required String paragraph,
}) =>
    [
      partHeader(header),
      pw.Text(paragraph, style: bodyStyle()),
    ];

// ─── Treatment facility + room preferences ──────────────────────────────────

List<pw.Widget> facilitySection(DirectivePref? prefs) => [
      if (prefs != null) ...[
        checkRow(
          tr('I have a preference for a treatment facility.', 'Tengo preferencia por un centro de tratamiento.'),
          checked: prefs.treatmentFacilityPref == 'prefer' ||
              prefs.preferredFacilityName.isNotEmpty,
        ),
        checkRow(
          tr('I have a facility I wish to avoid.', 'Hay un centro de tratamiento que deseo evitar.'),
          checked: prefs.treatmentFacilityPref == 'avoid' ||
              prefs.avoidFacilityName.isNotEmpty,
        ),
        checkRow(
          tr('I have no preference regarding treatment facility.', 'No tengo preferencia en cuanto al centro de tratamiento.'),
          checked: prefs.treatmentFacilityPref == 'noPreference' &&
              prefs.preferredFacilityName.isEmpty &&
              prefs.avoidFacilityName.isEmpty,
        ),
      ],
      pw.SizedBox(height: 4),
      pw.Text(
        tr('In the event that I require commitment to a psychiatric treatment facility, '
        'I would prefer to be admitted to the following facility:', 'En caso de que requiera internamiento en un centro de tratamiento psiquiátrico, preferiría ingresar en el siguiente centro:'),
        style: bodyStyle(),
      ),
      pw.SizedBox(height: 2),
      if (prefs != null && prefs.preferredFacilityName.isNotEmpty)
        facilityList(prefs.preferredFacilityName)
      else ...[
        blankLine(tr('Name of facility', 'Nombre del centro')),
        blankLine(tr('Address', 'Dirección')),
        blankLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal')),
      ],
      pw.SizedBox(height: 4),
      pw.Text(
        tr('In the event that I require commitment to a psychiatric treatment facility, '
        'I do not wish to be committed to the following facility:', 'En caso de que requiera internamiento en un centro de tratamiento psiquiátrico, no deseo que se me interne en el siguiente centro:'),
        style: bodyStyle(),
      ),
      pw.SizedBox(height: 2),
      if (prefs != null && prefs.avoidFacilityName.isNotEmpty)
        facilityList(prefs.avoidFacilityName)
      else ...[
        blankLine(tr('Name of facility', 'Nombre del centro')),
        blankLine(tr('Address', 'Dirección')),
        blankLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal')),
      ],
      pw.Text(
        tr('I understand that my physician may have to place me in a facility that is not my preference.', 'Entiendo que es posible que mi médico tenga que ingresarme en un centro que no sea el de mi preferencia.'),
        style: smallBodyStyle(),
      ),
    ];

List<pw.Widget> roomPreferencesBlock(DirectivePref? prefs) {
  final formatted = formatRoomPreferences(prefs);
  if (formatted == null) return const [];
  return [
    pw.SizedBox(height: 8),
    pw.Text(tr('Room and environment preferences:', 'Preferencias de habitación y entorno:'), style: boldStyle()),
    pw.SizedBox(height: 2),
    pw.Text(formatted, style: bodyStyle()),
  ];
}

// ─── Medications ────────────────────────────────────────────────────────────

/// How the medication-preferences section words its consent rows.
enum MedsSectionVariant {
  /// "…that my treating physician recommends" — no agent rows (Declaration).
  declaration,

  /// Declaration wording + the "designated an agent" checkbox (Combined II.2).
  combined,

  /// "…that my agent agrees to" wording (POA D.2).
  poa,
}

List<pw.Widget> currentMedsBlock(List<MedicationEntry> current) => [
      if (current.isNotEmpty) ...[
        medTable(
          tr('Medications I am currently taking (for reference):', 'Medicamentos que tomo actualmente (como referencia):'),
          current
              .map(
                (m) => {
                  'medication':
                      medicationWithDosage(m.medicationName, m.dosage),
                  'reason': m.reason,
                },
              )
              .toList(),
          false,
        ),
        pw.SizedBox(height: 4),
      ],
    ];

List<pw.Widget> _sharedMedTables({
  required List<MedicationEntry> exceptions,
  required List<MedicationEntry> limitations,
  required List<MedicationEntry> preferred,
  required String genericNote,
}) =>
    [
      if (exceptions.isNotEmpty)
        medTable(
          tr('Exceptions:', 'Excepciones:'),
          exceptions
              .map((m) => {'medication': m.medicationName, 'reason': m.reason})
              .toList(),
          false,
        ),
      if (limitations.isNotEmpty)
        medTable(
          tr('I consent to the following medications with these limitations:', 'Doy mi consentimiento para los siguientes medicamentos con estas limitaciones:'),
          limitations
              .map(
                (m) => {
                  'medication': m.medicationName,
                  'limitation': m.reason,
                  'reason': '',
                },
              )
              .toList(),
          true,
        ),
      if (preferred.isNotEmpty)
        medTable(
          tr('I prefer the following medications:', 'Prefiero los siguientes medicamentos:'),
          preferred
              .map((m) => {'medication': m.medicationName, 'reason': m.reason})
              .toList(),
          false,
        ),
      if (exceptions.isNotEmpty ||
          limitations.isNotEmpty ||
          preferred.isNotEmpty) ...[
        pw.Text(genericNote, style: smallBodyStyle()),
        pw.Text(
          tr('Note: Narrow therapeutic index (NTI) drugs (e.g., lithium, carbamazepine) '
          "have special generic-substitution rules under Pennsylvania's Generic "
          'Equivalent Drug Law.', 'Nota: Los medicamentos de índice terapéutico estrecho (NTI) (por ejemplo, litio y carbamazepina) tienen reglas especiales de sustitución por genéricos según la Ley de Medicamentos Genéricos Equivalentes de Pensilvania (Generic Equivalent Drug Law).'),
          style: smallBodyStyle(),
        ),
      ],
    ];

/// Which of the POA form's three medication rows is checked. They follow
/// the agent-authority answer (a POA has no Medications step).
({bool consent, bool consentWithLists, bool notAuthorized}) poaMedicationChecks(
  DirectivePref prefs, {
  required bool hasLists,
}) {
  final agentMay = prefs.agentCanConsentMedication;
  return (
    consent: agentMay && !hasLists,
    consentWithLists: agentMay && hasLists,
    notAuthorized: !agentMay,
  );
}

List<pw.Widget> medicationPreferencesSection({
  required DirectivePref? prefs,
  required List<MedicationEntry> exceptions,
  required List<MedicationEntry> limitations,
  required List<MedicationEntry> preferred,
  required MedsSectionVariant variant,
}) {
  if (prefs == null) return const [];
  final hasLists =
      exceptions.isNotEmpty || limitations.isNotEmpty || preferred.isNotEmpty;

  // Official pp. 26/34 keep a comma after "preference"; the app's POA note
  // drops it (its official counterpart on p. 41 has a different sentence).
  final genericNote = variant == MedsSectionVariant.poa
      ? tr('The exception, limitation, or preference applies to generic, brand name and '
          'trade name equivalents unless otherwise stated. I understand that dosage '
          'instructions are not binding on my physician.', 'La excepción, limitación o preferencia se aplica a los equivalentes genéricos, de marca y de nombre comercial, salvo que se indique lo contrario. Entiendo que las instrucciones sobre la dosis no son obligatorias para mi médico.')
      : tr('The exception, limitation, or preference, applies to generic, brand name and '
          'trade name equivalents unless otherwise stated. I understand that dosage '
          'instructions are not binding on my physician.', 'La excepción, limitación o preferencia se aplica a los equivalentes genéricos, de marca y de nombre comercial, salvo que se indique lo contrario. Entiendo que las instrucciones sobre la dosis no son obligatorias para mi médico.');

  final tables = _sharedMedTables(
    exceptions: exceptions,
    limitations: limitations,
    preferred: preferred,
    genericNote: genericNote,
  );

  // Conditional medication consent (audit defect #6): unlike ECT /
  // experimental / drug trials, the medication field had no
  // 'conditional:' printing, so a conditional value (reachable via AI
  // autofill) would silently vanish. Mirrors the procedure sections.
  final conditionalRows = isConsentConditional(prefs.medicationConsent)
      ? <pw.Widget>[
          checkRow(
            tr('I consent to medications under the following conditions:', 'Doy mi consentimiento para medicamentos en las siguientes condiciones:'),
            checked: true,
          ),
          dataBlock(
            tr('Conditions:', 'Condiciones:'),
            consentConditionText(prefs.medicationConsent),
          ),
        ]
      : const <pw.Widget>[];

  switch (variant) {
    case MedsSectionVariant.declaration:
    case MedsSectionVariant.combined:
      return [
        checkRow(
          tr('I consent to the medications that my treating physician recommends.', 'Doy mi consentimiento para los medicamentos que recomiende mi médico tratante.'),
          checked: prefs.medicationConsent == consentYes && !hasLists,
        ),
        checkRow(
          variant == MedsSectionVariant.combined
              ? tr('I consent to the medications that my treating physician recommends with '
                  'the following exceptions, limitations, and/or preferences:', 'Doy mi consentimiento para los medicamentos que recomiende mi médico tratante, con las siguientes excepciones, limitaciones y/o preferencias:')
              : tr('I consent to the medications that my treating physician recommends with '
                  'the following exceptions, limitations and/or preferences:', 'Doy mi consentimiento para los medicamentos que recomiende mi médico tratante, con las siguientes excepciones, limitaciones y/o preferencias:'),
          checked: prefs.medicationConsent == consentYes && hasLists,
        ),
        ...tables,
        ...conditionalRows,
        if (variant == MedsSectionVariant.combined)
          checkRow(
            tr('I have designated an agent under the Power of Attorney portion of this '
            'document to make decisions related to medication.', 'He designado a un agente en la parte de Poder de este documento para tomar decisiones relacionadas con los medicamentos.'),
            checked: prefs.medicationConsent == consentAgentDecides,
          ),
        checkRow(
          tr('I do not consent to the use of any medications.', 'No doy mi consentimiento para el uso de ningún medicamento.'),
          checked: prefs.medicationConsent == consentNo,
        ),
      ];
    case MedsSectionVariant.poa:
      // The POA form's medication section IS the agent's medication
      // authority. A POA directive has no Medications step, so these rows
      // follow the agent-authority answer ("Agent may consent to
      // medication"), not medicationConsent — which a POA person can never
      // set and which defaults to 'yes' (it used to check "I consent to the
      // medications that my agent agrees to" even when the person said the
      // agent may not).
      final c = poaMedicationChecks(prefs, hasLists: hasLists);
      return [
        checkRow(
          tr('I consent to the medications that my agent agrees to after consultation '
          'with my treating physician and any other persons my agent considers appropriate.', 'Doy mi consentimiento para los medicamentos que acepte mi agente después de consultar con mi médico tratante y con cualquier otra persona que mi agente considere apropiada.'),
          checked: c.consent,
        ),
        checkRow(
          tr('I consent to the medications that my agent agrees to, with the following '
          'exceptions, limitations, and/or preferences:', 'Doy mi consentimiento para los medicamentos que acepte mi agente, con las siguientes excepciones, limitaciones y/o preferencias:'),
          checked: c.consentWithLists,
        ),
        ...tables,
        checkRow(
          tr('My agent is not authorized to consent to the use of any medications.', 'Mi agente no está autorizado para dar su consentimiento para el uso de ningún medicamento.'),
          checked: c.notAuthorized,
        ),
      ];
  }
}

// ─── ECT / experimental studies / drug trials ───────────────────────────────

/// One of the three §5836(c) procedures, carrying its per-kind wording.
enum ProcedureKind { ect, experimental, drugTrial }

extension on ProcedureKind {
  String get consentText => switch (this) {
        ProcedureKind.ect =>
          tr('I consent to the administration of electroconvulsive therapy.', 'Doy mi consentimiento para que se me administre terapia electroconvulsiva.'),
        ProcedureKind.experimental =>
          tr('I consent to participation in experimental studies if my treating physician '
              'believes that the potential benefits to me outweigh the possible risks to me.', 'Doy mi consentimiento para participar en estudios experimentales si mi médico tratante considera que los posibles beneficios para mí superan los posibles riesgos para mí.'),
        ProcedureKind.drugTrial =>
          tr('I consent to participation in drug trials if my treating physician believes '
              'that the potential benefits to me outweigh the possible risks to me.', 'Doy mi consentimiento para participar en ensayos de medicamentos si mi médico tratante considera que los posibles beneficios para mí superan los posibles riesgos para mí.'),
      };

  String get conditionalLabel => switch (this) {
        ProcedureKind.ect => tr('I consent to ECT under the following conditions:', 'Doy mi consentimiento para la TEC en las siguientes condiciones:'),
        ProcedureKind.experimental =>
          tr('I consent to experimental studies under the following conditions:', 'Doy mi consentimiento para estudios experimentales en las siguientes condiciones:'),
        ProcedureKind.drugTrial =>
          tr('I consent to drug trials under the following conditions:', 'Doy mi consentimiento para ensayos de medicamentos en las siguientes condiciones:'),
      };

  String get designatedAgentText => switch (this) {
        ProcedureKind.ect =>
          tr('I have designated an agent under the Power of Attorney portion of this '
              'document to make decisions related to electroconvulsive therapy.', 'He designado a un agente en la parte de Poder de este documento para tomar decisiones relacionadas con la terapia electroconvulsiva.'),
        ProcedureKind.experimental =>
          tr('I have designated an agent under the Power of Attorney portion of this '
              'document to make decisions related to experimental studies.', 'He designado a un agente en la parte de Poder de este documento para tomar decisiones relacionadas con los estudios experimentales.'),
        ProcedureKind.drugTrial =>
          tr('I have designated an agent under the Power of Attorney portion of this '
              'document to make decisions related to drug trials.', 'He designado a un agente en la parte de Poder de este documento para tomar decisiones relacionadas con los ensayos de medicamentos.'),
      };

  String get notConsentText => switch (this) {
        ProcedureKind.ect =>
          tr('I do not consent to the administration of electroconvulsive therapy.', 'No doy mi consentimiento para que se me administre terapia electroconvulsiva.'),
        ProcedureKind.experimental =>
          tr('I do not consent to participation in experimental studies.', 'No doy mi consentimiento para participar en estudios experimentales.'),
        ProcedureKind.drugTrial =>
          tr('I do not consent to participation in any drug trials.', 'No doy mi consentimiento para participar en ningún ensayo de medicamentos.'),
      };

  String get agentAuthorizedText => switch (this) {
        ProcedureKind.ect =>
          tr('My agent is authorized to consent to the administration of '
              'electroconvulsive therapy.', 'Mi agente está autorizado para dar su consentimiento para que se me administre terapia electroconvulsiva.'),
        ProcedureKind.experimental =>
          tr('My agent is authorized to consent to my participation in experimental '
              'studies if, after consultation with my treating physician and any other '
              'individuals my agent deems appropriate, my agent believes that the '
              'potential benefits to me outweigh the possible risks to me.', 'Mi agente está autorizado para dar su consentimiento para mi participación en estudios experimentales si, después de consultar con mi médico tratante y con cualquier otra persona que mi agente considere apropiada, mi agente considera que los posibles beneficios para mí superan los posibles riesgos para mí.'),
        ProcedureKind.drugTrial =>
          tr('My agent is authorized to consent to my participation in drug trials '
              'if, after consultation with my treating physician and any other '
              'individuals my agent deems appropriate, my agent believes that the '
              'potential benefits to me outweigh the possible risks to me.', 'Mi agente está autorizado para dar su consentimiento para mi participación en ensayos de medicamentos si, después de consultar con mi médico tratante y con cualquier otra persona que mi agente considere apropiada, mi agente considera que los posibles beneficios para mí superan los posibles riesgos para mí.'),
      };

  String get agentNotAuthorizedText => switch (this) {
        ProcedureKind.ect =>
          tr('My agent is not authorized to consent to the administration of '
              'electroconvulsive therapy.', 'Mi agente no está autorizado para dar su consentimiento para que se me administre terapia electroconvulsiva.'),
        ProcedureKind.experimental =>
          tr('My agent is not authorized to consent to my participation in '
              'experimental studies.', 'Mi agente no está autorizado para dar su consentimiento para mi participación en estudios experimentales.'),
        ProcedureKind.drugTrial =>
          tr('My agent is not authorized to consent to my participation in drug trials.', 'Mi agente no está autorizado para dar su consentimiento para mi participación en ensayos de medicamentos.'),
      };

  /// The bold under-row note from the official POA (p. 41).
  String get initialsNote => switch (this) {
        ProcedureKind.ect =>
          tr('NOTE: Your agent MAY NOT consent to ECT unless you initial this authorization.', 'NOTA: Su agente NO PUEDE dar su consentimiento para la TEC a menos que usted ponga sus iniciales en esta autorización.'),
        ProcedureKind.experimental =>
          tr('NOTE: Your agent MAY NOT consent to experimental studies unless you initial this authorization.', 'NOTA: Su agente NO PUEDE dar su consentimiento para estudios experimentales a menos que usted ponga sus iniciales en esta autorización.'),
        ProcedureKind.drugTrial =>
          tr('NOTE: Your agent MAY NOT consent to research including drug trials unless you initial this authorization.', 'NOTA: Su agente NO PUEDE dar su consentimiento para investigaciones, incluidos los ensayos de medicamentos, a menos que usted ponga sus iniciales en esta autorización.'),
      };

  String consentValue(DirectivePref prefs) => switch (this) {
        ProcedureKind.ect => prefs.ectConsent,
        ProcedureKind.experimental => prefs.experimentalConsent,
        ProcedureKind.drugTrial => prefs.drugTrialConsent,
      };
}

/// The declarant's own consent rows (Declaration B.3-5 and Combined II.3-5;
/// [withDesignatedAgentRow] adds the Combined's initialed agent-designation
/// row, which per §5836(c) — as the official directions require — must be
/// INITIALED, not checked).
List<pw.Widget> procedureConsentSection({
  required String header,
  required ProcedureKind kind,
  required DirectivePref? prefs,
  required bool withDesignatedAgentRow,
}) =>
    [
      pw.Text(header, style: boldStyle()),
      pw.SizedBox(height: 4),
      if (prefs != null) ...[
        checkRow(
          kind.consentText,
          checked: kind.consentValue(prefs) == consentYes,
        ),
        if (isConsentConditional(kind.consentValue(prefs))) ...[
          checkRow(kind.conditionalLabel, checked: true),
          dataBlock(tr('Conditions:', 'Condiciones:'), consentConditionText(kind.consentValue(prefs))),
        ],
        if (withDesignatedAgentRow)
          initialRow(
            kind.designatedAgentText,
            highlighted: isConsentAgent(kind.consentValue(prefs)),
          ),
        checkRow(
          kind.notConsentText,
          checked: isConsentNo(kind.consentValue(prefs)),
        ),
      ],
    ];

/// The agent-authority rows (POA D.3-5 and Combined III.C.2-4): an initials
/// row per §5836(c) with the official bold NOTE, then the not-authorized
/// checkbox.
List<pw.Widget> procedureAgentAuthoritySection({
  required String header,
  required ProcedureKind kind,
  required DirectivePref? prefs,
  double gapAfterHeader = 4,
}) =>
    [
      pw.Text(header, style: boldStyle()),
      pw.SizedBox(height: gapAfterHeader),
      if (prefs != null) ...[
        initialRow(
          kind.agentAuthorizedText,
          highlighted: isConsentAgent(kind.consentValue(prefs)),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.only(left: 20),
          child: pw.Text(
            kind.initialsNote,
            style: pw.TextStyle(
              fontSize: 9.5,
              fontWeight: pw.FontWeight.bold,
              color: kBlack,
            ),
          ),
        ),
        checkRow(
          kind.agentNotAuthorizedText,
          checked: !isConsentAgent(kind.consentValue(prefs)),
        ),
      ],
    ];

// ─── Additional instructions ────────────────────────────────────────────────

List<pw.Widget> additionalInstructionsSection({
  required AdditionalInstructionsTableData? additional,
  required ParsedOtherContent parsed,
  required String? sideEffectsJson,
}) =>
    [
      pw.Text(tr('6. Additional instructions or information.', '6. Instrucciones o información adicionales.'), style: boldStyle()),
      pw.Text(
        tr('Examples of other instructions or information that may be included:', 'Ejemplos de otras instrucciones o información que se pueden incluir:'),
        style: smallBodyStyle(),
      ),
      pw.SizedBox(height: 4),
      if (additional != null) ...[
        if (additional.activities.isNotEmpty)
          dataBlock(
            tr('Activities that help or worsen symptoms:', 'Actividades que ayudan o empeoran los síntomas:'),
            additional.activities,
          ),
        if (additional.crisisIntervention.isNotEmpty)
          dataBlock(
            tr('Type of intervention preferred in the event of a crisis:', 'Tipo de intervención preferida en caso de crisis:'),
            additional.crisisIntervention,
          ),
        if (additional.healthHistory.isNotEmpty)
          dataBlock(
            tr('Mental and physical health history:', 'Historial de salud mental y física:'),
            additional.healthHistory,
          ),
        if (additional.dietary.isNotEmpty)
          dataBlock(tr('Dietary requirements:', 'Requisitos alimentarios:'), additional.dietary),
        if (additional.religious.isNotEmpty)
          dataBlock(tr('Religious preferences:', 'Preferencias religiosas:'), additional.religious),
        if (additional.childrenCustody.isNotEmpty)
          dataBlock(
            tr('Temporary custody of children:', 'Custodia temporal de los hijos:'),
            additional.childrenCustody,
          ),
        if (additional.familyNotification.isNotEmpty)
          dataBlock(tr('Family notification:', 'Aviso a la familia:'), additional.familyNotification),
        if (additional.recordsDisclosure.isNotEmpty)
          dataBlock(
            tr('Limitations on the release or disclosure of mental health records:', 'Limitaciones a la entrega o divulgación de los registros de salud mental:'),
            recordsDisclosureText(additional.recordsDisclosure),
          ),
        if (additional.petCustody.isNotEmpty)
          dataBlock(
            tr('Temporary care and custody of pets:', 'Cuidado y custodia temporal de las mascotas:'),
            additional.petCustody,
          ),
        if (parsed.deEscalation.isNotEmpty)
          dataBlock(tr('De-escalation techniques:', 'Técnicas para calmar una crisis:'), parsed.deEscalation),
        if (parsed.triggers.isNotEmpty)
          dataBlock(tr('Crisis triggers:', 'Desencadenantes de crisis:'), parsed.triggers),
        if (parsed.reproductiveHealth.isNotEmpty)
          dataBlock(
            tr('Reproductive health preferences:', 'Preferencias de salud reproductiva:'),
            parsed.reproductiveHealth,
          ),
        if (parsed.ectGuidance.isNotEmpty)
          dataBlock(tr('ECT guidance notes:', 'Notas de orientación sobre la TEC:'), parsed.ectGuidance),
        if (parsed.experimentalGuidance.isNotEmpty)
          dataBlock(
            tr('Experimental studies guidance:', 'Orientación sobre estudios experimentales:'),
            parsed.experimentalGuidance,
          ),
        if (parsed.drugTrialGuidance.isNotEmpty)
          dataBlock(tr('Drug trials guidance:', 'Orientación sobre ensayos de medicamentos:'), parsed.drugTrialGuidance),
        if (parsed.otherText.isNotEmpty)
          dataBlock(tr('Other matters of importance:', 'Otros asuntos importantes:'), parsed.otherText),
      ],
      ...experiencedSideEffectsBlocks(sideEffectsJson),
    ];

// ─── Agent designation ──────────────────────────────────────────────────────

List<pw.Widget> agentDesignationSection({
  required Agent? primaryAgent,
  required String declarantName,
  required String preamble,
}) =>
    [
      partHeader(tr('A. Designation of agent', 'A. Designación del agente')),
      pw.Text(preamble, style: bodyStyle()),
      pw.SizedBox(height: 4),
      dataLine(tr('Name of designated person', 'Nombre de la persona designada'), primaryAgent?.fullName ?? ''),
      if (primaryAgent != null && primaryAgent.relationship.isNotEmpty)
        dataLine(tr('Relationship', 'Parentesco o relación'), primaryAgent.relationship),
      dataLine(tr('Address', 'Dirección'), primaryAgent?.streetAddress ?? ''),
      twoCol(
        dataLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal'), primaryAgent?.cityStateZip ?? ''),
        dataLine(tr('Phone Number', 'Número de teléfono'), agentBestPhone(primaryAgent)),
      ),
      pw.SizedBox(height: 4),
      pw.Text(tr("Agent's acceptance:", 'Aceptación del agente:'), style: boldStyle()),
      pw.Text(
        tr(
            'I hereby accept designation as mental health care agent for '
            '${declarantName.isNotEmpty ? declarantName : '(insert name of declarant)'}.',
            'Por la presente acepto la designación como agente de atención de salud '
            'mental de ${declarantName.isNotEmpty ? declarantName : '(escriba el nombre del declarante)'}.'),
        style: bodyStyle(),
      ),
      signatureBlock(tr("Agent's Signature", 'Firma del agente'), name: primaryAgent?.fullName ?? ''),
    ];

List<pw.Widget> alternateAgentSection({
  required Agent? altAgent,
  required String declarantName,
  required double gapBeforeAcceptance,
}) =>
    [
      partHeader(tr('B. Designation of alternative agent', 'B. Designación del agente alternativo')),
      pw.Text(
        tr('In the event that my first agent is unavailable or unable to serve as my '
        'mental health care agent, I hereby designate and appoint the following '
        'individual as my alternative mental health care agent to make mental health '
        'care decisions for me as authorized in this document:', 'En caso de que mi primer agente no esté disponible o no pueda actuar como mi agente de atención de salud mental, por la presente designo y nombro a la siguiente persona como mi agente alternativo de atención de salud mental para tomar decisiones de atención de salud mental en mi nombre, según lo autorizado en este documento:'),
        style: bodyStyle(),
      ),
      pw.SizedBox(height: 4),
      dataLine(tr('Name of designated person', 'Nombre de la persona designada'), altAgent?.fullName ?? ''),
      if (altAgent != null && altAgent.relationship.isNotEmpty)
        dataLine(tr('Relationship', 'Parentesco o relación'), altAgent.relationship),
      dataLine(tr('Address', 'Dirección'), altAgent?.streetAddress ?? ''),
      twoCol(
        dataLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal'), altAgent?.cityStateZip ?? ''),
        dataLine(tr('Phone Number', 'Número de teléfono'), agentBestPhone(altAgent)),
      ),
      pw.SizedBox(height: gapBeforeAcceptance),
      pw.Text(tr("Alternative Agent's acceptance:", 'Aceptación del agente alternativo:'), style: boldStyle()),
      pw.Text(
        tr(
            'I hereby accept designation as alternative mental health care agent for '
            '${declarantName.isNotEmpty ? declarantName : '(insert name of declarant)'}.',
            'Por la presente acepto la designación como agente alternativo de atención '
            'de salud mental de ${declarantName.isNotEmpty ? declarantName : '(escriba el nombre del declarante)'}.'),
        style: bodyStyle(),
      ),
      signatureBlock(
        tr("Alternate Agent's Signature", 'Firma del agente alternativo'),
        name: altAgent?.fullName ?? '',
      ),
    ];

// ─── Agent authority (medications / limitations) ────────────────────────────

List<pw.Widget> medicationAuthorityBlock(DirectivePref prefs) => [
      pw.Text(
        tr('1. Preferences regarding medications for psychiatric treatment.', '1. Preferencias sobre los medicamentos para el tratamiento psiquiátrico.'),
        style: boldStyle(),
      ),
      pw.SizedBox(height: 2),
      checkRow(
        tr('My agent is authorized to consent to the use of any medications after '
        'consultation with my treating psychiatrist and any other persons my agent '
        'considers appropriate.', 'Mi agente está autorizado para dar su consentimiento para el uso de cualquier medicamento después de consultar con mi psiquiatra tratante y con cualquier otra persona que mi agente considere apropiada.'),
        checked: prefs.agentCanConsentMedication,
      ),
      checkRow(
        tr('My agent is not authorized to consent to the use of any medications.', 'Mi agente no está autorizado para dar su consentimiento para el uso de ningún medicamento.'),
        checked: !prefs.agentCanConsentMedication,
      ),
      pw.SizedBox(height: 4),
    ];

List<pw.Widget> agentLimitationsBlock(DirectivePref prefs) => [
      if (prefs.agentAuthorityLimitations.isNotEmpty) ...[
        pw.SizedBox(height: 4),
        dataBlock(
          tr('Additional limitations on agent authority:', 'Limitaciones adicionales a la autoridad del agente:'),
          prefs.agentAuthorityLimitations,
        ),
      ],
    ];

// ─── Guardian ───────────────────────────────────────────────────────────────

List<pw.Widget> guardianSection({
  required GuardianNomination? guardian,
  required List<Agent> agents,
  required String docNoun,
}) {
  final g = resolveGuardianDisplay(guardian, agents);
  return [
    pw.Text(
      tr('I understand that I may nominate a guardian of my person for consideration '
      'by the court if incapacity proceedings are commenced under 20 Pa.C.S. '
      '§ 5511. I understand that the court will appoint a guardian in accordance '
      'with my most recent nomination except for good cause or disqualification. '
      'In the event a court decides to appoint a guardian, I desire the following '
      'person to be appointed:', 'Entiendo que puedo nominar a un tutor de mi persona para que el tribunal lo considere si se inicia un procedimiento de incapacidad conforme a 20 Pa.C.S. § 5511. Entiendo que el tribunal nombrará a un tutor de acuerdo con mi nominación más reciente, salvo que exista una causa justificada o una descalificación. En caso de que un tribunal decida nombrar a un tutor, deseo que se nombre a la siguiente persona:'),
      style: bodyStyle(),
    ),
    pw.SizedBox(height: 4),
    if (g.hasNominee) ...[
      dataLine(tr('Name of Person', 'Nombre de la persona'), g.fullName),
      if (g.relationship.isNotEmpty) dataLine(tr('Relationship', 'Parentesco o relación'), g.relationship),
      dataLine(tr('Address', 'Dirección'), g.address),
      twoCol(
        dataLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal'), g.cityStateZip),
        dataLine(tr('Phone Number', 'Número de teléfono'), g.phone),
      ),
    ] else ...[
      blankLine(tr('Name of Person', 'Nombre de la persona')),
      blankLine(tr('Address', 'Dirección')),
      twoCol(
        blankLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal')),
        blankLine(tr('Phone Number', 'Número de teléfono')),
      ),
    ],
    pw.SizedBox(height: 4),
    checkRow(
      tr('The appointment of a guardian of my person will not give the guardian '
      'the power to revoke, suspend or terminate this $docNoun.', 'El nombramiento de un tutor de mi persona no le dará al tutor la facultad de revocar, suspender o terminar $docNoun.'),
      checked: guardian == null || !guardian.guardianCanRevoke,
    ),
    checkRow(
      tr('Upon appointment of a guardian, I authorize the guardian to revoke, '
      'suspend or terminate this $docNoun.', 'Al nombrarse un tutor, autorizo al tutor a revocar, suspender o terminar $docNoun.'),
      checked: guardian != null && guardian.guardianCanRevoke,
    ),
    if (guardian != null && guardian.guardianCanRevoke)
      guardianNote(guardian.guardianCanRevokeNote),
  ];
}

// ─── Execution / witnesses / sign-on-behalf ─────────────────────────────────

List<pw.Widget> executionSection({
  required Directive directive,
  required String makingSentence,
  required String signatureLabel,
  required String signOnBehalfNoun,
  required WitnessesData? w1,
  required WitnessesData? w2,
  required bool extraGapAfterSentence,
  required bool withWitnessLabel,
}) =>
    [
      pw.Text(makingSentence, style: bodyStyle()),
      if (extraGapAfterSentence) pw.SizedBox(height: 8),
      if (directive.expirationDate != null)
        dataLine(tr('Expiration Date', 'Fecha de vencimiento'), formatExecDate(directive.expirationDate)),
      pw.SizedBox(height: 8),
      // signatureBlock already prints a "Name" line — no duplicate name field.
      signatureBlock(signatureLabel, name: directive.fullName),
      dataLine(
        tr('Address', 'Dirección'),
        [directive.address, directive.address2]
            .where((s) => s.isNotEmpty)
            .join(', '),
      ),
      twoCol(
        dataLine(
          tr('City, State, Zip Code', 'Ciudad, estado, código postal'),
          composeCityStateZip(directive.city, directive.state, directive.zip),
        ),
        dataLine(tr('Phone Number', 'Número de teléfono'), directive.phone),
      ),
      if (directive.county.isNotEmpty) dataLine(tr('County', 'Condado'), directive.county),
      pw.SizedBox(height: 10),
      if (withWitnessLabel) ...[
        pw.Text(tr('Witness Signatures:', 'Firmas de los testigos:'), style: boldStyle()),
        pw.SizedBox(height: 4),
      ],
      twoCol(
        signatureBlock(tr('Witness Signature', 'Firma del testigo'), name: ''),
        signatureBlock(tr('Witness Signature', 'Firma del testigo'), name: ''),
      ),
      witnessDetailBlock(
        tr('Witness 1', 'Testigo 1'),
        w1?.fullName,
        signatureDate: w1?.signatureDate,
      ),
      witnessDetailBlock(
        tr('Witness 2', 'Testigo 2'),
        w2?.fullName,
        signatureDate: w2?.signatureDate,
      ),
      signOnBehalfBlock(signOnBehalfNoun),
    ];

/// The packed records-disclosure answer for the page being built. Its
/// stored labels are English ([RecordsDisclosure]); the Spanish reference
/// copy prints them in Spanish. The person's own words stay as written, and
/// unlabeled (older) text prints unchanged.
String recordsDisclosureText(String raw) {
  if (!isReferenceCopy) return raw;
  final hasLabels = raw.contains(RecordsDisclosure.authorizedLabel) ||
      raw.contains(RecordsDisclosure.notAuthorizedLabel) ||
      raw.contains(RecordsDisclosure.otherLimitsLabel);
  if (!hasLabels) return raw;
  final r = RecordsDisclosure.parse(raw);
  return [
    if (r.authorized.isNotEmpty)
      'Personas autorizadas a recibir mis registros: ${r.authorized}',
    if (r.notAuthorized.isNotEmpty)
      'Personas no autorizadas a recibir mis registros: ${r.notAuthorized}',
    if (r.otherLimits.isNotEmpty)
      'Otras limitaciones a la divulgación: ${r.otherLimits}',
  ].join('\n\n');
}
