/// Domain-specific PDF builders for PA MHAD forms: pieces that consume
/// directive data (guardian/consent/medication/diagnosis/facility/witness/
/// room preferences) and turn it into form sections. They build on the
/// presentation primitives in `pdf_layout.dart`. Both are re-exported by
/// `pdf_helpers.dart`.
library;

import 'dart:convert';

import 'package:mhad/constants.dart';
import 'package:mhad/domain/model/other_instructions.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/ui/export/pdf/pdf_layout.dart';
import 'package:pdf/widgets.dart' as pw;

import 'form_lang.dart';

// medicationWithDosage moved to a shared util; re-exported here so the PDF
// builders that import this file keep resolving it unchanged.
export 'package:mhad/utils/medication_display.dart';

/// Resolves the four nominee display fields for the Guardian section based
/// on the `guardian_relation` choice. The Phase-2 GuardianNominationStep
/// blanks the persisted nominee columns for the three non-"different"
/// branches, so PDF generators must fall back to the named agent (or skip
/// rendering entirely for "noPreference") to avoid emitting an empty
/// nominee block. See PROTOTYPE_DIFF_DECISIONS § E.4 and the senior-code-
/// review finding "PDFs gate guardian on nomineeFullName".
class GuardianDisplay {
  final String fullName;
  final String address;       // street only (line 1 + line 2)
  final String cityStateZip;  // "City, State ZIP"
  final String phone;
  final String relationship;

  /// True when the resolved nominee is meaningful and should be rendered.
  /// False for `noPreference` (court decides) or unresolved `sameAs*` with
  /// no matching agent on file.
  final bool hasNominee;

  const GuardianDisplay({
    required this.fullName,
    required this.address,
    this.cityStateZip = '',
    required this.phone,
    required this.relationship,
    required this.hasNominee,
  });

  static const empty = GuardianDisplay(
    fullName: '',
    address: '',
    cityStateZip: '',
    phone: '',
    relationship: '',
    hasNominee: false,
  );
}

/// Compute the effective Guardian display from the persisted row + agents.
///
/// Behavior by `guardianRelation`:
/// * `different` → use the stored nominee fields verbatim.
/// * `sameAsPrimary` / `sameAsAlternate` → resolve to that agent's name +
///   contact + relationship + address. If the agent isn't on file, falls
///   through to the no-nominee state.
/// * `noPreference` (or any unknown value) → empty / hasNominee = false.
GuardianDisplay resolveGuardianDisplay(
  GuardianNomination? guardian,
  List<Agent> agents,
) {
  if (guardian == null) return GuardianDisplay.empty;
    Agent? agentByType(String type) => agents.agentByType(type);
    String pickPhone(Agent a) => a.bestPhone;

  switch (guardian.guardianRelation) {
    case 'sameAsPrimary':
      final a = agentByType('primary');
      if (a == null || a.fullName.isEmpty) return GuardianDisplay.empty;
      return GuardianDisplay(
        fullName: a.fullName,
        address: a.streetAddress,
        cityStateZip: a.cityStateZip,
        phone: pickPhone(a),
        relationship: a.relationship,
        hasNominee: true,
      );
    case 'sameAsAlternate':
      final a = agentByType('alternate');
      if (a == null || a.fullName.isEmpty) return GuardianDisplay.empty;
      return GuardianDisplay(
        fullName: a.fullName,
        address: a.streetAddress,
        cityStateZip: a.cityStateZip,
        phone: pickPhone(a),
        relationship: a.relationship,
        hasNominee: true,
      );
    case 'different':
      if (guardian.nomineeFullName.isEmpty) return GuardianDisplay.empty;
      return GuardianDisplay(
        fullName: guardian.nomineeFullName,
        address: guardian.nomineeStreetAddress,
        cityStateZip: guardian.nomineeCityStateZip,
        phone: guardian.nomineePhone,
        relationship: guardian.nomineeRelationship,
        hasNominee: true,
      );
    case 'noPreference':
    default:
      return GuardianDisplay.empty;
  }
}

/// Formats the medication side effects the user CONFIRMED they are experiencing
/// (from the `directive_prefs.side_effects_json` checklist) into a directive
/// block so the care team can see and handle them. Returns `[]` when none are
/// confirmed. Informational only — never a treatment instruction.
List<pw.Widget> experiencedSideEffectsBlocks(String? sideEffectsJson) {
  if (sideEffectsJson == null || sideEffectsJson.isEmpty) return const [];
  List<dynamic> items;
  try {
    final m = jsonDecode(sideEffectsJson) as Map<String, dynamic>;
    items = (m['items'] as List?) ?? const [];
  } catch (_) {
    return const [];
  }
  final lines = <String>[];
  for (final raw in items.whereType<Map<String, dynamic>>()) {
    if (raw['experiencing'] != true) continue;
    final effect = (raw['effect'] ?? '').toString().trim();
    if (effect.isEmpty) continue;
    final med = (raw['med'] ?? '').toString().trim();
    final adl = (raw['adl'] ?? '').toString().trim();
    final serious = raw['serious'] == true;
    final buf = StringBuffer('• $effect');
    if (med.isNotEmpty) buf.write(' ($med)');
    if (adl.isNotEmpty) buf.write(tr(' — may affect: $adl', ' — puede afectar: $adl'));
    if (serious) buf.write(tr(' — flagged to discuss with my doctor', ' — marcado para hablarlo con mi médico'));
    lines.add(buf.toString());
  }
  if (lines.isEmpty) return const [];
  return [
    dataBlock(
      tr('Medication side effects I am currently experiencing:', 'Efectos secundarios de medicamentos que tengo actualmente:'),
      lines.join('\n'),
      lines: lines.length.clamp(1, 12),
    ),
  ];
}

/// Parse a consent value that may be 'yes', 'no', 'agentDecides', or
/// 'conditional:...'. [isConsentConditional] returns true for 'conditional:...'
/// values (the user consented with conditions); [isConsentNo] / [isConsentAgent]
/// match 'no' / 'agentDecides'.
bool isConsentNo(String value) => value == consentNo;
bool isConsentAgent(String value) => value == consentAgentDecides;
bool isConsentConditional(String value) => value.startsWith(consentConditionalPrefix);
String consentConditionText(String value) => value.startsWith(consentConditionalPrefix)
    ? value.substring(consentConditionalPrefix.length)
    : '';

/// Indented free-form detail printed under a guardianship "yes" condition
/// (the user's qualification of that condition). Renders nothing when empty.
pw.Widget guardianNote(String note) {
  if (note.trim().isEmpty) return pw.SizedBox();
  return pw.Padding(
    padding: const pw.EdgeInsets.only(left: 22, top: 1, bottom: 2),
    child: pw.Text('— ${note.trim()}', style: smallBodyStyle()),
  );
}

// ---------------------------------------------------------------------------
// Tagged "other" field parsing
// ---------------------------------------------------------------------------

/// Content parsed from the AdditionalInstructions.other field which stores
/// de-escalation, triggers, and reproductive health info with tagged prefixes.
class ParsedOtherContent {
  final String deEscalation;
  final String triggers;
  final String reproductiveHealth;
  final String ectGuidance;
  final String experimentalGuidance;
  final String drugTrialGuidance;
  final String otherText;

  const ParsedOtherContent({
    this.deEscalation = '',
    this.triggers = '',
    this.reproductiveHealth = '',
    this.ectGuidance = '',
    this.experimentalGuidance = '',
    this.drugTrialGuidance = '',
    this.otherText = '',
  });
}

/// Parse tagged entries from `other` field — the three sections through
/// the shared [OtherInstructions] format (every line of a section tagged).
/// The guidance tags are legacy: nothing writes them any more, but older
/// saved files may still hold them, so they still print.
ParsedOtherContent parseOtherField(String raw) {
  if (raw.isEmpty) return const ParsedOtherContent();
  const ectTag = '[ECT GUIDANCE] ';
  const expTag = '[EXPERIMENTAL GUIDANCE] ';
  const drugTag = '[DRUG TRIAL GUIDANCE] ';

  final ect = <String>[], exp = <String>[], drug = <String>[];
  final rest = <String>[];
  for (final line in raw.split('\n')) {
    if (line.startsWith(ectTag)) {
      ect.add(line.substring(ectTag.length));
    } else if (line.startsWith(expTag)) {
      exp.add(line.substring(expTag.length));
    } else if (line.startsWith(drugTag)) {
      drug.add(line.substring(drugTag.length));
    } else {
      rest.add(line);
    }
  }
  final o = OtherInstructions.parse(rest.join('\n'));

  return ParsedOtherContent(
    deEscalation: o.deescalation,
    triggers: o.triggers,
    reproductiveHealth: o.reproductive,
    ectGuidance: ect.join('\n').trim(),
    experimentalGuidance: exp.join('\n').trim(),
    drugTrialGuidance: drug.join('\n').trim(),
    otherText: o.other,
  );
}

// ---------------------------------------------------------------------------
// Signing on behalf section (appears at end of each form)
// ---------------------------------------------------------------------------

/// "If the principal is unable to sign..." block per official form.
pw.Widget signOnBehalfBlock(String formTypeDescription) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.SizedBox(height: 10),
      pw.Text(
        tr('If the principal making this $formTypeDescription is unable to sign '
        'this document, another individual may sign on behalf of and at the '
        'direction of the principal. An agent or a person signing on behalf '
        'of the principal may not also be a witness.', 'Si la persona que hace $formTypeDescription no puede firmar este documento, otra persona puede firmar en su nombre y bajo su dirección. Un agente, o una persona que firme en nombre de quien hace el documento, no puede ser también testigo.'),
        style: bodyStyle(),
      ),
      pw.SizedBox(height: 6),
      // The reference copy is never signed (signatureBlock prints where to
      // sign instead of a line).
      if (isReferenceCopy)
        signatureBlock('Firma de la persona que firma en mi nombre')
      else
        blankLine('Signature of person signing on my behalf'),
      blankLine(tr('Name of Person', 'Nombre de la persona')),
      blankLine(tr('Address', 'Dirección')),
      twoCol(blankLine(tr('City, State, Zip Code', 'Ciudad, estado, código postal')), blankLine(tr('Phone Number', 'Número de teléfono'))),
    ],
  );
}

// ---------------------------------------------------------------------------
// Witness block — full details per official form
// ---------------------------------------------------------------------------

/// Witness detail block: Name and Date Signed only. PA Act 194 (20 Pa.C.S.
/// §§ 5822, 5832) requires two adult witnesses but does NOT require a witness
/// to record an address or phone number, so those lines are omitted.
pw.Widget witnessDetailBlock(
  String label,
  String? name, {
  int? signatureDate,
}) {
  // Empty (not an underscore placeholder) when unsigned: dataLine already
  // draws the blank line, so underscores produced a doubled "dotted" line.
  final dateStr = signatureDate != null ? formatExecDate(signatureDate) : '';
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      dataLine(tr('Name of Witness', 'Nombre del testigo'), name ?? ''),
      dataLine(tr('Date Signed', 'Fecha de la firma'), dateStr),
      pw.SizedBox(height: 6),
    ],
  );
}

/// Renders a list of ICD-10 diagnoses.
pw.Widget diagnosisList(List<dynamic> diagnoses) {
  if (diagnoses.isEmpty) return pw.SizedBox.shrink();

  final psychiatric = diagnoses
      .where((d) => d.icdCode.isNotEmpty && d.icdCode.startsWith('F'))
      .toList();
  final medical = diagnoses
      .where((d) => d.icdCode.isNotEmpty && !d.icdCode.startsWith('F'))
      .toList();
  final uncoded = diagnoses.where((d) => d.icdCode.isEmpty).toList();

  pw.Widget buildGroup(String title, List<dynamic> items,
      {bool showCode = true}) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('$title:', style: boldStyle(fontSize: 9)),
        pw.SizedBox(height: 2),
        ...items.map(
          (d) => pw.Padding(
            padding: const pw.EdgeInsets.only(left: 8, bottom: 1),
            child: pw.Text(
              showCode
                  ? '• ${d.icdCode} — ${d.name}'
                  : '• ${d.name}',
              style: bodyStyle(),
            ),
          ),
        ),
        pw.SizedBox(height: 4),
      ],
    );
  }

  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      if (psychiatric.isNotEmpty)
        buildGroup(tr('Psychiatric Diagnoses (ICD-10)', 'Diagnósticos psiquiátricos (CIE-10)'), psychiatric),
      if (medical.isNotEmpty) buildGroup(tr('Medical Diagnoses (ICD-10)', 'Diagnósticos médicos (CIE-10)'), medical),
      if (uncoded.isNotEmpty)
        buildGroup(tr('Other Diagnoses', 'Otros diagnósticos'), uncoded, showCode: false),
      pw.SizedBox(height: 2),
    ],
  );
}

/// Split "Name | Location" format from treatment facility.
String facilityName(String raw) {
  final parts = raw.split(' | ');
  return parts.first;
}

String facilityLocation(String raw) {
  final parts = raw.split(' | ');
  return parts.length > 1 ? parts[1] : '';
}

/// Render a list of facilities from a newline-delimited "Name | Location" string.
pw.Widget facilityList(String raw) {
  final entries = raw.split('\n').where((l) => l.trim().isNotEmpty).toList();
  if (entries.isEmpty) return pw.SizedBox.shrink();
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: entries.map((entry) {
      final name = facilityName(entry);
      final loc = facilityLocation(entry);
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 3),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            dataLine(tr('Name', 'Nombre'), name),
            if (loc.isNotEmpty) dataLine(tr('Address', 'Dirección'), loc),
          ],
        ),
      );
    }).toList(),
  );
}

/// Human-readable room & environment preferences for the PDF — the selected
/// chips, the same-gender-roommate match (schema 16), and the free-text note.
/// Returns null when nothing is set, so callers can skip the block entirely.
String? formatRoomPreferences(DirectivePref? prefs) {
  if (prefs == null) return null;
  final labels = <String, String>{
    'singleRoom': tr('Single room', 'Habitación individual'),
    'windowIfPossible': tr('Window if possible', 'Con ventana si es posible'),
    'quietFloor': tr('Quiet floor', 'Piso tranquilo'),
    'sameGenderRoommate': tr('Same-gender roommate', 'Compañero de habitación del mismo género'),
    'noRoommate': tr('No roommate', 'Sin compañero de habitación'),
    'transAffirmingStaff': tr('Trans-affirming staff', 'Personal que respete a las personas trans'),
    'lowStimulationUnit': tr('Low-stimulation unit', 'Unidad de baja estimulación'),
  };
  final ids = prefs.roomPreferences
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty);
  final chips = <String>[];
  for (final id in ids) {
    var label = labels[id] ?? id;
    if (id == 'sameGenderRoommate') {
      final match = _roommateMatchLabel(prefs.roommateGenderMatch);
      if (match != null) label = tr('$label (match with: $match)', '$label (compartir con: $match)');
    }
    chips.add(label);
  }
  final note = prefs.roomPreferencesNote.trim();
  final parts = <String>[
    if (chips.isNotEmpty) chips.join(', '),
    if (note.isNotEmpty) note,
  ];
  return parts.isEmpty ? null : parts.join('. ');
}

String? _roommateMatchLabel(String raw) {
  final v = raw.trim();
  if (v.isEmpty) return null;
  switch (v) {
    case 'women':
      return tr('Women', 'Mujeres');
    case 'men':
      return tr('Men', 'Hombres');
    case 'sameAsIdentity':
      return tr('Same as my gender identity', 'Del mismo género con el que me identifico');
  }
  if (v.startsWith('specify:')) {
    final t = v.substring('specify:'.length).trim();
    return t.isEmpty ? null : t;
  }
  return v;
}

/// Splits [meds] into the four Act-194 categories used by all PDF builders.
({
  List<MedicationEntry> current,
  List<MedicationEntry> exceptions,
  List<MedicationEntry> limitations,
  List<MedicationEntry> preferred,
}) categorizeMedications(List<MedicationEntry> meds) => (
      current: meds
          .where((m) => m.entryType == MedicationEntryType.current.name)
          .toList(),
      exceptions: meds
          .where((m) => m.entryType == MedicationEntryType.exception.name)
          .toList(),
      limitations: meds
          .where((m) => m.entryType == MedicationEntryType.limitation.name)
          .toList(),
      preferred: meds
          .where((m) => m.entryType == MedicationEntryType.preferred.name)
          .toList(),
    );

/// Returns the best available phone number for an agent, or empty string.
String agentBestPhone(Agent? agent) => agent?.bestPhone ?? '';

