/// The per-form statutory prose of the three official PA MHAD forms, verified
/// verbatim against `docs/PA MHAD.pdf` (Disabilities Law Project 2005):
/// Combined pp. 25-32 · Declaration pp. 33-38 · POA pp. 39-45.
///
/// The wording VARIES BETWEEN FORMS in the official booklet itself (e.g. the
/// Combined's revocation clause really says "this Power of Attorney"
/// mid-paragraph on p. 25, and only the Declaration says "Two years AFTER the
/// date"). Those are official quirks, not app drift — do NOT "fix" them.
/// Deliberate app deviations from the official text are marked `App:` below.
///
/// Each string is `tr(English, Spanish)` ([tr] in `form_lang.dart`): the
/// English is the legal text, unchanged; the Spanish is the reference copy's
/// translation OF THAT ENGLISH (owner decision 2026-11-29 — never the 2008
/// PA DHS Spanish edition, which changes legal rules), with the terms of
/// `docs/SPANISH_STYLE.md` and the same official quirks.
library;

import 'package:mhad/domain/model/directive.dart';

import 'form_lang.dart';

/// Resolved prose bundle for one form type. Every string that differs between
/// the three official forms lives here; everything identical lives directly
/// in `pdf_form_sections.dart`.
class FormText {
  final FormType form;
  const FormText(this.form);

  // ── Title (official pp. 25 / 33 / 39) ────────────────────────────────────
  List<String> get titleLines => switch (form) {
        FormType.combined => [
            tr('COMBINED MENTAL HEALTH CARE DECLARATION',
                'FORMULARIO COMBINADO DE DECLARACIÓN'),
            tr('AND POWER OF ATTORNEY FORM',
                'Y PODER DE ATENCIÓN DE SALUD MENTAL'),
          ],
        FormType.declaration => [
            tr('MENTAL HEALTH CARE DECLARATION FORM',
                'FORMULARIO DE DECLARACIÓN DE ATENCIÓN DE SALUD MENTAL'),
          ],
        FormType.poa => [
            tr('MENTAL HEALTH POWER OF ATTORNEY', 'PODER DE SALUD MENTAL'),
          ],
      };

  /// Header-bar title (with the draft label appended by the caller).
  String get headerTitle => switch (form) {
        FormType.combined => tr('Combined Declaration & Power of Attorney',
            'Declaración y Poder Combinados'),
        FormType.declaration =>
          tr('Mental Health Declaration', 'Declaración de Salud Mental'),
        FormType.poa =>
          tr('Mental Health Power of Attorney', 'Poder de Salud Mental'),
      };

  // ── Introduction ─────────────────────────────────────────────────────────
  /// Intro paragraphs; `{name}` is replaced with the declarant's name or a
  /// blank rule. Combined/Declaration are one paragraph; the official POA
  /// (p. 39) splits the same content into three (and says "shall be one of my
  /// treating professionals" where the others say "will be").
  List<String> introParagraphs(String name) => switch (form) {
        FormType.combined => [
            tr(
              'I, $name, having capacity to make mental health decisions, '
                  'willfully and voluntarily make this Declaration and Power of Attorney '
                  'regarding my mental health care. I understand that mental health care includes '
                  'any care, treatment, service or procedure to maintain, diagnose, treat or '
                  'provide for mental health, including any medication program and therapeutic '
                  'treatment. Electroconvulsive therapy may be administered only if I have '
                  'specifically consented to it in this document. I will be the subject of '
                  'laboratory trials or research only if specifically provided for in this '
                  'document. Mental health care does not include psychosurgery or termination '
                  'of parental rights. I understand that my incapacity will be determined by '
                  'examination by a psychiatrist and one of the following: another psychiatrist, '
                  'psychologist, family physician, attending physician or mental health treatment '
                  'professional. Whenever possible, one of the decision makers will be one of '
                  'my treating professionals.',
              'Yo, $name, con capacidad para tomar decisiones de salud mental, hago de manera '
                  'deliberada y voluntaria esta Declaración y Poder sobre mi atención de salud '
                  'mental. Entiendo que la atención de salud mental incluye cualquier cuidado, '
                  'tratamiento, servicio o procedimiento para mantener, diagnosticar, tratar o '
                  'atender la salud mental, incluido cualquier programa de medicamentos y '
                  'tratamiento terapéutico. Solo se me podrá administrar terapia electroconvulsiva '
                  'si he dado mi consentimiento específico para ello en este documento. Solo seré '
                  'objeto de ensayos de laboratorio o investigaciones si este documento lo dispone '
                  'específicamente. La atención de salud mental no incluye la psicocirugía ni la '
                  'terminación de los derechos parentales. Entiendo que mi incapacidad se '
                  'determinará mediante el examen de un psiquiatra y de uno de los siguientes: '
                  'otro psiquiatra, un psicólogo, un médico de familia, un médico tratante o un '
                  'profesional de tratamiento de salud mental. Siempre que sea posible, una de '
                  'las personas que tomen esa decisión será uno de los profesionales que me tratan.',
            ),
          ],
        FormType.declaration => [
            tr(
              'I, $name, having capacity to make mental health decisions, '
                  'willfully and voluntarily make this Declaration regarding my mental health care. '
                  'I understand that mental health care includes any care, treatment, service or '
                  'procedure to maintain, diagnose, treat or provide for mental health, including '
                  'any medication program and therapeutic treatment. Electroconvulsive therapy may '
                  'be administered only if I have specifically consented to it in this document. '
                  'I will be the subject of laboratory trials or research only if specifically '
                  'provided for in this document. Mental health care does not include psychosurgery '
                  'or termination of parental rights. I understand that my incapacity will be '
                  'determined by examination by a psychiatrist and one of the following: another '
                  'psychiatrist, psychologist, family physician, attending physician or mental '
                  'health treatment professional. Whenever possible, one of the decision makers '
                  'will be one of my treating professionals.',
              'Yo, $name, con capacidad para tomar decisiones de salud mental, hago de manera '
                  'deliberada y voluntaria esta Declaración sobre mi atención de salud mental. '
                  'Entiendo que la atención de salud mental incluye cualquier cuidado, tratamiento, '
                  'servicio o procedimiento para mantener, diagnosticar, tratar o atender la salud '
                  'mental, incluido cualquier programa de medicamentos y tratamiento terapéutico. '
                  'Solo se me podrá administrar terapia electroconvulsiva si he dado mi '
                  'consentimiento específico para ello en este documento. Solo seré objeto de '
                  'ensayos de laboratorio o investigaciones si este documento lo dispone '
                  'específicamente. La atención de salud mental no incluye la psicocirugía ni la '
                  'terminación de los derechos parentales. Entiendo que mi incapacidad se '
                  'determinará mediante el examen de un psiquiatra y de uno de los siguientes: '
                  'otro psiquiatra, un psicólogo, un médico de familia, un médico tratante o un '
                  'profesional de tratamiento de salud mental. Siempre que sea posible, una de '
                  'las personas que tomen esa decisión será uno de los profesionales que me tratan.',
            ),
          ],
        FormType.poa => [
            tr(
              'I, $name, having the capacity to make mental health decisions, '
                  'authorize my designated health care agent to make certain decisions on my behalf '
                  'regarding my mental health care. If I have not expressed a choice in this '
                  'document, I authorize my agent to make the decision that my agent determines is '
                  'the decision I would make if I were competent to do so.',
              'Yo, $name, con capacidad para tomar decisiones de salud mental, autorizo a mi '
                  'agente de atención médica designado a tomar ciertas decisiones en mi nombre '
                  'sobre mi atención de salud mental. Si no he expresado una preferencia en este '
                  'documento, autorizo a mi agente a tomar la decisión que mi agente determine que '
                  'yo tomaría si fuera competente para hacerlo.',
            ),
            tr(
              'I understand that mental health care includes any care, treatment, service or '
                  'procedure to maintain, diagnose, treat or provide for mental health, including '
                  'any medication program and therapeutic treatment. Electroconvulsive therapy may '
                  'be administered only if I have specifically consented to it in this document. '
                  'I will be the subject of laboratory trials or research only if specifically '
                  'provided for in this document. Mental health care does not include psychosurgery '
                  'or termination of parental rights.',
              'Entiendo que la atención de salud mental incluye cualquier cuidado, tratamiento, '
                  'servicio o procedimiento para mantener, diagnosticar, tratar o atender la salud '
                  'mental, incluido cualquier programa de medicamentos y tratamiento terapéutico. '
                  'Solo se me podrá administrar terapia electroconvulsiva si he dado mi '
                  'consentimiento específico para ello en este documento. Solo seré objeto de '
                  'ensayos de laboratorio o investigaciones si este documento lo dispone '
                  'específicamente. La atención de salud mental no incluye la psicocirugía ni la '
                  'terminación de los derechos parentales.',
            ),
            tr(
              'I understand that my incapacity will be determined by examination by a '
                  'psychiatrist and one of the following: another psychiatrist, psychologist, '
                  'family physician, attending physician or mental health treatment professional. '
                  'Whenever possible, one of the decision makers shall be one of my treating '
                  'professionals.',
              'Entiendo que mi incapacidad se determinará mediante el examen de un psiquiatra y '
                  'de uno de los siguientes: otro psiquiatra, un psicólogo, un médico de familia, '
                  'un médico tratante o un profesional de tratamiento de salud mental. Siempre que '
                  'sea posible, una de las personas que tomen esa decisión deberá ser uno de los '
                  'profesionales que me tratan.',
            ),
          ],
      };

  // ── Effective time (official pp. 25 / 33 / 40) ───────────────────────────
  String get effectiveHeader => switch (form) {
        FormType.combined => tr(
            'A. When this Combined Mental Health Declaration and Power of Attorney becomes effective',
            'A. Cuándo entran en vigor esta Declaración y Poder de Salud Mental Combinados'),
        FormType.declaration => tr('A. When this Declaration becomes effective',
            'A. Cuándo entra en vigor esta Declaración'),
        FormType.poa => tr('C. When this Power of Attorney becomes effective',
            'C. Cuándo entra en vigor este Poder'),
      };

  /// Official POA says "will become effective"; the other two "becomes".
  String get effectiveLeadIn => switch (form) {
        FormType.combined => tr(
            'This Combined Mental Health Declaration and Power of Attorney becomes '
                'effective at the following designated time:',
            'Esta Declaración y Poder de Salud Mental Combinados entran en vigor en el '
                'siguiente momento designado:'),
        FormType.declaration => tr(
            'This Declaration becomes effective at the following designated time:',
            'Esta Declaración entra en vigor en el siguiente momento designado:'),
        FormType.poa => tr(
            'This Power of Attorney will become effective at the following designated time:',
            'Este Poder entrará en vigor en el siguiente momento designado:'),
      };

  // ── Revocation & Amendments (official pp. 25 / 36 / 43) ──────────────────
  String get revocationHeader => switch (form) {
        FormType.combined =>
          tr('B. Revocation and Amendments', 'B. Revocación y enmiendas'),
        FormType.declaration =>
          tr('C. Revocation and Amendments', 'C. Revocación y enmiendas'),
        FormType.poa =>
          tr('E. Revocation and Amendments', 'E. Revocación y enmiendas'),
      };

  /// Official quirks preserved: the Combined paragraph switches to "this
  /// Power of Attorney" mid-paragraph (p. 25); only the Declaration says
  /// "Two years after" (p. 36; the others say "Two years from").
  /// App: the official POA numbers these items "(4)(5)(6)" (p. 43 typo) —
  /// normalized to (1)(2)(3).
  String get revocationParagraph => switch (form) {
        FormType.combined => tr(
            'This Combined Mental Health Care Declaration and Power of Attorney may be '
                'revoked in whole or in part at any time, either orally or in writing, as '
                'long as I have not been found to be incapable of making mental health '
                'decisions. My revocation will be effective upon communication to my attending '
                'physician or other mental health care provider, either by me or a witness to '
                'my revocation, of the intent to revoke. If I choose to revoke a particular '
                'instruction contained in this Power of Attorney in the manner specified, I '
                'understand that the other instructions contained in this Power of Attorney '
                'will remain effective until:\n'
                '(1) I revoke this Power of Attorney in its entirety;\n'
                '(2) I make a new combined Mental Health Care Declaration and Power of Attorney; or\n'
                '(3) Two years from the date this document was executed.',
            'Esta Declaración y Poder de Atención de Salud Mental Combinados pueden '
                'revocarse total o parcialmente en cualquier momento, de forma oral o por '
                'escrito, siempre que no se haya determinado que soy incapaz de tomar decisiones '
                'de salud mental. Mi revocación será efectiva cuando yo, o un testigo de mi '
                'revocación, comunique la intención de revocar a mi médico tratante o a otro '
                'proveedor de atención de salud mental. Si decido revocar una instrucción '
                'particular contenida en este Poder de la manera especificada, entiendo que las '
                'demás instrucciones contenidas en este Poder seguirán vigentes hasta que:\n'
                '(1) revoque este Poder en su totalidad;\n'
                '(2) haga una nueva Declaración y Poder de Atención de Salud Mental combinados; o\n'
                '(3) se cumplan dos años desde la fecha en que se firmó este documento.'),
        FormType.declaration => tr(
            'This Declaration may be revoked in whole or in part at any time, either '
                'orally or in writing, as long as I have not been found to be incapable of '
                'making mental health decisions. My revocation will be effective upon '
                'communication to my attending physician or other mental health care provider, '
                'either by me or a witness to my revocation, of the intent to revoke. If I '
                'choose to revoke a particular instruction contained in this Declaration in '
                'the manner specified, I understand that the other instructions contained in '
                'this Declaration will remain effective until:\n'
                '(1) I revoke this Declaration in its entirety;\n'
                '(2) I make a new Mental Health Advance Directive; or\n'
                '(3) Two years after the date this document was executed.',
            'Esta Declaración puede revocarse total o parcialmente en cualquier momento, de '
                'forma oral o por escrito, siempre que no se haya determinado que soy incapaz '
                'de tomar decisiones de salud mental. Mi revocación será efectiva cuando yo, o '
                'un testigo de mi revocación, comunique la intención de revocar a mi médico '
                'tratante o a otro proveedor de atención de salud mental. Si decido revocar una '
                'instrucción particular contenida en esta Declaración de la manera especificada, '
                'entiendo que las demás instrucciones contenidas en esta Declaración seguirán '
                'vigentes hasta que:\n'
                '(1) revoque esta Declaración en su totalidad;\n'
                '(2) haga una nueva directiva anticipada de salud mental; o\n'
                '(3) pasen dos años después de la fecha en que se firmó este documento.'),
        FormType.poa => tr(
            'This Power of Attorney may be revoked in whole or in part at any time, either '
                'orally or in writing, as long as I have not been found to be incapable of '
                'making mental health decisions. My revocation will be effective upon '
                'communication to my attending physician or other mental health care provider, '
                'either by me or a witness to my revocation, of the intent to revoke. If I '
                'choose to revoke a particular instruction contained in this Power of Attorney '
                'in the manner specified, I understand that the other instructions contained in '
                'this Power of Attorney will remain effective until:\n'
                '(1) I revoke this Power of Attorney in its entirety;\n'
                '(2) I make a new combined Mental Health Care Declaration and Power of Attorney; or\n'
                '(3) Two years from the date this document was executed.',
            'Este Poder puede revocarse total o parcialmente en cualquier momento, de forma '
                'oral o por escrito, siempre que no se haya determinado que soy incapaz de '
                'tomar decisiones de salud mental. Mi revocación será efectiva cuando yo, o un '
                'testigo de mi revocación, comunique la intención de revocar a mi médico '
                'tratante o a otro proveedor de atención de salud mental. Si decido revocar una '
                'instrucción particular contenida en este Poder de la manera especificada, '
                'entiendo que las demás instrucciones contenidas en este Poder seguirán vigentes '
                'hasta que:\n'
                '(1) revoque este Poder en su totalidad;\n'
                '(2) haga una nueva Declaración y Poder de Atención de Salud Mental combinados; o\n'
                '(3) se cumplan dos años desde la fecha en que se firmó este documento.'),
      };

  /// Official quirks preserved: Combined (p. 25) says "this Advance
  /// Directive … in the same way as the original document … by me, my agent,
  /// or a witness"; Declaration (p. 36) says "this Advance Directive … in the
  /// same way the original document was executed … by me or a witness"; POA
  /// (p. 43) says "this Power of Attorney … by me, my agent, or a witness".
  String get amendmentsParagraph => switch (form) {
        FormType.combined => tr(
            'I may make changes to this Advance Directive at any time, as long as I have '
                'capacity to make mental health care decisions. Any changes will be made in '
                'writing and be signed and witnessed by two individuals in the same way as the '
                'original document. Any changes will be effective as soon the changes are '
                'communicated to my attending physician or other mental health care provider, '
                'either by me, my agent, or a witness to my amendments.',
            'Puedo hacer cambios a esta directiva anticipada en cualquier momento, siempre '
                'que tenga capacidad para tomar decisiones de atención de salud mental. Todo '
                'cambio se hará por escrito, se firmará y será atestiguado por dos personas, de '
                'la misma manera que el documento original. Todo cambio será efectivo tan pronto '
                'como yo, mi agente o un testigo de mis enmiendas lo comunique a mi médico '
                'tratante o a otro proveedor de atención de salud mental.'),
        FormType.declaration => tr(
            'I may make changes to this Advance Directive at any time, as long as I have '
                'capacity to make mental health care decisions. Any changes will be made in '
                'writing and be signed and witnessed by two individuals in the same way the '
                'original document was executed. Any changes will be effective as soon the '
                'changes are communicated to my attending physician or other mental health '
                'care provider, either by me or a witness to my amendments.',
            'Puedo hacer cambios a esta directiva anticipada en cualquier momento, siempre '
                'que tenga capacidad para tomar decisiones de atención de salud mental. Todo '
                'cambio se hará por escrito, se firmará y será atestiguado por dos personas, de '
                'la misma manera en que se firmó el documento original. Todo cambio será '
                'efectivo tan pronto como yo o un testigo de mis enmiendas lo comunique a mi '
                'médico tratante o a otro proveedor de atención de salud mental.'),
        FormType.poa => tr(
            'I may make changes to this Power of Attorney at any time, as long as I have '
                'capacity to make mental health care decisions. Any changes will be made in '
                'writing and be signed and witnessed by two individuals in the same way the '
                'original document was executed. Any changes will be effective as soon the '
                'changes are communicated to my attending physician or other mental health '
                'care provider, either by me, my agent, or a witness to my amendments.',
            'Puedo hacer cambios a este Poder en cualquier momento, siempre que tenga '
                'capacidad para tomar decisiones de atención de salud mental. Todo cambio se '
                'hará por escrito, se firmará y será atestiguado por dos personas, de la misma '
                'manera en que se firmó el documento original. Todo cambio será efectivo tan '
                'pronto como yo, mi agente o un testigo de mis enmiendas lo comunique a mi '
                'médico tratante o a otro proveedor de atención de salud mental.'),
      };

  // ── Termination (official pp. 25 / 36 / 43) ──────────────────────────────
  String get terminationHeader => switch (form) {
        FormType.combined => tr('C. Termination', 'C. Terminación'),
        FormType.declaration => tr('D. Termination', 'D. Terminación'),
        FormType.poa => tr('F. Termination', 'F. Terminación'),
      };

  /// Official quirk preserved: the Combined's termination clause (p. 25) says
  /// "this Declaration" even though the document is the Combined form.
  String get terminationParagraph => switch (form) {
        FormType.combined || FormType.declaration => tr(
            'I understand that this Declaration will automatically terminate two years '
                'from the date of execution, unless I am deemed incapable of making mental '
                'health care decisions at the time that this Declaration would expire.',
            'Entiendo que esta Declaración terminará automáticamente dos años a partir de la '
                'fecha de su firma, a menos que se me considere incapaz de tomar decisiones de '
                'atención de salud mental en el momento en que esta Declaración vencería.'),
        FormType.poa => tr(
            'I understand that this Power of Attorney will automatically terminate two '
                'years from the date of execution unless I am deemed incapable of making '
                'mental health care decisions at the time that the Power of Attorney would expire.',
            'Entiendo que este Poder terminará automáticamente dos años a partir de la fecha '
                'de su firma, a menos que se me considere incapaz de tomar decisiones de '
                'atención de salud mental en el momento en que el Poder vencería.'),
      };

  // ── Agent designation (official pp. 29 / 39) ─────────────────────────────
  /// The Combined (p. 29) appends the "applies only to mental health
  /// decisions that are not addressed in the accompanying signed Declaration"
  /// sentence; the standalone POA (p. 39) does not.
  String get agentDesignationPreamble => switch (form) {
        FormType.combined => tr(
            'I hereby designate and appoint the following person as my agent to make mental '
                'health care decisions for me as authorized in this document. This authorization '
                'applies only to mental health decisions that are not addressed in the '
                'accompanying signed Declaration.',
            'Por la presente designo y nombro a la siguiente persona como mi agente para '
                'tomar decisiones de atención de salud mental en mi nombre, según lo autorizado '
                'en este documento. Esta autorización se aplica solo a las decisiones de salud '
                'mental que no se tratan en la Declaración firmada que acompaña a este documento.'),
        _ => tr(
            'I hereby designate and appoint the following person as my agent to make '
                'mental health care decisions for me as authorized in this document.',
            'Por la presente designo y nombro a la siguiente persona como mi agente para '
                'tomar decisiones de atención de salud mental en mi nombre, según lo autorizado '
                'en este documento.'),
      };

  /// Combined Part III repeats the intro naming the declarant (official p. 29,
  /// which adds "or in the accompanying Declaration").
  String? poaPartIntro(String name) => form == FormType.combined
      ? tr(
          'I, $name, having the capacity to make mental health decisions, '
              'authorize my designated health care agent to make certain decisions on my behalf '
              'regarding my mental health care. If I have not expressed a choice in this document '
              'or in the accompanying Declaration, I authorize my agent to make the decision that '
              'my agent determines is the decision I would make if I were competent to do so.',
          'Yo, $name, con capacidad para tomar decisiones de salud mental, autorizo a mi '
              'agente de atención médica designado a tomar ciertas decisiones en mi nombre sobre '
              'mi atención de salud mental. Si no he expresado una preferencia en este documento '
              'ni en la Declaración que lo acompaña, autorizo a mi agente a tomar la decisión que '
              'mi agente determine que yo tomaría si fuera competente para hacerlo.')
      : null;

  /// Authority preamble (official pp. 30 / 40): the Combined adds
  /// ", or in the accompanying Declaration".
  String get authorityPreamble => switch (form) {
        FormType.combined => tr(
            'I hereby grant to my agent full power and authority to make mental health '
                'care decisions for me consistent with the instructions and limitations set '
                'forth in this document. If I have not expressed a choice in this Power of '
                'Attorney, or in the accompanying Declaration, I authorize my agent to make '
                'the decision that my agent determines is the decision I would make if I '
                'were competent to do so.',
            'Por la presente otorgo a mi agente pleno poder y autoridad para tomar decisiones '
                'de atención de salud mental en mi nombre, de acuerdo con las instrucciones y '
                'limitaciones establecidas en este documento. Si no he expresado una preferencia '
                'en este Poder, ni en la Declaración que lo acompaña, autorizo a mi agente a '
                'tomar la decisión que mi agente determine que yo tomaría si fuera competente '
                'para hacerlo.'),
        _ => tr(
            'I hereby grant to my agent full power and authority to make mental health '
                'care decisions for me consistent with the instructions and limitations set '
                'forth in this Power of Attorney. If I have not expressed a choice in this '
                'Power of Attorney, I authorize my agent to make the decision that my agent '
                'determines is the decision I would make if I were competent to do so.',
            'Por la presente otorgo a mi agente pleno poder y autoridad para tomar decisiones '
                'de atención de salud mental en mi nombre, de acuerdo con las instrucciones y '
                'limitaciones establecidas en este Poder. Si no he expresado una preferencia en '
                'este Poder, autorizo a mi agente a tomar la decisión que mi agente determine '
                'que yo tomaría si fuera competente para hacerlo.'),
      };

  // ── Guardian & execution (official pp. 31 / 37 / 43-44) ──────────────────
  /// The noun in the guardian revoke/suspend/terminate rows. English: the
  /// bare noun (the row says "this …"); Spanish: with its article
  /// ("esta Declaración" / "este Poder"), since the article agrees with it.
  String get guardianDocNoun => switch (form) {
        FormType.combined => tr(
            'Combined Mental Health Care Declaration and Power of Attorney',
            'esta Declaración y Poder de Atención de Salud Mental Combinados'),
        FormType.declaration => tr('Declaration', 'esta Declaración'),
        FormType.poa => tr('Power of Attorney', 'este Poder'),
      };

  /// "I am making this … on the [dateStr]." (official pp. 31 / 37 / 44).
  String executionSentence(String dateStr) => switch (form) {
        FormType.combined => tr(
            'I am making this Combined Mental Health Care Declaration and Power of '
                'Attorney on the $dateStr.',
            'Hago esta Declaración y Poder de Atención de Salud Mental Combinados el $dateStr.'),
        FormType.declaration => tr('I am making this Declaration on the $dateStr.',
            'Hago esta Declaración el $dateStr.'),
        FormType.poa => tr(
            'I am making this Mental Health Care Power of Attorney on the $dateStr.',
            'Hago este Poder de Atención de Salud Mental el $dateStr.'),
      };

  /// App: the official POA (p. 44) misprints "Principle Signature" —
  /// rendered correctly as "Principal Signature".
  String get signatureLabel => form == FormType.poa
      ? tr('Principal Signature', 'Firma de quien otorga el poder')
      : tr('My Signature', 'Mi firma');

  /// The noun in the sign-on-behalf block (official pp. 32 / 38 / 45).
  /// English: the bare noun; Spanish: with its article (see
  /// [guardianDocNoun]).
  String get signOnBehalfNoun => switch (form) {
        FormType.combined => tr(
            'Combined Mental Health Care Declaration and Power of Attorney',
            'esta Declaración y Poder de Atención de Salud Mental Combinados'),
        FormType.declaration => tr('Declaration', 'esta Declaración'),
        FormType.poa => tr('Mental Health Care Power of Attorney',
            'este Poder de Atención de Salud Mental'),
      };
}
