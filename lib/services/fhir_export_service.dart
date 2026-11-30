import 'dart:convert';

import 'package:mhad/constants.dart';
import 'package:mhad/data/database/app_database.dart';
import 'package:mhad/domain/agent_ext.dart';
import 'package:mhad/domain/model/directive.dart';
import 'package:mhad/services/instruction_fields.dart';
import 'package:mhad/utils/medication_display.dart';

/// Generates a FHIR R4 Consent resource JSON from a completed directive.
/// This enables future EHR integration. The output conforms to the FHIR
/// Consent resource structure (http://hl7.org/fhir/consent.html).
class FhirExportService {
  FhirExportService._();

  static String exportAsJson({
    required Directive directive,
    required List<Agent> agents,
    required List<MedicationEntry> medications,
    required DirectivePref? prefs,
    required AdditionalInstructionsTableData? additional,
    List<WitnessesData>? witnesses,
    GuardianNomination? guardian,
    List<DiagnosisEntry>? diagnoses,
  }) {
    final resource = <String, dynamic>{
      'resourceType': 'Consent',
      'id': 'mhad-directive-${directive.id}',
      'meta': {
        'profile': ['http://hl7.org/fhir/StructureDefinition/Consent'],
        'lastUpdated': DateTime.fromMillisecondsSinceEpoch(directive.updatedAt)
            .toIso8601String(),
      },
      'status': directive.status == 'complete' ? 'active' : 'draft',
      'scope': {
        'coding': [
          {
            'system': 'http://terminology.hl7.org/CodeSystem/consentscope',
            'code': 'adr',
            'display': 'Advance Directive',
          }
        ],
      },
      'category': [
        {
          'coding': [
            {
              'system': 'http://loinc.org',
              'code': '83334-6',
              'display': 'Psychiatric advance directive',
            }
          ],
        }
      ],
      'dateTime': DateTime.fromMillisecondsSinceEpoch(directive.updatedAt)
          .toIso8601String(),
    };

    // Patient reference (no actual PII — just a local reference)
    if (directive.fullName.isNotEmpty) {
      resource['patient'] = {
        'display': directive.fullName,
      };
    }

    // Policy — PA Act 194
    resource['policy'] = [
      {
        'authority': 'https://www.legis.state.pa.us',
        'uri': 'https://www.palegis.us/statutes/unconsolidated/law-information?sessYr=2004&sessInd=0&actNum=194',
      }
    ];
    resource['policyRule'] = {
      'text': 'Pennsylvania Mental Health Advance Directive (Act 194 of 2004)',
    };

    // Provisions — treatment preferences
    final provisions = <Map<String, dynamic>>[];

    // Medications
    for (final med in medications) {
      provisions.add({
        'type': med.entryType == MedicationEntryType.exception.name
            ? 'deny'
            : 'permit',
        'code': [
          {
            'text': medicationWithDosage(med.medicationName, med.dosage),
          }
        ],
        if (med.reason.isNotEmpty) 'data': [{'meaning': 'related', 'reference': {'display': med.reason}}],
      });
    }

    // ECT preference
    if (prefs != null) {
      provisions.add({
        'type': prefs.ectConsent == consentYes ? 'permit' : 'deny',
        'code': [
          {
            'coding': [
              {
                'system': 'http://snomed.info/sct',
                'code': '35631009',
                'display': 'Electroconvulsive therapy',
              }
            ],
          }
        ],
      });
    }

    if (provisions.isNotEmpty) {
      // Must be typed <String, dynamic>: the diagnoses branch below reassigns
      // 'provision' to a spread `List<dynamic>`, which would fail a runtime
      // covariance check if this map were inferred as
      // Map<String, List<Map<String, dynamic>>> (crashing FHIR-JSON export for
      // any directive that has both medications/ECT and diagnoses).
      resource['provision'] = <String, dynamic>{
        'provision': provisions,
      };
    }

    // Agents as actors
    final actors = <Map<String, dynamic>>[];
    for (final agent in agents) {
      if (agent.fullName.isEmpty) continue;
      actors.add({
        'role': {
          'coding': [
            {
              'system':
                  'http://terminology.hl7.org/CodeSystem/extra-security-role-type',
              'code': 'HPOWATT',
              'display': 'Healthcare Power of Attorney',
            }
          ],
        },
        'reference': {
          'display': [
            '${agent.fullName} (${agent.agentType})',
            if (agent.fullAddress.isNotEmpty) agent.fullAddress,
            if (agent.bestPhone.isNotEmpty) agent.bestPhone,
          ].join(' · '),
        },
      });
    }
    // Witnesses as actors
    if (witnesses != null) {
      for (final w in witnesses) {
        if (w.fullName.isEmpty) continue;
        actors.add({
          'role': {
            'coding': [
              {
                'system':
                    'http://terminology.hl7.org/CodeSystem/v3-RoleCode',
                'code': 'WIT',
                'display': 'Witness',
              }
            ],
          },
          'reference': {
            'display': [
              '${w.fullName} (Witness ${w.witnessNumber})',
              if (w.fullAddress.isNotEmpty) w.fullAddress,
              if (w.phone.isNotEmpty) w.phone,
            ].join(' · '),
          },
        });
      }
    }

    // Guardian nominee as actor
    if (guardian != null && guardian.nomineeFullName.isNotEmpty) {
      actors.add({
        'role': {
          'coding': [
            {
              'system':
                  'http://terminology.hl7.org/CodeSystem/v3-RoleCode',
              'code': 'GUARD',
              'display': 'Guardian',
            }
          ],
        },
        'reference': {
          'display': [
            '${guardian.nomineeFullName} (${guardian.nomineeRelationship})',
            if (guardian.fullNomineeAddress.isNotEmpty)
              guardian.fullNomineeAddress,
            if (guardian.nomineePhone.isNotEmpty) guardian.nomineePhone,
          ].join(' · '),
        },
      });
    }

    if (actors.isNotEmpty) {
      resource['provision'] ??= {};
      (resource['provision'] as Map)['actor'] = actors;
    }

    // ICD-10 diagnoses
    if (diagnoses != null && diagnoses.isNotEmpty) {
      final diagProvisions = diagnoses.map((d) => <String, dynamic>{
        'type': 'permit',
        'code': [
          {
            'coding': [
              {
                'system': 'http://hl7.org/fhir/sid/icd-10-cm',
                'code': d.icdCode,
                'display': d.name,
              }
            ],
          }
        ],
      }).toList();
      resource['provision'] ??= {};
      final existingProvisions =
          (resource['provision'] as Map)['provision'] as List? ?? [];
      (resource['provision'] as Map)['provision'] = [
        ...existingProvisions,
        ...diagProvisions,
      ];
    }

    // Additional instructions as notes
    final notes = <Map<String, dynamic>>[];
    if (additional != null) {
      void addNote(String label, String value) {
        if (value.isNotEmpty) notes.add({'text': '$label: $value'});
      }
      for (final n in additionalInstructionNotes(additional)) {
        addNote(n.label, n.value);
      }
    }
    if (notes.isNotEmpty) resource['note'] = notes;

    // Source reference — the directive text
    if (directive.effectiveCondition.isNotEmpty) {
      resource['sourceAttachment'] = {
        'contentType': 'text/plain',
        'title': 'Effective condition',
        'data': base64Encode(
            utf8.encode(directive.effectiveCondition)),
      };
    }

    return const JsonEncoder.withIndent('  ').convert(resource);
  }
}
