// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navLearn => 'Aprender';

  @override
  String get navAsk => 'Preguntar';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get navMore => 'Más';

  @override
  String get navAutofill => 'Autocompletar';

  @override
  String get navAiAssistant => 'Asistente de IA';

  @override
  String get navDownloadPrint => 'Descargar e imprimir';

  @override
  String get badgeAiReady => 'LISTO';

  @override
  String get badgeAiSetUp => 'ACTIVAR';

  @override
  String get home => 'Inicio';

  @override
  String get education => 'Educación';

  @override
  String get assistant => 'Asistente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get back => 'Atrás';

  @override
  String get next => 'Siguiente';

  @override
  String get done => 'Listo';

  @override
  String get delete => 'Eliminar';

  @override
  String get close => 'Cerrar';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get ok => 'Aceptar';

  @override
  String get retry => 'Reintentar';

  @override
  String get bootErrorTitle => 'La aplicación no pudo iniciarse';

  @override
  String bootErrorBody(Object error) {
    return 'No se pudo cargar algo necesario para iniciar. Sus datos guardados no han cambiado.\n\n$error';
  }

  @override
  String get required => 'Obligatorio';

  @override
  String get personalInfo => 'Información personal';

  @override
  String get fullName => 'Nombre completo';

  @override
  String get dateOfBirth => 'Fecha de nacimiento';

  @override
  String get address => 'Dirección';

  @override
  String get city => 'Ciudad';

  @override
  String get state => 'Estado';

  @override
  String get phone => 'Teléfono';

  @override
  String get effectiveCondition => 'Condición de vigencia';

  @override
  String get medications => 'Medicamentos';

  @override
  String get drugTrials => 'Ensayos Clínicos';

  @override
  String get additionalInstructions => 'Instrucciones adicionales';

  @override
  String get alternateAgent => 'Agente alternativo';

  @override
  String get agentAuthority => 'Autoridad y Límites del Agente';

  @override
  String get guardianNomination => 'Nominación de tutor';

  @override
  String get review => 'Revisar';

  @override
  String get draft => 'Borrador';

  @override
  String get complete => 'Completa';

  @override
  String get expired => 'Vencida';

  @override
  String get revoked => 'Revocada';

  @override
  String get saveAndExit => 'Guardar y salir';

  @override
  String get previewPdf => 'Vista Previa del PDF';

  @override
  String get importFromDocument => 'Importar de Documento';

  @override
  String stepNOfTotal(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String percentComplete(int percent) {
    return '$percent% completado';
  }

  @override
  String lastEdited(String date) {
    return 'Última edición $date';
  }

  @override
  String nSections(int filled, int total) {
    return '$filled de $total secciones';
  }

  @override
  String get procResearchEctLabel => 'Terapia electroconvulsiva (TEC)';

  @override
  String get procResearchExperimentalLabel => 'Estudios experimentales';

  @override
  String get procResearchWhyTheseThree =>
      '¿Por qué estos tres? La Ley 194 de PA exige específicamente un consentimiento documentado para la TEC, los estudios experimentales y los ensayos de medicamentos. Los demás tratamientos se rigen por sus preferencias generales.';

  @override
  String get procResearchAgentAuthority =>
      'Autoridad del agente sobre estos tres: su agente no puede consentir en su nombre a la TEC, a estudios experimentales ni a ensayos de medicamentos, a menos que usted le otorgue expresamente esa facultad más abajo. Sin una autorización expresa, solo usted puede consentir; de lo contrario, no estarán disponibles mientras usted esté incapacitado.';

  @override
  String get procResearchNeverAuthorizedTitle =>
      'Nunca autorizado según la Ley 194 de PA';

  @override
  String get procResearchNeverAuthorizedBody =>
      'Por ley (20 Pa.C.S. § 5836(b)), esta directiva nunca puede otorgar la facultad de consentir a lo siguiente; ninguna cláusula de este documento ni ninguna decisión de su agente puede autorizarlo:';

  @override
  String get procResearchPsychosurgery =>
      'Psicocirugía (cirugía cerebral destinada a cambiar el estado de ánimo o la conducta)';

  @override
  String get procResearchParentalRights => 'Terminación de la patria potestad';

  @override
  String get signScreenPreparing => 'Preparando el paquete para firmar';

  @override
  String get signScreenBackToReview => 'Volver a revisar';

  @override
  String get executionHelpText =>
      'Según 20 Pa.C.S. § 5822 / § 5832, una Directiva Anticipada de Salud Mental debe estar fechada y firmada por usted y contar con dos testigos de 18 años o más, que deben estar presentes cuando usted firme. La aplicación no puede actuar como testigo; este paso le explica qué hacer.';

  @override
  String get executionFinalStepLabel => 'Último paso · en papel';

  @override
  String get executionHeading => 'Hágalo legal, con bolígrafo.';

  @override
  String get executionIntro =>
      'La ley de Pensilvania exige su firma y dos testigos. Firmar una copia impresa es la forma segura de hacerlo; no podemos ser testigos por usted, pero aquí tiene exactamente lo que debe hacer.';

  @override
  String get executionWhyNotAppLead => '¿Por qué no firmar en la aplicación? ';

  @override
  String get executionWhyNotAppBody =>
      'Según la Ley 194, usted firma y fecha la directiva, y dos testigos adultos también la firman. Firmar el ';

  @override
  String get executionSamePaperDocument => 'mismo documento en papel';

  @override
  String get executionWhyNotAppTail =>
      ', juntos, es la forma más segura de que la acepten; esta aplicación no hace firmas electrónicas.';

  @override
  String get executionAnyFormValid =>
      'No tiene que usar un formulario específico. Los formularios oficiales de Pensilvania se recomiendan, pero no son obligatorios: lo que hace válida su directiva es su contenido y que se firme y atestigüe correctamente. Si un centro le da otro formulario, este sigue siendo válido.';

  @override
  String get executionStep1Title => 'Imprima el paquete';

  @override
  String get executionStep1Body =>
      'Imprima el PDF que acabamos de crear. Ya incluye líneas de firma para usted y dos testigos.';

  @override
  String get executionStep2Title => 'Reúna a dos testigos adultos';

  @override
  String get executionStep2Body =>
      'Ambos deben tener 18 años o más y estar en la misma sala que usted cuando firme. (Más abajo se indica quién no puede ser testigo).';

  @override
  String get executionStep3Title =>
      'Todos firman en el mismo lugar y al mismo tiempo';

  @override
  String get executionStep3Body =>
      'Firme y feche la página de testigos delante de ambos testigos. Ellos firman justo después de usted, mientras usted observa.';

  @override
  String get executionWitnessLead => 'Un testigo ';

  @override
  String get executionWitnessCannot => 'no puede';

  @override
  String get executionWitnessRest =>
      ' ser su agente (ni, por precaución, su agente alternativo) ni la persona que firma en su nombre, y debe tener 18 años o más.';

  @override
  String get executionInYourPacket => 'En su paquete';

  @override
  String get executionPacketMhadTitle => 'Su directiva completada';

  @override
  String get executionPacketMhadSub => 'PDF · formato de la Ley 194 de PA';

  @override
  String get executionPacketSignatureTitle => 'Página de firma y testigos';

  @override
  String get executionPacketSignatureSub =>
      'Con su nombre y las líneas de fecha ya completados';

  @override
  String get executionPacketWitnessTitle => 'Guía de requisitos para testigos';

  @override
  String get executionPacketWitnessSub =>
      'Una página: quién puede y quién no puede firmar';

  @override
  String get executionPacketAfterTitle => 'Qué hacer después de firmar';

  @override
  String get executionPacketAfterSub =>
      'A quién darle copias y cómo distribuirlas';

  @override
  String get executionPreviewPacket => 'Ver y abrir el paquete';

  @override
  String get executionNotYetValid =>
      'AÚN NO ES VÁLIDA · SERÁ LEGAL CUANDO USTED LA FIRME Y LA FECHE ANTE 2 TESTIGOS ADULTOS QUE TAMBIÉN FIRMEN';

  @override
  String get reviewStepNotProvidedYet => 'Aún no se ha indicado';

  @override
  String get reviewStepNoInfoEntered => 'No se ingresó información';

  @override
  String reviewStepA11yNoInfo(String label) {
    return '$label. No se ingresó información.';
  }

  @override
  String get reviewStepPrimaryAgent => 'Agente principal';

  @override
  String get reviewStepMedicalDiagnoses => 'Diagnósticos médicos';

  @override
  String get reviewStepName => 'Nombre';

  @override
  String get reviewStepPhone => 'Teléfono';

  @override
  String get reviewStepRelationship => 'Parentesco';

  @override
  String get reviewStepTreatmentFacility => 'Centro de tratamiento';

  @override
  String get reviewStepMedicationConsent => 'Consentimiento sobre medicamentos';

  @override
  String get reviewStepAllergies => 'Alergias';

  @override
  String get reviewStepNeverGive => 'Nunca administrar';

  @override
  String get reviewStepWithLimits => 'Con límites';

  @override
  String get reviewStepPreferred => 'Preferidos';

  @override
  String get reviewStepEctConsent => 'Consentimiento para TEC';

  @override
  String get reviewStepDrugTrials => 'Ensayos de medicamentos';

  @override
  String get reviewValueAgentAuthorized => 'Mi agente está autorizado';

  @override
  String get reviewValueAgentNotAuthorized => 'Mi agente no está autorizado';

  @override
  String get reviewStepActivities => 'Actividades';

  @override
  String get reviewStepDietary => 'Alimentación';

  @override
  String get reviewStepReligious => 'Religión';

  @override
  String get reviewStepChildren => 'Hijos';

  @override
  String get reviewStepRecordsDisclosure => 'Divulgación de registros';

  @override
  String get reviewStepPetCare => 'Cuidado de mascotas';

  @override
  String get reviewStepOther => 'Otro';

  @override
  String reviewStepWhoPhone(String who) {
    return 'Número de teléfono de $who';
  }

  @override
  String reviewStepWhoAddress(String who) {
    return 'Dirección de $who';
  }

  @override
  String get reviewStepYourPrimaryAgent => 'su agente principal';

  @override
  String get reviewStepYourAlternateAgent => 'su agente alternativo';

  @override
  String get reviewStepYourGuardianNominee =>
      'la persona que usted propone como tutor';

  @override
  String get reviewStepOneSectionNeedsAttention =>
      'Todavía hay 1 sección que requiere su atención antes de firmar.';

  @override
  String reviewStepSectionsNeedAttention(int count) {
    return 'Todavía hay $count secciones que requieren su atención antes de firmar.';
  }

  @override
  String get reviewStepAllGood =>
      'Todo se ve bien. Se revisaron todas las secciones.';

  @override
  String reviewStepOptionalGather(String items) {
    return 'Opcional, pero conviene reunirlo antes de firmar: $items. Ayuda a su equipo de atención a comunicarse con las personas que usted nombró; aun así, puede firmar sin estos datos.';
  }

  @override
  String get reviewStepAtAGlance => 'Su directiva de un vistazo';

  @override
  String get reviewStepOptionalCheck => 'Revisión opcional';

  @override
  String get reviewStepRunConsistencyCheck =>
      'Hacer una revisión de coherencia';

  @override
  String get reviewStepConsistencyCheckHelp =>
      'Revisa sus respuestas en busca de contradicciones entre pasos (por ejemplo, un consentimiento del agente que contradice una lista de cosas a evitar) y, si la IA está configurada, añade una revisión opcional de la IA para verificar vacíos. Es opcional; puede firmar sin hacerla.';

  @override
  String get reviewStepReadyToSign => '¿Listo para firmar?';

  @override
  String get reviewStepReadyToSignBody =>
      'Revise todas las secciones anteriores. Cuando esté conforme, toque Vista previa para continuar con la firma y la fecha de la directiva.';

  @override
  String get reviewStepProvidersMustComply => 'Los proveedores deben cumplir ';

  @override
  String get reviewStepProvidersMustComplyBody =>
      'su directiva según la Ley 194 de PA (20 Pa.C.S. §§ 5804, 5842). Un proveedor solo puede negarse a seguir una instrucción si va en contra de la práctica clínica y las normas médicas aceptadas, si el tratamiento no está disponible o si sus propias políticas lo impiden; en ese caso debe informarle a usted o a su agente, dejar constancia del motivo e intentar trasladarle a un proveedor que sí la cumpla.';

  @override
  String get wizardProgressSaved => 'Progreso guardado';

  @override
  String get wizardUnableToLoad => 'No se pudo cargar esta directiva.';

  @override
  String get wizardBackToHome => 'Volver al inicio';

  @override
  String get wizardDirectiveNotFound => 'No se encontró la directiva.';

  @override
  String get wizardPreview => 'Vista previa';

  @override
  String get wizardContinue => 'Continuar';

  @override
  String get wizardSaved => 'Guardado';

  @override
  String get wizardIncompletePrivate =>
      'Algunos campos están incompletos; puede volver más tarde para terminarlos.';

  @override
  String get wizardIncompletePublic =>
      'Algunos campos están incompletos; puede completarlos antes de terminar.';

  @override
  String get wizardExitWithoutSaving => '¿Salir sin guardar?';

  @override
  String get wizardExitPublicBody =>
      'Está en Modo Público: sus datos solo se guardan en la memoria y se perderán cuando se cierre la aplicación.\n\nExporte o imprima su documento antes de salir. Para guardarlo entre sesiones, use el Modo Privado.';

  @override
  String get wizardStay => 'Quedarme';

  @override
  String get wizardExit => 'Salir';

  @override
  String get wizardSaveExitBody =>
      'Se guardará su progreso en este paso. Puede volver más tarde para continuar.';

  @override
  String get wizardYourDirective => 'SU DIRECTIVA';

  @override
  String personalInfoStepReuseDetails(String name) {
    return '¿Usar sus datos de $name?';
  }

  @override
  String get personalInfoStepCopy => 'Copiar';

  @override
  String get personalInfoStepZipFirst =>
      'Primero ingrese un código postal de 5 dígitos.';

  @override
  String personalInfoStepCountyName(String county) {
    return 'Condado de $county';
  }

  @override
  String personalInfoStepFilled(String filled) {
    return 'Completado: $filled';
  }

  @override
  String get personalInfoStepDateFormat =>
      'Use el formato MM/DD/AAAA (mes/día/año)';

  @override
  String get personalInfoStepInvalidDate => 'Fecha no válida';

  @override
  String get personalInfoStepDobFuture =>
      'La fecha de nacimiento no puede ser futura';

  @override
  String get personalInfoStepMustBeAdult =>
      'Debe tener 18 años o más (o ser un menor emancipado) para crear una directiva';

  @override
  String get personalInfoStepSelectDob => 'Seleccione su fecha de nacimiento';

  @override
  String get personalInfoStepHelp =>
      'Indique su nombre legal tal como aparece en sus documentos oficiales. Debe tener 18 años o más, o ser un menor emancipado, para crear una Directiva Anticipada de Salud Mental según la Ley 194 de 2004 de PA.';

  @override
  String get personalInfoStepFullLegalName => 'Nombre legal completo *';

  @override
  String get personalInfoStepFullLegalNameHelper =>
      'Use su nombre legal completo tal como aparece en su identificación oficial';

  @override
  String get personalInfoStepDobLabel => 'Fecha de nacimiento *';

  @override
  String get personalInfoStepDobHelper =>
      'Se usa para verificar su identidad en la directiva';

  @override
  String get personalInfoStepPickDate => 'Elegir fecha';

  @override
  String get personalInfoStepStreetAddress => 'Dirección';

  @override
  String get personalInfoStepStreetAddressHelper =>
      'Su dirección residencial actual';

  @override
  String get personalInfoStepAddress2 => 'Apto., suite, unidad, etc.';

  @override
  String get personalInfoStepCounty => 'Condado';

  @override
  String get personalInfoStepZip => 'Código postal';

  @override
  String get personalInfoStepZipHint => '12345';

  @override
  String get personalInfoStepZipHelper =>
      'Toque el ícono para completar ciudad, condado y estado';

  @override
  String get personalInfoStepZipTooltip =>
      'Completar ciudad, condado y estado a partir del código postal';

  @override
  String get personalInfoStepPhoneInvalid =>
      'Ingrese un número de teléfono válido de 10 dígitos';

  @override
  String get peopleTrustPrimaryAgent => 'AGENTE PRINCIPAL';

  @override
  String get peopleTrustAlternateAgent => 'AGENTE ALTERNATIVO';

  @override
  String get peopleTrustWhatCanTheyDecide => '¿Qué pueden decidir?';

  @override
  String get peopleTrustAuthorityIntro =>
      'Limite o amplíe la autoridad de su agente. Por defecto, la autoridad es amplia.';

  @override
  String get peopleTrustLegendAgentDecides => '“Decide el agente”';

  @override
  String get peopleTrustLegendGrants => ' otorga la facultad; ';

  @override
  String get peopleTrustLegendNo => '“No”';

  @override
  String get peopleTrustLegendWithholds => ' la niega por completo; ';

  @override
  String get peopleTrustLegendIf => '“Si…”';

  @override
  String get peopleTrustLegendCondition =>
      ' le permite añadir una condición con sus propias palabras.';

  @override
  String get peopleTrustAddSomeone => 'Añadir a alguien';

  @override
  String get peopleTrustOptional => 'Opcional';

  @override
  String get peopleTrustContactPicker => 'Selector de contactos';

  @override
  String get peopleTrustPhoneOnFile => 'Teléfono registrado';

  @override
  String get agentDesigHelp =>
      'Su agente debe tener 18 años o más. Según la Ley 194 de PA, no puede ser su proveedor de atención de salud mental ni un empleado de un centro de salud mental o centro residencial donde usted reciba atención, a menos que sea su pariente. Elija a alguien de confianza que respete sus deseos.';

  @override
  String get agentDesigTitle => 'Designación del agente principal';

  @override
  String get agentDesigAgentDefinition =>
      'Un agente (apoderado de atención médica) es la persona que usted elige para tomar decisiones sobre su atención de salud mental en su nombre cuando usted no pueda hacerlo.';

  @override
  String get agentDesigSpouseNote =>
      'Nota: Según la Ley 194 de PA §5838, si designa a su cónyuge como agente, esa designación se revoca automáticamente si cualquiera de los cónyuges solicita el divorcio, a menos que usted indique lo contrario en esta directiva.';

  @override
  String get altAgentHelp =>
      'Su agente debe tener 18 años o más. Salvo que tenga con usted parentesco por consanguinidad, matrimonio o adopción, no puede ser su médico u otro proveedor de atención de salud mental, un empleado de uno de ellos, ni el propietario, operador o empleado de un centro residencial donde usted recibe atención. Elija a alguien de confianza que respete sus deseos.';

  @override
  String get altAgentTitle => 'Designación del agente alternativo';

  @override
  String get altAgentActsIf =>
      'Su agente alternativo actúa si su agente principal no puede o no quiere hacerlo.';

  @override
  String get altAgentSameAuthority =>
      'El agente alternativo tiene la misma autoridad que el agente principal, pero solo interviene cuando el agente principal no puede actuar.';

  @override
  String get altAgentNotRequired =>
      'No está obligado a designar un agente alternativo.';

  @override
  String get agentAuthHelp =>
      'Piénselo con cuidado antes de restringir la autoridad de su agente. Una autoridad amplia le da a su agente flexibilidad para responder a situaciones que usted quizá no prevea.';

  @override
  String get agentAuthIntro =>
      'Por defecto, su agente tiene amplia autoridad para tomar decisiones sobre su tratamiento de salud mental. Aquí puede restringir esa autoridad.';

  @override
  String get agentAuthScopeTitle =>
      'Importante: alcance de la autoridad (20 Pa.C.S. § 5836)';

  @override
  String get agentAuthScopeBody =>
      'La casilla de abajo se aplica SOLO a los medicamentos psiquiátricos en general.\n\nNO incluye:\n  • Terapia electroconvulsiva (TEC)\n  • Estudios o procedimientos experimentales\n  • Ensayos clínicos de medicamentos\n\nSus decisiones de consentimiento sobre la TEC, los estudios experimentales y los ensayos de medicamentos se indican en sus propias páginas, antes en este formulario. Según la Ley 194 de PA, su agente NO PUEDE anular esas decisiones: son obligatorias independientemente de la autoridad del agente.';

  @override
  String get agentAuthStandardLead => 'La norma que su agente debe seguir: ';

  @override
  String get agentAuthStandardBody =>
      'según el § 5836(d), su agente está legalmente obligado a tomar la decisión que usted tomaría si fuera competente, guiándose por lo que escriba en esta directiva y por cualquier instrucción previa clara, después de consultar con los proveedores. Cuanto más complete, más podrán sus decisiones parecerse a las suyas.';

  @override
  String get agentAuthMedication => 'El agente puede consentir a medicamentos';

  @override
  String get agentAuthMedicationSub =>
      'Solo medicamentos psiquiátricos en general; no incluye la TEC';

  @override
  String get agentAuthExamplesField => 'Limitaciones del agente';

  @override
  String get agentAuthExample1 =>
      'Mi agente no puede consentir a la terapia electroconvulsiva (TEC) bajo ninguna circunstancia.';

  @override
  String get agentAuthExample2 =>
      'Mi agente debe consultar con mi terapeuta, el Dr. Smith, antes de aceptar cualquier cambio en mi régimen de medicamentos.';

  @override
  String get agentAuthLimitationsLabel => 'Otros límites o instrucciones';

  @override
  String get guardianNomNoPreference => 'Sin preferencia';

  @override
  String get guardianNomNoPreferenceHint =>
      'Que el tribunal decida a quién nombrar.';

  @override
  String get guardianNomSameAsPrimary =>
      'La misma persona que mi agente principal';

  @override
  String get guardianNomSameAsPrimaryHint =>
      'La opción más sencilla. El tribunal debe seguir su propuesta, salvo que haya causa justificada.';

  @override
  String get guardianNomSameAsAlternate =>
      'La misma persona que mi agente alternativo';

  @override
  String get guardianNomSameAsAlternateHint =>
      'Use esta opción si su agente alternativo sería más adecuado para una tutela de largo plazo.';

  @override
  String get guardianNomDifferent => 'Otra persona';

  @override
  String get guardianNomDifferentHint =>
      'Elija a otra persona; por ejemplo, un abogado, un hermano o un amigo cercano que aún no haya nombrado.';

  @override
  String get guardianNomHelp =>
      'Si un tribunal alguna vez nombra un tutor, debe seguir su propuesta más reciente, salvo por causa justificada o inhabilitación.';

  @override
  String get guardianNomOptionalIntro =>
      'Esta sección es opcional. Puede proponer un tutor por si algún día un tribunal necesita nombrarle uno.';

  @override
  String get guardianNomGuardianVsAgent =>
      'Un tutor no es lo mismo que su agente. Un tutor lo nombra un tribunal en un proceso formal de incapacidad. Esta propuesta le indica al tribunal a quién prefiere usted.';

  @override
  String get guardianNomPreferredGuardian => 'Tutor preferido';

  @override
  String get guardianNomPickWhatFits =>
      'Elija lo que mejor le convenga. El tribunal debe seguir su propuesta, salvo que haya causa justificada o la persona esté inhabilitada.';

  @override
  String get guardianNomNomineeFullName =>
      'Nombre completo de la persona propuesta';

  @override
  String get guardianNomRelationshipToYou => 'Parentesco o relación con usted';

  @override
  String get guardianNomConditionsTitle => 'Condiciones de la tutela';

  @override
  String get guardianNomConditionsIntro =>
      'Si un tribunal nombra a un tutor, elija si el tutor puede revocar, suspender o terminar esta directiva; salvo que usted lo permita, el tribunal da preferencia a que su agente siga decidiendo. Cualquier otra condición que agregue es una orientación para el tribunal.';

  @override
  String get guardianNomCanOverride => 'Puede anular esta directiva';

  @override
  String get guardianNomCanOverrideSub =>
      'Revocarla, suspenderla o darla por terminada.';

  @override
  String get guardianNomCanOverrideHint =>
      '¿Algún límite para anular esta directiva? (opcional)';

  @override
  String diagnosesAlreadyAdded(String name) {
    return '$name ya está agregado';
  }

  @override
  String get diagnosesSearchHint => 'Busque una condición…';

  @override
  String get diagnosesClearSearch => 'Borrar búsqueda';

  @override
  String get diagnosesHelpText =>
      'Busque sus diagnósticos psiquiátricos y médicos mediante los códigos CIE-10 (ICD-10). Son los códigos oficiales de clasificación médica que usan los proveedores de salud. Añadir sus diagnósticos ayuda a su equipo de atención y a su agente a entender sus condiciones.\n\nLos diagnósticos psiquiátricos (códigos F) y los médicos se muestran en secciones separadas.\n\nEsta búsqueda es gratuita y usa el NIH Clinical Tables Service; no consume tokens de IA.';

  @override
  String get diagnosesPsychiatric => 'Psiquiátricos';

  @override
  String get diagnosesMedical => 'Médicos';

  @override
  String get diagnosesEmptyTitle => 'Aún no se han añadido diagnósticos';

  @override
  String get diagnosesEmptyBody =>
      'Use la búsqueda de arriba para encontrar y añadir sus diagnósticos.';

  @override
  String diagnosesAddedOne(int count) {
    return 'Añadida · $count condición';
  }

  @override
  String diagnosesAddedMany(int count) {
    return 'Añadidas · $count condiciones';
  }

  @override
  String diagnosesPsychiatricCount(int count) {
    return 'Psiquiátricos ($count)';
  }

  @override
  String diagnosesMedicalCount(int count) {
    return 'Médicos ($count)';
  }

  @override
  String get diagnosesDoctorSection => 'Médico de atención primaria · opcional';

  @override
  String get diagnosesDoctorName => 'Nombre del médico';

  @override
  String get diagnosesDoctorNameHint => 'Busque por nombre…';

  @override
  String get diagnosesNpiNote =>
      'Nombres de proveedores del registro NPI (NIH Clinical Tables). Verifique los datos antes de confiar en ellos.';

  @override
  String get diagnosesSpecialty => 'Especialidad';

  @override
  String get diagnosesDescribeSemantics =>
      'Describa una condición para encontrar su nombre oficial';

  @override
  String get diagnosesDescribeLead => '¿No sabe el nombre oficial? ';

  @override
  String get diagnosesDescribeBold => 'Describa cómo se manifiesta en usted';

  @override
  String get diagnosesDescribeTail =>
      ' y le sugeriré el código CIE-10 más cercano para que usted lo confirme.';

  @override
  String get diagnosesTry => 'Probar →';

  @override
  String get diagnosesFooter =>
      'No está obligado a indicar nada. Lo que indique llegará a quien usted le dé una copia de su directiva.';

  @override
  String diagnosesAddedName(String name) {
    return 'Se añadió “$name”';
  }

  @override
  String diagnosesAlreadyAddedQuoted(String name) {
    return '“$name” ya está añadido';
  }

  @override
  String get diagnosesDescribeTitle => 'Describa lo que le pasa';

  @override
  String get diagnosesDescribeIntro =>
      'Con sus propias palabras: los síntomas, cómo le afectan y cuándo ocurren. Le sugeriremos posibles condiciones y confirmaremos cada una con el registro CIE-10. Son sugerencias para revisar, no un diagnóstico.';

  @override
  String get diagnosesDescribeHint =>
      'p. ej., largos periodos en los que me siento sin esperanza y no puedo levantarme de la cama';

  @override
  String get diagnosesFinding => 'Buscando…';

  @override
  String get diagnosesFindMatches => 'Buscar coincidencias';

  @override
  String get diagnosesNoMatches =>
      'No hay coincidencias cercanas. Añada más detalles o use el cuadro de búsqueda de la página si conoce parte del nombre.';

  @override
  String get diagnosesSuggestionsNote =>
      'Solo son sugerencias: confírmelas con sus registros o con su médico. Códigos de NIH Clinical Tables (ICD-10-CM).';

  @override
  String get allergiesKindDrug => 'Medicamento';

  @override
  String get allergiesKindFood => 'Alimento';

  @override
  String get allergiesKindMaterial => 'Material';

  @override
  String get allergiesSearchDrugHint => 'Medicamento o clase…';

  @override
  String get allergiesSearchFoodHint => 'Busque alérgenos alimentarios…';

  @override
  String get allergiesSearchMaterialHint => 'Busque alérgenos de materiales…';

  @override
  String get allergiesSearchOtherHint => 'Busque otros alérgenos…';

  @override
  String allergiesAddedToNeverWant(String name) {
    return 'Se añadió $name a “Medicamentos que nunca quiero”.';
  }

  @override
  String get allergiesCodeSevere => 'GRAVE';

  @override
  String get allergiesCodeModerate => 'MOD';

  @override
  String get allergiesCodeMild => 'LEVE';

  @override
  String get allergiesHelpText =>
      'Indique sus alergias a medicamentos, sensibilidades y reacciones adversas previas. El personal de urgencias revisa esta sección primero. Gravedad = Leve / Moderada / Grave. Las alergias y la lista “Medicamentos que nunca quiero” son secciones separadas: añada allí usted mismo cualquier medicamento que rechace.';

  @override
  String get allergiesAddSection => 'Añadir una alergia';

  @override
  String get allergiesSourceRxTerms => 'RxTerms · tablas clínicas de la NLM';

  @override
  String get allergiesSourceIcd => 'ICD-10-CM · tablas clínicas de la NLM';

  @override
  String get allergiesSourceNote =>
      'Las alergias a medicamentos se buscan en RxTerms. Las alergias a alimentos, materiales y otras se buscan en CIE-10 (p. ej., Z91.01 alergia alimentaria, T78.4 alergia no especificada).';

  @override
  String get allergiesSeveritySection => 'Gravedad y reacción';

  @override
  String get allergiesHowSerious => '¿Qué tan grave es?';

  @override
  String get allergiesWhatHappens => 'Qué ocurre';

  @override
  String get allergiesReactionsHint =>
      'p. ej., urticaria, hinchazón, cierre de garganta';

  @override
  String get allergiesNotesLabel => 'Otras notas (opcional)';

  @override
  String get allergiesNotesHint =>
      'p. ej., llevo un autoinyector de epinefrina';

  @override
  String get allergiesAddButton => 'Añadir alergia';

  @override
  String allergiesAddedOne(int count) {
    return 'Añadida · $count alergia';
  }

  @override
  String allergiesAddedMany(int count) {
    return 'Añadidas · $count alergias';
  }

  @override
  String allergiesMatches(int count) {
    return '$count coincidencias';
  }

  @override
  String get allergiesSeverityMild => 'Leve';

  @override
  String get allergiesSeverityMildDesc =>
      'sarpullido, molestias digestivas leves';

  @override
  String get allergiesSeverityModerate => 'Moderada';

  @override
  String get allergiesSeverityModerateDesc => 'urticaria, hinchazón';

  @override
  String get allergiesSeveritySevere => 'Grave';

  @override
  String get allergiesSeveritySevereDesc => 'anafilaxia · urgencias';

  @override
  String allergiesSeveritySemantics(String label) {
    return 'Gravedad: $label';
  }

  @override
  String medsStepMaxPerCategory(int max) {
    return 'Máximo $max medicamentos por categoría';
  }

  @override
  String get medsStepHelpText =>
      'Indique los medicamentos por su nombre. Sus preferencias se aplican a los equivalentes genéricos, de marca y comerciales, salvo que indique lo contrario en las notas; para pedir solo la versión de marca, anótelo en el campo de motivo.\n\nLos medicamentos de índice terapéutico estrecho (NTI), que tienen un margen de seguridad pequeño entre una dosis útil y una dañina, como el litio y la carbamazepina, tienen reglas especiales de sustitución por genéricos según la ley de medicamentos genéricos equivalentes de Pensilvania (Generic Equivalent Drug Law). Aparecen con la etiqueta “NTI” al buscarlos.';

  @override
  String get medsStepHeadsUpLead => 'Atención: ';

  @override
  String get medsStepHeadsUpBody =>
      'su rechazo de un medicamento y los límites que ponga a su uso deben ser respetados por sus proveedores (salvo en los casos limitados del § 5804, en los que deben intentar trasladarle), pero ';

  @override
  String get medsStepHeadsUpBold =>
      'las instrucciones de dosis específicas no son obligatorias';

  @override
  String get medsStepHeadsUpTail =>
      ' para el médico: es él quien elige la dosis.';

  @override
  String get medsStepAgentDecides =>
      'He designado a un agente para que tome decisiones sobre mis medicamentos';

  @override
  String get medsConsentTitle => 'Consentimiento para medicamentos';

  @override
  String get medsConsentYes =>
      'Doy mi consentimiento para los medicamentos que recomiende mi médico tratante.';

  @override
  String get medsConsentYesDescription =>
      'Las excepciones, los límites y las preferencias que indique abajo van con esta opción.';

  @override
  String get medsConsentAgentDescription =>
      'Su agente toma las decisiones sobre sus medicamentos.';

  @override
  String get medsConsentNo =>
      'No doy mi consentimiento para el uso de ningún medicamento.';

  @override
  String get medsConsentNoDescription =>
      'Su directiva dice que no a todos los medicamentos.';

  @override
  String get medsConsentConditional =>
      'Doy mi consentimiento con estas condiciones';

  @override
  String get medsStepCurrentTitle => 'Medicamentos que tomo actualmente';

  @override
  String get medsStepCurrentSubtitle =>
      'Como referencia para su equipo de atención, no es una preferencia';

  @override
  String get medsStepNeverTitle => 'Medicamentos que NUNCA quiero';

  @override
  String get medsStepNeverSubtitle =>
      'Estos medicamentos no deben administrarse';

  @override
  String get medsStepLimitTitle => 'Medicamentos con limitaciones';

  @override
  String get medsStepLimitSubtitle =>
      'Pueden administrarse, pero con restricciones';

  @override
  String get medsStepPreferredTitle => 'Medicamentos preferidos';

  @override
  String get medsStepPreferredSubtitle =>
      'Medicamentos que le han funcionado bien';

  @override
  String get medsStepSideEffectsTitle =>
      'Efectos secundarios que podría estar teniendo';

  @override
  String get medsStepSideEffectsBody =>
      'Para los medicamentos que toma ahora, lea los efectos secundarios e interacciones oficiales de la FDA; no necesita IA. Con el asistente de IA opcional también obtiene una lista breve para marcar, para que su equipo de atención sepa qué afecta sus actividades diarias. No es consejo médico.';

  @override
  String medsStepNtiNote(String note) {
    return 'Medicamento de índice terapéutico estrecho: $note. La ley de Pensilvania prohíbe sustituirlo por un genérico; indique abajo cualquier necesidad de control. (Informativo, no es consejo médico).';
  }

  @override
  String get medNtiNoteBipolar =>
      'Trastorno bipolar: requiere control de los niveles en sangre';

  @override
  String get medNtiNoteBipolarSeizures =>
      'Trastorno bipolar o convulsiones: requiere control de los niveles en sangre';

  @override
  String get medNtiNoteSeizures =>
      'Convulsiones: requiere control de los niveles en sangre';

  @override
  String get medNtiNoteBloodThinner =>
      'Anticoagulante: se receta a menudo junto con otros; requiere control estricto';

  @override
  String get medNtiNoteRespiratory =>
      'Respiratorio: se receta a menudo junto con otros; requiere control estricto';

  @override
  String get medNtiNoteThyroid =>
      'Tiroides: se receta a menudo junto con el litio';

  @override
  String get medsStepDosageLabel => 'Dosis';

  @override
  String get medsStepDosageHint => 'p. ej., 20 mg dos veces al día';

  @override
  String get medsStepReasonLabel => 'Motivo / notas';

  @override
  String medsStepLearnAbout(String name) {
    return 'Información sobre $name';
  }

  @override
  String get medsStepMedlineInfo =>
      'Información en lenguaje sencillo (MedlinePlus)';

  @override
  String get medsStepFdaInfo =>
      'Etiqueta oficial de la FDA (efectos secundarios e interacciones)';

  @override
  String get medsStepRemoveDefault => 'Quitar medicamento';

  @override
  String removeNamed(String name) {
    return 'Quitar $name';
  }

  @override
  String medsStepAddToList(String title) {
    return 'Añadir un medicamento a la lista $title';
  }

  @override
  String get medsStepAddButton => 'Añadir medicamento';

  @override
  String get facilityRoommateWomen => 'Mujeres';

  @override
  String get facilityRoommateMen => 'Hombres';

  @override
  String get facilityRoommateSameAsIdentity =>
      'Del mismo género con el que me identifico';

  @override
  String get facilityRoommateSpecify => 'Quiero especificarlo';

  @override
  String get facilityHelpText =>
      'Puede indicar los centros de tratamiento que prefiere o que quiere evitar. Estas preferencias orientan a su agente y a sus proveedores de tratamiento, pero no siempre será posible respetarlas. Ambas secciones son opcionales.';

  @override
  String get facilityNoPreferenceBanner =>
      'Deje ambas secciones vacías si no tiene preferencia. Su directiva indicará “Sin preferencia” en cuanto a centros de tratamiento.';

  @override
  String get facilityPreferredTitle => 'Centros preferidos';

  @override
  String get facilityPreferredSubtitle =>
      'Centros donde preferiría recibir tratamiento';

  @override
  String get facilityAvoidTitle => 'Centros que prefiero evitar';

  @override
  String get facilityAvoidSubtitle =>
      'Centros donde no quiere recibir tratamiento';

  @override
  String get facilityOtherRoomPrefsLabel => 'Otras preferencias de habitación';

  @override
  String get facilityOtherRoomPrefsHint =>
      'Cualquier otra cosa sobre su habitación o entorno; p. ej., poca luz, cerca de una ventana, lejos de zonas ruidosas…';

  @override
  String get facilityRoomSingle => 'Habitación individual';

  @override
  String get facilityRoomWindow => 'Con ventana si es posible';

  @override
  String get facilityRoomQuietFloor => 'Piso tranquilo';

  @override
  String get facilityRoomSameGender =>
      'Compañero de habitación del mismo género';

  @override
  String get facilityRoomNoRoommate => 'Sin compañero de habitación';

  @override
  String get facilityRoomTransAffirming =>
      'Personal que respete a las personas trans';

  @override
  String get facilityRoomLowStimulation => 'Unidad de baja estimulación';

  @override
  String get facilityRoomPrefsTitle => 'Preferencias de habitación';

  @override
  String get facilityRoomPrefsSubtitle =>
      'Opcional: orienta al personal si hay opciones disponibles.';

  @override
  String get facilityRoommateMatchPrompt =>
      'Para “compañero de habitación del mismo género”, asígnenme con:';

  @override
  String get facilityMatchMeWithLabel => 'Asígnenme con';

  @override
  String get facilityMatchMeWithHint =>
      'Describa su preferencia sobre el compañero de habitación';

  @override
  String get facilityNameLabel => 'Nombre del centro';

  @override
  String get facilityNameHint => 'Escriba para buscar centros';

  @override
  String get facilityLocationLabel => 'Ubicación (opcional)';

  @override
  String get facilityLocationHint => 'p. ej., 123 Main St, Philadelphia, PA';

  @override
  String get facilityRemoveTooltip => 'Quitar centro';

  @override
  String facilityAddToSemantics(String title) {
    return 'Añadir un centro a $title';
  }

  @override
  String get facilityAddButton => 'Añadir centro';

  @override
  String get facilityNpiAttribution =>
      'Nombres de centros del registro NPI (NIH Clinical Tables). Verifique los datos antes de confiar en ellos.';

  @override
  String get addlInstrHelpText =>
      'Todas estas secciones son opcionales. Úselas para orientar a su agente y a su equipo de tratamiento más allá de las preferencias básicas anteriores.';

  @override
  String get addlInstrExample1 =>
      'Escuchar música tranquila y salir a caminar me ayuda en momentos de angustia. Por favor, permítanme usar mi reproductor de música personal.';

  @override
  String get addlInstrExample2 =>
      'Soy vegetariano por motivos religiosos. Por favor, asegúrense de respetar mis necesidades alimentarias durante cualquier hospitalización. También me gustaría tener acceso a un capellán o consejero espiritual.';

  @override
  String get addlInstrExample3 =>
      'Por favor, avisen a mi hermana, Jane Doe, si me ingresan. No contacten a mi excónyuge bajo ninguna circunstancia. Mi terapeuta, el Dr. Smith, debe ser informado de cualquier cambio en el tratamiento.';

  @override
  String get addlInstrActivitiesTitle => 'Actividades y entorno';

  @override
  String get addlInstrActivitiesHint =>
      'Preferencias sobre actividades diarias, entorno, sujeción y aislamiento';

  @override
  String get addlInstrActivitiesDescription =>
      'Describa las actividades que le ayudan a sentirse mejor (p. ej., caminar, leer, música) y sus preferencias sobre el entorno físico durante el tratamiento. También puede indicar si consiente o rechaza el uso de sujeción (ser inmovilizado físicamente o atado, o recibir medicamentos para restringir su movimiento o conducta, lo que se llama “sujeción química”) o de aislamiento (ser confinado solo en una habitación).';

  @override
  String get addlInstrCrisisHint =>
      'Qué ayuda y qué no ayuda durante una crisis';

  @override
  String get addlInstrCrisisDescription =>
      'Según su experiencia, describa qué le ayuda durante una crisis de salud mental y qué empeora las cosas. Esto ayuda a su equipo de tratamiento a responder de la manera que mejor funcione para usted.';

  @override
  String get addlInstrDeescTitle => 'Técnicas para calmarse';

  @override
  String get addlInstrDeescHint =>
      'p. ej., música, respiración profunda, habitación tranquila, manta con peso';

  @override
  String get addlInstrDeescDescription =>
      'Indique técnicas o estrategias específicas que le ayudan a calmarse cuando está angustiado. Por ejemplo: escuchar música, respirar profundamente, estar en una habitación tranquila, usar una manta con peso, hablar con una persona en particular o salir a caminar.';

  @override
  String get addlInstrTriggersTitle => 'Posibles desencadenantes de crisis';

  @override
  String get addlInstrTriggersHint =>
      'p. ej., lugares ruidosos, ciertos temas, estar solo';

  @override
  String get addlInstrTriggersDescription =>
      'Identifique situaciones, entornos o temas que puedan desencadenar o empeorar una crisis. Esto ayuda a su equipo de tratamiento a evitarlos. Por ejemplo: lugares ruidosos, que lo toquen sin permiso, ciertos temas de conversación, quedarse solo o personas específicas.';

  @override
  String get addlInstrHealthHistoryHint =>
      'Antecedentes de salud mental relevantes, diagnósticos, hospitalizaciones';

  @override
  String get addlInstrHealthHistoryDescription =>
      'Resuma sus antecedentes de salud mental relevantes, incluidos diagnósticos previos, hospitalizaciones y tratamientos que funcionaron bien o que no funcionaron. Esto le da contexto a su equipo de tratamiento sobre su historial de atención.';

  @override
  String get addlInstrDietaryTitle => 'Preferencias alimentarias';

  @override
  String get addlInstrDietaryHint =>
      'Restricciones y preferencias alimentarias, normas religiosas sobre la alimentación';

  @override
  String get addlInstrDietaryDescription =>
      'Indique cualquier alergia alimentaria, restricción o preferencia que su equipo de tratamiento deba conocer. Esto incluye normas religiosas sobre la alimentación (p. ej., kosher, halal, vegetariana), intolerancias alimentarias y alimentos que deba evitar por interacciones con medicamentos.';

  @override
  String get addlInstrReligiousTitle => 'Religión y espiritualidad';

  @override
  String get addlInstrReligiousHint =>
      'Prácticas religiosas, necesidades espirituales, contacto con un religioso';

  @override
  String get addlInstrReligiousDescription =>
      'Describa las prácticas religiosas o espirituales que son importantes para usted durante el tratamiento. Puede incluir horarios de oración, visitas de un religioso o capellán, textos u objetos religiosos a los que quiera tener acceso, ayunos o prácticas de afrontamiento basadas en la fe.';

  @override
  String get addlInstrChildrenTitle => 'Hijos y custodia';

  @override
  String get addlInstrChildrenHint =>
      'Instrucciones sobre el cuidado de sus hijos menores';

  @override
  String get addlInstrChildrenDescription =>
      'Si tiene hijos menores o dependientes, describa quién debe cuidarlos si usted es hospitalizado. Incluya los datos de contacto de los cuidadores, información de la escuela y cualquier acuerdo de custodia que su equipo de tratamiento deba conocer.';

  @override
  String get addlInstrFamilyNotifyTitle => 'Aviso a la familia';

  @override
  String get addlInstrFamilyNotifyHint => 'A quién se debe avisar y cómo';

  @override
  String get addlInstrFamilyNotifyDescription =>
      'Indique a quién se debe avisar si usted es hospitalizado o si cambia su tratamiento. Incluya cómo comunicarse con esas personas y qué información se puede compartir. También puede indicar a quién NO se debe contactar.';

  @override
  String get addlInstrPetCareHint =>
      'Instrucciones para el cuidado de sus mascotas';

  @override
  String get addlInstrPetCareDescription =>
      'Si tiene mascotas, describa quién debe cuidarlas si usted es hospitalizado. Incluya los datos de contacto del cuidador, los horarios de alimentación y medicamentos, los contactos del veterinario y cualquier instrucción especial.';

  @override
  String get addlInstrReproTitle => 'Atención de salud reproductiva';

  @override
  String get addlInstrReproHint => 'Pruebas de embarazo, anticoncepción, etc.';

  @override
  String get addlInstrReproDescription =>
      'Describa cualquier preferencia de atención de salud reproductiva que su equipo de tratamiento deba conocer. Puede incluir si desea una prueba de embarazo antes de cambios en los medicamentos, preferencias de anticoncepción o condiciones de salud reproductiva que podrían afectar su tratamiento.';

  @override
  String get addlInstrOtherTitle => 'Otras instrucciones';

  @override
  String get addlInstrOtherHint =>
      'Cualquier otra instrucción no incluida arriba';

  @override
  String get addlInstrOtherDescription =>
      'Use esta sección para cualquier instrucción para su equipo de tratamiento o su agente que no esté incluida en las secciones anteriores. Sirve para todo lo demás que quiera comunicar sobre sus preferencias de atención.';

  @override
  String get addlInstrRecordsTitle => 'Divulgación de registros y limitaciones';

  @override
  String get addlInstrRecordsDescription =>
      'Elija quién puede recibir copias de sus registros de salud mental y quién no. Salvo que usted lo limite, su agente tiene el mismo derecho que usted a ver y divulgar sus registros, y según 20 Pa.C.S. § 5843(b) ese derecho prevalece sobre otras leyes de confidencialidad de Pensilvania (drogas y alcohol, Ley de Procedimientos de Salud Mental, VIH), aunque no sobre la ley federal; así que sea específico.';

  @override
  String get addlInstrRecordsReleaseLabel =>
      'Quién puede recibir mis registros';

  @override
  String get addlInstrRecordsReleaseHint =>
      'p. ej., mi agente Jane Doe; mi equipo de tratamiento; el Dr. Smith';

  @override
  String get addlInstrRecordsWithholdLabel =>
      'Quién NO debe recibir mis registros';

  @override
  String get addlInstrRecordsWithholdHint =>
      'p. ej., mi excónyuge; ciertos familiares';

  @override
  String get addlInstrRecordsOtherLabel =>
      'Otras limitaciones a la divulgación';

  @override
  String get addlInstrRecordsOtherHint =>
      'p. ej., divulgar solo los registros de los últimos 12 meses';

  @override
  String get addlInstrOptionalAddOns => 'Complementos opcionales';

  @override
  String get addlInstrCrisisPlanSubtitle =>
      'Sus señales de alerta temprana, desencadenantes, lo que realmente ayuda y lo que no se debe hacer. La Ley 194 no lo exige, pero es lo primero que leen los agentes y el personal de urgencias.';

  @override
  String get addlInstrUlyssesTitle =>
      'Cláusula de autovinculación (cláusula Ulises)';

  @override
  String get addlInstrUlyssesSubtitle =>
      'Reconozca que, una vez que un psiquiatra y otro profesional determinen que usted no tiene capacidad, no podrá revocar lo que escribió: se mantiene incluso si usted protesta en ese momento, hasta que se determine que vuelve a tener capacidad (20 Pa.C.S. §§ 5825, 5839).';

  @override
  String get effCondHelpText =>
      'Describa las circunstancias en las que quiere que esta directiva entre en vigor; por ejemplo, “cuando un psiquiatra y otro profesional certifiquen que no tengo capacidad para tomar decisiones sobre mi tratamiento”. Según la Ley 194 de PA, la declaración entra en vigor cuando un psiquiatra y uno de los siguientes certifican que usted no tiene capacidad: otro psiquiatra, un psicólogo con licencia, su médico de familia, su médico tratante u otro profesional de tratamiento de salud mental.';

  @override
  String get effCondTakeEffectWhen =>
      'Esta directiva debe entrar en vigor cuando…';

  @override
  String get effCondTriggerTwoTitle =>
      'Un psiquiatra y otro profesional determinen que no tengo capacidad';

  @override
  String get effCondTriggerTwoSubtitle =>
      'El criterio habitual de PA: después de examinarlo, un psiquiatra y otro profesional calificado determinan que usted no puede tomar decisiones sobre su tratamiento de salud mental.';

  @override
  String get effCondTriggerCourtTitle =>
      'Un tribunal determine que no tengo capacidad';

  @override
  String get effCondTriggerCommitTitle => 'Me internen de forma involuntaria';

  @override
  String get effCondAnythingElseTitle =>
      'Algo más sobre cuándo entra en vigor (opcional)';

  @override
  String get effCondAnythingElseSubtitle =>
      'Escriba con sus propias palabras o elija un ejemplo para empezar.';

  @override
  String get effCondExample1 =>
      'Esta directiva entra en vigor cuando yo no pueda tomar por mí mismo decisiones sobre mi tratamiento de salud mental, según lo determinen un psiquiatra y otro profesional calificado después de examinarme.';

  @override
  String get effCondExample2 =>
      'Esta directiva entra en vigor siempre que me ingresen en un centro psiquiátrico o una unidad de crisis, ya sea de forma voluntaria o involuntaria, y yo no pueda comunicar claramente mis deseos.';

  @override
  String get effCondExample3 =>
      'Esta directiva entra en vigor cuando esté atravesando un episodio grave de psicosis, manía o disociación que me impida entender mis opciones de tratamiento o comunicar mis preferencias.';

  @override
  String get effCondExample4 =>
      'Esta directiva entra en vigor cuando le diga a mi agente o a mi proveedor de tratamiento que quiero activarla, o cuando no pueda tomar decisiones coherentes e informadas sobre mi atención de salud mental.';

  @override
  String get effCondExample5 =>
      'Esta directiva entra en vigor cuando mi agente designado, en consulta con cualquier profesional tratante, determine que me beneficiaría que se sigan las preferencias de tratamiento que dejé indicadas.';

  @override
  String get effCondOwnWordsLabel => 'Con sus propias palabras (opcional)';

  @override
  String get effCondDoctorTitle =>
      'Médico preferido para la evaluación (opcional)';

  @override
  String get effCondDoctorSubtitle =>
      'Si tiene un médico preferido para evaluar su capacidad, ingrese sus datos abajo.';

  @override
  String get effCondDoctorNameLabel => 'Nombre del médico';

  @override
  String get effCondDoctorContactLabel => 'Dirección / número de teléfono';

  @override
  String get consentChoiceEctSectionLabel => 'CONSENTIMIENTO PARA TRATAMIENTO';

  @override
  String get consentChoiceEctTitle => 'Terapia electroconvulsiva (TEC)';

  @override
  String get consentChoiceEctSubtitle =>
      'La TEC es un tratamiento psiquiátrico en el que se inducen convulsiones mediante electricidad. Indique sus preferencias abajo.';

  @override
  String get consentChoiceEctHelpText =>
      'La TEC puede ser un tratamiento eficaz para la depresión grave y otras condiciones. Según la ley de PA, usted puede consentir por adelantado, rechazarla por adelantado o establecer condiciones.';

  @override
  String get consentChoiceEctInfoBannerText =>
      'Según la Ley 194 de PA, su agente no puede consentir a la TEC a menos que usted lo autorice expresamente aquí.';

  @override
  String get consentChoiceEctNoTitle => 'No consiento a la TEC';

  @override
  String get consentChoiceEctNoDescription => 'No se me debe aplicar la TEC.';

  @override
  String get consentChoiceEctYesTitle => 'Consiento a la TEC';

  @override
  String get consentChoiceEctYesDescription =>
      'Mi proveedor puede aplicar la TEC si está indicada.';

  @override
  String get consentChoiceEctAgentTitle => 'Mi agente decidirá sobre la TEC';

  @override
  String get consentChoiceEctAgentDescription =>
      'Autorice a su agente a consentir o rechazar la TEC en su nombre.';

  @override
  String get consentChoiceEctConditionalHint =>
      'p. ej., solo si otros tratamientos no han funcionado y mi agente está de acuerdo';

  @override
  String get consentChoiceExperimentalSectionLabel =>
      'CONSENTIMIENTO PARA INVESTIGACIÓN';

  @override
  String get consentChoiceExperimentalSubtitle =>
      'Indique sus preferencias sobre participar en investigaciones experimentales durante el tratamiento de salud mental.';

  @override
  String get consentChoiceExperimentalHelpText =>
      'Usted tiene derecho a consentir o a negarse a participar en investigaciones experimentales. Sus preferencias aquí orientarán a su equipo de atención y a su agente.';

  @override
  String get consentChoiceExperimentalInfoBannerText =>
      'Según la Ley 194 de PA, su agente no puede consentir a investigaciones experimentales a menos que usted lo autorice expresamente aquí.';

  @override
  String get consentChoiceExperimentalNoDescription =>
      'Me niego a participar en estudios experimentales.';

  @override
  String get consentChoiceExperimentalYesTitle =>
      'Consiento a participar en estudios experimentales';

  @override
  String get consentChoiceExperimentalYesDescription =>
      'Estoy dispuesto a participar en estudios de investigación durante el tratamiento.';

  @override
  String get consentChoiceExperimentalConditionalHint =>
      'p. ej., solo estudios no invasivos aprobados por mi agente';

  @override
  String get consentChoiceDrugTrialsSectionLabel => 'ENSAYOS CLÍNICOS';

  @override
  String get consentChoiceDrugTrialsSubtitle =>
      'Indique sus preferencias sobre participar en ensayos clínicos de medicamentos durante el tratamiento de salud mental.';

  @override
  String get consentChoiceDrugTrialsHelpText =>
      'Los ensayos clínicos de medicamentos prueban medicamentos nuevos. Puede consentir, negarse o establecer condiciones para su participación.';

  @override
  String get consentChoiceDrugTrialsInfoBannerText =>
      'Según la Ley 194 de PA, su agente no puede consentir a ensayos de medicamentos a menos que usted lo autorice expresamente aquí.';

  @override
  String get consentChoiceDrugTrialsNoDescription =>
      'Me niego a participar en ensayos de medicamentos.';

  @override
  String get consentChoiceDrugTrialsYesTitle =>
      'Consiento a participar en ensayos de medicamentos';

  @override
  String get consentChoiceDrugTrialsYesDescription =>
      'Estoy dispuesto a participar en ensayos clínicos de medicamentos.';

  @override
  String get consentChoiceDrugTrialsConditionalHint =>
      'p. ej., solo ensayos con un supervisor de seguridad independiente';

  @override
  String get consentChoiceConditionalTitle =>
      'Consiento bajo condiciones específicas';

  @override
  String get consentChoiceConditionalDescription =>
      'Describa las condiciones en el cuadro de abajo.';

  @override
  String get consentChoiceNoConsentTitle => 'No consiento';

  @override
  String get consentChoiceConsentTitle => 'Consiento';

  @override
  String get consentChoiceEctPoaAuthorized =>
      'Mi agente está autorizado a dar su consentimiento para la administración de terapia electroconvulsiva.';

  @override
  String get consentChoiceEctPoaNotAuthorized =>
      'Mi agente no está autorizado a dar su consentimiento para la administración de terapia electroconvulsiva.';

  @override
  String get consentChoiceExperimentalPoaAuthorized =>
      'Mi agente está autorizado a dar su consentimiento para mi participación en estudios experimentales si, después de consultar con mi médico tratante y con cualquier otra persona que considere apropiada, cree que los posibles beneficios para mí superan los posibles riesgos.';

  @override
  String get consentChoiceExperimentalPoaNotAuthorized =>
      'Mi agente no está autorizado a dar su consentimiento para mi participación en estudios experimentales.';

  @override
  String get consentChoiceDrugTrialsPoaAuthorized =>
      'Mi agente está autorizado a dar su consentimiento para mi participación en ensayos de medicamentos si, después de consultar con mi médico tratante y con cualquier otra persona que considere apropiada, cree que los posibles beneficios para mí superan los posibles riesgos.';

  @override
  String get consentChoiceDrugTrialsPoaNotAuthorized =>
      'Mi agente no está autorizado a dar su consentimiento para mi participación en ensayos de medicamentos.';

  @override
  String get consentChoicePoaAuthorizedNote =>
      'El formulario oficial le pide poner sus iniciales junto a esta opción en el formulario impreso; su agente solo puede dar su consentimiento si usted lo hace.';

  @override
  String get consentChoicePoaNotAuthorizedNote =>
      'Su agente no puede dar su consentimiento para esto en su nombre.';

  @override
  String get consentChoiceAgentDecidesTitle => 'Mi agente decidirá';

  @override
  String get consentChoiceAgentDecidesDescription =>
      'Autorice a su agente a consentir o rechazar en su nombre.';

  @override
  String get voiceInputOpenDictation => 'Abrir dictado por voz';

  @override
  String get voiceInputDictateText => 'Dictar texto';

  @override
  String get savedImportCouldNotRead => 'No se pudo leer ese archivo.';

  @override
  String get savedImportImportedAsDraft =>
      'Se importó como borrador editable. Después de revisarlo, vuelva a firmarlo y a reunir testigos para que sea válido de nuevo; la firma anterior no se conserva.';

  @override
  String get contactPickerBtnMissingName => 'nombre';

  @override
  String get contactPickerBtnMissingAddress => 'dirección';

  @override
  String get contactPickerBtnMissingPhone => 'número de teléfono';

  @override
  String contactPickerBtnMissingFields(String fields) {
    return 'Al contacto le falta: $fields. Complete manualmente los campos que faltan.';
  }

  @override
  String get contactPickerBtnImportA11y => 'Importar de contactos';

  @override
  String get contactPickerBtnImport => 'Importar de Contactos';

  @override
  String medAutoSelectA11y(String name) {
    return 'Seleccionar el medicamento $name';
  }

  @override
  String medAutoSelectNtiA11y(String name) {
    return 'Seleccionar el medicamento $name, medicamento de índice terapéutico estrecho';
  }

  @override
  String get medAutoNtiTooltip =>
      'Medicamento de índice terapéutico estrecho (NTI): no se permite sustituirlo por un genérico en PA';

  @override
  String get medAutoNtiBadge => 'NTI';

  @override
  String medAutoSelectStrengthA11y(String medication) {
    return 'Seleccionar $medication';
  }

  @override
  String get medAutoFieldLabel => 'Medicamento';

  @override
  String get medAutoSearchingA11y => 'Buscando medicamentos';

  @override
  String get wizardHelpA11y => 'Ayuda para este paso. Abre la hoja de ayuda.';

  @override
  String get wizardHelpButton => 'Ayuda';

  @override
  String get wizardHelpLearnMore => 'Más información';

  @override
  String get neverWantCrossAddTitle =>
      '¿Añadir a “Medicamentos que nunca quiero”?';

  @override
  String get neverWantCrossAddBodySingle =>
      'Indicó una alergia a un medicamento. ¿También quiere rechazarlo como medicamento y añadirlo a su lista “Medicamentos que nunca quiero”?';

  @override
  String get neverWantCrossAddBodyMulti =>
      'Indicó estas alergias a medicamentos. Elija las que también quiera rechazar como medicamentos; se añadirán a su lista “Medicamentos que nunca quiero”.';

  @override
  String get neverWantCrossAddNotNow => 'Ahora no';

  @override
  String get neverWantCrossAddConfirmSingle => 'Añadir a la lista';

  @override
  String get neverWantCrossAddConfirmMulti => 'Añadir los seleccionados';

  @override
  String get exampleTextSeeExamples => 'Ver ejemplos';

  @override
  String exampleTextTitle(String fieldName) {
    return 'Ejemplo: $fieldName';
  }

  @override
  String get exampleTextIntro =>
      'Estos son algunos ejemplos de lo que otras personas han escrito. Use sus propias palabras para describir sus preferencias.';

  @override
  String exampleTextNumbered(int number) {
    return 'Ejemplo $number';
  }

  @override
  String get exampleTextDisclaimer =>
      'Son solo ejemplos. Su directiva debe reflejar sus propios deseos y circunstancias.';

  @override
  String get exampleTextGotIt => 'Entendido';

  @override
  String get quizQ1Headline =>
      '¿Tiene a alguien en mente que **hable por usted**?';

  @override
  String get quizQ1Sub =>
      'Un familiar, pareja o amigo cercano que pueda tomar decisiones sobre su tratamiento si usted no puede.';

  @override
  String get quizQ1O1Label => 'Sí, y confío plenamente en esa persona';

  @override
  String get quizQ1O1Hint =>
      'Probablemente le convenga un formulario Combinado o solo de Poder de Salud Mental.';

  @override
  String get quizQ1O2Label => 'Sí, pero quiero poner límites firmes';

  @override
  String get quizQ1O2Hint =>
      'El Combinado le da tanto un agente como una declaración obligatoria.';

  @override
  String get quizQ1O3Label =>
      'No, quiero que los proveedores sigan mis deseos por escrito';

  @override
  String get quizQ1O3Hint => 'Solo Declaración es para usted.';

  @override
  String get quizQ1O4Label => 'Todavía no estoy seguro';

  @override
  String get quizQ1O4Hint => 'No hay problema; podemos volver a esto.';

  @override
  String get quizQ2Headline =>
      '¿Quiere **dejar por escrito** preferencias de tratamiento específicas?';

  @override
  String get quizQ2Sub =>
      'Medicamentos, centros, TEC, estudios experimentales, ensayos de medicamentos.';

  @override
  String get quizQ2O1Label =>
      'Sí, hay cosas concretas que quiero o que rechazo';

  @override
  String get quizQ2O1Hint =>
      'Probablemente le convenga un formulario Combinado o de Declaración.';

  @override
  String get quizQ2O2Label =>
      'Algunas preferencias, pero prefiero que decida mi agente';

  @override
  String get quizQ2O2Hint =>
      'El Combinado también sirve: el agente decide en lo que usted no escribió.';

  @override
  String get quizQ2O3Label => 'No, que mi agente o los médicos decidan todo';

  @override
  String get quizQ2O3Hint =>
      'Solo Poder de Salud Mental es la opción más sencilla.';

  @override
  String get quizQ2O4Hint =>
      'No hay problema; el Combinado deja ambas opciones abiertas.';

  @override
  String get quizQ3Headline =>
      'Si usted no puede decidir, ¿**qué voz** debe llegar primero a los médicos?';

  @override
  String get quizQ3Sub =>
      '¿La directiva que escribe hoy o la persona en quien confía?';

  @override
  String get quizQ3O1Label =>
      'Lo que escribí, incluso por encima de lo que alguien diga en ese momento';

  @override
  String get quizQ3O1Hint =>
      'Solo Declaración, o Combinado con preferencias escritas sólidas.';

  @override
  String get quizQ3O2Label =>
      'Mi agente, que puede evaluar la situación en el momento';

  @override
  String get quizQ3O2Hint =>
      'Solo Poder de Salud Mental, o Combinado con amplia autoridad para el agente.';

  @override
  String get quizQ3O3Label =>
      'Ambos: lo que escribí, y mi agente completa lo que falte';

  @override
  String get quizQ3O3Hint => 'El Combinado es la opción que mejor encaja.';

  @override
  String get quizQ3O4Hint =>
      'No hay problema; el Combinado admite ambos caminos.';

  @override
  String get quizQ4Headline =>
      '¿Qué es lo **más importante** que este documento hace por usted?';

  @override
  String get quizQ4Sub =>
      'No hay respuestas incorrectas; esto solo confirma lo que vemos.';

  @override
  String get quizQ4O1Label =>
      'Nombra a las personas en quienes confío para hablar por mí';

  @override
  String get quizQ4O1Hint => 'Combinado o solo Poder de Salud Mental.';

  @override
  String get quizQ4O2Label =>
      'Deja fijados los tratamientos concretos que quiero o que rechazo';

  @override
  String get quizQ4O2Hint => 'Combinado o solo Declaración.';

  @override
  String get quizQ4O3Label => 'Ambas cosas, por igual';

  @override
  String get quizQ4O3Hint => 'Combinado.';

  @override
  String get quizQ4O4Label => 'Simplemente tener algo registrado';

  @override
  String get quizQ4O4Hint =>
      'Cualquier formulario sirve. El Combinado ofrece la cobertura más amplia.';

  @override
  String quizQuestionEyebrow(int current, int total) {
    return 'Ayúdeme a elegir · pregunta $current de $total';
  }

  @override
  String get quizInYourWords => 'Con sus palabras';

  @override
  String get quizResultEyebrow => 'Ayúdeme a elegir · resultado';

  @override
  String get quizRecommendedForYou => 'Recomendado para usted';

  @override
  String get quizYouProbablyWant => 'Probablemente le convenga\n';

  @override
  String get quizLegendDeclaration => 'Solo Declaración';

  @override
  String get quizLegendPoa => 'Solo Poder de Salud Mental';

  @override
  String get quizRetake => 'Repetir';

  @override
  String quizUseForm(String formName) {
    return 'Usar $formName';
  }

  @override
  String get quizFormNamePoa => 'Poder de Salud Mental';

  @override
  String get quizExplainCombined =>
      'Incluye sus preferencias de tratamiento Y la designación de un agente. Es la opción más completa y la que elige la mayoría de las personas.';

  @override
  String get quizExplainPoa =>
      'Designa a un agente para que tome decisiones por usted, sin fijar preferencias de tratamiento específicas. Es mejor cuando confía plenamente en alguien y quiere que esa persona decida en el momento.';

  @override
  String get quizExplainDeclaration =>
      'Documenta sus preferencias de tratamiento sin nombrar a un agente. Su equipo de tratamiento seguirá directamente sus deseos por escrito.';

  @override
  String get aiSuggestDraftTitle => 'Borrador de la IA';

  @override
  String get aiSuggestYourText => 'Su texto:';

  @override
  String get aiSuggestDraftLabel => 'Borrador de la IA:';

  @override
  String get aiSuggestSuggestionLabel => 'Sugerencia de la IA:';

  @override
  String aiSuggestReviewCarefully(String notAdvice) {
    return '$notAdvice Revíselo con cuidado.';
  }

  @override
  String get aiSuggestDismiss => 'Descartar';

  @override
  String get aiSuggestAddToMine => 'Añadir a lo mío';

  @override
  String get aiSuggestUseDraft => 'Usar este borrador';

  @override
  String get aiSuggestUseInstead => 'Usar en su lugar';

  @override
  String get aiSuggestAppliedA11y =>
      'Se aplicó la sugerencia de la IA. Puede deshacerla.';

  @override
  String get aiSuggestApplied => 'Se aplicó la sugerencia de la IA.';

  @override
  String get aiSuggestUndo => 'Deshacer';

  @override
  String aiSuggestLoadingA11y(String fieldName) {
    return 'Sugerencia de IA, cargando una sugerencia para $fieldName';
  }

  @override
  String aiSuggestForFieldA11y(String fieldName) {
    return 'Sugerencia de IA para $fieldName';
  }

  @override
  String get aiSuggestSetupA11y =>
      'Configure el Asistente de IA para usar sugerencias';

  @override
  String get aiSuggestTooltip =>
      'Obtener una sugerencia de la IA para este campo';

  @override
  String get aiSuggestSetupTooltip =>
      'Configure el Asistente de IA para usar esta función';

  @override
  String get aiSuggestIconTooltip => 'Sugerencia de la IA';

  @override
  String get contactSheetPermissionRequired =>
      'Se necesita permiso para acceder a los contactos para importar.';

  @override
  String get contactSheetRolePrimaryAgent => 'agente principal';

  @override
  String get contactSheetPickYour => 'Elija a su ';

  @override
  String get contactSheetLocalOnly =>
      'De los contactos de su teléfono. Nunca los subimos; la búsqueda se hace en su dispositivo.';

  @override
  String get contactSheetSearchHint => 'Buscar por nombre o número';

  @override
  String contactSheetContactsCount(int count) {
    return 'Contactos · $count';
  }

  @override
  String get contactSheetPickAContact => 'Elija un contacto';

  @override
  String contactSheetUseName(String name) {
    return 'Usar a $name';
  }

  @override
  String get contactSheetThisContact => 'este contacto';

  @override
  String get contactSheetLooksLikeProvider => 'Parece un proveedor';

  @override
  String get contactSheetUnder18 => 'Menor de 18';

  @override
  String contactSheetWarnConfirm(String note) {
    return '⚠ $note: confirme que no le está dando tratamiento';
  }

  @override
  String get contactSheetEligible => '✓ Cumple los requisitos · 18+';

  @override
  String get contactSheetEnterManually => 'Ingresar a alguien manualmente';

  @override
  String get contactSheetHardBlock => 'bloqueo';

  @override
  String get contactSheetSoftWarn => 'advertencia';

  @override
  String get contactSheetRuleProvider =>
      'Su proveedor tratante actual o un empleado suyo';

  @override
  String get contactSheetRuleFacilityOwner =>
      'El propietario, operador o empleado de un centro residencial donde usted recibe atención';

  @override
  String get contactSheetWhoCantBeAgent => 'Quién no puede ser su agente';

  @override
  String get contactSheetRulesFootnote =>
      'Los menores de 18 se bloquean automáticamente según la fecha de nacimiento del contacto. No podemos saber quiénes son sus proveedores, así que todo lo que parezca un proveedor es una advertencia que puede ignorar; confírmelo solo si realmente no le está dando tratamiento, o si tiene con usted parentesco por consanguinidad, matrimonio o adopción.';

  @override
  String get voiceMicPermission =>
      'Se necesita permiso para usar el micrófono.';

  @override
  String get voiceTranscribeFailed =>
      'No se pudo transcribir. Inténtelo de nuevo o escríbalo.';

  @override
  String get voiceSpeechError => 'Error del reconocimiento de voz.';

  @override
  String get voiceNeedsBrowser => 'La voz requiere Chrome, Edge o Safari.';

  @override
  String get voiceNotAvailable =>
      'El reconocimiento de voz no está disponible en este dispositivo.';

  @override
  String get voiceStatusTranscribing => '● Transcribiendo';

  @override
  String get voiceStatusRecording => '● Grabando';

  @override
  String get voiceStatusPaused => '● En pausa';

  @override
  String get voiceSayItYourWay => 'Dígalo a su manera.';

  @override
  String get voiceExplainAi =>
      'Para mayor precisión con nombres de medicamentos y condiciones, su grabación se envía a la IA de Google para transcribirla. Revise el texto antes de guardarlo.';

  @override
  String get voiceExplainBrowser =>
      'Para transcribir, su navegador envía el audio a su servicio de voz (a menudo, Google). No guardamos el audio ni el texto; edítelo antes de guardarlo.';

  @override
  String get voiceExplainDevice =>
      'Su dispositivo convierte la voz en texto. Nunca guardamos el audio; puede editar el texto antes de guardarlo.';

  @override
  String get voiceEmptyHintAi =>
      'Toque el botón rojo, hable y luego toque detener para transcribir…';

  @override
  String get voiceEmptyHintLive =>
      'Toque el botón rojo de grabar y empiece a hablar…';

  @override
  String get voiceCancelA11y => 'Cancelar la grabación de voz';

  @override
  String get voiceConfirmA11y => 'Confirmar y usar la transcripción';

  @override
  String get voiceFooterAi =>
      'NO GUARDAMOS NADA · LA IA DE GOOGLE TRANSCRIBE LA GRABACIÓN';

  @override
  String get voiceFooterBrowser =>
      'NO GUARDAMOS NADA · EL SERVICIO DE VOZ DE SU NAVEGADOR TRANSCRIBE EL AUDIO';

  @override
  String get voiceFooterDevice =>
      'EL AUDIO NO SE GUARDA · LA TRANSCRIPCIÓN SE QUEDA EN ESTA SESIÓN';

  @override
  String get voiceTranscribingCard => 'Transcribiendo su grabación…';

  @override
  String get voiceStopRecording => 'Detener la grabación';

  @override
  String get voiceStartRecording => 'Empezar a grabar';

  @override
  String get pipelineGeneratingSuggestions =>
      'La IA está generando sugerencias personalizadas…';

  @override
  String get pipelineNoAdditionalSuggestions =>
      'La IA no pudo generar sugerencias adicionales.';

  @override
  String autofillEffectiveConditionFallback(String conditions) {
    return 'Esta directiva entra en vigor cuando no pueda tomar decisiones sobre mi tratamiento de salud mental, según lo determinen un psiquiatra y otro profesional calificado después de examinarme. Condiciones pertinentes: $conditions.';
  }

  @override
  String get autofillLabelPreferredFacilityType => 'Tipo de centro preferido';

  @override
  String get autofillLabelFacilitySettingsToAvoid =>
      'Tipos de centro que quiero evitar';

  @override
  String pipelineAutofillProblem(String error) {
    return 'El autocompletado tuvo un problema. $error';
  }

  @override
  String pipelineAppliedA11y(int count) {
    return 'El autocompletado aplicó $count campos a su directiva';
  }

  @override
  String get pipelineAppliedNoneA11y =>
      'El autocompletado terminó; no se añadieron campos nuevos';

  @override
  String get pipelinePastedImage => 'Imagen pegada';

  @override
  String get pipelineDocument => 'Documento';

  @override
  String get pipelineKindPdf => 'PDF';

  @override
  String get pipelineKindPhoto => 'Foto';

  @override
  String get pipelineKindText => 'Texto';

  @override
  String get pipelineKindAudio => 'Audio';

  @override
  String get pipelineKindFile => 'Archivo';

  @override
  String get pipelineCancelled =>
      'Se canceló el procesamiento; no se aplicó nada.';

  @override
  String get pipelineSetupAiTitle => 'Configure la IA para leer documentos';

  @override
  String get pipelineSetupAiBody =>
      'Autocompletar usa la IA para leer el documento que usted sube (foto, PDF o texto) y extraer datos para completar su formulario: medicamentos, condiciones, preferencias de atención y sus datos de contacto. Necesita una clave de IA; configurar el nivel gratuito de Gemini toma unos 30 segundos. Usted revisa cada campo antes de que se añada a su formulario.';

  @override
  String get pipelineSetupAi => 'Configurar la IA';

  @override
  String get pipelineDroppedFile => 'Archivo soltado';

  @override
  String get pipelineUnsupportedType =>
      'Ese tipo de archivo no es compatible. Use un archivo JPG, PNG, HEIC, PDF o de texto.';

  @override
  String pipelineRpmLimit(int pages, int remaining, int seconds) {
    return 'Procesar $pages páginas requiere $pages solicitudes, pero solo quedan $remaining solicitudes disponibles en este minuto. Espere $seconds segundos o seleccione menos páginas.';
  }

  @override
  String pipelineRpdLimit(int pages, int remaining, int limit) {
    return 'Procesar $pages páginas requiere $pages solicitudes, pero solo quedan $remaining solicitudes hoy (límite diario: $limit).';
  }

  @override
  String pipelineFileTooLarge(String name, String sizeMb) {
    return 'El archivo “$name” es demasiado grande ($sizeMb MB). El tamaño máximo es de 10 MB por documento.';
  }

  @override
  String pipelineExtractingPage(int current, int total) {
    return 'Extrayendo la página $current de $total…';
  }

  @override
  String get pipelineExtractingSingle =>
      'Extrayendo datos médicos del documento…';

  @override
  String pipelineLooksLikeKind(String kind) {
    return ' (parece ser: $kind)';
  }

  @override
  String pipelineNotMedicalSingle(String kind) {
    return 'Esto no parece un documento de salud o médico$kind, así que no se usó nada. Suba un registro médico, una lista de medicamentos o de alergias, o una directiva anticipada existente.';
  }

  @override
  String pipelineNotMedicalMulti(String kind) {
    return 'Estos no parecen documentos de salud o médicos$kind, así que no se usó nada.';
  }

  @override
  String get pipelineNoMedicalInfoSingle =>
      'No se encontró información médica en este documento.';

  @override
  String pipelineNoMedicalInfoMulti(int count) {
    return 'No se encontró información médica en estas $count páginas.';
  }

  @override
  String get pipelineValidating => 'Validando medicamentos y condiciones…';

  @override
  String get pipelinePleaseWait => 'Espere mientras se procesa…';

  @override
  String get pipelineTitleProcessing => 'Procesando';

  @override
  String get pipelineTitleReview => 'Revisar los datos extraídos';

  @override
  String get pipelineTitleGenerating => 'Generando sugerencias';

  @override
  String get pipelineTitleResults => 'Sugerencias de la IA';

  @override
  String pipelinePickerFailed(String error) {
    return 'No se pudo abrir el selector de archivos ($error). Pruebe a arrastrar el archivo al cuadro de arriba.';
  }

  @override
  String get pipelineCouldNotRead =>
      'No pudimos leer ese archivo. Use un archivo PDF, JPG, PNG, WEBP, HEIC o de texto sin formato de menos de 10 MB.';

  @override
  String get pipelineFormCombinedSub =>
      'Preferencias de tratamiento Y una persona que decida (lo más amplio).';

  @override
  String get pipelineFormDeclarationSub =>
      'Preferencias de tratamiento, sin nombrar a un agente.';

  @override
  String get pipelineFormPoaSub =>
      'Nombrar a una persona que decida, sin indicar preferencias.';

  @override
  String get pipelineWhichForm => '¿Qué formulario quiere completar?';

  @override
  String get pipelineWhichFormBody =>
      'Elija primero su formulario; la IA leerá solo las partes que ese formulario necesita. El Combinado es el más amplio; puede cambiarlo después.';

  @override
  String get pickSnapOptional => 'Autocompletar · opcional';

  @override
  String get pickHeadlineLead => '¿Tiene una foto a mano? ';

  @override
  String get pickHeadlineAccent => 'La leeremos.';

  @override
  String get pickIntro =>
      'Suelte una foto, un PDF o una grabación de audio (identificación, lista de medicamentos, etiqueta de una receta, una directiva anterior o simplemente sus deseos dichos en voz alta) y la IA extraerá lo que pueda. Usted revisa cada campo antes de que se añada al formulario. O sáltese este paso y escríbalo todo usted.';

  @override
  String get pickPrivacyNote =>
      'Su privacidad: tache cualquier dato sensible antes de subir el archivo. Nunca tiene que subir datos personales: cualquier campo se puede escribir a mano para mantenerlo confidencial.';

  @override
  String get pickVoiceGuideLink =>
      '¿Va a grabar un archivo de voz? Vea el cuestionario y las instrucciones';

  @override
  String get pickSkipTypeAll => 'Omitir: lo escribiré todo';

  @override
  String get pickContinueStep2 => 'Continuar al paso 2';

  @override
  String get pickYourDocuments => 'Sus documentos';

  @override
  String pickFilesKeptInMemory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ARCHIVOS · GUARDADOS EN MEMORIA',
      one: '1 ARCHIVO · GUARDADO EN MEMORIA',
    );
    return '$_temp0';
  }

  @override
  String get pickClearAll => 'Borrar todo';

  @override
  String get pickHeldWithKey =>
      'Se guarda en este dispositivo. No se envía nada hasta que toque Leer; entonces se envía a su proveedor de IA para leerlo.';

  @override
  String get pickHeldNoKey =>
      'Se guarda en este dispositivo. Para leerlo, primero hay que configurar la IA (gratis, unos 30 segundos); hasta entonces no se envía nada.';

  @override
  String pickReadWithAi(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leer $count documentos con IA',
      one: 'Leer este documento con IA',
    );
    return '$_temp0';
  }

  @override
  String get pickRemove => 'Quitar';

  @override
  String get pickNoKeyTitle => 'La IA aún no está configurada';

  @override
  String get pickNoKeyBody =>
      'Abajo puede ver cómo funciona el autocompletado, pero leer una foto o un PDF real requiere una clave de IA (configurar el nivel gratuito de Gemini toma unos 30 segundos). Usted revisa cada campo antes de que se añada a su formulario.';

  @override
  String get pickTryAgain => 'Intentar de nuevo';

  @override
  String get pickDropTitleCamera => 'Añada una foto de su documento';

  @override
  String get pickDropTitle =>
      'Suelte una foto, un PDF o una captura de pantalla';

  @override
  String pickFormatsPaste(String shortcut) {
    return 'JPG · PNG · HEIC · PDF · hasta 10 MB, o pegue con $shortcut';
  }

  @override
  String get pickFormats => 'JPG · PNG · HEIC · PDF · hasta 10 MB';

  @override
  String get pickBrowseFiles => 'Buscar archivos';

  @override
  String get pickTakePhoto => 'Tomar una foto';

  @override
  String get pickSentToProvider =>
      'Para autocompletar, su archivo, incluidos los datos personales que contenga, se envía a su proveedor de IA para leerlo. La aplicación no guarda nada (se borra al cerrar esta pestaña), pero el proveedor podría conservarlo (el nivel gratuito de Gemini lo hace). Usted revisa todo antes de que se añada a su directiva.';

  @override
  String get pickTargetId => 'Foto de identificación';

  @override
  String get pickTargetIdSub => 'Nombre · fecha de nacimiento · dirección';

  @override
  String get pickTargetRx => 'Frasco o etiqueta de receta';

  @override
  String get pickTargetRxSub => 'Medicamento · dosis · horario';

  @override
  String get pickTargetConditions => 'Lista de condiciones';

  @override
  String get pickTargetConditionsSub => 'Diagnósticos · alergias';

  @override
  String get pickTargetOther => 'Cualquier otra cosa';

  @override
  String get pickTargetOtherSub => 'Notas · directiva anterior · más';

  @override
  String get pickTargetOtherSubMobile => 'Directiva anterior · notas · más';

  @override
  String get pickWhatYouCanAdd => 'Qué puede añadir';

  @override
  String get pickWhatYouCanDrop => 'Qué puede soltar aquí';

  @override
  String get pickOnAPhone => '¿Prefiere usar un teléfono?';

  @override
  String get pickOnAPhoneBody =>
      'Abra esta página en su teléfono para fotografiar una página directamente con la cámara.';

  @override
  String get pickTakePhotoSub =>
      'Abre su cámara. Fotografíe su identificación, la etiqueta de una receta o lo que sea.';

  @override
  String get pickPickFile => 'Elegir un archivo';

  @override
  String get pickPickFileSub => 'De sus fotos o archivos. JPG, PNG, HEIC, PDF.';

  @override
  String get pickWhatHelpsMost => 'Lo que más ayuda';

  @override
  String get pickFastest => 'LO MÁS RÁPIDO';

  @override
  String get pickSentToProviderShort =>
      'Su archivo (incluidos los datos personales) se envía a su proveedor de IA para leerlo. La aplicación no guarda nada; el proveedor podría conservarlo (el nivel gratuito de Gemini lo hace). Usted lo revisa antes de que se añada nada.';

  @override
  String pickReadingDocs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leyendo $count documentos:',
      one: 'Leyendo 1 documento:',
    );
    return '$_temp0';
  }

  @override
  String pickReadByAi(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos leídos por la IA de Google para autocompletar.',
      one: 'Leído por la IA de Google para autocompletar.',
    );
    return '$_temp0';
  }

  @override
  String get reviewLabelMedPrefer => 'Medicamento preferido';

  @override
  String get reviewLabelMedAvoid => 'Medicamento que se debe evitar';

  @override
  String get reviewLabelMedCurrent => 'Lo toma actualmente';

  @override
  String get reviewLabelMedLimit => 'Medicamento de uso restringido';

  @override
  String get reviewLabelCond => 'Condición';

  @override
  String get reviewBadgeRxNormVerified => 'verificado en RxNorm';

  @override
  String get reviewBadgeUnverified => 'sin verificar';

  @override
  String get reviewBadgeNoIcdMatch => 'sin coincidencia en CIE-10';

  @override
  String get reviewBadgeNpiVerified => 'verificado en NPI';

  @override
  String get reviewValueAgentMayDecideMeds =>
      'El agente PUEDE decidir sobre los medicamentos';

  @override
  String get reviewValueAgentMayNotDecideMeds =>
      'El agente NO puede decidir sobre los medicamentos';

  @override
  String get reviewValueUlyssesOptin =>
      'Autovinculación (Ulises): seguir mi directiva aunque yo me oponga';

  @override
  String get reviewValueGuardianMayOverride =>
      'Un tutor PUEDE anular esta directiva';

  @override
  String get reviewValueGuardianMayNotOverride =>
      'Un tutor NO puede anular esta directiva';

  @override
  String get smartFillFacilityNotesPreferred =>
      'Notas sobre el centro (preferido)';

  @override
  String get smartFillFacilityNotesAvoid => 'Notas sobre el centro (a evitar)';

  @override
  String get smartFillEctGuidance => 'Orientación sobre la TEC';

  @override
  String get smartFillExperimentalGuidance =>
      'Orientación sobre estudios experimentales';

  @override
  String get smartFillDrugTrialsGuidance =>
      'Orientación sobre ensayos de medicamentos';

  @override
  String get smartFillAgentGuidance => 'Orientación para su agente';

  @override
  String get reviewLabelDiag => 'Diagnóstico';

  @override
  String get reviewLabelAllergy => 'Alergia';

  @override
  String get reviewLabelHh => 'Antecedentes de salud';

  @override
  String get reviewLabelEffectiveCondition =>
      'Cuándo entra en vigor (con sus palabras)';

  @override
  String get reviewLabelFacilityPrefer => 'Centro preferido';

  @override
  String get reviewLabelFacilityAvoid => 'Centro que se debe evitar';

  @override
  String get reviewLabelReligious => 'Religión / cultura';

  @override
  String get reviewLabelCrisis => 'Intervención en crisis';

  @override
  String get reviewLabelAgentAuthorityLimitations =>
      'Límites a la autoridad del agente';

  @override
  String get reviewLabelExperimentalConsent =>
      'Consentimiento para tratamiento experimental';

  @override
  String get reviewLabelDrugTrialConsent =>
      'Consentimiento para ensayos de medicamentos';

  @override
  String get reviewLabelTriggerTwoProfessionals => 'Activación: profesionales';

  @override
  String get reviewLabelTriggerCourtOrder => 'Activación: orden judicial';

  @override
  String get reviewLabelTriggerInvoluntaryCommitment =>
      'Activación: internamiento involuntario';

  @override
  String get reviewLabelRoomPrefChips => 'Opciones de habitación';

  @override
  String get reviewLabelGuardianCanRevoke => 'Tutor: anular';

  @override
  String get reviewLabelAuthorityMedication => 'Agente: medicamentos';

  @override
  String get reviewLabelUlyssesOptin => 'Autovinculación (Ulises)';

  @override
  String get reviewLabelChildrenCustody => 'Hijos / dependientes';

  @override
  String get reviewLabelFamilyNotification => 'A quién avisar';

  @override
  String get reviewLabelPersonName => 'Su nombre completo';

  @override
  String get reviewLabelPersonAddress2 => 'Apto. / suite / unidad';

  @override
  String get reviewLabelPersonZip => 'Código postal';

  @override
  String get reviewLabelPersonPhone => 'Su teléfono';

  @override
  String get reviewLabelPersonDoctorName => 'Médico principal';

  @override
  String get reviewLabelPersonDoctorSpecialty => 'Especialidad del médico';

  @override
  String get reviewLabelPersonDoctorPhone => 'Teléfono del médico';

  @override
  String get reviewLabelPersonEvalDoctorName =>
      'Médico preferido para la evaluación';

  @override
  String get reviewLabelPersonEvalDoctorContact =>
      'Contacto del médico evaluador';

  @override
  String get reviewLabelAgentName => 'Nombre del agente';

  @override
  String get reviewLabelAgentRelationship => 'Parentesco del agente';

  @override
  String get reviewLabelAgentAddress1 => 'Dirección del agente';

  @override
  String get reviewLabelAgentAddress2 => 'Apto. / suite del agente';

  @override
  String get reviewLabelAgentCity => 'Ciudad del agente';

  @override
  String get reviewLabelAgentState => 'Estado del agente';

  @override
  String get reviewLabelAgentZip => 'Código postal del agente';

  @override
  String get reviewLabelAgentPhone => 'Teléfono del agente';

  @override
  String get reviewLabelAltAgentName => 'Nombre del agente alternativo';

  @override
  String get reviewLabelAltAgentRelationship =>
      'Parentesco del agente alternativo';

  @override
  String get reviewLabelAltAgentAddress1 => 'Dirección del agente alternativo';

  @override
  String get reviewLabelAltAgentAddress2 =>
      'Apto. / suite del agente alternativo';

  @override
  String get reviewLabelAltAgentCity => 'Ciudad del agente alternativo';

  @override
  String get reviewLabelAltAgentState => 'Estado del agente alternativo';

  @override
  String get reviewLabelAltAgentZip => 'Código postal del agente alternativo';

  @override
  String get reviewLabelAltAgentPhone => 'Teléfono del agente alternativo';

  @override
  String get reviewLabelGuardianName => 'Tutor propuesto';

  @override
  String get reviewLabelGuardianRelationship => 'Parentesco del tutor';

  @override
  String get reviewLabelGuardianAddress1 => 'Dirección del tutor';

  @override
  String get reviewLabelGuardianAddress2 => 'Apto. / suite del tutor';

  @override
  String get reviewLabelGuardianCity => 'Ciudad del tutor';

  @override
  String get reviewLabelGuardianState => 'Estado del tutor';

  @override
  String get reviewLabelGuardianZip => 'Código postal del tutor';

  @override
  String get reviewLabelGuardianPhone => 'Teléfono del tutor';

  @override
  String get reviewSectionMedPrefer => 'Medicamentos preferidos';

  @override
  String get reviewSectionMedAvoid => 'Medicamentos que se deben evitar';

  @override
  String get reviewSectionMedCurrent => 'Los toma actualmente';

  @override
  String get reviewSectionMedLimit => 'Medicamentos de uso restringido';

  @override
  String get reviewSectionCond => 'Condiciones';

  @override
  String get reviewSectionPerson => 'Sus datos';

  @override
  String get reviewSectionAgent => 'Su agente';

  @override
  String get reviewSectionAgentAuthority => 'Autoridad del agente';

  @override
  String get reviewSectionUlyssesOptin => 'Autovinculación';

  @override
  String get reviewSectionConsent => 'Consentimiento';

  @override
  String get reviewSectionGuardian => 'Tutor';

  @override
  String get reviewHowToIntro =>
      'Estos son los datos que su IA extrajo de su documento. Así se usa esta página:';

  @override
  String get reviewFromYourAi => 'DE SU IA';

  @override
  String get reviewHeresWhatYourAiFound => 'Esto es lo que encontró su IA.';

  @override
  String get reviewHowToChecked =>
      'Una casilla marcada significa que se añadirá a su formulario. Desmarque lo que no quiera.';

  @override
  String get reviewHowToEdit =>
      'Toque cualquier campo para cambiar su redacción antes de añadirlo.';

  @override
  String get reviewHowToGrouped =>
      'Los resultados se agrupan por sección del formulario (los mismos pasos que verá después). Una nota “Reemplaza lo que tiene” significa que sobrescribiría algo que ya ingresó; esos empiezan desmarcados.';

  @override
  String reviewHowToFinish(String buttonLabel) {
    return 'Cuando esté listo, toque “$buttonLabel” abajo para completar su formulario con estos datos y continuar; llegará al formulario para revisarlo todo.';
  }

  @override
  String reviewPiiRemoved(String items) {
    return 'Se detectaron y eliminaron datos personales antes del análisis: $items';
  }

  @override
  String get reviewPleaseCheckTitle => 'Revise';

  @override
  String get reviewPleaseCheckFromAi =>
      'Su IA señaló lo siguiente. Viene de la IA, no de PA MHAD: compare cada punto con su documento.';

  @override
  String reviewPleaseCheckFormat(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count datos de abajo no parecen correctos, así que empiezan sin marcar. Corríjalos con el lápiz o déjelos fuera.',
      one:
          '1 dato de abajo no parece correcto, así que empieza sin marcar. Corríjalo con el lápiz o déjelo fuera.',
    );
    return '$_temp0';
  }

  @override
  String reviewPleaseCheckIgnoredKeys(String keys) {
    return 'Su IA también envió campos que PA MHAD no lee, así que no se completó nada con ellos: $keys. Si falta algo abajo, copie el mensaje de nuevo y pídale a su IA que use exactamente ese formato.';
  }

  @override
  String reviewCheckThis(String problem) {
    return 'Revise esto: $problem';
  }

  @override
  String get reviewAllergySeverityNotStated =>
      'No se indicó la gravedad, así que se guardará como “moderada”; cámbiela en el paso de alergias si no es correcta.';

  @override
  String get reviewDiagnosisCodeNotFound =>
      'Este código no está en la CIE-10-MC. Compárelo con su documento: corríjalo con el lápiz o borre el código y deje el nombre.';

  @override
  String reviewMedDoseOnList(String dose) {
    return 'Ya está en su lista con $dose. Sin marcar, se conserva; marcado, se reemplaza por la dosis de arriba.';
  }

  @override
  String get reviewMedDoseOnListNoDose =>
      'Ya está en su lista sin dosis. Marcado, se le añade la dosis de arriba.';

  @override
  String reviewMedOtherFileDose(String doses) {
    return 'Sus archivos indican dosis distintas: otro dice $doses. Corrija la dosis con el lápiz si hace falta y luego márquelo.';
  }

  @override
  String get reviewAddToDirective => 'Añadir a su directiva';

  @override
  String get reviewPhotoDiscarded =>
      'Su foto se envió a la IA para leerla y luego se descartó. No se guarda nada después de confirmar o descartar.';

  @override
  String get reviewPhotoHandoff =>
      'PA MHAD nunca recibió su archivo: usted lo adjuntó en su propia IA, y se aplican las condiciones de ese servicio. Aquí solo se usa la respuesta que pegó.';

  @override
  String get pipelineAiNotes => 'Su IA indicó:';

  @override
  String reviewFieldsReady(int checked, int total) {
    return '$checked de $total campos listos para añadir';
  }

  @override
  String get reviewYouEntered => 'Usted ingresó';

  @override
  String get reviewAutofillFound => 'El autocompletado encontró';

  @override
  String get reviewKeepMine => 'Conservar lo mío';

  @override
  String get reviewUseNew => 'Usar lo nuevo';

  @override
  String get reviewAddBoth => 'Añadir ambos';

  @override
  String get reviewConsolidateAi => 'Unificar (IA)';

  @override
  String get reviewIdentityNotMerged =>
      'La IA no unifica los campos de identidad; revise este usted mismo.';

  @override
  String get reviewWillSave => 'Se guardará:';

  @override
  String get reviewSetupAiToConsolidate =>
      'Primero configure el asistente de IA para poder unificar.';

  @override
  String get reviewAgentInitialsNote =>
      'Esto permite que su agente decida. Según la ley de PA (§5836(c)), su agente tiene esta facultad solo porque usted se la otorga aquí de forma específica; el formulario oficial le pide poner sus iniciales. Confirme que esto es lo que quiere.';

  @override
  String get reviewSmartIntro =>
      'La IA generó estas sugerencias adicionales a partir de sus condiciones y medicamentos validados. Toque para editar y desmarque para omitir. No es consejo médico ni legal.';

  @override
  String get reviewGuidanceOnly =>
      'Orientación para leer; no se guarda en su formulario. Indique su decisión en Procedimientos e investigación.';

  @override
  String get reviewAutofillInformation => 'Añadir a su directiva';

  @override
  String get reviewApplyAll => 'Aplicar todo';

  @override
  String get reviewDiscardAll => 'Descartar todo';

  @override
  String get reviewGenerateMore => 'Generar más';

  @override
  String get reviewIncludeField => 'Incluir este campo';

  @override
  String get reviewNotAdded => 'No añadido';

  @override
  String get reviewEdit => 'Editar';

  @override
  String get homeMakeItFindableInA => 'Que la encuentren en una crisis';

  @override
  String get homeShareCopiesCarryTheWallet =>
      'Comparta copias, lleve la tarjeta de billetera y diga a sus personas dónde está';

  @override
  String get homeSessionRestoredPersonalInfoMust =>
      'Sesión restaurada. Debe volver a ingresar su información personal.';

  @override
  String get homeDeleteDirective => '¿Eliminar la directiva?';

  @override
  String get homeAllDataForThisDirective =>
      'Todos los datos de esta directiva se eliminarán de forma permanente.';

  @override
  String get homeDirectiveDeleted => 'Directiva eliminada.';

  @override
  String get homeRenameDirective => 'Cambiar el nombre de la directiva';

  @override
  String get homeRenewDirective => '¿Renovar la directiva?';

  @override
  String get homeThisWillCreateANew =>
      'Esto creará una nueva directiva con las mismas preferencias de tratamiento y designaciones de agente. Tendrá que volver a ingresar la información personal, los testigos y las firmas.\n\nLa directiva original no cambiará.';

  @override
  String get homeRenew => 'Renovar';

  @override
  String get homeAmendThisDirective => '¿Modificar esta directiva?';

  @override
  String get homeAmendingOpensThisDirectiveSo =>
      'Modificarla abre esta directiva para que pueda cambiarla; sus respuestas actuales se mantienen.\n\nImportante: una modificación solo es válida cuando usted la vuelve a firmar y fechar con dos testigos adultos, igual que la original (Ley 194 de PA). Hasta que la vuelva a firmar, esta directiva aparecerá como un borrador sin firmar, y las copias impresas de la versión anterior seguirán vigentes hasta que las reemplace.\n\n¿Prefiere no tocar el original firmado? Use “Renovar (copiar a una nueva)”.';

  @override
  String get homeAmend => 'Modificar';

  @override
  String get homePrivateByDesign => 'Privada por diseño';

  @override
  String get homeLetSGetStarted => 'Empecemos.';

  @override
  String get homeRename => 'Cambiar nombre';

  @override
  String get homeLabelShownInThisList =>
      'Etiqueta que solo se muestra en esta lista; nunca se imprime';

  @override
  String get homeRenewCopyToNew => 'Renovar (copiar a una nueva)';

  @override
  String get homeAmendEditThisOne => 'Modificar (editar esta)';

  @override
  String get homeRequiresReSigningReWitnessing =>
      'Requiere volver a firmar y a reunir testigos';

  @override
  String get homeRevoke => 'Revocar';

  @override
  String get homeTools => 'Herramientas';

  @override
  String get homePastDirectives => 'Directivas anteriores';

  @override
  String get homeStartANewDirective => 'Empezar una nueva directiva';

  @override
  String get homeLoadingYourDirectives => 'Cargando sus directivas';

  @override
  String get homeDisplayLabel => 'Etiqueta visible';

  @override
  String get homeShownOnlyInThisList =>
      'Solo se muestra en esta lista; nunca se imprime en el formulario. Déjela vacía para usar el nombre que figura en la directiva.';

  @override
  String get homeCouldnTLoadYourDirectives =>
      'No se pudieron cargar sus directivas.';

  @override
  String get homeNothingWasLostThisIs =>
      'No se perdió nada: es un problema de visualización, no de datos.';

  @override
  String get homeYourVoice => 'Su voz,\n';

  @override
  String get homeInYourWords => 'con sus palabras.';

  @override
  String get homeLetSKeepYourVoice =>
      'Hagamos que su voz se escuche con claridad.';

  @override
  String get homeStartYourDirective => 'Empezar su directiva';

  @override
  String get homePrivateBodyWeb =>
      'Su directiva nunca sale de este navegador: sin servidor, sin cuenta y sin rastreo. Se queda en esta pestaña salvo que usted conserve una copia bloqueada, y solo usted decide con quién compartirla.';

  @override
  String get homePrivateBodyDevice =>
      'Su directiva se queda en su dispositivo. Sin anuncios, sin rastreo y sin vender sus datos; solo usted decide con quién compartirla.';

  @override
  String homeHiName(String name) {
    return 'Hola, $name.\n';
  }

  @override
  String homeProfileA11y(String name) {
    return 'Perfil de $name';
  }

  @override
  String homeCardDraft(int step, int total, String date) {
    return 'Borrador · paso $step de $total · $date';
  }

  @override
  String homeCardPrepared(String date) {
    return 'Preparada · $date';
  }

  @override
  String get homeCardExpired => 'Vencida · revóquela o cópiela a una nueva';

  @override
  String homeCardRevoked(String date) {
    return 'Revocada · $date';
  }

  @override
  String homeCardDirectiveYear(int year) {
    return 'Directiva · $year';
  }

  @override
  String homeCardA11y(String name, String status) {
    return '$name. $status. Toque para abrir.';
  }

  @override
  String get crisisPlanHelpThePeopleAroundYou =>
      'Ayude a las personas cercanas a detectar problemas a tiempo y a saber qué le ayuda de verdad cuando ocurren.';

  @override
  String get crisisPlanAdd => 'Añadir';

  @override
  String get crisisPlanAdd2 => '+ Añadir';

  @override
  String get crisisPlanOptionalAddOnCrisisPlan =>
      'Complemento opcional · Plan de crisis';

  @override
  String get crisisPlanEarlyWarningSigns => 'Señales de alerta temprana';

  @override
  String get crisisPlanTriggersToWatchFor =>
      'Desencadenantes a tener en cuenta';

  @override
  String get crisisPlanThingsThatGenuinelyHelp => 'Cosas que realmente ayudan';

  @override
  String get crisisPlanThingsToSayToMe => 'Cosas que me pueden decir';

  @override
  String get crisisPlanDonTDoThese => 'No hagan esto';

  @override
  String get crisisPlanTypeAShortNote => 'Escriba una nota breve';

  @override
  String get permissionsOverviewPaMhadRequestsSystemPermissions =>
      'PA MHAD solicita permisos del sistema solo para las funciones que usted usa activamente. No se recopila nada en segundo plano. Cada sección de abajo explica exactamente qué permite cada permiso, qué hace la aplicación con el resultado y qué nunca hace.';

  @override
  String get permissionsOverviewWebIntro =>
      'PA MHAD le pide a su navegador dos permisos, y solo cuando los usa: el micrófono, cuando lo toca para dictar, y leer lo que copió, cuando toca “Pegar la respuesta”. No se recopila nada en segundo plano.';

  @override
  String get permissionsOverviewWebIntroApi =>
      'PA MHAD le pide a su navegador dos permisos, y solo cuando los usa: el micrófono, cuando lo toca para dictar o grabar, y la cámara, cuando toma una foto para Autocompletar. No se recopila nada en segundo plano.';

  @override
  String get permissionsOverviewWhatThisAppMayAsk =>
      'Qué puede solicitar esta aplicación';

  @override
  String get permissionsOverviewBiometricsPasscode =>
      'Biometría / código de acceso';

  @override
  String get permissionsOverviewBiometrics => 'Biometría';

  @override
  String get permissionsOverviewNotifications => 'Notificaciones';

  @override
  String get permissionsOverviewCamera => 'Cámara';

  @override
  String get permissionsOverviewMicrophone => 'Micrófono';

  @override
  String get permissionsOverviewContacts => 'Contactos';

  @override
  String get permissionsOverviewClipboard => 'Portapapeles';

  @override
  String get permissionsOverviewClipboardWebUsedFor =>
      'Leer la respuesta que copió de su IA, cuando toca “Pegar la respuesta”.';

  @override
  String get permissionsOverviewClipboardOnlyOnTap =>
      'Solo se lee cuando toca “Pegar la respuesta”; nunca en segundo plano';

  @override
  String get permissionsOverviewClipboardCleared =>
      'Se borra después de pegar, para que la respuesta no quede ahí';

  @override
  String get permissionsOverviewClipboardByHand =>
      '¿Prefiere no permitirlo? Péguela a mano en el cuadro';

  @override
  String get permissionsOverviewClipboardStatus =>
      'Se usa para “Pegar la respuesta”; su navegador puede preguntar antes';

  @override
  String get makeItFindableADirectiveOnlyHelpsIf =>
      'Una directiva solo ayuda si las personas que le atienden pueden encontrarla cuando usted no puede hablar por sí mismo. Tómese unos minutos ahora para dejar copias donde las buscarán.';

  @override
  String get makeItFindableThisIsGeneralInformationAbout =>
      'Esta es información general sobre cómo mantener su directiva accesible, no es asesoría legal.';

  @override
  String get makeItFindableCrisisReadiness => 'Preparación para una crisis';

  @override
  String get makeItFindableDoTheseNow => 'Haga esto ahora';

  @override
  String get makeItFindableShareItWithYourAgent =>
      'Compártala con su agente y con una persona de confianza';

  @override
  String get makeItFindableTheyShouldEachHaveA =>
      'Cada uno debe tener una copia antes de cualquier crisis, no solo usted.';

  @override
  String get makeItFindableGiveACopyToYour =>
      'Dé una copia a su equipo de atención';

  @override
  String get makeItFindableAskYourPsychiatristTherapistPrimary =>
      'Pida a su psiquiatra, terapeuta, médico de atención primaria y a cualquier centro que la añadan a su expediente médico.';

  @override
  String get makeItFindablePrintAndCarryTheWallet =>
      'Imprima y lleve la tarjeta de billetera';

  @override
  String get makeItFindableAPocketCardThatTells =>
      'Una tarjeta de bolsillo que les indica a quienes le atiendan que usted tiene una directiva y cómo comunicarse con su agente.';

  @override
  String get adminUpdateFederalRegisterRelevantFederalRules =>
      'Federal Register: normas federales pertinentes';

  @override
  String get adminUpdateFederalRulesTheAppReferences =>
      'Normas federales que la aplicación cita. Use un enlace como FUENTE para un cambio legal o con fecha que requiera verificación. La ley estatal (Ley 194 de PA) no se incluye aquí.';

  @override
  String get adminUpdateOpen => 'Abrir';

  @override
  String get adminUpdateSourceLinkCopied => 'Enlace de la fuente copiado';

  @override
  String get adminUpdateCopyLink => 'Copiar enlace';

  @override
  String get adminUpdateRestoreFromWhichBackup =>
      '¿Restaurar desde qué copia de seguridad?';

  @override
  String get adminUpdateAdminDataUpdate =>
      'Administración · actualización de datos';

  @override
  String get adminUpdateEnterTheAdminPassphrase =>
      'Ingrese la frase de acceso de administración.';

  @override
  String get adminUpdateUnlock => 'Desbloquear';

  @override
  String get adminUpdateDescribeTheUpdateTheAi =>
      'Describa la actualización. La IA redacta cambios al archivo seleccionado con sus fuentes; usted los revisa y aprueba antes de que se genere nada. Los cambios legales, normativos y educativos siempre requieren su aprobación explícita.';

  @override
  String get adminUpdateRevert => 'Revertir';

  @override
  String get adminUpdateCheckBestGeminiModel =>
      'Buscar el mejor modelo de Gemini';

  @override
  String get adminUpdateCheckAllModels =>
      'Revisar modelos — todos los proveedores';

  @override
  String get adminUpdateModelCheckTitle =>
      'Revisión de modelos — todos los proveedores';

  @override
  String get adminUpdateModelCheckPropose => 'Proponer cambios';

  @override
  String get adminUpdateCheckFederalRegister => 'Consultar el Federal Register';

  @override
  String get adminUpdateCopiedUpdatedJson => 'JSON actualizado copiado';

  @override
  String get adminUpdateCopyJson => 'Copiar JSON';

  @override
  String get adminUpdateAnotherUpdate => 'Otra actualización';

  @override
  String get adminUpdatePassphrase => 'Frase de acceso';

  @override
  String get adminUpdateWhatToUpdate => 'Qué actualizar';

  @override
  String get adminUpdateAiProvider => 'Proveedor de IA';

  @override
  String get adminUpdateModel => 'Modelo';

  @override
  String get adminUpdateDescribeTheUpdate => 'Describa la actualización *';

  @override
  String get adminUpdateEGTheTrevorProject =>
      'p. ej., “El número de The Trevor Project cambió a …” o “Revisa los límites actuales del nivel gratuito de Gemini”';

  @override
  String get adminUpdateRequiredWhatShouldTheAi =>
      'Obligatorio: ¿sobre qué debe redactar la IA un cambio?';

  @override
  String get adminUpdateFocusAreaPathOptional =>
      'Área de enfoque / ruta (opcional)';

  @override
  String get adminUpdateRestrictTheAiToOne =>
      'Limite la IA a un solo lugar; p. ej., “config.timeoutsSeconds” o “sections.faq_valid”.';

  @override
  String get reminderSheetsQuickRenew5Min => 'Renovación rápida · ~5 min';

  @override
  String get reminderSheetsMostPeopleKeepTheSame =>
      'La mayoría de las personas mantiene las mismas respuestas. Completaremos las 11 secciones con los datos de su directiva actual; toque cualquier tarjeta para cambiarla y luego imprima y firme la nueva copia con bolígrafo ante dos testigos.';

  @override
  String get reminderSheetsStartQuickRenew => 'Empezar la renovación rápida';

  @override
  String get reminderSheetsRemindMeNextWeek => 'Recordármelo la próxima semana';

  @override
  String get reminderSheetsWeLlRemindYouAgain =>
      'Se lo recordaremos de nuevo 7 días antes del vencimiento.';

  @override
  String get reminderSheetsAnythingChanged => '¿Cambió algo?';

  @override
  String get reminderSheetsStillAccurateAllGood =>
      'Sigue siendo correcta; todo bien';

  @override
  String get reminderSheetsEditMyDirective => 'Editar mi directiva';

  @override
  String get reminderSheetsIfYouEditAnythingYou =>
      'Si edita algo, tendrá que volver a imprimir y firmar con bolígrafo la copia actualizada. Los cambios pequeños pueden esperar a la renovación de los 2 años.';

  @override
  String get reminderSheets3MonthCheckIn => '● Revisión de los 3 meses';

  @override
  String get reminderSheetsCommonThingsThatChange => 'Cosas que suelen cambiar';

  @override
  String get reminderSheetsStillTheRightPeople =>
      '¿Siguen siendo las personas adecuadas?';

  @override
  String get reminderSheetsMedicationsUpToDate =>
      '¿Están al día los medicamentos?';

  @override
  String get reminderSheetsCarePreferencesStillRight =>
      '¿Siguen siendo correctas sus preferencias de atención?';

  @override
  String get reminderSheetsPaDirectivesExpireAfter2 =>
      'Las directivas de PA vencen a los 2 años. La suya vence el ';

  @override
  String get reminderSheetsIfYouAreIncapableOf =>
      '. (Si en la fecha de vencimiento usted no tiene capacidad para tomar decisiones de salud mental, sigue vigente hasta que recupere la capacidad).';

  @override
  String get reminderSheetsYourDirectiveIsStillValid =>
      'Su directiva sigue siendo válida hasta el ';

  @override
  String get reminderSheetsNoSigningNeededJustA =>
      '; no hace falta firmar nada. Solo una revisión rápida para confirmar que sigue ajustándose a su vida.';

  @override
  String get revocationMarkedRevokedOnThisDevice =>
      'Marcada como revocada en este dispositivo';

  @override
  String get revocationPer20PaCS =>
      'Según 20 Pa.C.S. §§ 5825 y 5839, la revocación solo tiene efecto cuando se comunica a su médico o proveedor tratante. Marcar aquí esta directiva como revocada no la comunica; todavía tiene que avisar a cada destinatario.';

  @override
  String get revocationYouPickedTheseRecipientsTo =>
      'Eligió avisar a estos destinatarios:';

  @override
  String get revocationContactEachRecipientYourselfCall =>
      'Comuníquese usted mismo con cada destinatario, por teléfono o correo electrónico, y pida al proveedor que registre la revocación en su expediente. La revocación tiene efecto una vez que su proveedor ha sido informado.';

  @override
  String get revocationYourDirectiveWillNoLonger =>
      'Su directiva dejará de ser legalmente obligatoria cuando usted comunique la revocación a su médico o proveedor tratante (20 Pa.C.S. §§ 5825, 5839). Esta aplicación marca la directiva como revocada en el dispositivo y le ayuda a generar una carta de revocación.';

  @override
  String get revocationThisDeclarationMayBeRevoked =>
      'Esta declaración puede revocarse total o parcialmente en cualquier momento, de forma oral o por escrito, siempre que no se haya determinado que no tengo capacidad para tomar decisiones de salud mental. Mi revocación tendrá efecto cuando yo, o un testigo de mi revocación, comunique la intención de revocar a mi médico tratante u otro proveedor de atención de salud mental.';

  @override
  String get revocationNoBatchSendsPickEach =>
      'No se hacen envíos masivos: elija a cada destinatario. La aplicación mantiene sus elecciones a la vista como una lista de verificación; usted se comunica con cada destinatario (por teléfono, correo electrónico o en persona).';

  @override
  String get revocationTypeRevokeToConfirm => 'Escriba REVOCAR para confirmar';

  @override
  String get revocationHowRevocationWorksInPa =>
      'Cómo funciona la revocación en PA';

  @override
  String get revocationStatutoryRevocationStatement =>
      'Declaración legal de revocación';

  @override
  String get revocationWhoToNotifyOptIn =>
      'A quién avisar (elija cada destinatario)';

  @override
  String get revocationPermanentAction => 'Acción permanente';

  @override
  String get revocationRevoke => 'REVOCAR';

  @override
  String get pastDirectiveDetailDeleteFromThisDevice =>
      '¿Eliminar de este dispositivo?';

  @override
  String get pastDirectiveDetailThisRemovesTheSavedDirective =>
      'Esto elimina la directiva guardada de este dispositivo. El efecto legal de cualquier copia en papel firmada anteriormente no cambia. No se puede deshacer.';

  @override
  String get pastDirectiveDetailDirectiveDeletedFromThisDevice =>
      'Directiva eliminada de este dispositivo.';

  @override
  String get pastDirectiveDetailNoShareLogEntriesYet =>
      'Aún no hay entradas en el registro de copias compartidas.';

  @override
  String get pastDirectiveDetailWeDonTTrackDelivery =>
      'No registramos la entrega ni la confirmación de recepción (eso requeriría un servidor). Añada entradas manualmente a medida que distribuya copias.';

  @override
  String get pastDirectiveDetailGeneratedOnDemand6Pages =>
      'Se genera cuando la pide · ~6 páginas';

  @override
  String get pastDirectiveDetailWhoHadACopy => 'Quién tenía una copia';

  @override
  String get pastDirectiveDetailActions => 'Acciones';

  @override
  String get pastDirectiveDetailLoadingThisDirective =>
      'Cargando esta directiva';

  @override
  String get pastDirectiveDetailCopyToANewDirective =>
      'Copiar a una nueva directiva';

  @override
  String get pastDirectiveDetailStartWithTheseAnswers =>
      'Empiece un nuevo borrador con estas respuestas y luego fírmelo ante dos testigos.';

  @override
  String get pastDirectiveDetailCopiedAsDraft =>
      'Se copió como un nuevo borrador. Revíselo y luego imprímalo, fírmelo y féchelo ante dos testigos; la firma anterior no se traslada.';

  @override
  String get pastDirectiveDetailOpenThePdf => 'Abrir el PDF';

  @override
  String get pastDirectiveDetailPrintOrSaveForYour =>
      'Imprimir o guardar para sus registros';

  @override
  String get pastDirectiveDetailDeleteFromThisDevice2 =>
      'Eliminar de este dispositivo';

  @override
  String get pastDirectiveDetailDeleteOnlyAppCopy =>
      'Solo elimina la copia de PA MHAD; no revoca una directiva firmada.';

  @override
  String get pastDirectiveDetailSignedBy => 'FIRMADA POR';

  @override
  String get pastDirectiveDetailWitness1 => 'TESTIGO 1';

  @override
  String get pastDirectiveDetailWitness2 => 'TESTIGO 2';

  @override
  String get pastDirectiveDetailDirective => 'Directiva · ';

  @override
  String get pinDialogCreatePasscode => 'Crear código de acceso';

  @override
  String get pinDialogBiometricAuthenticationIsNotAvailable =>
      'La autenticación biométrica no está disponible en este dispositivo. Cree un código de acceso para proteger sus datos privados.';

  @override
  String get pinDialogCreate => 'Crear';

  @override
  String get pinDialogPaMhad => 'PA MHAD';

  @override
  String get pinDialogPrivateModeLocked => 'MODO PRIVADO · BLOQUEADO';

  @override
  String get pinDialogEnterYourPasscodeToUnlock =>
      'Ingrese su código de acceso para desbloquear el modo privado.';

  @override
  String get pinDialogSwitchToPublicMode => 'Cambiar al modo público';

  @override
  String get pinDialogPasscode => 'Código de acceso';

  @override
  String get pinDialogAtLeast4Characters => 'Al menos 4 caracteres';

  @override
  String get pinDialogConfirmPasscode => 'Confirmar código de acceso';

  @override
  String get pinDialogUseYour => 'Use su ';

  @override
  String get pinDialogPasscode2 => 'código de acceso.';

  @override
  String get modeSelectionAuthenticationFailedOrWasCancelled =>
      'La autenticación falló o se canceló. Inténtelo de nuevo.';

  @override
  String get modeSelectionHowShouldWeHandleYour =>
      '¿Cómo debemos manejar sus datos?';

  @override
  String get modeSelectionYouCanChangeThisAnytime =>
      'Puede cambiarlo en cualquier momento en Ajustes.';

  @override
  String get modeSelectionRecommended => 'RECOMENDADO';

  @override
  String get modeSelectionPrivacySetup => 'Privacidad · configuración';

  @override
  String get modeSelectionPrivateMode => 'Modo privado';

  @override
  String get modeSelectionYourDataStaysOnThis =>
      'Sus datos se quedan en este dispositivo, cifrados. Desbloquee con biometría o un código de acceso. Puede volver a su borrador cuando quiera.';

  @override
  String get modeSelectionPublicMode => 'Modo público';

  @override
  String get modeSelectionNoDataIsSavedAfter =>
      'No se guarda ningún dato después de cerrar la aplicación. Ideal para dispositivos compartidos o para un solo uso sin dejar rastro.';

  @override
  String get sideEffectsForTheMedicationsYouRe =>
      'Para los medicamentos que toma actualmente, estos son los efectos secundarios comunes; marque los que realmente tenga. Anotarlos (sobre todo los que afectan sus actividades diarias) ayuda a su equipo de atención. Es información sobre efectos secundarios comunes, no es consejo médico.';

  @override
  String get sideEffectsWorthDiscussingWithYourDoctor =>
      'Vale la pena hablarlo con su médico';

  @override
  String get sideEffectsOptionalAddOn => 'Complemento opcional';

  @override
  String get sideEffectsAskYourDoctorOrPharmacist =>
      'Pregunte a su médico o farmacéutico';

  @override
  String get educationCategoryBrowserNoSectionsInThisCategory =>
      'Todavía no hay secciones en esta categoría.';

  @override
  String get educationMostOfThisComesStraight =>
      'La mayor parte proviene directamente del folleto oficial de la DASM de PA, más algunas explicaciones en lenguaje sencillo. Sin publicidad ni opiniones: solo las normas y lo que significan.';

  @override
  String get educationSearchArticlesGlossaryFaqs =>
      'Buscar artículos, glosario, preguntas frecuentes…';

  @override
  String get educationYourDirectiveIsYourVoice =>
      '“Su directiva es su voz: escrita por adelantado, guardada en un lugar seguro y respetada cuando usted no pueda hablar por sí mismo.”';

  @override
  String get educationPaOfficeOfMentalHealth =>
      '— PA OFFICE OF MENTAL HEALTH & SUBSTANCE ABUSE SERVICES · FOLLETO, P. 3';

  @override
  String get educationTypeToSearchEducationalContent =>
      'Escriba para buscar contenido educativo…';

  @override
  String get educationBrowseAllTopics => 'Ver todos los temas';

  @override
  String get educationUnderstand => 'Entienda ';

  @override
  String get educationYouSign => ' de firmar.';

  @override
  String get learnAiPanelAskTheAi => 'Preguntar a la IA';

  @override
  String get learnAiPanelSetUpAiAssistant => 'Configurar el asistente de IA';

  @override
  String get learnAiPanelNotLegalOrMedicalAdvice =>
      'No es asesoría legal ni médica.';

  @override
  String get learnAiPanelAskAQuestion => 'Haga una pregunta…';

  @override
  String get educationArticleDetailTryIt => 'PRUÉBELO';

  @override
  String get educationArticleDetailReadyToWriteYours =>
      '¿Listo para escribir la suya?';

  @override
  String get educationArticleDetailTheGuidedWizardTakesAbout =>
      'El asistente guiado toma unos 20 minutos y funciona de forma anónima.';

  @override
  String get educationArticleDetailStartMyDirective => 'Empezar mi directiva';

  @override
  String get audioGuideCouldnTOpenTheQuestionnaire =>
      'No se pudo abrir el cuestionario para imprimirlo. Inténtelo de nuevo.';

  @override
  String get audioGuideRecordYourWishesByVoice => 'Grabe sus deseos con su voz';

  @override
  String get audioGuideDescribeYourWishesOutLoud =>
      'Describa sus deseos en voz alta, suba la grabación en la página Autocompletar y la IA completará su directiva; usted revisa cada campo antes de que se agregue nada.';

  @override
  String get audioGuidePrintTheQuestionnaire => 'Imprimir el cuestionario';

  @override
  String get audioGuidePrintItToReadAloud =>
      'Imprímalo para leerlo en voz alta mientras graba, o para completarlo a mano primero.';

  @override
  String get audioGuidePrint => 'Imprimir';

  @override
  String get audioGuideSetTheseInTheApp => 'Indique esto en la aplicación:';

  @override
  String get audioGuideHowToRecord => 'Cómo grabar';

  @override
  String get audioGuideWhatTheRecordingCanT =>
      'Lo que la grabación no puede completar';

  @override
  String get ulyssesClauseBeforeYouAcknowledge => 'Antes de aceptarlo';

  @override
  String get ulyssesClauseThisIsASignificantDecision =>
      'Esta es una decisión importante. Una vez que se determine que usted no tiene capacidad, no podrá revocar la directiva hasta que la recupere. Le recomendamos encarecidamente hablarlo con un especialista de apoyo entre pares o con su médico antes de guardarlo.';

  @override
  String get ulyssesClauseIUnderstand => 'Entiendo';

  @override
  String get ulyssesClauseSometimesDuringACrisisPeople =>
      'A veces, durante una crisis, las personas rechazan tratamientos que querrían recibir cuando están bien. La ley de PA respeta lo que usted escribió hoy, aunque proteste en ese momento.';

  @override
  String get ulyssesClauseSelfBindingUlysses => 'AUTOVINCULACIÓN (“Ulises”)';

  @override
  String get ulyssesClauseTieMyselfToTheMast => 'Atarme al mástil.';

  @override
  String get ulyssesClausePerPaAct19420 =>
      'Según la Ley 194 de PA (20 Pa.C.S. §§ 5825, 5839), esta directiva solo puede revocarse mientras yo tenga capacidad. Una vez que se determine que no tengo capacidad, lo que escribí aquí se mantiene, incluso por encima de mi protesta en ese momento, hasta que recupere la capacidad.';

  @override
  String get ulyssesClauseIAcknowledgeThis => 'Lo acepto';

  @override
  String get ulyssesClauseRecordedInYourDirectivePdf =>
      'Queda registrado en el PDF de su directiva.';

  @override
  String get ulyssesClauseBoundariesOnThisClause => 'Límites de esta cláusula';

  @override
  String get exportCardsBeforeSharingEnsureThisDirective =>
      'Antes de compartirla: asegúrese de que esta directiva esté firmada, fechada y atestiguada por dos adultos (18+), como exige la Ley 194 de PA. Dé copias a su agente, a su médico y a sus personas de apoyo.';

  @override
  String get exportCardsPrincipal => 'La persona que la hizo';

  @override
  String get exportCardsTheExportedPdfIsNot =>
      'El PDF exportado no está cifrado. Compártalo solo por medios de confianza.';

  @override
  String get exportCardsImportantBeforeSharingEnsureThis =>
      'Importante: antes de compartirla, asegúrese de que esta directiva esté firmada, fechada y atestiguada por dos adultos, como exige la Ley 194 de PA. Dé copias a su agente, a su médico y a sus personas de apoyo.';

  @override
  String get pdfPreviewUsLetter8511 => 'CARTA EE. UU. · 8.5 × 11 PULG.';

  @override
  String get pdfPreviewShare => 'Compartir';

  @override
  String get pdfPreviewSizedForUsLetter8 =>
      'Tamaño carta de EE. UU. (8.5 × 11 pulg.) con márgenes de 1 pulgada. La vista previa ocupa todo el ancho; use − / + para acercar o alejar.';

  @override
  String get pdfPreviewPages => 'PÁGINAS';

  @override
  String get pdfPreviewClosePreview => 'Cerrar la vista previa';

  @override
  String get pdfPreviewRenderingPdfPreview =>
      'Generando la vista previa del PDF';

  @override
  String get pdfPreviewFitPageToWindow => 'Ajustar la página a la ventana';

  @override
  String get pdfPreviewYourDirective => 'Su directiva, ';

  @override
  String get pdfPreviewOnPaper => 'en papel.';

  @override
  String get exportSelectAtLeastOneSection =>
      'Seleccione al menos una sección para incluir.';

  @override
  String get exportIncompleteDirective => 'Directiva incompleta';

  @override
  String get exportGoBack => 'Volver';

  @override
  String get exportEditDirective => 'Editar la directiva';

  @override
  String get exportExportAnyway => 'Exportar de todos modos';

  @override
  String get exportExportedFileIsNotEncrypted =>
      'El archivo exportado no está cifrado';

  @override
  String get exportThePdfYouAreAbout =>
      'El PDF que va a compartir contiene su directiva de salud mental completa (nombres, agentes, medicamentos, firmas). Se genera sin cifrar porque la biblioteca de PDF que usamos no admite protección con contraseña.\n\nCompártalo solo por medios de confianza (p. ej., entregándolo en mano o por un correo seguro a un proveedor específico). Evite subirlo a sitios públicos, enlaces en la nube o aplicaciones de mensajería no confiables.';

  @override
  String get exportCouldnTGenerateThePdf => 'No se pudo generar el PDF.';

  @override
  String get exportSelectAtLeastOneSection2 =>
      'Seleccione al menos una sección para la vista previa.';

  @override
  String get exportNothingToDownloadYet => 'Todavía no hay nada para descargar';

  @override
  String get exportStartADirectiveFirstThen =>
      'Primero empiece una directiva; luego vuelva aquí para verla, descargarla e imprimirla.';

  @override
  String get exportSelectFormsToInclude =>
      'Seleccione los formularios que desea incluir:';

  @override
  String get exportAdditionalPages => 'Páginas adicionales:';

  @override
  String get exportPrintABlankFormFill =>
      'Imprimir un formulario en blanco (para completar a mano)';

  @override
  String get exportPlainSignable => 'Sencillo (para firmar)';

  @override
  String get exportLegalInfoOnly => 'Legal (solo informativo)';

  @override
  String get exportHeadsUpTheLegalLanguage =>
      'Atención: la versión en lenguaje legal es solo de referencia. Firme y use el formulario oficial en lenguaje sencillo.';

  @override
  String get exportOpenPdf => 'Abrir el PDF';

  @override
  String get exportOpenWalletCardPdf => 'Abrir la tarjeta de billetera (PDF)';

  @override
  String get exportWalletCardLanguage => 'Idioma de la tarjeta';

  @override
  String get exportWalletCardLanguageHelp =>
      'El personal del hospital lee esta tarjeta. Elija el idioma que les sirva; puede imprimir una de cada uno.';

  @override
  String get exportDownload => 'Descargar';

  @override
  String get exportFhirJson => 'FHIR JSON';

  @override
  String get exportFhirXml => 'FHIR XML';

  @override
  String get exportCsv => 'CSV';

  @override
  String get exportZipBundle => 'paquete .zip';

  @override
  String get exportDoneBackToHome => 'Listo, volver al inicio';

  @override
  String get exportCopiedToClipboard => 'Copiado al portapapeles.';

  @override
  String get exportCouldnTSaveTheFile =>
      'No se pudo guardar el archivo. Inténtelo de nuevo.';

  @override
  String get exportExportedYourDirectiveBundlePdf =>
      'Se exportó el paquete de su directiva: PDF, JSON, XML y CSV.';

  @override
  String get exportCouldNotBuildTheZip => 'No se pudo crear el paquete .zip.';

  @override
  String get exportCouldnTGenerateTheWallet =>
      'No se pudo generar la tarjeta de billetera. Inténtelo de nuevo.';

  @override
  String get exportYourOfficialDirective => 'Su directiva oficial';

  @override
  String get exportKeepACopy => 'Guardar una copia';

  @override
  String get exportAdvancedDataExports => 'Avanzado · exportación de datos';

  @override
  String get exportDeclarationPowerOfAttorneyMost =>
      'Declaración + Poder de Salud Mental (lo más completo)';

  @override
  String get exportTreatmentPreferencesOnlyNoAgent =>
      'Solo preferencias de tratamiento (sin agente)';

  @override
  String get exportAgentAuthorityOnlyNoPersonal =>
      'Solo la autoridad del agente (sin preferencias personales)';

  @override
  String get exportSupplementaryLegalInformation =>
      'Información legal complementaria';

  @override
  String get exportAdditionalLegalReferenceInformation =>
      'Información legal adicional de referencia';

  @override
  String get exportDistributionChecklistNotes =>
      'Lista de distribución y notas';

  @override
  String get exportBlankPagesForHandwrittenNotes =>
      'Páginas en blanco para notas escritas a mano';

  @override
  String get exportSpanishReferenceCopy => 'Copia en español para consultar';

  @override
  String get exportSpanishReferenceCopyHelp =>
      'Agrega al final una traducción al español de su formulario completo. Firme solo el formulario en inglés: es el documento legal.';

  @override
  String get pdfMetaTitle => 'Directiva Anticipada de Salud Mental de PA';

  @override
  String get pdfMetaSubject =>
      'Directiva Anticipada de Salud Mental de Pensilvania — Ley 194 de 2004 (Act 194)';

  @override
  String get pdfSuppHeader => 'Información legal complementaria';

  @override
  String get pdfSuppFooter => 'Información complementaria — Ley 194 de PA';

  @override
  String get pdfSuppTitle =>
      'INFORMACIÓN COMPLEMENTARIA — Ley 194 de PA (20 Pa.C.S. capítulo 58)';

  @override
  String get pdfSuppIntro =>
      'A continuación se resumen disposiciones clave de la ley que el formulario oficial no repite. Es solo informativo y no es asesoría legal ni médica: consulte a un abogado con licencia en Pensilvania sobre su situación.';

  @override
  String get pdfSuppSectionRights =>
      '1 · Sus derechos y lo que deben hacer los proveedores';

  @override
  String get pdfSuppComplyTitle =>
      'Los proveedores deben cumplirla (§§ 5804, 5842)';

  @override
  String get pdfSuppComplyBody =>
      'Los médicos tratantes y los proveedores de atención de salud mental deben cumplir su directiva, y las decisiones de su agente en la misma medida que si usted las hubiera tomado. Un proveedor que no pueda cumplirla debe decírselo de inmediato a usted (o a su agente o tutor), documentar los motivos, hacer todo esfuerzo razonable para ayudar a trasladarle a un proveedor que sí la cumpla y, mientras el traslado esté pendiente, tratarle de acuerdo con la directiva.';

  @override
  String get pdfSuppAskTitle => 'Preguntar por su directiva (§ 5807)';

  @override
  String get pdfSuppAskBody =>
      'Los proveedores deben preguntarle si tiene una directiva cuando usted queda a su cuidado, NO pueden exigirle una como condición para tratarle y no pueden aceptarle ni rechazarle solo por tenerla o no tenerla.';

  @override
  String get pdfSuppEmergencyTitle =>
      'Emergencias y tratamiento involuntario (§ 5843(a))';

  @override
  String get pdfSuppEmergencyBody =>
      'Su directiva rige su atención de salud mental voluntaria. No cambia las normas, que son aparte, para el examen y el tratamiento de emergencia involuntarios según la Ley de Procedimientos de Salud Mental (Mental Health Procedures Act, 50 P.S. §§ 7302–7304): el tratamiento en contra de su negativa solo es posible mediante esos procedimientos de internamiento involuntario, que tienen sus propias protecciones.';

  @override
  String get pdfSuppCourtTitle => 'Revisión judicial urgente (§ 5843(d))';

  @override
  String get pdfSuppCourtBody =>
      'Si seguir la directiva pudiera causar un daño irreparable o la muerte, una parte interesada puede presentar una petición ante el tribunal de huérfanos (orphans’ court), que debe dictar una orden en un plazo de 72 horas.';

  @override
  String get pdfSuppSectionAgent => '2 · Su agente';

  @override
  String get pdfSuppDecideTitle =>
      'Su agente decide como USTED lo haría (§ 5836(d))';

  @override
  String get pdfSuppDecideBody =>
      'Su agente debe tomar la decisión que usted tomaría si pudiera —guiándose por sus instrucciones y preferencias conocidas, después de consultar a sus proveedores sobre el pronóstico, las alternativas y los efectos secundarios—, y no lo que el agente personalmente crea que es mejor.';

  @override
  String get pdfSuppRecordsTitle => 'Acceso a los registros (§ 5836(e))';

  @override
  String get pdfSuppRecordsBody =>
      'Su agente tiene los mismos derechos que usted para solicitar, examinar y copiar sus registros de salud mental, y para dar o negar su consentimiento a que se divulguen; pero no puede divulgarlos salvo lo necesario para cumplir sus funciones de agente.';

  @override
  String get pdfSuppLimitsTitle =>
      'Límites absolutos a la autoridad del agente (§ 5836(b)–(c))';

  @override
  String get pdfSuppLimitsBody =>
      'Ningún agente puede jamás dar su consentimiento para una psicocirugía ni para la terminación de los derechos parentales. La terapia electroconvulsiva, los procedimientos experimentales y la investigación requieren su autorización ESPECÍFICA en la directiva (los puntos con sus iniciales en el formulario).';

  @override
  String get pdfSuppRemoveTitle => 'Destituir a un agente (§§ 5837, 5806)';

  @override
  String get pdfSuppRemoveBody =>
      'Un agente puede ser destituido por incapacidad, por incumplir deliberadamente su directiva, por agredirle o amenazarle, por coacción, por renuncia voluntaria o por divorcio. Las partes interesadas pueden impugnar a un agente ante el tribunal de huérfanos (orphans’ court), y un agente que deliberadamente no cumpla puede ser destituido y responder por daños y perjuicios.';

  @override
  String get pdfSuppDivorceTitle => 'Divorcio (§ 5838)';

  @override
  String get pdfSuppDivorceBody =>
      'Si su agente es su cónyuge, la designación queda revocada automáticamente en cuanto cualquiera de los dos presente la demanda de divorcio, a menos que su Poder de Salud Mental diga claramente que debe continuar.';

  @override
  String get pdfSuppGuardianTitle =>
      'Si un tribunal nombra a un tutor (§ 5841)';

  @override
  String get pdfSuppGuardianBody =>
      'Su Poder de Salud Mental sigue vigente incluso después de una declaración judicial de tutela, y la ley indica al tribunal que prefiera que su agente siga tomando sus decisiones de salud mental. Un tutor tiene las mismas obligaciones que un agente.';

  @override
  String get pdfSuppSectionForce => '3 · La fuerza legal de su directiva';

  @override
  String get pdfSuppConflictTitle =>
      'Si los documentos se contradicen (§ 5844)';

  @override
  String get pdfSuppConflictBody =>
      'Entre documentos de salud mental que se contradicen, rige el que se firmó más recientemente. Un Poder de Salud Mental SIEMPRE prevalece sobre un poder general, sin importar cuál se firmó primero.';

  @override
  String get pdfSuppOutOfStateTitle => 'Documentos de otros estados (§ 5845)';

  @override
  String get pdfSuppOutOfStateBody =>
      'Un poder de salud mental firmado en otro estado es válido en Pensilvania si cumple la ley de ese estado, a menos que las decisiones del agente contradigan la ley de Pensilvania.';

  @override
  String get pdfSuppTamperTitle =>
      'Alterar una directiva es un delito (§ 5806)';

  @override
  String get pdfSuppTamperBody =>
      'Ocultar, anular, alterar, desfigurar o destruir deliberadamente una directiva sin su consentimiento, falsificar una para que cambie su atención, o hacer que alguien firme una mediante fraude, coacción o influencia indebida es un delito grave de tercer grado.';

  @override
  String get pdfNotesHeader => 'Lista de verificación y notas';

  @override
  String get pdfNotesTitle => 'LISTA DE VERIFICACIÓN Y NOTAS DE SU DASM';

  @override
  String get pdfNotesDistribution => 'Distribución: quién debe recibir copias';

  @override
  String get pdfNotesAgent => 'Mi agente designado';

  @override
  String get pdfNotesAlternate => 'Mi agente alternativo';

  @override
  String get pdfNotesPhysician => 'Mi médico tratante / psiquiatra';

  @override
  String get pdfNotesTherapist => 'Mi terapeuta / consejero';

  @override
  String get pdfNotesHospital => 'Mi hospital local';

  @override
  String get pdfNotesFamily => 'Familiares';

  @override
  String get pdfNotesFriends => 'Amigos cercanos de mi red de apoyo';

  @override
  String get pdfNotesClergy => 'Clérigo / consejero espiritual';

  @override
  String get pdfNotesAttorney => 'Mi abogado';

  @override
  String get pdfNotesKeptCopy =>
      'Guardé una copia con mis documentos importantes';

  @override
  String get pdfNotesStorage => 'Recordatorios para guardarla';

  @override
  String get pdfNotesOriginalSafe =>
      'El original está en un lugar seguro y fácil de encontrar';

  @override
  String get pdfNotesAgentsKnow =>
      'Mi agente y mi agente alternativo saben dónde está el original';

  @override
  String get pdfNotesNotDepositBox => 'NO está en una caja de seguridad';

  @override
  String get pdfNotesScanned =>
      'Guardé una copia escaneada en línea o en formato digital';

  @override
  String get pdfNotesCopies => 'Hice varias copias';

  @override
  String get pdfNotesCapacity => 'Protección de la capacidad';

  @override
  String get pdfNotesCapacityLetter =>
      'Obtuve una carta del médico que me trata que confirma mi capacidad al momento de firmar';

  @override
  String get pdfNotesDiscussions => 'Conversaciones realizadas';

  @override
  String get pdfNotesDiscussedAgent =>
      'Hablé de mis preferencias con mi agente';

  @override
  String get pdfNotesDiscussedPhysician =>
      'Hablé de mis preferencias con mi médico tratante';

  @override
  String get pdfNotesDiscussedFamily => 'Lo hablé con mis familiares';

  @override
  String get pdfNotesRenewal => 'Plan de renovación';

  @override
  String get pdfNotesCalendar =>
      'Marqué en el calendario la fecha de vencimiento a los 2 años';

  @override
  String get pdfNotesReexecute =>
      'Planeo revisarla y volver a firmarla antes de que venza';

  @override
  String get pdfNotesPersonal => 'Notas personales';

  @override
  String get pdfLegalLangHeader => 'Versión en lenguaje legal (informativa)';

  @override
  String get pdfLegalLangFooter =>
      'Versión en lenguaje legal · solo informativa';

  @override
  String get pdfLegalLangTitle =>
      'VERSIÓN EN LENGUAJE LEGAL — SOLO INFORMATIVA';

  @override
  String get pdfLegalLangNotice =>
      'Este NO es el documento que usted firma. Repite su directiva en el lenguaje formal de la ley solo como referencia y no lo ha revisado un abogado. El formulario oficial de la DASM de PA (su copia firmada) es la directiva legalmente válida y con autoridad.';

  @override
  String get pdfLegalLangFootnote =>
      'Se basa en los mismos datos que su directiva oficial. Consúltelo con un abogado antes de confiar en esta versión.';

  @override
  String get pdfLegalLangNamePlaceholder => '(SU NOMBRE)';

  @override
  String get pdfLegalLangAddressPlaceholder => '(dirección)';

  @override
  String pdfLegalLangAgentClause(String name, String address) {
    return '$name, con domicilio en $address';
  }

  @override
  String pdfLegalLangAgentClauseWithRelationship(
    String name,
    String relationship,
    String address,
  ) {
    return '$name, $relationship, con domicilio en $address';
  }

  @override
  String pdfLegalLangIntro(String name) {
    return 'Yo, $name, con capacidad para tomar decisiones de salud mental y con al menos dieciocho (18) años de edad o siendo un menor emancipado, firmo por la presente esta Directiva Anticipada de Salud Mental conforme a la Ley 194 de 2004 de Pensilvania (Act 194), 20 Pa.C.S. cap. 58.';
  }

  @override
  String get pdfLegalLangEffective =>
      'Esta Directiva entrará en vigor cuando un psiquiatra y uno de los siguientes —otro psiquiatra, un psicólogo con licencia, un médico de familia, un médico tratante o un profesional de tratamiento de salud mental (siempre que sea posible, uno de ellos será un profesional que me trate)— determinen por escrito que soy incapaz de tomar decisiones sobre mi tratamiento de salud mental.';

  @override
  String pdfLegalLangCondition(String condition) {
    return 'Además, he indicado lo siguiente sobre cuándo entra en vigor esta Directiva: “$condition”';
  }

  @override
  String pdfLegalLangAgent(String agent) {
    return 'Por la presente nombro a $agent como mi agente de atención de salud mental, con la autoridad enumerada en 20 Pa.C.S. § 5836.';
  }

  @override
  String pdfLegalLangAlternate(String agent) {
    return 'Si mi agente no pudiera o no quisiera actuar, nombro a $agent como mi agente alternativo de atención de salud mental.';
  }

  @override
  String get pdfLegalLangTermination =>
      'Esta Directiva terminará a los dos (2) años de la fecha en que se firmó, a menos que, al momento de vencer, yo sea incapaz de tomar decisiones sobre mi tratamiento de salud mental, en cuyo caso seguirá vigente hasta que recupere mi capacidad.';

  @override
  String get pdfLegalLangPreferences =>
      'Además, he indicado mis preferencias sobre las modalidades de tratamiento, los medicamentos, el centro de tratamiento y otras instrucciones en el formulario oficial adjunto, que constituye la expresión completa y con autoridad de mis deseos.';

  @override
  String get exportOpenThePdfDirectiveIn =>
      'Abra la directiva en PDF en su visor para imprimirla o guardarla';

  @override
  String get exportDownloadAnEditableCopyOf =>
      'Descargue una copia editable y bloqueada de su directiva';

  @override
  String get exportExportAsFhirJsonFor =>
      'Exportar como FHIR JSON para expedientes médicos electrónicos';

  @override
  String get exportExportAsFhirXmlFor =>
      'Exportar como FHIR XML para expedientes médicos electrónicos';

  @override
  String get exportExportAsCsvSpreadsheet =>
      'Exportar como hoja de cálculo CSV';

  @override
  String get exportDownloadEverythingPdfJsonXml =>
      'Descargar todo (PDF, JSON, XML, CSV) en un paquete zip';

  @override
  String get exportYourDirective => 'Su directiva,\n';

  @override
  String get appThemeWarmTeal => 'Verde azulado cálido';

  @override
  String get appThemeBalancedCalmProfessional =>
      'Equilibrado, tranquilo, profesional.';

  @override
  String get appThemeDeepNavy => 'Azul marino';

  @override
  String get appThemeFormalSteadyHighContrast =>
      'Formal, estable, de alto contraste.';

  @override
  String get appThemeSageGreen => 'Verde salvia';

  @override
  String get appThemeSoftNaturalApproachable => 'Suave, natural, cercano.';

  @override
  String get aiSetupReplyWithTheSingleWord => 'Reply with the single word: ok';

  @override
  String get aiSetupRemoveApiKey => '¿Quitar la clave de API?';

  @override
  String get aiSetupAiFeaturesWillBeDisabled =>
      'Las funciones de IA se desactivarán hasta que añada una clave nueva.';

  @override
  String get aiSetupApiKeyRemoved => 'Clave de API eliminada';

  @override
  String get aiSetupAiAssistantSetup => 'Configuración del asistente de IA';

  @override
  String get aiSetupYourApiKeyWillNot =>
      'Su clave de API no se guardará de forma permanente. Se mantiene en memoria durante esta sesión, con una copia temporal de hasta 10 minutos para que pueda recuperarla si la aplicación se recarga; luego se descarta al cerrar la aplicación o borrar sus datos.';

  @override
  String get aiSetupStep1OpenAPrivate =>
      'Paso 1: abra una ventana privada o de incógnito';

  @override
  String get aiSetupYouLlNeedToSign =>
      'Tendrá que iniciar sesión en su cuenta de Google para obtener una clave de API. Para proteger su sesión en dispositivos compartidos o públicos, primero abra una ventana de navegación privada:';

  @override
  String get aiSetupOnAPhoneTapThe =>
      'En un teléfono: toque el menú (⋮ o ⋯) y seleccione “Nueva pestaña de incógnito” o “Nueva pestaña privada”.';

  @override
  String get aiSetupYourGoogleLoginWillBe =>
      'Su sesión de Google se olvidará automáticamente al cerrar la ventana privada.';

  @override
  String get aiSetupPrivacyNotice => 'Aviso de privacidad';

  @override
  String get aiSetupHowYourDataIsHandled => 'Cómo se manejan sus datos';

  @override
  String get aiSetupCommonQuestions => 'Preguntas frecuentes';

  @override
  String get aiSetupRemoveApiKey2 => 'Quitar la clave de API';

  @override
  String get aiSetupCreateAnApiKey => 'Crear una clave de API';

  @override
  String get aiSetupCreateANewApiKey =>
      'Cree una clave de API nueva en la página de claves de API; los valores predeterminados sirven.';

  @override
  String get aiSetupCopyAndPasteBelow => 'Cópiela y péguela abajo';

  @override
  String get aiSetupPasteFromClipboard => 'Pegar desde el portapapeles';

  @override
  String get aiSetupTestingConnection => 'Probando la conexión';

  @override
  String get accessibilitySettingsAdjustHowTheAppFeels =>
      'Ajuste la aplicación a su gusto. Los cambios se aplican en todas partes al instante.';

  @override
  String get accessibilitySettingsHowToUseReadAloud =>
      'Cómo usar la lectura en voz alta';

  @override
  String get accessibilitySettingsResetAccessibilitySettings =>
      'Restablecer los ajustes de accesibilidad';

  @override
  String get accessibilitySettingsReadThisPageAloud =>
      'Leer esta página en voz alta';

  @override
  String get accessibilitySettingsYourBrowserAndDeviceAlready =>
      'Su navegador y su dispositivo ya incluyen lectura en voz alta y funcionan mejor que un lector dentro de la aplicación; use una de estas opciones:';

  @override
  String get accessibilitySettingsPeopleWhoITrustWill =>
      'Las personas en quienes confío tomarán mis decisiones si yo no puedo.';

  @override
  String get accessibilitySettingsEnglish => 'English';

  @override
  String get accessibilitySettingsEspaOl => 'Español';

  @override
  String get accessibilitySettingsAccessibility => 'Accesibilidad';

  @override
  String get accessibilitySettingsTextSize => 'Tamaño del texto';

  @override
  String get accessibilitySettingsDyslexiaFriendlyFont =>
      'Fuente adaptada para dislexia';

  @override
  String get accessibilitySettingsBoldText => 'Texto en negrita';

  @override
  String get accessibilitySettingsReduceMotion => 'Reducir el movimiento';

  @override
  String get accessibilitySettingsHighContrast => 'Alto contraste';

  @override
  String get accessibilitySettingsReadAloud => 'Lectura en voz alta';

  @override
  String get accessibilitySettingsRightClickThePageRead =>
      'Haga clic derecho en la página → “Leer en voz alta” (Edge), o use el Modo de lectura o una extensión en Chrome. Edge: Ctrl+Shift+U.';

  @override
  String get accessibilitySettingsSelectTextTapListenOr =>
      'Seleccione el texto → toque “Escuchar”, o active Ajustes → Accesibilidad → Seleccionar para pronunciar / TalkBack.';

  @override
  String get accessibilitySettingsSettingsAccessibilitySpokenContentTurn =>
      'Ajustes → Accesibilidad → Contenido leído → active “Leer pantalla” y luego deslice hacia abajo con dos dedos.';

  @override
  String get accessibilitySettingsNarratorCtrlWinEnterOr =>
      'Narrador: Ctrl+Win+Enter. O use “Leer en voz alta” de Edge, descrito arriba.';

  @override
  String get accessibilitySettingsSystemSettingsAccessibilitySpokenContent =>
      'Ajustes del Sistema → Accesibilidad → Contenido leído → “Leer selección” y luego pulse Opción+Esc.';

  @override
  String get privacyPolicyPaMhadAppPrivacyPolicy =>
      'Política de privacidad de la aplicación PA MHAD';

  @override
  String get privacyPolicyReviewLegalDisclaimer => 'Revisar el aviso legal';

  @override
  String get privacyPolicyDataWeCollect => 'Datos que recopilamos';

  @override
  String get privacyPolicyThisAppCollectsOnlyThe =>
      'Esta aplicación solo recopila la información que usted ingresa en los formularios de su Directiva Anticipada de Salud Mental, que incluye:\n  - Información personal (nombre, dirección, teléfono, fecha de nacimiento)\n  - Información del agente y de los testigos\n  - Preferencias de tratamiento y listas de medicamentos\n  - Instrucciones adicionales\n\nNo recopilamos datos de análisis, informes de fallos, identificadores del dispositivo ni datos de ubicación.';

  @override
  String get privacyPolicyHowDataIsStoredProtected =>
      'Cómo se guardan y protegen los datos';

  @override
  String get privacyPolicyAiFeaturesThirdPartyData =>
      'Funciones de IA y datos compartidos con terceros';

  @override
  String get privacyPolicyIfYouChooseToUse =>
      'Si decide usar las funciones opcionales de IA (el chat del Asistente de IA o Sugerencia de IA), el texto que envíe se manda para su procesamiento al proveedor de IA que usted elija: Google Gemini de forma predeterminada, o Anthropic Claude, OpenAI o xAI Grok si elige uno de ellos y añade su propia clave.\n\nEn el nivel gratuito de Gemini de Google, Google puede:\n  - Usar sus datos de entrada y salida para mejorar sus productos\n  - Permitir que revisores humanos lean sus entradas y salidas\n  - Conservar los datos indefinidamente (sin vencimiento automático)\nLos demás proveedores tratan sus datos según sus propias políticas de datos de API; revise la política del proveedor que use.\n\nLa aplicación elimina la información de identificación personal más común (números de seguro social, números de teléfono, correos electrónicos, fechas de nacimiento, direcciones, nombres y nombres de centros) antes de enviar su texto a cualquier proveedor, pero es un filtro de mejor esfuerzo y no puede garantizar una eliminación completa.\n\nLas funciones de IA son totalmente opcionales. La aplicación funciona por completo sin ellas.';

  @override
  String get privacyPolicyGeminiFreeTierDataPractices =>
      'Prácticas de datos del nivel gratuito de Gemini';

  @override
  String get privacyPolicyIfYouUseTheAi =>
      'Si usa las funciones de IA con el nivel gratuito de Gemini de Google, tenga en cuenta lo siguiente:\n\n1. Google conserva indefinidamente los datos de las conversaciones con la IA en el nivel gratuito. No hay vencimiento automático.\n\n2. Revisores humanos de Google pueden leer sus entradas y salidas como parte de sus procesos de calidad y seguridad.\n\n3. Ni usted ni esta aplicación pueden recuperar ni borrar los datos enviados a Gemini. Una vez enviados, quedan bajo el control de Google.\n\n4. Si le preocupa la privacidad de sus datos, considere pasar al nivel de pago de Gemini, que ofrece políticas de protección de datos más sólidas y no usa sus datos para entrenar modelos.\n\nSi elige otro proveedor (Anthropic, OpenAI o xAI) en lugar de Gemini, se aplica la política de datos y de conservación de ese proveedor; revísela antes de enviar contenido sensible.\n\nPuede evitar compartir cualquier dato con terceros si no usa las funciones de IA.';

  @override
  String get privacyPolicyHealthDataTitle => 'Cómo tratamos sus datos de salud';

  @override
  String get privacyPolicyHealthDataPromises =>
      'Lo que escribe en su directiva son datos de salud. (1) Recopilamos datos sobre preferencias de tratamiento de salud mental **únicamente** para ayudarle a crear su directiva anticipada. (2) **No vendemos** sus datos de salud; no hay ningún destinatario comercial. (3) Además de las consultas que usted inicia (el nombre de un medicamento o una afección, el nombre de un médico o un código postal; vea “Sin rastreo de terceros”), el único tercero que puede recibir parte de su texto es el proveedor de IA que usted elija (Google Gemini de forma predeterminada, o Anthropic, OpenAI o xAI), y **solo** si usted acepta expresamente las funciones de IA en cada sesión. (4) No usamos código de análisis, publicidad ni rastreo, ni píxeles de seguimiento ni cookies. (5) Puede borrar todo lo que hay en este navegador en cualquier momento con “Empezar de nuevo”, que también borra la copia bloqueada guardada en este dispositivo.\n\nSi tiene preguntas sobre sus derechos de privacidad, comuníquese con el desarrollador por los medios indicados en la sección Contacto más abajo.';

  @override
  String get privacyPolicyHealthDataPromisesHandoff =>
      'Lo que escribe en su directiva son datos de salud. (1) Recopilamos datos sobre preferencias de tratamiento de salud mental **únicamente** para ayudarle a crear su directiva anticipada. (2) **No vendemos** sus datos de salud; no hay ningún destinatario comercial. (3) Esta aplicación nunca envía su directiva a terceros. Lo único que envía son las consultas que usted inicia (el nombre de un medicamento o una afección, el nombre de un médico o un código postal) a los servicios indicados en “Sin rastreo de terceros”. Si decide usar la ayuda de IA, usted mismo copia instrucciones en un servicio de IA externo; ese servicio recibe **solo** lo que usted pegue o adjunte allí, y antes de la primera copia de cada sesión la aplicación muestra un aviso de que se aplican las condiciones de ese servicio. (4) No usamos código de análisis, publicidad ni rastreo, ni píxeles de seguimiento ni cookies. (5) Puede borrar todo lo que hay en este navegador en cualquier momento con “Empezar de nuevo”, que también borra la copia bloqueada guardada en este dispositivo.\n\nSi tiene preguntas sobre sus derechos de privacidad, comuníquese con el desarrollador por los medios indicados en la sección Contacto más abajo.';

  @override
  String get privacyPolicyMedicalReferenceLookupsUS =>
      'Consultas de referencia médica (datos del gobierno de EE. UU.)';

  @override
  String get privacyPolicyToHelpYouFillIn =>
      'Para ayudarle a completar y entender su directiva, la aplicación consulta bases de datos públicas y gratuitas del gobierno de EE. UU. Estas consultas usan ÚNICAMENTE el término o código necesario para cada búsqueda. Nunca reciben su identidad (su nombre, fecha de nacimiento, dirección o teléfono), las personas que usted nombra (agentes, testigos, tutor) ni su directiva guardada.\n\nQué se envía y a quién:\n  - El nombre del medicamento que escribe → NLM RxTerms (autocompletado).\n  - El nombre de la condición que escribe → NLM ICD-10-CM (búsqueda de diagnósticos).\n  - El nombre de un médico o proveedor que escribe en la búsqueda opcional de médicos → registro NPI de la NLM, que se usa solo para buscar a ese proveedor en el registro público de proveedores de salud.\n  - Una condición (por su código CIE-10) o un medicamento (por su nombre, convertido en un código mediante NLM RxNav) → NLM MedlinePlus Connect, para obtener una explicación en lenguaje sencillo.\n  - El nombre de un medicamento → openFDA (Administración de Alimentos y Medicamentos de EE. UU.), para obtener la etiqueta oficial de la FDA de ese medicamento, que se usa como base para la lista de efectos secundarios.\n\nCada solicitud contiene solo lo que usted escribió en esa búsqueda, o el código que encontró; nada más de su directiva.\n\nLa NLM, los NIH y la FDA no son responsables de este producto ni lo respaldan o recomiendan. Estos servicios son solo informativos y no constituyen consejo médico; consulte a un profesional calificado. Los servicios Clinical Table de la NLM tienen un límite de 20 solicitudes por segundo.\n\nFuentes: Biblioteca Nacional de Medicina de EE. UU. (RxTerms, ICD-10-CM, registro NPI, RxNav, MedlinePlus Connect); Administración de Alimentos y Medicamentos de EE. UU. (openFDA).';

  @override
  String get privacyPolicyPdfExportSharing => 'Exportación y envío del PDF';

  @override
  String get privacyPolicyWhenYouExportAPdf =>
      'Cuando exporta un PDF de su directiva, se genera localmente en su dispositivo. Compartir el PDF (por correo electrónico, mensajería, etc.) lo envía a través del mecanismo habitual para compartir de su dispositivo. La aplicación no puede controlar dónde se guarda el PDF una vez compartido.';

  @override
  String get privacyPolicyYourRights => 'Sus derechos';

  @override
  String get privacyPolicyYouCanDeleteAnyDirective =>
      'Puede eliminar cualquier directiva en cualquier momento desde la pantalla de inicio. Al eliminar una directiva se borran todos sus datos (información personal, agentes, medicamentos y decisiones de tratamiento) de esta pestaña del navegador.\n\nPara borrar de inmediato una copia bloqueada guardada en este dispositivo, elija “Borrar el progreso guardado” o “Empezar de nuevo”, o borre los datos de este sitio en la configuración de su navegador.\n\nPuede quitar las claves de API de sus proveedores de IA en cualquier momento desde la pantalla de configuración de la IA.';

  @override
  String get privacyPolicyNoThirdPartyTracking => 'Sin rastreo de terceros';

  @override
  String get privacyPolicyThisAppDoesNotInclude =>
      'Esta aplicación no incluye SDK de análisis de terceros, plataformas de publicidad, servicios de informes de fallos (como Firebase, Crashlytics o Sentry) ni píxeles de seguimiento.\n\nLa aplicación se descarga de GitHub Pages; GitHub, que la aloja, registra su dirección IP por seguridad. Al abrirse, la aplicación no contacta nada más: su motor de pantalla y sus fuentes vienen con ella. Las únicas conexiones externas que realiza después son:\n  - El proveedor de IA que elija (Google Gemini de forma predeterminada, Anthropic, OpenAI o xAI), solo cuando usa funciones de IA\n  - NIH/NLM Clinical Table Search Service: búsquedas de medicamentos, condiciones y proveedores (médicos)\n  - NLM MedlinePlus Connect y RxNav: explicaciones en lenguaje sencillo sobre condiciones y medicamentos (solo envía un código CIE-10 o el nombre de un medicamento)\n  - openFDA / FDA de EE. UU.: etiquetas oficiales de medicamentos que sirven de base para la lista de efectos secundarios (solo envía el nombre de un medicamento)\n  - Zippopotam.us y la Area API de la FCC de EE. UU.: solo cuando toca para completar la ciudad, el condado y el estado a partir de un código postal (envía el código postal y luego las coordenadas de esa zona)\n  - El reconocimiento de voz de su navegador: solo si usa el dictado por voz; navegadores como Chrome y Edge envían la grabación a los servidores de su fabricante para convertirla en texto.\n  - Los servidores de Google (fonts.gstatic.com): solo si el texto que usted escribe o pega tiene un carácter que las fuentes de la aplicación no incluyen, como un emoji o caracteres chinos o árabes; entonces su navegador descarga una fuente para ese carácter. Google ve su dirección IP y qué fuente se necesitó, no su texto.\n\nCada consulta recibe solo lo que usted escribió en esa búsqueda, o el código o código postal que se busca; nunca su directiva. En ningún momento se envían datos al desarrollador de la aplicación.';

  @override
  String get privacyPolicyHipaaCompliance => 'HIPAA y cumplimiento normativo';

  @override
  String get privacyPolicyThisAppIsNotHipaa =>
      'Esta aplicación NO cumple con HIPAA. No es una entidad cubierta ni un socio comercial según HIPAA. La aplicación está pensada para el uso personal de quienes preparan su propia directiva anticipada de salud mental.\n\nAunque esta aplicación aplica las medidas de privacidad descritas arriba, no ha sido auditada ni certificada de forma independiente en cuanto al cumplimiento de ninguna norma de privacidad. Si necesita un cumplimiento normativo verificado, consulte con un profesional de privacidad antes de usarla.';

  @override
  String get privacyPolicyBreachNotification =>
      'Notificación de violaciones de datos';

  @override
  String get privacyPolicyInAccordanceWithTheFtc =>
      'De acuerdo con la Norma de Notificación de Violaciones de Datos de Salud de la FTC, si una violación de seguridad expone su información de salud, daremos aviso dentro de los 60 días calendario siguientes a su descubrimiento. Como la aplicación no recopila datos de contacto, ese aviso consiste en una notificación dentro de la aplicación y un aviso publicado en la página de la política de privacidad durante al menos 90 días.\n\nEsta aplicación guarda su directiva en su navegador y no tiene una base de datos en un servidor, así que una violación probablemente afectaría al código desde el que se sirve la aplicación o a alguno de los servicios externos mencionados en esta política. Si alguno de ellos nos avisa de una violación que afecte a datos enviados a través de la aplicación, transmitiremos ese aviso de la misma forma.';

  @override
  String get privacyPolicyContact => 'Contacto';

  @override
  String get settingsBrightness => 'Brillo';

  @override
  String get settingsScreenshotProtection =>
      'Protección contra capturas de pantalla';

  @override
  String get settingsAdminToolTitle =>
      'Admin: herramienta de actualización de datos';

  @override
  String get settingsAdminToolSubtitle =>
      'Solo para mantenimiento — requiere contraseña. Se ocultará al lanzar.';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsPaMentalHealthAdvanceDirective =>
      'Directiva Anticipada de Salud Mental de PA\nSegún la Ley 194 de 2004 de Pensilvania (vigente desde el 29 de enero de 2005)\n\nEsta aplicación le ayuda a documentar sus preferencias de tratamiento de salud mental. No es asesoría legal ni médica, y no sustituye a un abogado o profesional clínico con licencia. Consulte el aviso legal completo más arriba para ver los detalles.\n\nSu directiva es válida durante dos años a partir de la fecha en que la firma, salvo que en la fecha de vencimiento se determine que usted no tiene capacidad para tomar decisiones de salud mental; en ese caso, sigue vigente hasta que recupere la capacidad.\n\nEl contenido del formulario se basa en el folleto oficial de la DASM de PA publicado por el Disabilities Law Project (2005).';

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsLegalPrivacy => 'Legal y privacidad';

  @override
  String get settingsChooseAProviderAndAdd =>
      'Elija un proveedor y añada su clave de API';

  @override
  String get settingsTextSizeDyslexiaFontBold =>
      'Tamaño del texto, fuente para dislexia, negrita, contraste, idioma';

  @override
  String get settingsHowYourDataIsStored =>
      'Cómo se guardan y protegen sus datos';

  @override
  String get settingsPrivacyPermissions => 'Privacidad y permisos';

  @override
  String get settingsWhatPermissionsTheAppUses =>
      'Qué permisos usa la aplicación y qué prometemos sobre cada uno';

  @override
  String get settingsLegalDisclaimer => 'Aviso legal';

  @override
  String get settingsTermsLimitationsAndYourLegal =>
      'Condiciones, limitaciones y sus derechos legales';

  @override
  String get assistantMessageWidgetsVerifiedWithWebSearch =>
      'Verificado con búsqueda web';

  @override
  String get assistantMessageWidgetsSources => 'Fuentes';

  @override
  String get assistantMessageWidgetsVerifyOnTheWeb => 'Verificar en la web';

  @override
  String get assistantMessageWidgetsAiIsTyping => 'La IA está escribiendo';

  @override
  String get assistantContextPanelAskAboutFormTypesAgents =>
      'Pregunte sobre los tipos de formulario, los agentes, las preferencias de tratamiento o cualquier tema del folleto de la DASM de PA. Pruebe con una de estas:';

  @override
  String get assistantContextPanelPiiRedactionOn =>
      'OCULTACIÓN DE DATOS PERSONALES ACTIVADA';

  @override
  String get assistantContextPanelNamesAddressesPhoneNumbersAnd =>
      'Los nombres, direcciones, números de teléfono y fechas se reemplazan por marcadores antes de enviarlos a Gemini. Las sugerencias vuelven con los marcadores completados en su dispositivo.';

  @override
  String get assistantContextPanelContextTheAiSees => 'Contexto que ve la IA';

  @override
  String get assistantContextPanelSuggestedPrompts => 'Preguntas sugeridas';

  @override
  String get assistantContextPanelWhatICanHelpWith => 'En qué puedo ayudar';

  @override
  String get assistantContextPanelPrivacy => 'Privacidad';

  @override
  String get assistantContextPanelFormType => 'Tipo de formulario';

  @override
  String get assistantContextPanelCurrentStep => 'Paso actual';

  @override
  String get assistantContextPanelFilledFields => 'Campos completados';

  @override
  String get assistantContextPanelPii => 'Datos personales';

  @override
  String get assistantTheReplyFailed => 'No se pudo obtener la respuesta.';

  @override
  String get assistantStillFailingCheckYourConnection =>
      'Sigue fallando: revise su conexión o su clave.';

  @override
  String get assistantClearConversation => '¿Borrar la conversación?';

  @override
  String get assistantThisWillEraseAllMessages =>
      'Esto borrará todos los mensajes. No se puede deshacer.';

  @override
  String get assistantClear => 'Borrar';

  @override
  String get assistantToUseTheAiAssistant =>
      'Para usar el asistente de IA, configure una clave de IA; el nivel gratuito de Gemini funciona.';

  @override
  String get assistantSetUpFree => 'Configurar (gratis)';

  @override
  String get assistantPersonalInfoRemoved => 'Información personal eliminada';

  @override
  String get assistantAskMeAnythingAboutYour =>
      'Pregúnteme lo que quiera sobre su\nDirectiva Anticipada de Salud Mental de PA';

  @override
  String get assistantSuggestedQuestions => 'Preguntas sugeridas:';

  @override
  String get assistantClearConversation2 => 'Borrar conversación';

  @override
  String get assistantApiKeySettings => 'Configuración de la clave de API';

  @override
  String get assistantAskAQuestionAboutYour =>
      'Haga una pregunta sobre su directiva…';

  @override
  String get assistantSend => 'Enviar';

  @override
  String get directiveFormChoiceWithAPoaOnlyForm =>
      'Con un formulario de solo Poder de Salud Mental, su agente tendrá autoridad para tomar decisiones de atención de salud mental en su nombre, pero el documento no incluirá sus preferencias personales de tratamiento.\n\nConsidere usar el formulario Combinado para documentar sus preferencias Y nombrar a un agente. Así su equipo de atención tendrá la mayor orientación posible.';

  @override
  String get directiveFormChoiceContinueWithPoa =>
      'Continuar con Poder de Salud Mental';

  @override
  String get directiveFormChoiceYouCanSwitchFormTypes =>
      'Puede cambiar de tipo de formulario más adelante si cambia de opinión; el Combinado es el más completo.';

  @override
  String get directiveFormChoiceCombinedDirective => 'Directiva combinada';

  @override
  String get directiveFormChoiceTreatmentPreferencesAndATrusted =>
      'Preferencias de tratamiento y una persona de confianza que decida, en un solo documento. 11 pasos cortos · unos 20 minutos.';

  @override
  String get directiveFormChoiceStartNow => 'Empezar ahora';

  @override
  String get directiveFormChoiceNotSureWhichFormFits =>
      '¿No sabe qué formulario le conviene? Responda el cuestionario de 4 preguntas.';

  @override
  String get directiveFormChoiceHelpMeChoose => 'Ayúdeme a elegir →';

  @override
  String get directiveFormChoicePowerOfAttorneyOnly =>
      'Solo Poder de Salud Mental';

  @override
  String get directiveFormChoiceTakeThe4QuestionQuiz =>
      'Responda el cuestionario de 4 preguntas para elegir un formulario';

  @override
  String get webLandingALegalDocumentThatTells =>
      'Un documento legal que indica a los médicos, a su familia y a una persona de confianza cómo cuidarle si usted no puede hablar por sí mismo. Gratis, anónimo y toma unos 20 minutos.';

  @override
  String get webLandingYouReWorkingAnonymouslyNothing =>
      'Está trabajando de forma anónima. No se guarda nada salvo que usted lo elija.';

  @override
  String get webLandingHowThisWorks => 'CÓMO FUNCIONA →';

  @override
  String get webLandingAnMhadIsYourVoice =>
      '“Una DASM es su voz cuando usted no puede hablar por sí mismo.”';

  @override
  String get webLandingPaMhadBookletOfficeOf =>
      '— Folleto de la DASM de PA · Oficina de Salud Mental';

  @override
  String get webLandingReadTheBasics => 'Lea lo básico →';

  @override
  String get webLandingPennsylvaniaAct194Of2004 =>
      'Pensilvania · Ley 194 de 2004';

  @override
  String get webLandingOurPrivacyPromise => 'Nuestro compromiso de privacidad';

  @override
  String get webLandingFromTheBooklet => 'Del folleto';

  @override
  String get webLandingPrintBlankForm => 'Imprimir formulario en blanco';

  @override
  String get webLandingTheBasics => 'Lo básico';

  @override
  String get webLandingMakeAMentalHealth => 'Cree su ';

  @override
  String get webLandingAdvanceDirective =>
      'directiva anticipada de salud mental.';

  @override
  String get homeToolsGridCrisisHelp => 'Ayuda en crisis';

  @override
  String get homeDirectiveHeroDraft => '● Borrador';

  @override
  String get homeDirectiveHeroContinueWhereYouLeftOff =>
      'Continúe donde lo dejó';

  @override
  String get facilitatorGetHelpEvidenceBased =>
      'Buscar apoyo · basado en evidencia';

  @override
  String get facilitatorTalkToSomeoneTrained => 'Hable con alguien capacitado';

  @override
  String get facilitatorPennsylvaniaPeerSpecialistsAndRights =>
      'Los especialistas de apoyo entre pares y los defensores de derechos de Pensilvania le ayudan a completar el formulario. Es gratis; esta aplicación no tiene sistema de citas: llame o visite a una de las organizaciones a continuación.';

  @override
  String get facilitatorPrintReviewItTogether => 'Imprímala y revísenla juntos';

  @override
  String get facilitatorPrintOrScreenShareYour =>
      'Imprima o comparta en pantalla su borrador y revíselo con un amigo, un familiar o un par. No pueden cambiar nada en su aplicación; eso queda en sus manos.';

  @override
  String get facilitatorEmailADraftToMy => 'Enviar un borrador a mi médico';

  @override
  String get facilitatorGenerateThePdfInExport =>
      'Genere el PDF en Exportar y luego envíelo con la aplicación de correo de su teléfono. Pida comentarios a su terapeuta o psiquiatra. Usted mismo pasará sus sugerencias al formulario; esta aplicación no se conecta con su historia clínica electrónica.';

  @override
  String get facilitatorCall => 'Llamar';

  @override
  String get facilitatorOpenWebsite => 'Abrir sitio web';

  @override
  String get legalSheetFullLegalDisclosure => 'Aviso legal completo';

  @override
  String get legalSheetTheEightSectionsBelowWere =>
      'Las ocho secciones siguientes se aceptaron al abrir la aplicación por primera vez. Toque para ampliar.';

  @override
  String get legalSheetFullLegalSections => 'Secciones legales completas';

  @override
  String get legalSheetNotLegalOrMedicalAdvice =>
      'No es asesoramiento legal ni médico';

  @override
  String get legalSheetNoProfessionalRelationship =>
      'Ninguna relación profesional';

  @override
  String get legalSheetUseAtYourOwnRisk => 'Uso bajo su propio riesgo';

  @override
  String get legalSheetRequirementsForAValidDirective =>
      'Requisitos para una directiva válida';

  @override
  String get legalSheetTwoYearValidity => 'Validez de dos años';

  @override
  String get legalSheetRevocation => 'Revocación';

  @override
  String get legalSheetPrivacyAiFeatures => 'Privacidad y funciones de IA';

  @override
  String get legalSheetResourcesAssistance => 'Recursos y asistencia';

  @override
  String get legalSheet988SuicideCrisisLifeline =>
      '988 Línea de Prevención del Suicidio y Crisis';

  @override
  String get legalSheetThisAppHelpsPennsylvaniaResidents =>
      'Esta aplicación ayuda a los residentes de Pensilvania a documentar sus preferencias de tratamiento conforme a la ';

  @override
  String get legalSheetPaAct194Of2004 => 'Ley 194 de PA de 2004';

  @override
  String get legalSheetTheInformationIsForInformational =>
      '. La información tiene fines exclusivamente informativos y ';

  @override
  String get legalSheetConstituteLegalOrMedicalAdvice =>
      ' constituye asesoramiento legal ni médico.';

  @override
  String get legalSheetItIsNotAMedical =>
      'No es un dispositivo médico. No diagnostica, trata, cura ni previene ninguna afección. Para decisiones de tratamiento, consulte a un profesional de salud mental calificado. Para preguntas legales, consulte a un abogado autorizado en PA.';

  @override
  String get legalSheetUseOfThisAppDoes => 'El uso de esta aplicación ';

  @override
  String get legalSheetCreateAnAttorneyClientRelationship =>
      ' crea una relación abogado–cliente, proveedor–paciente ni ninguna otra relación profesional entre usted y el desarrollador.';

  @override
  String get legalSheetYouAreSolelyResponsibleFor =>
      'Usted es el único responsable de asegurarse de que su directiva cumpla todos los requisitos legales de la ley de PA, incluida la firma correcta ante testigos.';

  @override
  String get legalSheetInPlainTermsThisApp =>
      'En palabras sencillas: esta aplicación le ayuda a plasmar sus propios deseos en una directiva, y usted la usa bajo su propio riesgo. Revise el documento final para verificar que sea correcto; pueden ocurrir errores y los datos que ingresó pueden estar desactualizados o incompletos. Si alguna vez no está seguro de si algo es legalmente adecuado para su situación, no dude en consultar a un abogado. La versión formal:';

  @override
  String get legalSheetThisAppIsProvided => 'Esta aplicación se proporciona ';

  @override
  String get legalSheetAsIs => '“tal cual”';

  @override
  String get legalSheetWithoutWarrantiesOfAnyKind =>
      ', sin garantías de ningún tipo, y usted la usa bajo su propio riesgo. En la máxima medida permitida por la ley, el desarrollador no es responsable de ningún daño derivado del uso de la aplicación o de cualquier documento creado con ella. Usted es responsable de revisar que su directiva sea correcta y completa; para preguntas legales específicas de su situación, consulte a un abogado autorizado en Pensilvania.';

  @override
  String get legalSheetAPaMentalHealthAdvance =>
      'Una Directiva Anticipada de Salud Mental de PA es legalmente válida ';

  @override
  String get legalSheetWhen => ' cuando:';

  @override
  String get legalSheetYouThePrincipalHaveLegal =>
      'Usted (el declarante) tiene capacidad legal en el momento de firmar';

  @override
  String get legalSheetItIsSignedInThe => 'Se firma en presencia de ';

  @override
  String get legalSheetBothWitnessesMeetEligibilityRequirements =>
      'Ambos testigos cumplen los requisitos de elegibilidad de la Ley 194';

  @override
  String get legalSheetYourDesignatedAgentOrAlternate =>
      'su agente (ni, por precaución, su agente alternativo) ni la persona que firma en su nombre.';

  @override
  String get legalSheetThisAppCapturesTouchDrawn =>
      'Esta aplicación no firma por usted. La directiva ';

  @override
  String get legalSheetDirectiveMustBeSignedIn =>
      ' debe firmarla y fecharla usted en presencia de sus dos testigos, que también la firman.';

  @override
  String get legalSheetOnceSignedProvidersAndYour =>
      'Una vez que está en vigor y sus proveedores tienen una copia, ellos y su agente ';

  @override
  String get legalSheetWithYourDirective20Pa =>
      ' con su directiva (20 Pa.C.S. §§ 5804, 5842). Un proveedor que, en conciencia, no pueda seguir una instrucción —porque va en contra de la práctica clínica y las normas médicas aceptadas, porque el tratamiento no está disponible o porque sus propias políticas lo impiden— debe informarle a usted o a su agente, dejar constancia del motivo e intentar trasladarle a un proveedor que sí la cumpla.';

  @override
  String get legalSheetUnderPaAct194An =>
      'Según la Ley 194 de PA, una DASM es válida durante ';

  @override
  String get legalSheetFromTheDateOfExecution =>
      ' a partir de la fecha de firma, salvo que se revoque antes, ';

  @override
  String get legalSheetOfMakingMentalHealthDecisions =>
      ' de tomar decisiones de salud mental en el momento en que vencería, en cuyo caso sigue vigente hasta que recupere la capacidad. Para recordarlo, agregue las fechas a su calendario desde la página “Descargar e imprimir”.';

  @override
  String get legalSheetYouMayRevokeThisDirective =>
      'Puede revocar esta directiva en cualquier momento mientras tenga capacidad legal:';

  @override
  String get legalSheetNotifyingYourHealthcareProviderOr =>
      'Comunicándoselo a su médico u otro proveedor de atención de salud mental, usted mismo o mediante un testigo, de palabra o por escrito';

  @override
  String get legalSheetExecutingANewDirective =>
      'Haciendo y firmando una nueva directiva (donde las dos se contradigan, prevalece la más reciente)';

  @override
  String get legalSheetNotifyEveryoneWhoHasCopies =>
      'Después, avise a todas las personas que tengan una copia y destruya las copias anteriores o márquelas como “REVOCADA”.';

  @override
  String get legalSheetThisIsAWebApp =>
      'Esta es una aplicación web: su directiva se queda en su navegador y ';

  @override
  String get legalSheetHipaaCompliant => ' cumple con HIPAA.';

  @override
  String get legalSheetIfYouUseTheOptional =>
      'Si usa el Asistente de IA opcional, el texto que envíe se transmite al proveedor de IA que elija (Google Gemini de forma predeterminada; o Anthropic, OpenAI o xAI). En el nivel gratuito de Gemini, Google puede usar estos datos para mejorar sus productos y revisores humanos pueden leer lo que se envía; los demás proveedores tratan sus datos según sus propias políticas de API.';

  @override
  String get legalSheetToProtectYouTheApp => 'Para protegerle, la aplicación ';

  @override
  String get legalSheetYourNameDateOfBirth =>
      ': nunca se incluyen su nombre, fecha de nacimiento, dirección ni los nombres y datos de contacto de sus agentes y tutor, y un filtro automático quita nombres, números de teléfono, correos electrónicos y datos similares de lo que usted escribió con sus propias palabras (puede pasar por alto alguno). Solo se comparte contexto que no le identifica (como afecciones, medicamentos y preferencias de atención), y solo si decide usar el asistente. (Subir un documento para autocompletar es la única excepción, descrita a continuación.)';

  @override
  String get legalSheetDocumentsYouUploadForAutofill =>
      'Los documentos que sube para autocompletar son distintos: el archivo completo se envía tal cual al proveedor de IA que haya elegido, y para completar su directiva la IA lee los datos personales que contiene (su nombre, fecha de nacimiento, dirección y los datos de su agente o tutor). Usted revisa todo antes de que se guarde. ';

  @override
  String get legalSheetBlackOutAnythingYouDon =>
      ': tache lo que no quiera enviar, o simplemente escriba cualquier campo a mano para mantenerlo privado. Evite también escribir identificadores personales (nombre completo, número de Seguro Social, fecha de nacimiento, dirección) directamente en los mensajes del chat.';

  @override
  String get legalSheetSeparatelyToHelpYouFill =>
      'Por otra parte, para ayudarle a completar y entender su directiva, la aplicación consulta medicamentos, afecciones y (opcionalmente) a su médico en bases de datos públicas y gratuitas del gobierno de EE. UU. (NIH/NLM Clinical Tables, MedlinePlus y openFDA de la FDA) y puede completar su ciudad, condado y estado a partir de un código postal (Zippopotam.us y la FCC). ';

  @override
  String get legalSheetNeverYourIdentityThePeople =>
      ', nunca su nombre, las personas que nombra ni su directiva guardada. Es información de referencia, no asesoramiento médico.';

  @override
  String get legalSheetAiSuggestionsAreNotLegal =>
      'Las sugerencias de la IA no son asesoramiento legal ni médico; revíselas con atención antes de aceptarlas.';

  @override
  String get disclaimerAFewThingsToUnderstand =>
      'Algunas cosas que debe saber.';

  @override
  String get disclaimerThisToolHelpsYouWrite =>
      'Esta herramienta le ayuda a redactar una Directiva Anticipada de Salud Mental de Pensilvania conforme a la Ley 194. Lea lo siguiente antes de continuar.';

  @override
  String get disclaimerReadFullDisclaimer => 'Leer el aviso completo';

  @override
  String get disclaimerGetStarted => 'Comenzar';

  @override
  String get disclaimerIM18OrOlder =>
      'Tengo 18 años o más (o soy un menor emancipado), lo entiendo y quiero continuar.';

  @override
  String get disclaimerBeforeYouBegin => 'Antes de empezar';

  @override
  String get disclaimerThisIsNotLegalAdvice => 'Esto no es asesoramiento legal';

  @override
  String get disclaimerWeGivePlainLanguageHelp =>
      'Ofrecemos ayuda en lenguaje sencillo, no asesoría legal. Para situaciones complejas, hable con un abogado o un defensor.';

  @override
  String get disclaimerItBecomesValidOnlyWhen =>
      'Solo es válida cuando se firma y se fecha ante testigos';

  @override
  String get disclaimerPaLawRequiresYourSignature =>
      'La ley de PA exige su firma (o la de alguien que firme por indicación suya), la fecha y dos testigos de 18 años o más que lo vean firmar. Imprímala y fírmela con tinta; la aplicación no puede firmar por usted.';

  @override
  String get disclaimerNothingIsSavedOrSent =>
      'No se nos envía nada, y no se guarda nada salvo que usted lo elija';

  @override
  String get disclaimerYouCanStopOrChange =>
      'Puede detenerse o cambiar cualquier cosa en cualquier momento';

  @override
  String get disclaimerSkipQuestionsGoBackOr =>
      'Omita preguntas, vuelva atrás o revoque más adelante. Es su voz: usted mantiene el control.';

  @override
  String get onboardingWeLlWalkYouThrough =>
      'Le guiaremos paso a paso y en lenguaje sencillo: cómo quiere que le traten durante una crisis de salud mental, para que se respeten sus deseos incluso cuando no pueda hablar por sí mismo.';

  @override
  String get onboardingValidTwoYearsFromSigning =>
      'Válida por dos años desde la firma, a menos que usted esté incapacitado cuando vencería; en ese caso sigue vigente hasta que recupere la capacidad. (Ley 194 de PA, vigente desde 2005.)';

  @override
  String get onboardingUploadADocumentToAutofill =>
      'Subir un documento para autocompletar';

  @override
  String get onboardingContinueFromASavedFile =>
      'Continuar desde un archivo guardado';

  @override
  String get onboardingFreeNoAccountNoTracking =>
      'Gratis · sin cuenta · sin rastreo';

  @override
  String get onboardingPaMhadAct194 => 'DASM de PA · Ley 194';

  @override
  String get onboardingInYour => 'Con sus\n';

  @override
  String get onboardingWords => 'propias palabras.';

  @override
  String get onboardingMakingThisChangesNothingToday =>
      'Hacer esto no cambia nada hoy. ';

  @override
  String get onboardingYouKeepEveryDecision =>
      'Usted conserva todas sus decisiones';

  @override
  String get onboardingUntilTwoProfessionalsFindYou =>
      ' hasta que un psiquiatra y otro profesional determinen que usted no puede decidir por sí mismo (o se cumpla una condición que usted elija).';

  @override
  String get aiConsistencyTheAiIsReviewingYour =>
      'La IA está revisando su directiva…';

  @override
  String get aiConsistencyAiReviewSkippedYouCan =>
      'Se omitió la revisión de la IA; puede volver a ejecutarla en cualquier momento.';

  @override
  String get aiConsistencyRunAiReview => 'Ejecutar revisión de la IA';

  @override
  String get aiConsistencyIgnoreContinue => 'Ignorar y continuar';

  @override
  String get aiConsistencyResolveInWizard => 'Resolver en el asistente';

  @override
  String get aiConsistencyLooksGoodContinue => 'Todo bien: continuar';

  @override
  String get aiConsistencyKeepBoth => 'Conservar ambos';

  @override
  String get aiConsistencyAiReview => 'Revisión de la IA';

  @override
  String get aiConsistencyConsistencyCheckCheckedAtReview =>
      'Verificación de coherencia · hecha en el paso Revisión';

  @override
  String get aiConsistencyCheckingYourDirective => 'Revisando su directiva';

  @override
  String get aiConsistencyYouSaidYourAgentDecides =>
      'Usted indicó que su agente decide sobre sus medicamentos, pero el formulario dice que su agente NO está autorizado para dar consentimiento a medicamentos.';

  @override
  String get aiConsistencyTheseCancelEachOtherOut =>
      'Estas opciones se anulan entre sí. El formulario oficial le permite establecer por separado sus propias preferencias de medicamentos y la autoridad de su agente (ambas son válidas), pero tal como están ingresadas se contradicen. Autorice a su agente a dar consentimiento a medicamentos, o cambie la opción de medicamentos para que coincidan.';

  @override
  String get aiConsistencyYouDonTConsentTo =>
      'Usted no da su consentimiento a ningún medicamento, pero su agente está autorizado para dar consentimiento a ellos.';

  @override
  String get aiConsistencyTheOfficialFormLetsYou =>
      'El formulario oficial le permite establecer por separado su propia preferencia y la autoridad de su agente (ambas son válidas), pero tal como están ingresadas se contradicen: su rechazo a todos los medicamentos frente a la facultad de su agente de dar consentimiento a cualquiera. Decida cuál debe prevalecer y ajuste la otra.';

  @override
  String get aiConsistencyINoticed => 'Noté ';

  @override
  String get draftRecoveryDialogRecoverUnsavedWork =>
      '¿Recuperar el trabajo sin guardar?';

  @override
  String get draftRecoveryDialogDiscard => 'Descartar';

  @override
  String get draftRecoveryDialogRestore => 'Restaurar';

  @override
  String get draftRecoveryDialogDraftRestoredPersonalInformationWill =>
      'Borrador restaurado. Tendrá que volver a ingresar la información personal.';

  @override
  String get draftRecoveryDialogCouldnTRestoreTheDraft =>
      'No se pudo restaurar el borrador.';

  @override
  String get moreSheetResetAndStartFresh => '¿Empezar de nuevo?';

  @override
  String get moreSheetThisPermanentlyErasesEverythingIn =>
      'Esto borra de forma permanente su trabajo en este navegador (todas las directivas, la copia bloqueada guardada en este dispositivo, su clave de IA y el historial del chat) y le devuelve a un inicio en blanco. Se conserva su configuración (como el tema y el tamaño del texto).\n\nExporte o imprima primero lo que quiera conservar. No se puede deshacer.';

  @override
  String get moreSheetResetEverything => 'Borrar y empezar de nuevo';

  @override
  String get moreSheetEverythingElseYouCanDo =>
      'Todo lo demás que puede hacer aquí.';

  @override
  String get moreSheetGetHelp => 'Buscar apoyo';

  @override
  String get crisisSheet247FreeConfidential => '24/7 GRATIS Y CONFIDENCIAL';

  @override
  String get crisisSheetRealPeopleAreStandingBy =>
      'Hay personas reales listas para ayudarle: por teléfono, mensaje de texto o chat.';

  @override
  String get crisisSheetCalling988ConnectsYouTo =>
      'Llamar al 988 le conecta con un consejero capacitado de su zona. Es gratis, confidencial y está disponible las 24 horas del día. En la mayoría de los casos, llamar no hace que se envíe a la policía.';

  @override
  String get crisisSheetWhyTheseNumbers => '¿Por qué estos números?';

  @override
  String get crisisSheetIfYouOrSomeoneElse =>
      'Si usted u otra persona está en peligro inmediato, llame al ';

  @override
  String get walletCardMh => 'SM';

  @override
  String get walletCardPaMhadAct194 => 'DASM DE PA · LEY 194';

  @override
  String get walletCardHasAnActiveDirectiveOn =>
      'Tiene una directiva vigente registrada';

  @override
  String get walletCardAgent => 'AGENTE';

  @override
  String get walletCardExp => 'VENCE';

  @override
  String get webSidebarAct1942004 => 'LEY 194 · 2004';

  @override
  String get webSidebar247Lifeline => 'LÍNEA 24/7';

  @override
  String get webSidebar988CrisisHelp => '988 · Ayuda en crisis';

  @override
  String get webSidebarClickForMoreInformation =>
      'Haga clic para más información';

  @override
  String get webSidebarPeerSupportAdvocatesReferrals =>
      'Apoyo entre pares · defensores · derivaciones';

  @override
  String get medlinePlusDialogNoPlainLanguageSummaryIs =>
      'En este momento no hay un resumen en lenguaje sencillo disponible. Puede buscarlo en MedlinePlus.';

  @override
  String get medlinePlusDialogPlainLanguageInformationFromThe =>
      'Información en lenguaje sencillo de la Biblioteca Nacional de Medicina de EE. UU. (MedlinePlus). Solo con fines educativos; no es asesoramiento médico.';

  @override
  String get medlinePlusDialogReadMoreOnMedlineplus =>
      'Leer más en MedlinePlus';

  @override
  String get fdaLabelDialogNoFdaLabelInformationIs =>
      'En este momento no hay información de la etiqueta de la FDA para este medicamento. Los nombres de marca y genéricos pueden escribirse de forma distinta: pruebe con el otro o pregunte a su farmacéutico.';

  @override
  String get fdaLabelDialogOfficialUSFdaDrug =>
      'Texto oficial de la etiqueta del medicamento de la FDA de EE. UU. (openFDA). Solo como referencia; no es asesoramiento médico ni está personalizado para usted. Hable de cualquier cosa de aquí con su médico o farmacéutico.';

  @override
  String get aiConsentDialogBeforeYouUpload => 'Antes de subir';

  @override
  String get aiConsentDialogNothingIsSavedToYour =>
      'Nada se guarda en su directiva automáticamente: usted revisa cada campo que completa la IA antes de aplicarlo.';

  @override
  String get aiConsentDialogUploadingIsOnlyAShortcut =>
      'Subir un documento es solo un atajo, nunca es obligatorio:\n• Tache lo que no quiera enviar (números de identificación o de tarjetas, datos de otras personas) antes de subirlo.\n• O no suba nada y escriba cualquier campo a mano: los campos escritos se quedan en su dispositivo y nunca se envían a la IA.';

  @override
  String get aiConsentDialogSendToTheAi => 'Enviar a la IA';

  @override
  String get aiConsentDialogTranscribeWithAi => 'Transcribir con IA';

  @override
  String get aiConsentDialogYouReviewTheTextBefore =>
      'Usted revisa el texto antes de que pase a su formulario. ¿Prefiere no hacerlo? Toque Cancelar para usar el dictado integrado de su dispositivo, o simplemente escriba; ninguna de las dos opciones envía audio a la IA.';

  @override
  String get aiConsentDialogUseAi => 'Usar IA';

  @override
  String get aiConsentDialogAiDataNotice => 'Aviso sobre datos e IA';

  @override
  String get aiConsentDialogImportantPleaseReadBeforeContinuing =>
      'Importante: lea esto antes de continuar.\n';

  @override
  String get aiConsentDialogThisAiAssistantIsNot =>
      '• Este asistente de IA NO es un terapeuta, médico ni abogado. Solo ofrece información general sobre las Directivas Anticipadas de Salud Mental de PA.\n';

  @override
  String get aiConsentDialogNeverEnterPersonalInformationFull =>
      'NUNCA ingrese información personal (nombre completo, fecha de nacimiento, número de Seguro Social, dirección, teléfono, correo electrónico) en el chat de IA ni en las funciones con IA.\n\nLa aplicación elimina automáticamente los datos personales comunes, pero esto no está garantizado. Los campos de información personal deben completarse a mano: se guardan solo en su dispositivo y nunca se envían a la IA.';

  @override
  String get aiConsentDialogIAuthorize => 'Autorizo';

  @override
  String get addressFieldsTapTheIconToFill =>
      'Toque el ícono para completar ciudad y estado';

  @override
  String get addressFieldsFillCityStateFromZip =>
      'Completar ciudad y estado a partir del código postal';

  @override
  String get mainAppTitle => 'Directiva Anticipada de Salud Mental de PA';

  @override
  String get aiConsistencyStepsProcedures =>
      'Procedimientos + autoridad del agente';

  @override
  String get aiConsistencyStepsMeds => 'Medicamentos + autoridad del agente';

  @override
  String aiConsistencyProcTitle(String name) {
    return 'Usted dio su propio consentimiento para $name; el formulario impreso también indicará que su agente NO está autorizado para dar consentimiento para $name.';
  }

  @override
  String aiConsistencyProcBody(String name) {
    return 'El formulario de Pensilvania le permite hacer ambas cosas: dar su propio consentimiento Y autorizar a su agente a dar consentimiento en su nombre (su agente solo puede dar consentimiento si usted se lo autoriza de forma específica, § 5836(c)). Tal como está ingresado, solo se registra su propio consentimiento, por lo que el documento indica que su agente no puede dar consentimiento para $name. Eso está permitido y puede ser exactamente lo que desea; si es así, conserve ambos. Si también quiere que su agente pueda dar consentimiento (por ejemplo, si más adelante usted no puede decidir), elija “Mi agente decidirá” para $name.';
  }

  @override
  String aiConsistencyProcA(String name) {
    return 'Usted da su consentimiento para $name';
  }

  @override
  String aiConsistencyProcB(String name) {
    return 'Agente no autorizado: $name';
  }

  @override
  String aiConsistencyProcAction(String name) {
    return 'Revisar la opción de $name';
  }

  @override
  String get aiConsistencyProcEct => 'TEC';

  @override
  String get aiConsistencyProcExperimental => 'estudios experimentales';

  @override
  String get aiConsistencyProcDrugTrials => 'ensayos de medicamentos';

  @override
  String get aiConsistencyAgentDecidesMeds =>
      'El agente decide los medicamentos';

  @override
  String get aiConsistencyAgentNotAuthorizedMeds =>
      'Agente no autorizado: medicamentos';

  @override
  String get aiConsistencyEditMedications => 'Editar medicamentos';

  @override
  String get aiConsistencyEditAgentAuthority =>
      'Editar la autoridad del agente';

  @override
  String get aiConsistencyNoMedsYou => 'Ningún medicamento (usted)';

  @override
  String get aiConsistencyAgentMayConsentMeds =>
      'El agente puede dar consentimiento: medicamentos';

  @override
  String get aiConsistencySetupAiInvite =>
      'Configure el asistente de IA gratuito para obtener una revisión adicional con IA que sugiere vacíos y cosas por verificar. Es opcional: la verificación basada en reglas de arriba siempre se ejecuta sin ella.';

  @override
  String get aiConsistencyNoSuggestions =>
      'La IA no devolvió ninguna sugerencia.';

  @override
  String aiConsistencyNotAdviceOptional(String notAdvice) {
    return '$notAdvice Sugerencias opcionales basadas solo en lo que usted ingresó.';
  }

  @override
  String get aiNotAdvice =>
      'Generado por IA: no es asesoramiento legal ni médico.';

  @override
  String aiConsistencyCheckFailed(String error) {
    return 'No se pudo ejecutar la verificación de coherencia.\n$error';
  }

  @override
  String aiConsistencyThingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cosas',
      one: '1 cosa',
    );
    return '$_temp0';
  }

  @override
  String get aiConsistencyAllConsistent => 'Todo parece coherente.';

  @override
  String get aiConsistencyWarningsOnly =>
      'Esto no le impedirá generar el PDF: son advertencias que puede corregir o ignorar.';

  @override
  String get aiConsistencyNoContradictions =>
      'No se detectaron contradicciones entre pasos.';

  @override
  String get aiConsistencyRulesExplainer =>
      'La verificación de contradicciones de arriba usa reglas integradas. Cuando el asistente de IA está configurado, una revisión adicional con IA agrega sugerencias opcionales. Revise todo antes de aceptar; esta pantalla advierte, pero no bloquea la generación del PDF.';

  @override
  String aiConsistencyConflictHeader(int number, String steps) {
    return 'CONFLICTO · $number · $steps';
  }

  @override
  String get aiConsistencyVs => 'frente a';

  @override
  String get crisisPlanHowIKnowIM => 'Cómo sé que no estoy bien';

  @override
  String get crisisPlanHeadsUpThisSectionIs =>
      'Aviso: esta sección es solo suya; la Ley 194 de PA no la exige, pero en la práctica es lo primero que leen los agentes y el personal de urgencias.';

  @override
  String get permissionsOverviewOnlyWhatWeNeed => 'Solo lo que necesitamos.';

  @override
  String get permissionsOverviewPermissionsAreManagedByYour =>
      'Los permisos los administra su dispositivo, no esta aplicación. Abra Configuración de su dispositivo → PA MHAD para conceder, revocar o revisar cualquiera de los anteriores en cualquier momento.';

  @override
  String get permissionsOverviewManagedByBrowser =>
      'Los permisos los administra su navegador, no esta aplicación. Use la configuración del sitio junto a la barra de direcciones para revisarlos o desactivar cualquiera de ellos.';

  @override
  String get permissionsOverviewNoAnalyticsNoTrackingPixels =>
      'Sin analíticas. Sin píxeles de rastreo. Sin cookies. Sin SDK de terceros para publicidad o medición. Al abrirse, la aplicación solo contacta su servidor de alojamiento; las únicas conexiones externas son las consultas que usted inicia (términos médicos a bases de datos del gobierno de EE. UU. y un código postal para completar su dirección) y una fuente de los servidores de Google si escribe un carácter que las fuentes de la aplicación no incluyen. La política de privacidad las enumera todas.';

  @override
  String get makeItFindableMakeItFindableInA =>
      'Haga que la encuentren en una crisis.';

  @override
  String get makeItFindablePennsylvaniaHasNoStatewideDirective =>
      'Pensilvania no tiene un registro estatal de directivas, así que las personas de su vida son el registro: asegúrese de que su agente, una persona de confianza y sus proveedores sepan que tiene una directiva y dónde encontrarla.';

  @override
  String get makeItFindableUnderPaAct194A =>
      'Según la Ley 194 de PA, una directiva válida que su equipo de atención pueda encontrar debe seguirse. Que se pueda encontrar es lo que hace que funcione.';

  @override
  String get revocationAreYouSure => '¿Está seguro?';

  @override
  String get revocationPutItInWritingSign =>
      'Póngalo por escrito: firme y feche una breve declaración de que revoca esta directiva.';

  @override
  String get revocationTellYourAgentYourProviders =>
      'Avise a su agente, a sus proveedores y a cualquier persona que tenga una copia.';

  @override
  String get revocationDestroyOldCopiesOrClearly =>
      'Destruya las copias antiguas o márquelas claramente como “REVOCADA”.';

  @override
  String get revocationIfYouHaveAnyFurther =>
      'Si tiene más preguntas sobre cómo se le aplica la revocación, es prudente consultar a un abogado.';

  @override
  String get pastDirectiveDetailNoShareHistoryIsKept =>
      'No se guarda historial de envíos, así que esta lista está vacía a propósito.';

  @override
  String get wizardAiRailFullView => 'Vista completa';

  @override
  String get wizardAiRailYourApiKeyStaysOn =>
      'Su clave de API se queda en este dispositivo y solo se usa para responder sus preguntas. Puede completar todo el asistente sin ella.';

  @override
  String get wizardAiRailReadingThisStep => 'Leyendo este paso…';

  @override
  String get wizardAiRailSuggestedForThisStep => 'SUGERIDO PARA ESTE PASO';

  @override
  String get wizardAiRailAskAnythingAboutThisStep =>
      'Pregunte lo que quiera sobre este paso; las respuestas aparecen aquí y en el asistente completo.';

  @override
  String get wizardAiRailOptionalHelpTitle => 'Ayuda de IA opcional';

  @override
  String get wizardAiRailOptionalHelpBody =>
      'Configure la IA para recibir un aviso en cada paso, preguntas sugeridas, autocompletado con fotos y el chat de abajo.';

  @override
  String get wizardAiRailCheckingThisStep => 'Revisando este paso';

  @override
  String get wizardAiRailFindAPaFacilityBy =>
      'Busque un centro de PA por nombre o condado…';

  @override
  String get wizardAiRailThinking => 'Pensando…';

  @override
  String get wizardAiRailAskAboutThisStep => 'Pregunte sobre este paso…';

  @override
  String get wizardAiRailSending => 'Enviando';

  @override
  String get sideEffectsBringAnythingYouCheckAnd =>
      'Lleve todo lo que marque, y especialmente lo marcado como “hablar con su médico”, a su médico o farmacéutico. Esta lista nunca le indica que empiece, suspenda o cambie un medicamento.';

  @override
  String get sideEffectsTheseArePossibleInteractionsDrawn =>
      'Estas son posibles interacciones tomadas de las etiquetas de la FDA de los medicamentos, redactadas como preguntas para hacer. No son un aviso para que usted suspenda o cambie nada por su cuenta; solo su médico o farmacéutico puede aconsejarle sobre su caso.';

  @override
  String get sideEffectsAddTheMedicationsYouRe =>
      'Primero agregue los medicamentos que toma actualmente en el paso Medicamentos y luego vuelva aquí para revisar sus efectos secundarios comunes.';

  @override
  String get sideEffectsNoMedsTitle => 'Todavía no hay medicamentos';

  @override
  String get sideEffectsGoToMedications => 'Agregar sus medicamentos';

  @override
  String get sideEffectsPreviewHeading =>
      'Cuando haya agregado sus medicamentos';

  @override
  String get sideEffectsPreviewChecklistBody =>
      'Su IA puede convertir las etiquetas en una lista breve de efectos secundarios comunes que puede marcar.';

  @override
  String get sideEffectsPreviewInteractionsBody =>
      'Si toma dos o más, la lista también nombra las combinaciones sobre las que conviene preguntar.';

  @override
  String get audioGuideToTranscribeYourRecordingIncluding =>
      'Para transcribirla, su grabación (incluidos los datos personales que diga) se envía a la IA de Google. En el nivel gratuito puede conservarse y revisarse, y no se puede recuperar. No diga nada que no quiera enviar; siempre puede escribir a mano los campos sensibles.';

  @override
  String get ulyssesClauseIfFutureMeRefuses => 'Si mi yo futuro se niega…';

  @override
  String get ulyssesClauseStronglyRecommendedTalkWithA =>
      'Muy recomendable: hable con un especialista de apoyo entre pares o un profesional clínico antes de agregarla. Vea “Buscar apoyo” en el menú.';

  @override
  String get aiSetupIsTheApiKeyReally =>
      '¿La clave de API es realmente gratis?';

  @override
  String get aiSetupYesGoogleOffersAGenerous =>
      'Sí. El nivel gratuito de Gemini de Google no requiere tarjeta de crédito. Tiene límites diarios: el modelo predeterminado de la aplicación (Gemini Flash-Lite) permite unos cientos de solicitudes al día, suficiente para un uso normal; los modelos Flash más potentes permiten muchas menos (unas 20 al día).';

  @override
  String get aiSetupWhatGoogleAccountShouldI =>
      '¿Qué cuenta de Google debo usar?';

  @override
  String get aiSetupAnyGoogleAccountWorksA =>
      'Cualquier cuenta de Google sirve; una cuenta personal de Gmail está bien. No necesita una cuenta de facturación de Google Cloud.';

  @override
  String get aiSetupCanIRevokeTheKey => '¿Puedo revocar la clave más adelante?';

  @override
  String get aiSetupYesVisitAistudioGoogleCom =>
      'Sí. Visite aistudio.google.com/apikey en cualquier momento para eliminar o regenerar su clave. También puede quitarla de esta aplicación con el ícono de papelera en la esquina superior derecha.';

  @override
  String get aiSetupWhatIfIDonT => '¿Y si no agrego una clave?';

  @override
  String get aiSetupTheAppWorksFullyWithout =>
      'La aplicación funciona por completo sin IA. El asistente del formulario, la generación del PDF, el contenido educativo y todas las demás funciones no requieren una clave de API. La IA es totalmente opcional.';

  @override
  String get accessibilitySettingsMakeItReadable => 'Hágalo legible.';

  @override
  String get accessibilitySettingsLegalTextIsAlwaysRendered =>
      'El texto legal siempre se muestra en inglés para conservar la redacción de la Ley 194 de PA.';

  @override
  String get facilitatorYouDonTHaveTo => 'No tiene que hacerlo solo.';

  @override
  String get facilitatorPeerSpecialistAdvocateReferral =>
      'Derivación a especialista de apoyo entre pares / defensor';

  @override
  String get facilitatorSomeoneIAlreadyTrust => 'Alguien en quien ya confío';

  @override
  String get facilitatorMyCareTeam => 'Mi equipo de atención';

  @override
  String get facilitatorPreferToDoItYourself =>
      '¿Prefiere hacerlo por su cuenta? Está bien: siga desde donde lo dejó.';

  @override
  String get moreSheetCallOrText98824 =>
      'Llame o envíe un mensaje al 988 · apoyo 24/7';

  @override
  String get moreSheetUploadADocumentPhotoOr =>
      'Subir un documento, una foto o una grabación';

  @override
  String get moreSheetPreviewAndExportYourDirective =>
      'Ver y exportar el paquete de su directiva';

  @override
  String get moreSheetEraseThisSessionAndStart =>
      'Borrar esta sesión y empezar de nuevo';

  @override
  String get crisisSheetYouAreNotAlone => 'No está solo.';

  @override
  String get crisisSheetCall988Press1 => 'Llame al 988 y marque 1';

  @override
  String get crisisSheet988Spanish =>
      'Para hablar en español, marque 2 o envíe AYUDA al 988';

  @override
  String get crisisSheetCallTextChat => 'Llamada · texto · chat';

  @override
  String get crisisSheetTrevorProjectName =>
      'The Trevor Project (jóvenes LGBTQ+)';

  @override
  String get assistantSenderYou => 'Usted';

  @override
  String get aiSetupApiKeySetForThis =>
      'Clave de API configurada para esta sesión';

  @override
  String get aiSetupApiKeySaved => 'Clave de API guardada';

  @override
  String get aiSetupGetYourFreeGeminiApi =>
      'Obtenga su clave de API gratuita de Gemini';

  @override
  String aiSetupAddYourApiKey(Object label) {
    return 'Agregue su clave de API de $label';
  }

  @override
  String get aiSetupTheAssistantUsesGoogleS =>
      'El asistente usa el modelo Gemini de Google. Necesita una clave de API gratuita de Google AI Studio; toma unos 30 segundos.';

  @override
  String aiSetupYouBringYourOwnApi(Object label) {
    return 'Usted usa su propia clave de API de $label. Se aplican los límites de uso y la facturación de su proveedor; esta aplicación nunca ve ni cobra su uso. Gemini sigue siendo la opción gratuita predeterminada si prefiere no pagar.';
  }

  @override
  String get aiSetupOpenGoogleAiStudioIn =>
      'Abrir Google AI Studio (en su ventana privada)';

  @override
  String aiSetupOpenInYourPrivateWindow(Object label) {
    return 'Abrir $label (en su ventana privada)';
  }

  @override
  String get aiSetupUseAnyGoogleAccountPersonal =>
      'Use cualquier cuenta de Google (una cuenta personal de Gmail sirve)';

  @override
  String get aiSetupSignInThenOpenThe =>
      'Inicie sesión y luego abra la página de claves de API';

  @override
  String get aiSetupOpenAiStudio => 'Abrir AI Studio';

  @override
  String aiSetupOpen(Object label) {
    return 'Abrir $label';
  }

  @override
  String get aiSetupSignInWithGoogle => 'Iniciar sesión con Google';

  @override
  String aiSetupSignInTo(Object label) {
    return 'Iniciar sesión en $label';
  }

  @override
  String get aiSetupNoCreditCardOrPayment =>
      'No se necesita tarjeta de crédito ni pago. El nivel gratuito tiene límites diarios; el modelo predeterminado de la aplicación (Flash-Lite) se eligió para que alcance en un uso normal.';

  @override
  String get aiSetupMostProvidersRequireAPaid =>
      'La mayoría de los proveedores exigen una cuenta de pago con créditos para usar la API. Su proveedor le factura directamente.';

  @override
  String get aiSetupKeySetForThisSession =>
      'Clave configurada para esta sesión';

  @override
  String get aiSetupKeySaved => 'Clave guardada';

  @override
  String get aiSetupShowApiKey => 'Mostrar clave de API';

  @override
  String get aiSetupHideApiKey => 'Ocultar clave de API';

  @override
  String get aiSetupUseKeyForThisSession => 'Usar la clave en esta sesión';

  @override
  String get aiSetupSaveApiKey => 'Guardar clave de API';

  @override
  String get aiSetupTesting => 'Probando…';

  @override
  String get aiSetupTestConnection => 'Probar conexión';

  @override
  String aiSetupThatDoesnTLookLike(Object label, Object keyHint) {
    return 'No parece una clave válida de $label ($keyHint).';
  }

  @override
  String aiSetupCouldNotPasteTryPasting(Object pasteShortcutLabel) {
    return 'No se pudo pegar. Intente pegarla manualmente ($pasteShortcutLabel).';
  }

  @override
  String aiSetupMayBeBlockedByYour(Object label) {
    return 'Es posible que la seguridad de su navegador (CORS) bloquee $label en la web. Si no responde, elija Gemini o Claude; ambos funcionan en el navegador.';
  }

  @override
  String aiSetupTheKeyLooksLikeCopy(Object keyHint) {
    return 'La clave se parece a “$keyHint”: cópiela y luego use el botón de pegar o péguela manualmente.';
  }

  @override
  String aiSetupApiKey(Object label) {
    return 'Clave de API de $label';
  }

  @override
  String get adminUpdateBlankUseTheAppS =>
      'En blanco = usar la clave guardada en la aplicación para este proveedor. No se almacena.';

  @override
  String get adminUpdateDrafting => 'Redactando…';

  @override
  String get adminUpdateStartUpdateWithAi => 'Iniciar actualización con IA';

  @override
  String adminUpdateRestoreFromBackupFieldS(
    Object changesLength,
    Object assetPath,
  ) {
    return 'Restaurar desde copia de seguridad: $changesLength campo(s) difieren de la versión anterior de $assetPath. Marque la(s) parte(s) que desea revertir (todo marcado = reversión completa).';
  }

  @override
  String adminUpdateProposedChangeSReviewEach(Object changesLength) {
    return '$changesLength cambio(s) propuesto(s). Revise cada uno; marque los elementos VERIFICAR solo si los ha confirmado.';
  }

  @override
  String adminUpdateVerifyTierChangeSNot(Object verifyCount) {
    return '$verifyCount cambio(s) de nivel verificar aún sin aprobar';
  }

  @override
  String get adminUpdateReady => 'Listo';

  @override
  String get adminUpdateBuildRestoredJson => 'Generar JSON restaurado';

  @override
  String get adminUpdateBuildUpdatedJson => 'Generar JSON actualizado';

  @override
  String adminUpdateContextInOut(
    Object displayName,
    Object note,
    Object inputTokenLimit,
    Object outputTokenLimit,
  ) {
    return '$displayName\n$note\ncontexto $inputTokenLimit entrada / $outputTokenLimit salida';
  }

  @override
  String adminUpdateBestGeminiModelNow(Object currentModel) {
    return 'Mejor modelo de Gemini (actual: $currentModel)';
  }

  @override
  String adminUpdateCheckTheNewestModelsLive(Object label) {
    return 'Consultar los modelos más recientes de $label (API en vivo)';
  }

  @override
  String adminUpdateApiKey(Object label) {
    return 'Clave de API de $label';
  }

  @override
  String adminUpdateSource(Object source) {
    return 'Fuente: $source';
  }

  @override
  String adminUpdateRestoredTheSelectedFieldS(Object assetPath) {
    return 'RESTAURADO: los campos seleccionados se revirtieron a la copia de seguridad. Confirme esto sobre $assetPath para aplicar la reversión.';
  }

  @override
  String adminUpdateUpdatedReplaceThatFileWith(Object assetPath) {
    return '$assetPath actualizado. Reemplace ese archivo con este y confírmelo; la versión lo publica para todos.';
  }

  @override
  String get reminderSheetsTimeToRenew => 'Es hora de renovar.';

  @override
  String reminderSheetsTimeToRenew2(Object firstName) {
    return 'Es hora de renovar, $firstName.';
  }

  @override
  String reminderSheetsExpires(Object dayLabel) {
    return '● Vence $dayLabel';
  }

  @override
  String get revocationWillBeReferencedInYour =>
      'Se mencionará en su carta de revocación';

  @override
  String get revocationTapToInclude => 'Toque para incluir';

  @override
  String get revocationRevoking => 'Revocando…';

  @override
  String get revocationRevokeNow => 'Revocar ahora';

  @override
  String get pinDialogShowPasscode => 'Mostrar código';

  @override
  String get pinDialogHidePasscode => 'Ocultar código';

  @override
  String get modeSelectionOnTheWebYourData =>
      'En la web, sus datos se mantienen solo en la memoria y nunca se envían a un servidor, por lo que el almacenamiento cifrado en el dispositivo (modo Privado) no está disponible aquí.';

  @override
  String get modeSelectionThisAppIsNotHipaa =>
      'Esta aplicación no cumple con HIPAA. No se envía nada a un servidor para almacenarlo.';

  @override
  String modeSelectionSelect(Object title, Object recommended) {
    return 'Seleccionar $title$recommended';
  }

  @override
  String sideEffectsCheckingCovers(Object currentMedsJoin) {
    return 'La revisión incluye: $currentMedsJoin';
  }

  @override
  String sideEffectsReCheckFor(Object currentMedsJoin) {
    return 'Volver a revisar: $currentMedsJoin';
  }

  @override
  String get sideEffectsCheckSideEffects => 'Revisar efectos secundarios';

  @override
  String get sideEffectsReCheck => 'Volver a revisar';

  @override
  String sideEffectsMayAffect(Object adlImpact) {
    return 'Puede afectar: $adlImpact';
  }

  @override
  String educationCategoryBrowserSections(
    Object title,
    Object count,
    Object sub,
  ) {
    return '$title, $count secciones. $sub';
  }

  @override
  String get learnAiPanelAskAQuestionToGet =>
      'Haga una pregunta para empezar; por ejemplo: “¿Cuál es la diferencia entre una declaración y un poder de salud mental?”';

  @override
  String get learnAiPanelSetUpTheFreeAi =>
      'Configure el asistente de IA gratuito para hacer preguntas mientras lee.';

  @override
  String learnAiPanelPiiStripped(Object nameToUpperCase) {
    return '● $nameToUpperCase · SIN DATOS PERSONALES';
  }

  @override
  String audioGuideExample(Object example) {
    return 'Ejemplo (no lo lea en voz alta): $example';
  }

  @override
  String exportCardsExecuted(Object executionDate) {
    return 'Firmada: $executionDate';
  }

  @override
  String exportCardsExpires(Object expirationDate) {
    return 'Vence: $expirationDate';
  }

  @override
  String pdfPreviewPageOf(Object current, Object pageCount) {
    return 'Página $current de $pageCount';
  }

  @override
  String pdfPreviewGoToPage(Object i) {
    return 'Ir a la página $i';
  }

  @override
  String pdfPreviewPage(Object i) {
    return 'Página $i';
  }

  @override
  String get exportGeneratingPdfPreview => 'Generando la vista previa del PDF';

  @override
  String get exportPreviewPdfBeforeSharing => 'Ver el PDF antes de compartirlo';

  @override
  String exportTheFollowingFieldsAreEmpty(Object n) {
    return 'Los siguientes campos están vacíos o faltan:\n\n$n\n\nLas secciones opcionales en blanco no son un problema, pero la directiva necesita sus decisiones de tratamiento (y, en un Poder de Salud Mental, su agente) para funcionar como usted quiere. ¿Exportar de todos modos?';
  }

  @override
  String privacyPolicyLastUpdated(
    Object privacyPolicyUpdated,
    Object privacyPolicyVersion,
  ) {
    return 'Última actualización: $privacyPolicyUpdated ($privacyPolicyVersion)';
  }

  @override
  String privacyPolicyYouCanReachTheDeveloper(Object privacyPolicyUrl) {
    return 'Según la Norma de Notificación de Violaciones de Datos de Salud de la FTC, el aviso se envía por correo postal o electrónico o, cuando no hay datos de contacto, como en este caso (la aplicación no recopila ninguno), mediante un aviso sustitutivo publicado durante 90 días. Ofrecemos:\n\n  - En la aplicación: si una violación de datos le afecta, se mostrará un aviso la próxima vez que abra la aplicación.\n  - En línea: $privacyPolicyUrl (donde el aviso sustitutivo se publica durante al menos 90 días).';
  }

  @override
  String get settingsScreenshotsAreBlocked =>
      'Las capturas de pantalla están bloqueadas';

  @override
  String get settingsScreenshotsAreAllowed =>
      'Las capturas de pantalla están permitidas';

  @override
  String assistantMessageWidgetsAt(
    Object sender,
    Object timeStr,
    Object content,
  ) {
    return '$sender a las $timeStr: $content';
  }

  @override
  String assistantActiveTextPiiStrippedBefore(Object model) {
    return '● ACTIVO · $model · SE QUITAN LOS DATOS PERSONALES DEL TEXTO ANTES DE ENVIAR';
  }

  @override
  String get assistantNotSetUpAddA =>
      '○ NO CONFIGURADO · AGREGUE UNA CLAVE PARA USAR LA IA';

  @override
  String assistantOlderMessagesWereTrimmedTo(Object trimmedCount) {
    return 'Se recortaron $trimmedCount mensajes antiguos para ajustarse al límite de contexto de la IA. Los mensajes recientes se conservan.';
  }

  @override
  String assistantFreeTierRequestsMinRequests(
    Object model,
    Object maxRpm,
    Object maxRpd,
    Object tpmK,
    Object contextK,
  ) {
    return 'Nivel gratuito de $model:\n$maxRpm solicitudes/min\n$maxRpd solicitudes/día\n${tpmK}K tokens/min\n${contextK}K de contexto máximo';
  }

  @override
  String get homeToolsGridSuggestsChecks => 'Sugiere + verifica';

  @override
  String get homeToolsGridShareCarry => 'Compartir + llevar';

  @override
  String get homeToolsGridNoDirectiveYet => 'Aún no hay directiva';

  @override
  String homeDirectiveHeroContinueYourLastEdited(
    Object formLabel,
    Object pctLabel,
    Object lastEdited,
  ) {
    return 'Continúe su $formLabel: $pctLabel, última edición $lastEdited';
  }

  @override
  String homeDirectiveHeroStepOf(Object currentStep, Object totalSteps) {
    return 'Paso $currentStep de $totalSteps';
  }

  @override
  String homeDirectiveHeroLastEdited(Object formLabel, Object lastEdited) {
    return '$formLabel · última edición $lastEdited';
  }

  @override
  String facilitatorPickTheKindOfSupport(Object facilitatorCompletionStat) {
    return '$facilitatorCompletionStat Elija el tipo de apoyo que le convenga hoy.';
  }

  @override
  String get disclaimerNoAccountNoCloudNo =>
      'Sin cuenta, sin nube, sin rastreo: nada llega a nuestros servidores. Todo lo que guarde se queda cifrado en este dispositivo, donde solo usted puede abrirlo.';

  @override
  String draftRecoveryDialogItLooksLikeTheApp(Object ageDescription) {
    return 'Parece que la aplicación se cerró de forma inesperada. Se encontró un borrador guardado automáticamente de $ageDescription.\n\nEste borrador contiene sus preferencias de tratamiento y datos médicos (no se guardó información personal).\n\n¿Desea restaurarlo?';
  }

  @override
  String stepDotsStepOf(Object current, Object total) {
    return 'Paso $current de $total';
  }

  @override
  String stepDotsGoToStepOf(Object i, Object total) {
    return 'Ir al paso $i de $total';
  }

  @override
  String healthChipLearnAbout(Object label) {
    return 'Más información sobre $label';
  }

  @override
  String healthChipRemove(Object label) {
    return 'Quitar $label';
  }

  @override
  String crisisSheetTextHomeTo(Object crisisTextLine) {
    return 'Envíe HOME al $crisisTextLine';
  }

  @override
  String crisisSheetTreatmentReferrals(Object samhsa) {
    return '$samhsa · derivaciones a tratamiento';
  }

  @override
  String crisisSheetKnowYourRights(Object paProtectionAdvocacy) {
    return '$paProtectionAdvocacy · conozca sus derechos';
  }

  @override
  String fdaLabelDialogFdaLabel(Object medName) {
    return '$medName: etiqueta de la FDA';
  }

  @override
  String nlmAttributionSourceUSNationalLibrary(Object medicalDisclaimer) {
    return 'Fuente: Biblioteca Nacional de Medicina de EE. UU. $medicalDisclaimer';
  }

  @override
  String get nlmNoMedicalAdvice =>
      'La NLM no da consejos médicos específicos. Consulte a un médico calificado para obtener consejo médico.';

  @override
  String aiConsentDialogToAutofillYourDirectiveThe(Object label) {
    return 'Para autocompletar su directiva, el documento completo, incluidos los datos personales que contenga (nombres, fechas de nacimiento, direcciones, números de teléfono), se envía a $label para que pueda leerlo y completar sus campos.';
  }

  @override
  String aiConsentDialogForMoreAccurateTranscriptionEspecially(Object label) {
    return 'Para una transcripción más precisa (especialmente de nombres de medicamentos y afecciones), su grabación de voz, incluidos los datos personales que diga, se envía a $label para convertirla en texto.';
  }

  @override
  String aiConsentDialogTextYouEnterWillBe(Object label, Object provider) {
    return '• El texto que ingrese se enviará a $label para procesarlo con IA. $provider\n';
  }

  @override
  String aiConsentDialogByTappingIAuthorizeYou(Object label) {
    return '\nAl tocar “Autorizo”, usted acepta enviar su texto a $label para procesarlo con IA según estos términos.\n\nEste aviso aparece una vez por sesión.';
  }

  @override
  String get exportDraftModeFinal => 'Copia final';

  @override
  String get exportDraftModeSignedExists =>
      'Borrador · existe una copia firmada';

  @override
  String exportOpenedManyPdfs(int count) {
    return 'Se abrieron $count PDF en pestañas nuevas; imprima o guarde cada uno desde su visor de PDF.';
  }

  @override
  String get exportOpenedOnePdf =>
      'Se abrió en una pestaña nueva; use Imprimir o Descargar en su visor de PDF.';

  @override
  String get exportNoAgentDesignated =>
      'No hay agente designado; las secciones del agente quedarán en blanco';

  @override
  String get exportWalletYourName => 'Su nombre';

  @override
  String get exportWalletSignToActivate => 'firme para activar';

  @override
  String get exportWitnessSignatures => 'Firmas de los testigos';

  @override
  String get exportPrintedCopyType => 'Tipo de copia impresa';

  @override
  String get exportADraftPrintsALight =>
      'Un borrador imprime una marca de agua clara de “BORRADOR” en cada página, para enviar una copia mientras usted conserva el original firmado en papel. Marque todos los que quiera; Descargar le da un PDF de cada uno.';

  @override
  String get exportDocumentLanguage => 'Idioma del documento';

  @override
  String get exportThePlainLanguageOfficialForm =>
      'El formulario oficial en lenguaje sencillo es el que usted firma y usa: es la directiva legalmente válida. La versión en lenguaje jurídico lo reformula con la redacción formal de la ley solo como referencia y no es el documento que usted firma.';

  @override
  String get exportThisOpensYourDirectiveIn =>
      'Esto abre su directiva en su visor de PDF (una nueva pestaña del navegador), donde puede imprimirla o guardarla/descargarla; NO se descargará automáticamente.';

  @override
  String get exportWalletCard => 'Tarjeta de bolsillo';

  @override
  String get exportACreditCardSizedSummary =>
      'Un resumen del tamaño de una tarjeta de crédito que puede imprimir y llevar consigo.';

  @override
  String get exportSaveAnEditableCopy => 'Guardar una copia editable';

  @override
  String get exportNotAFinishedDocumentThis =>
      'No es un documento terminado: así conserva su progreso para otro día. El archivo queda bloqueado con su frase de acceso: ábralo después con “Continuar desde un archivo guardado”, aquí o en otro dispositivo. No se almacena nada en línea.';

  @override
  String get exportMachineReadableFormats => 'Formatos legibles por máquina';

  @override
  String get exportYourPdfAboveIsThe =>
      'El PDF de arriba es el documento que usted firma; estas son exportaciones de datos para sus registros, una hoja de cálculo o un sistema de salud. FHIR es el formato estándar que usan los hospitales para intercambiar historias clínicas; CSV es un archivo de hoja de cálculo (se abre en Excel o Google Sheets).';

  @override
  String aiSetupTestOk(String provider) {
    return '$provider respondió. Esta clave y este modelo funcionan.';
  }

  @override
  String get aiSetupPrivacyLeadGemini =>
      'En el nivel gratuito de Gemini, Google puede usar los datos que envíe para mejorar sus productos de IA, y revisores humanos pueden leer lo que envía.';

  @override
  String aiSetupPrivacyLeadOther(String provider) {
    return 'Su clave de $provider envía datos a $provider; se aplica su política de uso y conservación de datos.';
  }

  @override
  String get aiSetupPrivacyKeyEphemeral =>
      'Su clave de API se mantiene en memoria durante esta sesión, con una copia temporal de hasta 10 minutos (para recuperarse de fallos); se descarta cuando termina la sesión.';

  @override
  String get aiSetupPrivacyKeyStored =>
      'Su clave de API se guarda de forma segura solo en este dispositivo y nunca se comparte con nadie más que su proveedor de IA.';

  @override
  String aiSetupPrivacyNoticeBody(String lead, String keyLine) {
    return '$lead\n\nLas funciones de IA de esta aplicación envían a los servidores de su proveedor de IA el texto que usted ingresa en los campos del formulario y en los mensajes del chat. No incluya datos de identificación personal (nombre legal completo, número de Seguro Social, fecha de nacimiento, etc.) en el chat de IA ni al usar Sugerencias de IA.\n\n$keyLine';
  }

  @override
  String get aiSetupDuckDuckGoNote =>
      'Toda la navegación es privada (el botón Fire la borra)';

  @override
  String aiSetupProviderFree(String provider) {
    return '$provider (gratis)';
  }

  @override
  String aiSetupShortcutWithMac(
    String browser,
    String shortcut,
    String macShortcut,
  ) {
    return '$browser:  $shortcut  (Mac: $macShortcut)';
  }

  @override
  String aiSetupShortcutMacOnly(String browser, String macShortcut) {
    return '$browser:  $macShortcut  (solo Mac)';
  }

  @override
  String get feAiUnreachable =>
      'No se pudo conectar con el servicio de IA. Revise su conexión a internet. Es posible que la política de seguridad de su navegador también bloquee a este proveedor; Gemini y Claude funcionan en el navegador.';

  @override
  String get feNoInternet =>
      'No hay conexión a internet. Revise su red e intente de nuevo.';

  @override
  String get feTimeout =>
      'Se agotó el tiempo de espera de la solicitud. Revise su conexión e intente de nuevo.';

  @override
  String get feBlocked =>
      'No se pudo conectar con el servicio de IA: la solicitud se bloqueó o la conexión falló. Revise su conexión a internet o pruebe Gemini o Claude, que funcionan en el navegador.';

  @override
  String get feRateLimited =>
      'Demasiadas solicitudes. Espere un momento e intente de nuevo.';

  @override
  String get feKeyRejected =>
      'Su clave de API fue rechazada. Abra la configuración de IA y verifique que la clave sea correcta, siga activa y pertenezca al proveedor seleccionado.';

  @override
  String get feModelUnavailable =>
      'El modelo de IA seleccionado no está disponible; es posible que se haya retirado. Elija otro modelo en la configuración de IA.';

  @override
  String get feEmptyResponse =>
      'La IA no devolvió resultados. Intente de nuevo o ingrese la información manualmente.';

  @override
  String get feBadFormat =>
      'La respuesta de la IA no tenía el formato esperado. Intente de nuevo.';

  @override
  String get feServiceError =>
      'El servicio de IA tuvo un error. Intente de nuevo más tarde.';

  @override
  String get fePermission =>
      'No se concedió el permiso. Revise la configuración de su dispositivo.';

  @override
  String get feGeneric => 'Algo salió mal. Intente de nuevo.';

  @override
  String assistantSendError(String error) {
    return 'Lo siento, ocurrió un error: $error';
  }

  @override
  String assistantVerifyError(String error) {
    return 'Lo siento, no pude verificarlo en la web: $error';
  }

  @override
  String get permissionsOverviewUnlockingEncryptedOnDeviceStorage =>
      'Desbloquear el almacenamiento cifrado en este dispositivo.';

  @override
  String get permissionsOverviewUsedOnlyToVerifyYour =>
      'Se usa solo para verificar su identidad al desbloquear';

  @override
  String get permissionsOverviewBiometricDataNeverLeavesThe =>
      'Los datos biométricos nunca salen del almacén de claves del sistema operativo';

  @override
  String get permissionsOverviewNoBiometricDataIsSent =>
      'No se envían datos biométricos a ningún servidor';

  @override
  String get permissionsOverviewFallsBackToAPasscode =>
      'Si la biometría falla, se usa un código que usted elige';

  @override
  String get permissionsOverviewNotApplicableOnThisPlatform =>
      'No aplica en esta plataforma';

  @override
  String get permissionsOverviewNotUsed => 'PA MHAD no lo usa';

  @override
  String get permissionsOverviewBiometricsWebUsedFor =>
      'PA MHAD nunca pide su huella ni su rostro. La frase de acceso que puede proteger su progreso guardado es aparte: solo se usa en su navegador y nunca se guarda.';

  @override
  String get permissionsOverviewNotificationsWebUsedFor =>
      'PA MHAD no envía notificaciones. Para que se le recuerde antes de la fecha de dos años de su directiva, guarde el archivo de calendario en Descargar e imprimir.';

  @override
  String get permissionsOverviewCameraWebUsedFor =>
      'PA MHAD no usa su cámara. Para completar datos a partir de una foto, adjúntela en su propia IA desde la página Autocompletar; en un teléfono, la aplicación de su IA puede tomar la foto.';

  @override
  String get permissionsOverviewCameraApiUsedFor =>
      'Tomar una foto de un documento para Autocompletar (el botón “Tomar una foto”).';

  @override
  String get permissionsOverviewCameraApiStatus =>
      'Se usa para fotos de Autocompletar; su navegador pregunta antes';

  @override
  String get permissionsOverviewContactsWebUsedFor =>
      'PA MHAD nunca lee su libreta de direcciones. Usted escribe los datos de cada persona, o Autocompletar los completa a partir de un documento que adjunta en su propia IA.';

  @override
  String get permissionsOverviewRemindingYouAboutWitnessSigning =>
      'Recordatorios sobre la firma de testigos, renovaciones y revisiones periódicas.';

  @override
  String get permissionsOverviewYouChooseWhichRemindersTo =>
      'Usted elige qué recordatorios activar';

  @override
  String get permissionsOverviewNotificationsAreScheduledLocallyOn =>
      'Las notificaciones se programan localmente en este dispositivo';

  @override
  String get permissionsOverviewNoContentPiiDirectiveText =>
      'Ninguna notificación incluye contenido (datos personales ni texto de la directiva)';

  @override
  String get permissionsOverviewDisablePerCategoryInDevice =>
      'Desactívelas por categoría en Configuración del dispositivo → Notificaciones';

  @override
  String get permissionsOverviewSnappingAPhotoOfYour =>
      'Tomar una foto de su identificación, etiquetas de medicamentos o listas de afecciones para Autocompletar.';

  @override
  String get permissionsOverviewPhotoIsSentToAi =>
      'La foto se envía a la IA solo para leerla';

  @override
  String get permissionsOverviewPhotoIsDiscardedRightAfter =>
      'La foto se descarta justo después de la extracción';

  @override
  String get permissionsOverviewNothingIsSavedToYour =>
      'De forma predeterminada, no se guarda nada en la galería de fotos de su dispositivo';

  @override
  String get permissionsOverviewYouReviewEveryFieldBefore =>
      'Usted revisa cada campo antes de que se use';

  @override
  String get permissionsOverviewNotYetWiredFeatureIn => 'No disponible';

  @override
  String get permissionsOverviewSpeakingLongFormAnswersE =>
      'Dictar respuestas largas (por ejemplo, “algo más”) en lugar de escribirlas.';

  @override
  String get permissionsOverviewMicWebUsedFor =>
      'Dictar una respuesta en lugar de escribirla (el botón del micrófono junto a un campo).';

  @override
  String get permissionsOverviewMicWebAsksFirst =>
      'Su navegador le pregunta antes de usar el micrófono';

  @override
  String get permissionsOverviewMicWebSpeechService =>
      'El servicio de voz de su navegador convierte la voz en texto (Chrome envía el audio a Google; Edge, a Microsoft)';

  @override
  String get permissionsOverviewMicWebNothingKept =>
      'PA MHAD no guarda el audio; usted revisa el texto en el campo';

  @override
  String get permissionsOverviewMicApiNote =>
      'Con su propia clave de IA configurada, una grabación también puede enviarse a ese servicio de IA para transcribirla';

  @override
  String get permissionsOverviewMicWebStatus =>
      'Se usa para dictar; su navegador pregunta antes';

  @override
  String get permissionsOverviewAudioIsProcessedOnDevice =>
      'El audio se procesa en el dispositivo cuando es posible';

  @override
  String get permissionsOverviewIfSentToAiFor =>
      'Si se envía a la IA para transcribirlo, no se almacena';

  @override
  String get permissionsOverviewTranscriptStaysInYourSession =>
      'La transcripción se queda en su sesión; nunca se sube';

  @override
  String get permissionsOverviewToggleOffAtAnyTime =>
      'Desactívelo en cualquier momento en Configuración';

  @override
  String get permissionsOverviewPickingAnAgentOrWitness =>
      'Elegir un agente o testigo de su libreta de direcciones en lugar de escribir sus datos.';

  @override
  String get permissionsOverviewWeNeverUploadYourContacts =>
      'Nunca subimos sus contactos';

  @override
  String get permissionsOverviewSearchRunsLocallyOnThis =>
      'La búsqueda se hace localmente en este dispositivo';

  @override
  String get permissionsOverviewOnlyTheContactYouPick =>
      'Solo el contacto que elija se agrega a la directiva';

  @override
  String get permissionsOverviewYouCanRevokeAccessIn =>
      'Puede revocar el acceso en Configuración en cualquier momento';

  @override
  String get permissionsOverviewAvailableOsManaged =>
      'Disponible · administrado por el sistema';

  @override
  String get eduBrowseIntroduction => 'Introducción';

  @override
  String get eduBrowseWhatAnMhadIsAnd =>
      'Qué es una DASM y quién debería firmarla';

  @override
  String get eduBrowseCombinedForm => 'Formulario combinado';

  @override
  String get eduBrowseBothAnAgentAndTreatment =>
      'Un agente y preferencias de tratamiento';

  @override
  String get eduBrowseTreatmentPreferencesWithoutAnAgent =>
      'Preferencias de tratamiento sin agente';

  @override
  String get eduBrowseAgentDesignationWithoutPreferences =>
      'Designación de agente sin preferencias';

  @override
  String get eduBrowseFrequentlyAsked => 'Preguntas frecuentes';

  @override
  String get eduBrowseCommonQuestionsAboutMhads =>
      'Preguntas comunes sobre las DASM';

  @override
  String get eduBrowseGlossary => 'Glosario';

  @override
  String get eduBrowseEveryLegalTermDefined =>
      'Todos los términos legales, definidos';

  @override
  String get eduBrowseBeyondTheBooklet => 'Más allá del folleto';

  @override
  String get eduBrowseTopicsNotCoveredInThe =>
      'Temas que no trata el folleto oficial de PA';

  @override
  String get eduBrowseYourChecklist => 'Su lista de verificación';

  @override
  String get eduBrowseStepByStepDistributionRevocation =>
      'Guías paso a paso de distribución y revocación';

  @override
  String get webLandingPreferPaperOpenAnyOf =>
      '¿Prefiere papel? Abra cualquiera de los tres formularios oficiales en blanco para imprimirlo y completarlo a mano; no necesita cuenta ni asistente.';

  @override
  String get webLandingNoAccountRequired => 'No necesita cuenta';

  @override
  String get webLandingNoEmailNoPasswordNo =>
      'Sin correo, sin contraseña, sin registro.';

  @override
  String get webLandingWeNeverSeeYourAnswers => 'Nunca vemos sus respuestas';

  @override
  String get webLandingTheyStayInThisBrowser =>
      'Se quedan en este navegador. Solo sale lo que usted elige: una búsqueda, un dictado o el texto que copie en una IA.';

  @override
  String get webLandingNoCookiesNoTracking => 'Sin cookies, sin rastreo';

  @override
  String get webLandingNoAnalyticsNoAds =>
      'Sin analíticas, sin anuncios, sin rastreadores.';

  @override
  String get webLandingYouKeepTheFile => 'Usted conserva el archivo';

  @override
  String get webLandingSaveThePdfFromYour =>
      'Guarde el PDF desde su visor: nosotros nunca guardamos una copia.';

  @override
  String get pinDialogPasscodeTooShort =>
      'El código debe tener al menos 4 caracteres.';

  @override
  String get pinDialogPasscodesDontMatch => 'Los códigos no coinciden.';

  @override
  String get pinDialogUnlockPrivateMode => 'Desbloquear el modo privado';

  @override
  String get pinDialogEnterPasscode => 'Ingrese su código.';

  @override
  String get pinDialogTooManyAttempts =>
      'Demasiados intentos. Espere 30 segundos.';

  @override
  String get pinDialogIncorrectPasscode =>
      'Código incorrecto. Intente de nuevo.';

  @override
  String get deviceSecurityWarningTitle =>
      'Advertencia de seguridad del dispositivo';

  @override
  String get deviceSecurityWarningBody =>
      'Parece que su dispositivo tiene acceso root o jailbreak. Esto puede poner en riesgo sus datos de salud sensibles. Considere usar un dispositivo sin modificar para guardar directivas anticipadas.';

  @override
  String get blankFormPrintTitle => 'Imprimir un formulario en blanco';

  @override
  String blankFormPrintError(String error) {
    return 'No se pudo abrir el formulario en blanco para imprimir: $error';
  }

  @override
  String launchCopiedToClipboard(String value) {
    return '$value copiado al portapapeles';
  }

  @override
  String get reminderRenewMetricSections => 'secciones';

  @override
  String get reminderRenewMetricWetInk => 'con tinta';

  @override
  String get reminderRenewMetricSigning => 'firma';

  @override
  String get reminderRenewMetricMin => 'min';

  @override
  String get educationBefore => 'antes';

  @override
  String get assistantGeneralQuestion => 'Pregunta general';

  @override
  String get assistantContextPanelStrippedBeforeSend =>
      'Se quita antes de enviar';

  @override
  String get assistantSuggestWalkMeThroughFillingOut =>
      'Guíeme paso a paso para completar mi directiva';

  @override
  String get assistantSuggestWhatIsAMentalHealth =>
      '¿Qué es una Directiva Anticipada de Salud Mental?';

  @override
  String get assistantSuggestWhatSTheDifferenceBetween =>
      '¿Cuál es la diferencia entre Combinado, Declaración y Poder de Salud Mental?';

  @override
  String get assistantSuggestWhoCanBeMyAgent => '¿Quién puede ser mi agente?';

  @override
  String get assistantSuggestWhatMedicationsShouldIList =>
      '¿Qué medicamentos debo anotar?';

  @override
  String get assistantSuggestWhatDoesEctMean => '¿Qué significa TEC?';

  @override
  String get assistantSuggestHowLongIsTheDirective =>
      '¿Por cuánto tiempo es válida la directiva?';

  @override
  String get assistantSuggestCanIChangeMyDirective =>
      '¿Puedo cambiar mi directiva más adelante?';

  @override
  String get ulyssesOnlyAppliesOnceIHave =>
      'Solo se aplica una vez que se haya determinado formalmente que no tengo capacidad';

  @override
  String get ulyssesOnlyForTreatmentsIExplicitly =>
      'Solo para los tratamientos que nombré explícitamente (medicamentos, TEC, centro)';

  @override
  String get ulyssesDoesNotAuthorizePhysicalRestraint =>
      'No autoriza la sujeción física';

  @override
  String get ulyssesACourtAppointedGuardianNot =>
      'Un tutor designado por un tribunal (no el agente) puede revocarla, suspenderla o darla por terminada';

  @override
  String get ulyssesMyDirectiveStillTerminatesAt =>
      'Mi directiva sigue terminando a los 2 años, a menos que yo esté incapacitado cuando vencería; en ese caso sigue vigente (§§ 5824(e), 5834(c))';

  @override
  String homeHeroPercentComplete(int percent) {
    return '$percent% completado';
  }

  @override
  String get homeHeroReadyToReviewSign => 'Lista para revisar y firmar';

  @override
  String homeHeroMoreSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '~ $count pasos más',
      one: '~ 1 paso más',
    );
    return '$_temp0';
  }

  @override
  String homeHeroNamedMhad(String name) {
    return 'DASM de $name';
  }

  @override
  String get homeHeroYourMhad => 'Su directiva';

  @override
  String get educationNoResultsFound => 'No se encontraron resultados.';

  @override
  String learnShowAllCards(int count) {
    return 'Mostrar todas ($count)';
  }

  @override
  String educationNoResultsFor(String query) {
    return 'No hay resultados para “$query”';
  }

  @override
  String get relativeJustNow => 'justo ahora';

  @override
  String relativeMinsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count min',
      one: 'hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count horas',
      one: 'hace 1 hora',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get revocationNotifyPrimaryCareDoctor => 'Médico de atención primaria';

  @override
  String get revocationNotifyPsychiatristTherapist => 'Psiquiatra / terapeuta';

  @override
  String get revocationNotifyNearestHospitalEr =>
      'Sala de urgencias del hospital más cercano';

  @override
  String get revocationNotifyPharmacy => 'Farmacia';

  @override
  String get revocationNotifyLocalRightsAdvocate =>
      'Defensor de derechos local';

  @override
  String get legalSheetBoldNot => 'no';

  @override
  String get legalSheetBoldOnly => 'solo';

  @override
  String get legalSheetBoldTwoAdultWitnesses => 'dos testigos adultos';

  @override
  String get legalSheetBoldWitnessesCannotBe => 'Los testigos no pueden ser: ';

  @override
  String get legalSheetBoldPrinted => 'impresa';

  @override
  String get legalSheetBoldMustComply => 'deben cumplir';

  @override
  String get legalSheetBoldTwoYears => 'dos años';

  @override
  String get legalSheetBoldUnlessYouAreFoundIncapable =>
      'a menos que se determine que usted es incapaz';

  @override
  String get legalSheetBoldNotSavedPermanently =>
      'no se guarda de forma permanente';

  @override
  String get legalSheetBoldAutomaticallyKeepsIdentifyingDetailsOut =>
      'excluye automáticamente los datos identificativos de lo que envía al asistente de IA y de sus sugerencias';

  @override
  String get legalSheetBoldUploadingIsNeverRequired =>
      'Subir documentos nunca es obligatorio';

  @override
  String get legalSheetBoldTheseLookupsSendOnlyThe =>
      'Estas consultas solo envían el término, el código, el nombre o el código postal que se busca';

  @override
  String get legalSheetYourRightsUnderAct194 => 'Sus derechos según la Ley 194';

  @override
  String questionsContactOrg(String org, String phone) {
    return '¿Preguntas? Comuníquese con $org: $phone';
  }

  @override
  String notLegalAdviceContactOrg(String org, String phone) {
    return 'No es asesoramiento legal ni médico. Para preguntas legales, comuníquese con $org: $phone';
  }

  @override
  String contactFormerlyNamed(String name) {
    return 'Antes conocida como $name';
  }

  @override
  String get legalSheet247FreeConfidential => '24/7, gratis y confidencial';

  @override
  String get legalSheetCallOrText988 => 'Llame o envíe un mensaje al 988';

  @override
  String get crisisPlanTheFirstThingsINotice =>
      'Lo primero que noto cuando cambia mi estado de ánimo.';

  @override
  String get crisisPlanExternalThingsThatHaveSet =>
      'Cosas externas que antes han desencadenado episodios.';

  @override
  String get crisisPlanSpecificConcreteNotSelfCare =>
      'Específico y concreto. No “autocuidado”: lo que de verdad funciona.';

  @override
  String get crisisPlanWordsThatGroundMeUseful =>
      'Palabras que me ayudan a centrarme. Útiles para el personal, los paramédicos y la familia.';

  @override
  String get crisisPlanApproachesThatEscalateMeBe =>
      'Formas de trato que me alteran más. Sea específico.';

  @override
  String get reminderSheetsAgentsPrimaryAndAlternate =>
      'Agentes: principal y alternativo';

  @override
  String get reminderSheetsCurrentMedsOnesYouDon =>
      'Medicamentos actuales, los que no quiere, alergias';

  @override
  String get reminderSheetsPreferredFacilityRoomEnvironment =>
      'Centro preferido, ambiente de la habitación';

  @override
  String get accessibilitySettingsAtkinsonHyperlegibleClearerEasierLetter =>
      'Atkinson Hyperlegible: letras más claras y fáciles de leer';

  @override
  String get accessibilitySettingsHeavierTextWeightEverywhere =>
      'Texto más grueso en todas partes';

  @override
  String get accessibilitySettingsRemovesScreenTransitionsAndAnimations =>
      'Quita las transiciones y animaciones de pantalla';

  @override
  String get accessibilitySettingsMaximizesSeparationBetweenTextAnd =>
      'Maximiza el contraste entre el texto y el fondo';

  @override
  String get accessibilitySettingsUseYourBrowserOrDevice =>
      'Use la lectura en voz alta de su navegador o dispositivo; vea la guía de abajo';

  @override
  String get accessibilitySettingsChromeEdgeDesktop =>
      'Chrome / Edge (computadora)';

  @override
  String get directiveFormChoiceTreatmentPreferencesWithoutNamingAn =>
      'Preferencias de tratamiento sin nombrar a un agente.';

  @override
  String get directiveFormChoiceNameADecisionMakerWithout =>
      'Nombre a una persona que decida sin anotar preferencias.';

  @override
  String get homeToolsGridFaqGlossary => 'Preguntas frecuentes, glosario';

  @override
  String get homeToolsGrid988More => '988 y más';

  @override
  String get facilitator45Min => '~45 min';

  @override
  String get facilitatorFree => 'Gratis';

  @override
  String get facilitatorPaBased => 'En PA';

  @override
  String get facilitatorInPerson => 'En persona';

  @override
  String get facilitatorYouStayInControl => 'Usted mantiene el control';

  @override
  String get facilitatorEmailComposer => 'Redactor de correo';

  @override
  String get facilitatorManualTranscribeBack =>
      'Transcripción manual de vuelta';

  @override
  String get modeSelectionBiometrics => 'Biometría';

  @override
  String get modeSelectionAes256 => 'AES-256';

  @override
  String get modeSelectionSaveDrafts => 'Guarda borradores';

  @override
  String get modeSelectionAcrossSessions => 'Entre sesiones';

  @override
  String get modeSelectionNothingSaved => 'No guarda nada';

  @override
  String get modeSelectionInMemoryOnly => 'Solo en memoria';

  @override
  String get modeSelectionSingleSession => 'Una sola sesión';

  @override
  String get pdfPreviewLoading => 'Cargando…';

  @override
  String get pdfPreviewSelectASectionToPreview =>
      'Seleccione una sección para ver la vista previa.';

  @override
  String get pdfPreviewCouldNotRenderThePreview =>
      'No se pudo mostrar la vista previa.';

  @override
  String reminderSheetsStepN(int n) {
    return 'Paso $n';
  }

  @override
  String get sideEffectsNoneFound =>
      'En este momento no encontramos efectos secundarios comunes para mostrar. Puede agregar lo que esté experimentando en el paso Algo más y consulte siempre sus inquietudes sobre efectos secundarios con su médico.';

  @override
  String get sideEffectsGenerateError =>
      'Algo salió mal al generar la lista. Intente de nuevo o anote usted mismo los efectos secundarios.';

  @override
  String get inputZipInvalid =>
      'Ingrese un código postal de 5 dígitos o de 5+4 dígitos';

  @override
  String get audioGuideTipQualityDoesnTMatterAny =>
      'La calidad no importa mucho. Cualquier nota de voz del teléfono sirve: un lugar tranquilo y una voz clara ayudan más que un archivo de alta calidad.';

  @override
  String get audioGuideTipKeepEachClipShortUnder =>
      'Grabe una parte a la vez (cada una de menos de unos 8 minutos) y súbala en la página Autocompletar; la app agrega cada una a su directiva.';

  @override
  String get audioGuideTipSayMedicationAndDoctorNames =>
      'Diga los nombres de medicamentos y médicos despacio y deletréelos. La IA no adivinará un medicamento o afección que no haya oído con claridad.';

  @override
  String get audioQTitle => 'Cuestionario de voz';

  @override
  String get gettingReadyTitle => 'Prepárese';

  @override
  String get gettingReadyLead =>
      'Todo lo que necesita para completar su directiva: primero, lo que la hace válida; luego, lo que debe reunir paso a paso; y, por último, qué hacer después de firmar.';

  @override
  String get gettingReadyPrintCta => 'Imprimir la lista';

  @override
  String get gettingReadyPrintError =>
      'No se pudo abrir la lista para imprimir. Inténtelo de nuevo.';

  @override
  String gettingReadyForForm(String form) {
    return 'Adaptada a su formulario: $form.';
  }

  @override
  String get gettingReadyAllForms =>
      'Esta lista cubre todos los formularios. Los puntos que solo son para algunos lo indican.';

  @override
  String get gettingReadyTierValid => '1. Lo que la hace válida';

  @override
  String get gettingReadyTierValidLead =>
      'Sin esto, su directiva no es válida.';

  @override
  String get gettingReadyTierGather => '2. Qué reunir';

  @override
  String get gettingReadyTierGatherLead =>
      'En el orden en que la app lo pide. Cuanto más complete, más sabrá su equipo de atención.';

  @override
  String get gettingReadyTierAfter => '3. Después de firmar';

  @override
  String get gettingReadyTierAfterLead =>
      'Para que su directiva se pueda encontrar y seguir.';

  @override
  String gettingReadyStepTag(String step) {
    return 'En la app: $step';
  }

  @override
  String get gettingReadyFormsAgent =>
      'Formulario Combinado o Poder de Salud Mental';

  @override
  String get gettingReadyFormsPreferences =>
      'Formulario Combinado o Declaración';

  @override
  String get grValidAge => 'Tiene 18 años o más, o es un menor emancipado.';

  @override
  String get grValidStatus =>
      'Cuando la hace, no está bajo una tutela que un tribunal nombró tras declararle incapacitado, ni bajo un internamiento involuntario.';

  @override
  String get grValidChoices =>
      'Indica sus decisiones sobre el tratamiento de salud mental o, en un Poder de Salud Mental, nombra a su agente y lo que puede decidir.';

  @override
  String get grValidSign =>
      'Usted la firma y le pone la fecha. Si no puede firmar, otra persona puede firmar por usted siguiendo sus indicaciones; esa persona no puede ser testigo.';

  @override
  String get grValidWitnesses =>
      'Dos testigos, cada uno de 18 años o más, están físicamente presentes cuando usted firma y también la firman. No hace falta notario.';

  @override
  String get grValidWitnessWho =>
      'Ningún testigo es su agente ni la persona que firma por usted; para mayor seguridad, tampoco su agente alternativo. Su médico, otros proveedores y sus familiares pueden ser testigos.';

  @override
  String get grValidAgent =>
      'Su agente es un adulto: no es su médico, ni otro proveedor de atención de salud mental, ni empleado de ellos, ni dueño, administrador o empleado de un centro residencial donde usted recibe atención, salvo que sea su familiar.';

  @override
  String get grGatherAboutYou =>
      'Su nombre legal completo, su fecha de nacimiento, su domicilio con el condado y su teléfono. Tenga a mano su identificación: el autocompletado puede leerla.';

  @override
  String get grGatherWhen =>
      'Cuándo debe entrar en vigor (normalmente, cuando un psiquiatra y otro profesional determinan que usted no puede tomar sus decisiones de salud mental) y, si quiere, un médico preferido para evaluar su capacidad.';

  @override
  String get grGatherAgent =>
      'Su agente y un agente alternativo: nombres, qué relación tienen con usted, direcciones y teléfonos. Pregúnteles antes y hable con ellos sobre sus deseos.';

  @override
  String get grGatherAuthority =>
      'Qué puede decidir su agente: si puede dar su consentimiento para medicamentos y cualquier límite.';

  @override
  String get grGatherGuardian =>
      'Si nombrar a un tutor por si un tribunal llegara a designar uno, y si un tutor podría anular su directiva.';

  @override
  String get grGatherCare =>
      'Hospitales o centros de tratamiento que prefiere o quiere evitar (nombres y ciudades) y sus preferencias de habitación.';

  @override
  String get grGatherDiagnoses =>
      'Sus diagnósticos y el nombre, la especialidad y el teléfono de su médico principal.';

  @override
  String get grGatherAllergies =>
      'Cada alergia, qué tan grave es y qué le pasa.';

  @override
  String get grGatherMeds =>
      'Sus medicamentos actuales y sus dosis (los frascos o una lista de la farmacia ayudan), los que le funcionaron, los que nunca quiere y por qué, y cualquier límite.';

  @override
  String get grGatherProcedures =>
      'Su decisión sobre la terapia electroconvulsiva (TEC), los estudios experimentales y los ensayos de medicamentos.';

  @override
  String get grGatherProceduresPoa =>
      'Si su agente está autorizado a dar su consentimiento para la terapia electroconvulsiva (TEC), los estudios experimentales y los ensayos de medicamentos.';

  @override
  String get grGatherElse =>
      'Algo más: qué ayuda en una crisis y qué la empeora, a quién avisar, quién puede ver sus registros, el cuidado de sus hijos y mascotas, su alimentación y su fe.';

  @override
  String get grGatherCapacityLetter =>
      'Opcional: una carta de su médico tratante, de la época en que firma, que diga que usted tenía capacidad, para que sea más difícil impugnarla después.';

  @override
  String get grGatherVoice =>
      '¿Prefiere hablar en vez de escribir? Grabe sus respuestas con el cuestionario de voz.';

  @override
  String get grGatherVoiceCta => 'Abrir el cuestionario de voz';

  @override
  String get grAfterCopies =>
      'Dé copias a su agente y a su agente alternativo, a sus médicos, a su proveedor de atención de salud mental y a quien deba saberlo si usted no puede tomar decisiones.';

  @override
  String get grAfterKeep =>
      'Guarde el original en un lugar seguro y dígale a alguien de confianza dónde está, para que pueda llegar a su médico en una crisis. Lleve en su billetera una tarjeta que diga que tiene una directiva y a quién llamar.';

  @override
  String get grAfterExpiry =>
      'Es válida por dos años desde la fecha en que la firma, salvo que usted no pueda tomar decisiones de salud mental cuando venza; entonces sigue vigente hasta que pueda hacerlo.';

  @override
  String get grAfterRevoke =>
      'Puede revocarla en cualquier momento, de palabra o por escrito, salvo que se haya determinado que no puede tomar estas decisiones o que esté bajo un internamiento involuntario. Termina cuando se le comunica a su médico o a su proveedor de atención de salud mental. Si la cambia o la cancela, avise a todos los que tienen una copia.';

  @override
  String get homeGettingReadyLead =>
      'Antes de empezar: vea lo que necesitará y lo que hace válida su directiva.';

  @override
  String get moreSheetGettingReadyDetail =>
      'Lo que necesitará y lo que la hace válida';

  @override
  String get moreSheetVoiceDetail =>
      'Responda en voz alta y luego autocomplete con la grabación';

  @override
  String get audioQPart1Title => 'Parte 1: usted y las personas de confianza';

  @override
  String get audioQPart2Title => 'Parte 2: su atención';

  @override
  String get audioQPart3Title => 'Parte 3: algo más y su plan de crisis';

  @override
  String audioQPartHow(int part) {
    return 'Una grabación. Empiécela diciendo “Parte $part”.';
  }

  @override
  String get audioQFormsAgent =>
      'Solo si nombra a un agente: formulario Combinado o Poder de Salud Mental';

  @override
  String get audioQFormsPreferences =>
      'Solo en el formulario Combinado o en la Declaración';

  @override
  String get audioQAllForms =>
      'Aquí aparecen todas las secciones. Ábrala desde la página Autocompletar de su directiva para ver solo los pasos de su formulario, numerados como en la app.';

  @override
  String audioQForForm(String form) {
    return 'Adaptado a su formulario: $form. Los números de paso son los de la app.';
  }

  @override
  String audioQLabeled(String label, String hint) {
    return '“$label”: $hint';
  }

  @override
  String get audioQAboutName => 'Su nombre legal completo.';

  @override
  String get audioQAboutDob =>
      'Su fecha de nacimiento: diga el día, el mes con su nombre y el año.';

  @override
  String get audioQAboutAddress =>
      'Su domicilio: calle y número, apartamento o unidad, ciudad, condado, estado y código postal.';

  @override
  String get audioQAboutPhone =>
      'Un número de teléfono donde se le pueda localizar.';

  @override
  String get audioQAboutExample =>
      'Me llamo Juana Q. Pública. Nací el 15 de marzo de 1975. Vivo en 123 Main Street, apartamento 4B, Filadelfia, condado de Filadelfia, Pensilvania, 19103. Mi teléfono es (215) 555-1234.';

  @override
  String audioQWhenTriggers(String two, String court, String commit) {
    return '¿Qué debe hacer que su directiva entre en vigor? Diga cada opción que quiera: “$two”, “$court”, “$commit”.';
  }

  @override
  String get audioQWhenOwnWords =>
      'Si quiere, diga con sus propias palabras cuándo debe entrar en vigor.';

  @override
  String get audioQWhenDoctor =>
      'El médico que preferiría que evalúe su capacidad, si lo hay: su nombre y su dirección o teléfono.';

  @override
  String get audioQWhenNote =>
      'Esto trata de cuándo entra en vigor su directiva; sus diagnósticos van en la Parte 2.';

  @override
  String get audioQAgent =>
      'Su agente: nombre completo, qué relación tiene con usted, dirección (calle, apartamento o unidad, ciudad, estado y código postal) y número de teléfono.';

  @override
  String get audioQAlternate =>
      'Su agente alternativo, si lo tiene: los mismos datos.';

  @override
  String audioQAgentMeds(String label) {
    return '“$label” (medicamentos psiquiátricos de uso habitual, no la TEC): diga sí o no.';
  }

  @override
  String get audioQAgentLimits =>
      'Cualquier límite o instrucción para su agente.';

  @override
  String get audioQAgentExample =>
      'Mi agente es Juan Público, mi esposo, en la misma dirección, celular (215) 555-5678. Mi agente alternativo es María Pública, mi hermana, 50 Oak Lane, Pittsburgh, PA 15201, (412) 555-0100.';

  @override
  String get audioQAgentNote =>
      'Pregúnteles antes: su agente y su agente alternativo deben aceptar el cargo.';

  @override
  String audioQGuardianWho(String primary, String alternate, String none) {
    return 'A quién querría como tutor si un tribunal llegara a nombrar uno: “$primary”, “$alternate”, otra persona (su nombre, relación, dirección y teléfono) o “$none”.';
  }

  @override
  String audioQGuardianWhoNoAgent(String none) {
    return 'A quién querría como tutor si un tribunal llegara a nombrar uno (su nombre, relación, dirección y teléfono) o “$none”.';
  }

  @override
  String audioQGuardianOverride(String label) {
    return '“$label”: diga sí o no, y cualquier límite.';
  }

  @override
  String audioQCarePrefer(String label) {
    return '“$label”: los hospitales o centros de tratamiento que prefiere, y dónde están.';
  }

  @override
  String audioQCareAvoid(String label) {
    return '“$label”: los que quiere evitar.';
  }

  @override
  String audioQCareRoom(String chips) {
    return 'Preferencias de habitación; diga las que quiera: $chips.';
  }

  @override
  String audioQCareRoommateMatch(String women, String men, String same) {
    return 'Si quiere un compañero de habitación del mismo género, diga con quién quiere que le asignen: “$women”, “$men”, “$same”, o descríbalo.';
  }

  @override
  String audioQCareRoomOther(String label) {
    return '“$label”: cualquier otra cosa sobre su habitación.';
  }

  @override
  String get audioQDiagList =>
      'Sus diagnósticos o afecciones, por su nombre (la app busca el código de cada uno). Si sabe el código, dígalo también.';

  @override
  String get audioQDiagDoctor =>
      'Su médico principal: nombre, especialidad y número de teléfono.';

  @override
  String get audioQDiagExample =>
      'Tengo trastorno bipolar tipo 1 y trastorno de ansiedad generalizada.';

  @override
  String audioQAllergyEach(
    String drug,
    String food,
    String material,
    String mild,
    String moderate,
    String severe,
  ) {
    return 'Cada alergia: qué es (“$drug”, “$food”, “$material” u otra cosa), qué tan grave es (“$mild”, “$moderate” o “$severe”), qué le pasa y cualquier otra nota.';
  }

  @override
  String get audioQAllergyExample =>
      'Tengo alergia a la penicilina: grave, causa anafilaxia. Al látex: moderada, causa urticaria.';

  @override
  String audioQMedsCurrent(String label) {
    return '“$label”: el nombre de cada uno, la dosis y cada cuánto, y para qué es.';
  }

  @override
  String audioQMedsPreferred(String label) {
    return '“$label”: los que le han funcionado bien, y por qué.';
  }

  @override
  String audioQMedsNever(String label) {
    return '“$label”: diga cada uno y por qué.';
  }

  @override
  String audioQMedsLimit(String label) {
    return '“$label”: diga cada uno y sus límites: cuándo o cómo se le puede dar.';
  }

  @override
  String audioQMedsConsent(String yes, String agent, String no) {
    return 'Su consentimiento para medicamentos; diga una de estas opciones: “$yes”, “$agent” o “$no”';
  }

  @override
  String audioQMedsConsentNoAgent(String yes, String no) {
    return 'Su consentimiento para medicamentos; diga una de estas opciones: “$yes” o “$no”';
  }

  @override
  String get audioQMedsNote =>
      'Diga las dosis si las sabe: ayudan a su equipo de atención, pero las instrucciones de dosis no son obligatorias para su médico. Después, revise cada dosis en la app.';

  @override
  String get audioQMedsExample =>
      'Tomo litio, 300 miligramos dos veces al día, para el trastorno bipolar. Prefiero la quetiapina: me ha funcionado bien. Nunca quiero haloperidol: me causó una reacción grave. Clozapina solo con análisis de sangre semanales.';

  @override
  String audioQProcEach(
    String yes,
    String no,
    String agent,
    String conditional,
  ) {
    return 'Para cada una (terapia electroconvulsiva [TEC], estudios experimentales y ensayos de medicamentos), diga: “$yes”, “$no”, “$agent” o “$conditional”, y las condiciones.';
  }

  @override
  String audioQProcEachNoAgent(String yes, String no, String conditional) {
    return 'Para cada una (terapia electroconvulsiva [TEC], estudios experimentales y ensayos de medicamentos), diga: “$yes”, “$no” o “$conditional”, y las condiciones.';
  }

  @override
  String get audioQProcEachPoa =>
      'Para cada una (terapia electroconvulsiva [TEC], estudios experimentales y ensayos de medicamentos), diga si su agente está autorizado a dar su consentimiento o si no lo está.';

  @override
  String get audioQProcNote =>
      'Si elige “que decida mi agente” para cualquiera de estos tres, el formulario oficial le pide poner sus iniciales junto a esa opción en el formulario IMPRESO (la ley de Pensilvania, § 5836(c), solo permite que su agente decida sobre esto si usted lo indica expresamente). La grabación registra su elección, pero no puede poner las iniciales por usted.';

  @override
  String get audioQProcNotePoa =>
      'Si autoriza a su agente para cualquiera de estos tres, el formulario oficial le pide poner sus iniciales junto a esa opción en el formulario IMPRESO. La grabación registra su elección, pero no puede poner las iniciales por usted.';

  @override
  String get audioQProcExample =>
      'Para la TEC, no doy mi consentimiento. Para los estudios experimentales, quiero que decida mi agente. Para los ensayos de medicamentos, no doy mi consentimiento.';

  @override
  String get audioQProcExampleNoAgent =>
      'Para la TEC, no doy mi consentimiento. Para los estudios experimentales, no doy mi consentimiento. Para los ensayos de medicamentos, doy mi consentimiento solo si mi médico está de acuerdo.';

  @override
  String get audioQProcExamplePoa =>
      'Para la TEC, mi agente no está autorizado. Para los estudios experimentales, mi agente está autorizado. Para los ensayos de medicamentos, mi agente no está autorizado.';

  @override
  String get audioQElseLead =>
      'Diga los que correspondan, con sus propias palabras; diga “omitir” para los demás.';

  @override
  String audioQRecords(String title, String who, String whoNot, String other) {
    return '“$title”: “$who”, “$whoNot” y “$other”.';
  }

  @override
  String audioQUlysses(String label) {
    return '“$label”: solo si lo desea, diga que su directiva debe seguirse aunque usted se oponga durante una crisis futura. Antes, lea sobre esto en la app.';
  }

  @override
  String audioQCrisisPlan(
    String early,
    String triggers,
    String helps,
    String say,
    String dont,
  ) {
    return 'Diga algunas de cada una: “$early”, “$triggers”, “$helps”, “$say” y “$dont”.';
  }

  @override
  String get audioQCrisisPlanNote =>
      'El plan de crisis es una página aparte de la app; el autocompletado también lo llena con esta parte.';

  @override
  String get audioQIntroApi =>
      'Úsela junto con la app: cada sección de abajo es un paso del formulario, en el mismo orden y con los mismos nombres. Lea las preguntas en voz alta y responda con sus propias palabras. Grabe una parte a la vez y luego suba cada grabación en la página Autocompletar. La IA convierte lo que usted dice en su directiva, y usted revisa cada campo antes de que se agregue algo.';

  @override
  String get audioQIntroHandoff =>
      'Úsela junto con la app: cada sección de abajo es un paso del formulario, en el mismo orden y con los mismos nombres. Lea las preguntas en voz alta y responda con sus propias palabras. Grabe una parte a la vez; luego, en la página Autocompletar, adjunte esa grabación en su propia IA y traiga su respuesta. PA MHAD llena su directiva, y usted revisa cada campo antes de que se agregue algo.';

  @override
  String get audioQIntroTips =>
      'Hable con naturalidad; no necesita palabras exactas. Diga “omitir” para lo que no aplique. Diga despacio los nombres poco comunes de medicamentos, médicos y lugares, y luego deletréelos. No lea los ejemplos en voz alta. Haga cada parte de menos de unos 8 minutos.';

  @override
  String get audioQPrintSubtitle =>
      'Léalo en voz alta para grabar un audio que llene automáticamente su Directiva Anticipada de Salud Mental de PA.';

  @override
  String audioQNote(String note) {
    return 'Nota: $note';
  }

  @override
  String get audioQCantDoSignatures =>
      'Su firma, la fecha y las firmas de sus dos testigos: van en la directiva impresa.';

  @override
  String get audioQCantDoInitials =>
      'Sus iniciales en el formulario impreso cuando deje que su agente decida sobre la TEC, los estudios experimentales o los ensayos de medicamentos: el formulario oficial las pide.';

  @override
  String get audioQCantDoSideEffects =>
      'La lista de efectos secundarios se arma en la aplicación: el autocompletado no la llena. Abra esa sección y llénela (o revísela) usted mismo.';

  @override
  String get audioQClosing =>
      'Revise siempre cada campo autocompletado antes de agregarlo: corrija medicamentos, condiciones, nombres o números mal entendidos.';

  @override
  String get stepSubtitleAboutYou =>
      'Solo lo básico para que este documento sea exclusivamente suyo. ¿Tiene a mano su identificación? Autocompletar puede llenar estos datos con una foto.';

  @override
  String get stepSubtitleWhenItKicksIn =>
      'Las condiciones en las que su directiva entra en vigor. Puede elegir más de una.';

  @override
  String get stepSubtitlePeopleITrust =>
      'Hablan por usted si usted no puede. Puede nombrar a un agente principal y a uno alternativo, y poner límites a lo que deciden.';

  @override
  String get stepSubtitleGuardianNomination =>
      'Es poco común, pero conviene planificarlo: a quién debe nombrar un tribunal como su tutor y si un tutor podría anular esta directiva.';

  @override
  String get stepSubtitleWhereIWantCare =>
      'Los centros que prefiere, y los que quiere evitar específicamente, además de sus preferencias de habitación y ambiente.';

  @override
  String get stepSubtitleDiagnoses =>
      'Ayude a su equipo de atención a ver el panorama completo en una crisis. Busque por nombre: adjuntamos el código CIE-10 que usan sus médicos.';

  @override
  String get stepSubtitleMedications =>
      'Lo que toma ahora (para su equipo de atención) y los medicamentos que rechaza, limita o prefiere.';

  @override
  String get stepSubtitleAllergies =>
      'Alergias a medicamentos, sensibilidades y reacciones adversas anteriores. Es la sección que más revisa el personal de urgencias.';

  @override
  String get stepSubtitleProceduresResearch =>
      'Según la ley de PA, estos tres tratamientos necesitan sus instrucciones específicas; defina cada uno.';

  @override
  String get stepSubtitleAnythingElse =>
      'Preferencias libres que no se trataron arriba. Es su voz: escríbalo como lo diría.';

  @override
  String get stepSubtitleReviewAndSign =>
      'Un último vistazo y luego prepararemos su paquete para firmar. Toque cualquier sección para editarla.';

  @override
  String get formTypeNameCombined =>
      'Declaración y Poder de Salud Mental combinados';

  @override
  String get formTypeNameDeclaration => 'Solo Declaración';

  @override
  String get formTypeNamePoa => 'Solo Poder de Salud Mental';

  @override
  String get formTypeShortCombined => 'Combinado';

  @override
  String get formTypeShortDeclaration => 'Declaración';

  @override
  String get formTypeShortPoa => 'Poder de Salud Mental';

  @override
  String get stepTitleAboutYou => 'Sobre usted';

  @override
  String get stepTitleWhenItKicksIn => 'Cuándo entra en vigor';

  @override
  String get stepTitlePeopleITrust => 'Personas de confianza';

  @override
  String get stepTitleGuardianNomination => 'Si un tribunal nombra a un tutor';

  @override
  String get stepTitleWhereIWantCare => 'Dónde quiero recibir atención';

  @override
  String get stepTitleDiagnoses => 'Diagnósticos';

  @override
  String get stepTitleAllergies => 'Alergias y reacciones';

  @override
  String get stepTitleProceduresResearch => 'Procedimientos e investigación';

  @override
  String get stepTitleAnythingElse => 'Algo más';

  @override
  String get stepTitleReviewAndSign => 'Revisión';

  @override
  String get directiveStatusActive => 'Vigente';

  @override
  String pastDirectiveSignedOn(String date) {
    return 'firmada el $date';
  }

  @override
  String pastDirectiveExpiredOn(String date) {
    return 'venció el $date';
  }

  @override
  String pastDirectiveExpiresOn(String date) {
    return 'vence el $date';
  }

  @override
  String get settingsDefaultUserName => 'Usuario de DASM de PA';

  @override
  String rateDailyLimitUsed(int max) {
    return 'Ha usado las $max solicitudes gratuitas de hoy. El límite se restablece a medianoche. Considere pasar a una clave de API de pago para tener límites más altos.';
  }

  @override
  String rateTooManyThisMinute(int max, int seconds) {
    return 'Demasiadas solicitudes en este minuto (límite: $max/min). Espere $seconds segundos.';
  }

  @override
  String rateTokenLimitThisMinute(int thousands) {
    return 'Se alcanzó el límite de tokens de este minuto (${thousands}K/min). Espere un momento antes de enviar otra solicitud.';
  }

  @override
  String get rateDailyLimitReached => 'Se alcanzó el límite diario';

  @override
  String rateWaitStatus(int seconds, int remaining) {
    return 'Espere $seconds s • quedan $remaining solicitudes hoy';
  }

  @override
  String rateRemainingStatus(int remainingToday, int remainingMinute) {
    return 'Quedan $remainingToday solicitudes hoy • $remainingMinute en este minuto';
  }

  @override
  String llmHeicUnsupported(String provider) {
    return '$provider no puede leer fotos HEIC/HEIF (el formato predeterminado del iPhone). Cambie a Gemini o vuelva a guardar la foto como JPEG o PNG.';
  }

  @override
  String llmPdfUnsupported(String provider) {
    return '$provider no puede leer PDF aquí; cambie a Gemini o Claude, o pegue el texto del documento.';
  }

  @override
  String llmFileTypeUnsupported(String provider, String mimeType) {
    return '$provider no puede leer archivos $mimeType aquí; cambie a Gemini o pegue el texto.';
  }

  @override
  String llmRateLimited(String provider) {
    return 'Demasiadas solicitudes a $provider. Espere un minuto e intente de nuevo.';
  }

  @override
  String llmGeminiKeyRejected(String provider) {
    return '$provider rechazó su clave de API. Abra la configuración de IA y verifique que la clave sea correcta, siga activa y tenga habilitada la Generative Language API.';
  }

  @override
  String llmGeminiModelNotFound(String provider, String model) {
    return '$provider no reconoce el modelo “$model”; es posible que se haya retirado. Elija otro modelo en la configuración de IA.';
  }

  @override
  String llmNetworkError(String provider, String detail) {
    return 'No se pudo conectar con $provider ($detail). Revise su conexión a internet. Es posible que la política CORS de su navegador también bloquee a este proveedor; Gemini y Claude funcionan en el navegador.';
  }

  @override
  String llmKeyRejected(String provider) {
    return '$provider rechazó su clave de API. Abra la configuración de IA y verifique que la clave sea correcta, siga activa y pertenezca a $provider.';
  }

  @override
  String llmModelNotFound(String provider, String model) {
    return '$provider no reconoce el modelo “$model”. Elija otro modelo en la configuración de IA.';
  }

  @override
  String get importFileUnreadable =>
      'No se pudo leer el archivo: está dañado o no es un archivo de directiva de DASM.';

  @override
  String get importFileUnrecognized =>
      'Este archivo no es un archivo de directiva reconocido.';

  @override
  String get importFileCorrupted => 'El archivo está dañado.';

  @override
  String get importNotDirectiveFile => 'Este no es un archivo de directiva.';

  @override
  String get importNotMhadFile => 'Este no es un archivo de directiva de DASM.';

  @override
  String get importNewerVersion =>
      'Este archivo se guardó con una versión más reciente de PA MHAD. Vuelva a cargar esta página para obtener la versión más reciente y luego abra el archivo de nuevo.';

  @override
  String get importNoDirectiveData =>
      'El archivo no contiene datos de directiva.';

  @override
  String get breachNoticeDefaultTitle =>
      'Aviso de un incidente de seguridad de datos';

  @override
  String get breachNoticeWhatHappened => 'Qué pasó';

  @override
  String get breachNoticeInformationInvolved =>
      'Qué información estuvo involucrada';

  @override
  String get breachNoticeThirdParties => 'Quién obtuvo la información';

  @override
  String get breachNoticeWhatWeAreDoing => 'Qué estamos haciendo';

  @override
  String get breachNoticeWhatYouCanDo => 'Qué puede hacer usted';

  @override
  String get breachNoticeContactUs => 'Cómo comunicarse con nosotros';

  @override
  String get breachNoticeAcknowledge => 'He leído este aviso';

  @override
  String get dateInputHint => 'MM/DD/AAAA';

  @override
  String get facilitatorGuidedTag => 'Sesión guiada · en la app';

  @override
  String get facilitatorGuidedTitle => 'Háblelo, una pregunta a la vez';

  @override
  String get facilitatorGuidedBody =>
      'El asistente de IA hace las preguntas que haría un facilitador capacitado, en el mismo orden: cómo es una crisis para usted, qué le ha ayudado o empeorado las cosas, en quién confía y luego sus decisiones. Usted mismo completa el formulario; el asistente explica, no decide.';

  @override
  String get facilitatorGuidedMetaPace => 'Deténgase cuando quiera';

  @override
  String get facilitatorGuidedMetaAi => 'Usa su clave de IA';

  @override
  String get facilitatorGuidedStart => 'Iniciar una sesión guiada';

  @override
  String get facilitatorHelperStart => 'Estoy ayudando a alguien';

  @override
  String get facilitatorGuidedOpeningPrompt =>
      'Quisiera una sesión guiada. Por favor, guíeme por mi directiva anticipada una pregunta a la vez, empezando por cómo es una crisis para mí.';

  @override
  String get facilitatorHelperOpeningPrompt =>
      'Estoy ayudando a alguien a completar su directiva anticipada. Por favor, guíenos una pregunta a la vez, empezando por cómo es una crisis para esa persona.';

  @override
  String get assistantContextGuidedSession => 'Sesión guiada';

  @override
  String get assistantContextHelperSession =>
      'Sesión guiada · ayudando a alguien';

  @override
  String get accessibilitySettingsSectionReading => 'Lectura';

  @override
  String get accessibilitySettingsSectionLanguage => 'Idioma';

  @override
  String get accessibilitySettingsTextSizeSmall => 'Pequeño';

  @override
  String get accessibilitySettingsTextSizeDefault => 'Predeterminado';

  @override
  String get accessibilitySettingsTextSizeLarge => 'Grande';

  @override
  String get accessibilitySettingsTextSizeHuge => 'Muy grande';

  @override
  String get settingsThemeAuto => 'Automático';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String settingsStatusNative(String mode, String auth) {
    return '● MODO $mode · $auth';
  }

  @override
  String get settingsStatusPrivate => 'PRIVADO';

  @override
  String get settingsStatusPublic => 'PÚBLICO';

  @override
  String get settingsStatusNoSession => 'SIN SESIÓN';

  @override
  String get settingsStatusBiometrics => 'BIOMETRÍA';

  @override
  String get settingsStatusEphemeral => 'EFÍMERO';

  @override
  String get pinDialogAuthenticating => 'AUTENTICANDO…';

  @override
  String get pinDialogLockedWait => 'BLOQUEADO · ESPERE 30 S';

  @override
  String pinDialogAttempt(int count, int max) {
    return 'INTENTO $count / $max';
  }

  @override
  String get modeSelectionRecommendedSuffix => ' (recomendado)';

  @override
  String get onboardingPillValidTwoYears => 'Válida 2 años';

  @override
  String get onboardingPillTwoWitnesses => '2 testigos';

  @override
  String get onboardingPillAct194 => 'Ley 194 de PA';

  @override
  String get onboardingPillNothingSaved =>
      'Nada se guarda salvo que usted lo elija';

  @override
  String get onboardingPillStaysOnDevice => 'Se queda en su dispositivo';

  @override
  String get educationTabAll => 'Todo';

  @override
  String get educationTabArticles => 'Artículos';

  @override
  String get educationTabFaq => 'Preguntas';

  @override
  String get educationTabChecklists => 'Listas';

  @override
  String get educationCategoryFaq => 'Preguntas frecuentes';

  @override
  String get educationSourceBeyondBooklet => 'MÁS ALLÁ DEL FOLLETO';

  @override
  String get educationSourceOfficialBooklet => 'DEL FOLLETO OFICIAL';

  @override
  String get learnCurrentInfoTitle => 'Información actual';

  @override
  String learnCurrentInfoChecked(String date) {
    return 'Comprobado el $date';
  }

  @override
  String learnCurrentInfoOpenSource(String site) {
    return 'Abrir $site';
  }

  @override
  String get commonLoading => 'Cargando';

  @override
  String get fdaLabelDialogAdverseReactions =>
      'Reacciones adversas (efectos secundarios)';

  @override
  String get fdaLabelDialogDrugInteractions =>
      'Interacciones con otros medicamentos';

  @override
  String get addressFieldsZipLookupFailed =>
      'No se pudo buscar ese código postal; puede escribirlo usted.';

  @override
  String addressFieldsFilled(String place) {
    return 'Completado: $place';
  }

  @override
  String get aiConsentDialogGeminiCaveat =>
      'En el nivel gratuito de Gemini, Google puede conservar sus datos y usarlos para mejorar su IA, revisores humanos pueden verlos y lo que se envía no se puede recuperar ni borrar después.';

  @override
  String aiConsentDialogProviderCaveat(String provider) {
    return 'Sus datos se envían a $provider y se tratan según su política de datos de API; ni usted ni esta aplicación pueden recuperar ni borrar lo que se envía.';
  }

  @override
  String get reminderSheetsExpiresSoon => 'pronto';

  @override
  String get reminderSheetsExpiresToday => 'hoy';

  @override
  String reminderSheetsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en $count días',
      one: 'en 1 día',
    );
    return '$_temp0';
  }

  @override
  String get reminderSheetsYourRenewalDate => 'su fecha de renovación';

  @override
  String get exportShareSubjectEditable =>
      'Copia editable de la directiva DASM';

  @override
  String get exportShareSubjectFhirJson => 'Recurso FHIR Consent de la DASM';

  @override
  String get exportShareSubjectFhirXml =>
      'Recurso FHIR Consent de la DASM (XML)';

  @override
  String get exportShareSubjectCsv => 'Directiva DASM (CSV)';

  @override
  String get exportShareSubjectBundle => 'Paquete de la directiva DASM de PA';

  @override
  String get assistantContextLearning => 'Aprendizaje';

  @override
  String get educationArticlesInEnglishNotice =>
      'Los artículos a continuación reproducen el folleto oficial de Pensilvania y por ahora solo están disponibles en inglés.';

  @override
  String get sideEffectsOfficialLabelsHeading =>
      'Etiquetas oficiales de la FDA';

  @override
  String get sideEffectsOfficialLabelsIntro =>
      'Directamente de la etiqueta de la FDA de cada medicamento (openFDA). No necesita IA. Toque un medicamento para leer sus efectos secundarios e interacciones.';

  @override
  String get sideEffectsChecklistOptionalTitle =>
      '¿Quiere una lista breve? (opcional)';

  @override
  String get sideEffectsChecklistOptionalBody =>
      'Las etiquetas de la FDA de abajo funcionan sin IA. Si configura el asistente de IA gratuito, también puede convertirlas en una lista breve que puede marcar, con las posibles interacciones redactadas como preguntas para su médico.';

  @override
  String llmRefusal(String provider) {
    return '$provider no quiso responder a esto. Si está en crisis o piensa en hacerse daño, llame o envíe un mensaje al 988 ahora. Si no, intente reformular la pregunta o elija otro modelo en la configuración de IA.';
  }

  @override
  String llmTruncated(String provider) {
    return '$provider se quedó sin espacio antes de poder responder. Intente de nuevo; si sigue pasando, elija otro modelo en la configuración de IA.';
  }

  @override
  String get crisisBannerTitle => 'No tiene que esperar a la IA';

  @override
  String get crisisBannerBody =>
      'Si está pensando en el suicidio o en hacerse daño, o está en crisis, llame o envíe un mensaje al 988 ahora: es gratis, confidencial y está disponible las 24 horas. Si está en peligro inmediato, llame al 911.';

  @override
  String get crisisBannerCall => 'Llamar al 988';

  @override
  String get crisisBannerText => 'Mensaje al 988';

  @override
  String get crisisBannerMore => 'Más ayuda';

  @override
  String get exportRenewalReminderTitle =>
      'Añadir un recordatorio de renovación a su calendario';

  @override
  String get exportAddToCalendar => 'Añadir al calendario';

  @override
  String get exportAddToCalendarSemantics =>
      'Descargar un archivo de calendario con recordatorios para renovar su directiva';

  @override
  String get calendarRenewSoonTitle => 'Renueve su directiva anticipada';

  @override
  String get calendarExpiresTodayTitle => 'Su directiva anticipada vence hoy';

  @override
  String get calendarReminderDescription =>
      'Su directiva anticipada de Pensilvania es válida por 2 años desde el día en que la firma; más tiempo si usted no puede tomar decisiones de salud mental cuando vencería. Abra la aplicación PA MHAD para crear una nueva y firmarla ante dos testigos adultos.';

  @override
  String tabTitle(String page) {
    return '$page · PA MHAD';
  }

  @override
  String get tabPageWelcome => 'Bienvenida';

  @override
  String get tabPageAiSetup => 'Configuración de IA';

  @override
  String get tabPagePrivacyPolicy => 'Política de privacidad';

  @override
  String get tabPageAdmin => 'Herramienta de administración';

  @override
  String get tabPageSign => 'Firmar en papel';

  @override
  String get tabPageCrisisPlan => 'Plan de crisis';

  @override
  String get tabPageUlysses => 'Cláusula de Ulises';

  @override
  String get tabPageSideEffects => 'Efectos secundarios';

  @override
  String get tabPageRevoke => 'Revocar una directiva';

  @override
  String get tabPageFindable => 'Hágala fácil de encontrar';

  @override
  String get tabPageAiCheck => 'Revisión de coherencia con IA';

  @override
  String get tabPagePast => 'Directiva anterior';

  @override
  String get homeOtherWaysToStart => 'Otras formas de comenzar';

  @override
  String get homeStartUploadBody =>
      '¿Tiene una directiva o un formulario anterior? Súbalo para completar las respuestas que coincidan y luego revise cada una.';

  @override
  String get homeStartUploadCta => 'Subir un documento';

  @override
  String get homeStartResumeBody =>
      'Abra un archivo de directiva que guardó antes desde esta aplicación y continúe donde lo dejó.';

  @override
  String get homeStartResumeCta => 'Abrir un archivo';

  @override
  String get aiSetupHeroLead =>
      'Opcional: conecte un proveedor de IA para recibir ayuda mientras completa su directiva. Todo lo demás funciona sin ella.';

  @override
  String get wizardKeptInThisTab => 'Se conserva en esta pestaña';

  @override
  String get aiHandoffChooseAi => 'Elija su IA';

  @override
  String get aiHandoffStepCopy => 'Copie el mensaje para su IA';

  @override
  String get aiHandoffCopyButton => 'Copiar mensaje';

  @override
  String aiHandoffOpenService(String service) {
    return 'Abrir $service';
  }

  @override
  String aiHandoffCopied(String service) {
    return 'Copiado. Ahora envíelo en $service.';
  }

  @override
  String get aiHandoffSeeIncluded => 'Ver exactamente lo que se incluye';

  @override
  String get aiHandoffHideIncluded => 'Ocultar lo que se incluye';

  @override
  String get aiHandoffStepPaste => 'Traiga la respuesta aquí';

  @override
  String get aiHandoffPasteButton => 'Pegar la respuesta';

  @override
  String get aiHandoffPasteHint => 'Pegue aquí la respuesta de su IA';

  @override
  String get aiHandoffUseAnswer => 'Usar esta respuesta';

  @override
  String get aiHandoffWordingNote =>
      'Cuando responda, copie el texto que sugiere y toque “Pegar el texto en el campo” abajo.';

  @override
  String aiHandoffWaiting(int minutes) {
    return 'Esperando su respuesta · quedan $minutes min';
  }

  @override
  String aiHandoffExpiring(int minutes) {
    return 'La espera de la respuesta de su IA termina en $minutes min. Amplíela si necesita más tiempo.';
  }

  @override
  String get aiHandoffBackToPaste => 'Volver a pegar la respuesta de su IA';

  @override
  String get aiHandoffDone =>
      'Listo. Revise lo que se completó antes de continuar.';

  @override
  String get aiHandoffProblemEmpty =>
      'No se pegó nada. Copie toda la respuesta de su IA e inténtelo de nuevo.';

  @override
  String get aiHandoffProblemPromptBack =>
      'Ese es el mensaje que usted envió, no la respuesta de su IA. En su IA, copie su respuesta (el recuadro de código) y péguela aquí.';

  @override
  String get aiHandoffProblemNotJson =>
      'No pudimos leer esa respuesta. Pida a su IA que responda solo con el recuadro de código.';

  @override
  String get aiHandoffProblemTruncated =>
      'La respuesta parece cortada. Pida a su IA que vuelva a enviar el recuadro de código completo.';

  @override
  String get aiHandoffProblemWrongTask =>
      'Esa respuesta es de otra tarea. Copie la respuesta a este mensaje.';

  @override
  String get aiHandoffProblemWrongRef =>
      'Esa respuesta es para otra directiva. Empiece de nuevo copiando y pegando desde esta página.';

  @override
  String get aiHandoffProblemNoAttachment =>
      'La IA indica que no se adjuntó nada. Adjunte su documento o grabación en la IA y vuelva a enviar.';

  @override
  String get aiHandoffFixItButton => 'Copiar un mensaje de corrección';

  @override
  String get aiHandoffFixItCopied =>
      'Mensaje de corrección copiado. Péguelo en su IA.';

  @override
  String aiHandoffFixItMessage(String task, String ref) {
    return 'PA MHAD no pudo leer tu última respuesta. Responde de nuevo SOLO con un bloque de código JSON que empiece con \"mhad_task\": \"$task\" y \"mhad_ref\": \"$ref\", sin ningún otro texto.';
  }

  @override
  String get aiHandoffFreshAttempt =>
      '¿Sigue sin funcionar? Empiece de nuevo: copie otra vez el mensaje y péguelo en un chat nuevo. Por su seguridad, nunca se reutiliza una respuesta anterior.';

  @override
  String get aiHandoffAudioPaid => 'Audio: planes de pago';

  @override
  String get aiHandoffAudioNo => 'Sin audio';

  @override
  String get aiHandoffAudioMaybe => 'Audio: puede no funcionar';

  @override
  String get aiHandoffChooseFirst => 'Primero elija una IA.';

  @override
  String get aiHandoffPrivacyTitle => 'Antes de usar una IA externa';

  @override
  String aiHandoffPrivacyBody(String service) {
    return 'Está a punto de copiar un mensaje para pegarlo en $service, un servicio aparte que usted elige. La promesa de privacidad de PA MHAD cubre solo esta aplicación: las condiciones de privacidad de $service se aplican a todo lo que comparta allí, y usarlo es su decisión.';
  }

  @override
  String get aiHandoffPrivacyPrivateTitle =>
      'Para más privacidad, use un chat privado';

  @override
  String get aiHandoffPrivacyPrivateModes =>
      'ChatGPT: Chat temporal · Claude: chat de incógnito · Gemini: Chat temporal · Grok: Chat privado';

  @override
  String get aiHandoffPrivacyHowTitle => 'Cómo funciona';

  @override
  String aiHandoffPrivacyHowSteps(String service) {
    return '1. Copie el mensaje.\n2. En $service, péguelo en un chat nuevo (adjunte allí cualquier documento) y envíelo.\n3. Lea la respuesta allí o, cuando PA MHAD se la pida, cópiela y péguela aquí.';
  }

  @override
  String get aiHandoffPrivacyKept =>
      'Mientras no esté, su trabajo aquí se conserva durante 30 minutos. Puede ampliar ese tiempo.';

  @override
  String get aiHandoffPrivacyContinue => 'Entiendo, continuar';

  @override
  String get askAiEyebrow => 'Ayuda de IA · opcional';

  @override
  String get askAiLead =>
      'Escriba su pregunta, cópiela en la IA que ya usa y lea la respuesta allí. PA MHAD agrega los datos de Pensilvania que hacen falta.';

  @override
  String get askAiQuestionLabel => 'Su pregunta';

  @override
  String get askAiPanelTitle => 'Pregunte a su IA';

  @override
  String get askAiPanelSubtitle =>
      'Su pregunta va con los datos de Pensilvania que hacen falta. Se quitan nombres, direcciones y teléfonos.';

  @override
  String get navAskAi => 'Preguntar a la IA';

  @override
  String get autofillHandoffLead =>
      '¿Tiene una foto, un PDF o una grabación (una identificación, una lista de medicamentos, una etiqueta de receta, una directiva anterior)? Su IA la lee y PA MHAD completa lo que encontró. Usted revisa cada campo antes. O puede omitirlo y escribirlo usted.';

  @override
  String get autofillWhatWillYouShare => '¿Qué compartirá con su IA?';

  @override
  String get autofillShareDocument => 'Un documento';

  @override
  String get autofillShareRecording => 'Una grabación';

  @override
  String get autofillHandoffTitle => 'Autocompletar con su IA';

  @override
  String get autofillHandoffSubtitle =>
      'Usted adjunta su documento en su IA: nunca pasa por PA MHAD. Revisará cada campo antes de que se complete nada.';

  @override
  String get autofillWhatWorksWell => 'Qué funciona bien';

  @override
  String get aiStepHelpTitle => 'Ayuda de IA para este paso';

  @override
  String get aiStepHelpSubtitle =>
      'Opcional. Responde su propia IA: no se completa nada por usted.';

  @override
  String get aiStepHelpPanelTitle => 'Pregunte a su IA sobre este paso';

  @override
  String get aiStepHelpPanelSubtitle =>
      'Su pregunta va con este paso y lo que ha completado hasta ahora, sin nombres, direcciones ni teléfonos.';

  @override
  String get aiStepQAboutYou1 =>
      '¿Por qué la directiva pide mi fecha de nacimiento y mi dirección?';

  @override
  String get aiStepQAboutYou2 =>
      '¿Quién debería tener una copia de mi directiva?';

  @override
  String get aiStepQAboutYou3 => '¿Alguien puede ayudarme a completar esto?';

  @override
  String get aiStepQWhenItKicksIn1 =>
      '¿Qué significa que se determine que no puedo tomar decisiones de salud mental?';

  @override
  String get aiStepQWhenItKicksIn2 =>
      '¿Quién decide cuándo entra en vigor mi directiva?';

  @override
  String get aiStepQWhenItKicksIn3 =>
      '¿Puedo elegir más de una situación en la que se aplique?';

  @override
  String get aiStepQPeopleITrust1 =>
      '¿Qué hace un agente de atención de salud mental?';

  @override
  String get aiStepQPeopleITrust2 => '¿Quién puede ser mi agente y quién no?';

  @override
  String get aiStepQPeopleITrust3 => '¿Debería nombrar un agente suplente?';

  @override
  String get aiStepQGuardian1 =>
      '¿Cuál es la diferencia entre un tutor y un agente?';

  @override
  String get aiStepQGuardian2 => '¿Tengo que nombrar a un tutor?';

  @override
  String get aiStepQGuardian3 => '¿Cómo elige un tribunal a un tutor?';

  @override
  String get aiStepQWhereIWantCare1 =>
      '¿Cómo encuentro centros de salud mental cerca de mí?';

  @override
  String get aiStepQWhereIWantCare2 =>
      '¿Puedo nombrar centros a los que no quiero ir?';

  @override
  String get aiStepQWhereIWantCare3 =>
      '¿Qué preferencias de habitación y entorno puedo indicar?';

  @override
  String get aiStepQDiagnoses1 => '¿Tengo que indicar mis diagnósticos?';

  @override
  String get aiStepQDiagnoses2 =>
      '¿Cómo encuentro el nombre oficial de una afección?';

  @override
  String get aiStepQDiagnoses3 => '¿Quién verá los diagnósticos que indique?';

  @override
  String get aiStepQMedications1 =>
      '¿Mis preferencias sobre medicamentos obligan a los médicos?';

  @override
  String get aiStepQMedications2 =>
      '¿Qué debo escribir sobre los medicamentos que rechazo?';

  @override
  String get aiStepQMedications3 => '¿Puedo poner límites a un medicamento?';

  @override
  String get aiStepQAllergies1 =>
      '¿Cuál es la diferencia entre una alergia y un efecto secundario?';

  @override
  String get aiStepQAllergies2 =>
      '¿Por qué esta sección es tan importante en una emergencia?';

  @override
  String get aiStepQAllergies3 =>
      '¿Cómo debo describir una mala reacción que tuve?';

  @override
  String get aiStepQProcedures1 =>
      '¿Qué es la TEC y qué significa dar mi consentimiento?';

  @override
  String get aiStepQProcedures2 =>
      '¿Qué pasa si no digo nada sobre los estudios de investigación?';

  @override
  String get aiStepQProcedures3 =>
      '¿Puede mi agente dar su consentimiento a esto por mí?';

  @override
  String get aiStepQAnythingElse1 =>
      '¿Qué más suele incluir la gente en una directiva de salud mental?';

  @override
  String get aiStepQAnythingElse2 =>
      '¿Cómo escribo un plan de crisis que mi equipo de atención pueda usar?';

  @override
  String get aiStepQAnythingElse3 =>
      '¿Puedo incluir instrucciones sobre mis hijos o mascotas?';

  @override
  String get aiStepQReview1 => '¿Quién puede ser testigo cuando firme?';

  @override
  String get aiStepQReview2 => '¿Qué hago con las copias después de firmar?';

  @override
  String get aiStepQReview3 =>
      '¿Cómo cambio o revoco mi directiva más adelante?';

  @override
  String get learnAskAiTitle => 'Pregunte a la IA sobre lo que lee';

  @override
  String get learnAskAiSubtitle =>
      'Opcional. Responde su propia IA, con los datos de Pensilvania que hacen falta.';

  @override
  String get articleAskAiButton => 'Preguntar a la IA sobre este artículo';

  @override
  String get articleAskAiQ1 => 'Explíquelo con palabras más sencillas.';

  @override
  String get articleAskAiQ2 => '¿Qué significa esto para mi directiva?';

  @override
  String get articleAskAiQ3 =>
      '¿Qué debería preguntarle a mi médico o a mi agente sobre esto?';

  @override
  String get sideEffectsHandoffTitle =>
      'Revise los efectos secundarios con su IA';

  @override
  String get sideEffectsHandoffSubtitle =>
      'PA MHAD agrega el texto oficial de la etiqueta de la FDA de sus medicamentos. Su IA lo convierte en una lista que usted puede marcar.';

  @override
  String get sideEffectsGettingLabels =>
      'Obteniendo el texto oficial de la etiqueta de la FDA…';

  @override
  String get diagnosesHandoffTitle => 'Encuentre el nombre oficial con su IA';

  @override
  String aiWordingTitle(String field) {
    return 'Ayuda con la redacción: $field';
  }

  @override
  String get aiWordingPanelTitle => 'Obtenga un texto sugerido de su IA';

  @override
  String get aiWordingPasteButton => 'Pegar el texto en el campo';

  @override
  String get aiCheckHandoffTitle => 'Pida una segunda opinión a su IA';

  @override
  String get aiCheckHandoffSubtitle =>
      'Opcional. Su IA revisa un resumen de su directiva (sin nombres ni datos de contacto) en busca de vacíos y cosas que conviene revisar. La revisión integrada de arriba siempre se hace.';

  @override
  String get smartFillHandoffTitle => 'Sugerencias de IA para sus preferencias';

  @override
  String get smartFillHandoffPanelTitle => 'Pida sugerencias a su IA';

  @override
  String get smartFillHandoffSubtitle =>
      'Según las afecciones y los medicamentos encontrados (sin datos de identificación). Usted revisa cada sugerencia antes de que se agregue.';

  @override
  String get homeToolsAskAiSub => 'Haga preguntas con su propia IA';

  @override
  String get aiConsistencyRulesExplainerHandoff =>
      'La verificación de contradicciones de arriba usa reglas integradas. Lo que sugiera su IA es opcional: revíselo antes de cambiar su directiva. Esta pantalla advierte, pero no impide crear el PDF.';

  @override
  String get privacyPolicyIfYouChooseToUseHandoff =>
      'La ayuda de IA es opcional, y esta aplicación nunca envía nada por sí misma a un servicio de IA. Si decide usarla, la aplicación redacta instrucciones que usted copia y pega en el servicio de chat de IA que elija (ChatGPT, Claude, Gemini o Grok), y usted mismo adjunta allí cualquier documento o grabación. Después copia la respuesta de vuelta en esta aplicación.\n\nLo que pegue o adjunte en ese servicio se rige por las condiciones y la política de privacidad de ese servicio, no por esta. Según el servicio y su configuración, puede:\n  - Conservar sus conversaciones, con o sin vencimiento automático\n  - Usarlas para mejorar sus productos\n  - Permitir que revisores humanos las lean\nLa mayoría de los servicios ofrecen un chat privado o temporal que conserva menos; consulte “Servicios de IA externos” más abajo.\n\nLas instrucciones que redacta esta aplicación omiten los datos de identificación más comunes (números de seguro social, números de teléfono, correos electrónicos, fechas de nacimiento, direcciones, nombres y nombres de centros). Es un filtro de mejor esfuerzo y no puede garantizar una eliminación completa. Un documento o una grabación que usted adjunte llega al servicio tal cual.\n\nLa ayuda de IA es totalmente opcional. La aplicación funciona por completo sin ella.';

  @override
  String get privacyPolicyOutsideAiServices => 'Servicios de IA externos';

  @override
  String get privacyPolicyIfYouUseTheAiHandoff =>
      'Si usa un servicio de IA externo con esta aplicación, tenga en cuenta lo siguiente:\n\n1. Ese servicio decide cuánto tiempo conserva lo que usted envía y si las personas o sus modelos de IA aprenden de ello. Revise su política de privacidad y su configuración antes de enviar contenido sensible.\n\n2. Esta aplicación no puede recuperar ni borrar los datos que envíe a ese servicio. Una vez enviados, quedan bajo el control de ese servicio.\n\n3. Para más privacidad, use un chat privado: el Chat temporal de ChatGPT, el chat de incógnito de Claude, el Chat temporal de Gemini o el Chat privado de Grok.\n\nPuede evitar compartir cualquier dato con terceros si no usa la ayuda de IA.';

  @override
  String get privacyPolicyYouCanDeleteAnyDirectiveHandoff =>
      'Puede eliminar cualquier directiva en cualquier momento desde la pantalla de inicio. Al eliminar una directiva se borran todos sus datos (información personal, agentes, medicamentos y decisiones de tratamiento) de esta pestaña del navegador.\n\nPara borrar de inmediato una copia bloqueada guardada en este dispositivo, elija “Borrar el progreso guardado” o “Empezar de nuevo”, o borre los datos de este sitio en la configuración de su navegador.\n\nLas conversaciones en un servicio de IA externo se conservan o se borran con los controles de ese servicio.';

  @override
  String get privacyPolicyThisAppDoesNotIncludeHandoff =>
      'Esta aplicación no incluye SDK de análisis de terceros, plataformas de publicidad, servicios de informes de fallos (como Firebase, Crashlytics o Sentry) ni píxeles de seguimiento.\n\nLa aplicación se descarga de GitHub Pages; GitHub, que la aloja, registra su dirección IP por seguridad. Al abrirse, la aplicación no contacta nada más: su motor de pantalla y sus fuentes vienen con ella. Las únicas conexiones externas que realiza después son:\n  - NIH/NLM Clinical Table Search Service: búsquedas de medicamentos, condiciones y proveedores (médicos)\n  - NLM MedlinePlus Connect y RxNav: explicaciones en lenguaje sencillo sobre condiciones y medicamentos (solo envía un código CIE-10 o el nombre de un medicamento)\n  - openFDA / FDA de EE. UU.: etiquetas oficiales de medicamentos que sirven de base para la lista de efectos secundarios (solo envía el nombre de un medicamento)\n  - Zippopotam.us y la Area API de la FCC de EE. UU.: solo cuando toca para completar la ciudad, el condado y el estado a partir de un código postal (envía el código postal y luego las coordenadas de esa zona)\n  - El reconocimiento de voz de su navegador: solo si usa el dictado por voz; navegadores como Chrome y Edge envían la grabación a los servidores de su fabricante para convertirla en texto.\n  - Los servidores de Google (fonts.gstatic.com): solo si el texto que usted escribe o pega tiene un carácter que las fuentes de la aplicación no incluyen, como un emoji o caracteres chinos o árabes; entonces su navegador descarga una fuente para ese carácter. Google ve su dirección IP y qué fuente se necesitó, no su texto.\n\nCada consulta recibe solo lo que usted escribió en esa búsqueda, o el código o código postal que se busca; nunca su directiva. La aplicación nunca se conecta a un servicio de IA: cuando usa la ayuda de IA, usted mismo abre ese servicio. En ningún momento se envían datos al desarrollador de la aplicación.';

  @override
  String get legalSheetIfYouUseTheOptionalHandoff =>
      'Si usa la ayuda de IA opcional, usted copia instrucciones de esta aplicación en el servicio de chat de IA que elija (ChatGPT, Claude, Gemini o Grok); la aplicación nunca envía nada por sí misma a un servicio de IA. Lo que pegue o adjunte allí se rige por las condiciones de ese servicio: algunos conservan las conversaciones, las usan para mejorar sus productos o permiten que revisores humanos las lean.';

  @override
  String get legalSheetBoldAutomaticallyKeepsIdentifyingDetailsOutHandoff =>
      'excluye automáticamente los datos identificativos de las instrucciones que redacta para su IA';

  @override
  String get legalSheetYourNameDateOfBirthHandoff =>
      ': nunca se incluyen su nombre, fecha de nacimiento, dirección ni los nombres y datos de contacto de sus agentes y tutor, y un filtro automático quita nombres, números de teléfono, correos electrónicos y datos similares de lo que usted escribió con sus propias palabras (puede pasar por alto alguno, así que revise lo que pega). Solo se incluye contexto que no le identifica (como afecciones, medicamentos y preferencias de atención), y solo si decide usar la ayuda de IA. (Un documento que adjunte para autocompletar es la única excepción, descrita a continuación.)';

  @override
  String get legalSheetDocumentsYouUploadForAutofillHandoff =>
      'Los documentos que adjunta para autocompletar son distintos: usted mismo adjunta el archivo completo en su servicio de IA, y para completar su directiva la IA lee los datos personales que contiene (su nombre, fecha de nacimiento, dirección y los datos de su agente o tutor). Usted revisa todo antes de que se agregue. ';

  @override
  String get facilitatorGuidedBodyHandoff =>
      'Su propia IA (ChatGPT, Claude, Gemini o Grok) hace las preguntas que haría un facilitador capacitado, en el mismo orden: cómo es una crisis para usted, qué le ha ayudado o empeorado las cosas, en quién confía y luego sus decisiones. Usted mismo completa el formulario; la IA explica, no decide.';

  @override
  String get facilitatorGuidedMetaAiHandoff =>
      'Su propia IA, copiando y pegando';

  @override
  String get medsStepSideEffectsBodyHandoff =>
      'Para los medicamentos que toma ahora, lea los efectos secundarios e interacciones oficiales de la FDA; no necesita IA. Con su propia IA (copiando y pegando) también puede obtener una lista breve para marcar, para que su equipo de atención sepa qué afecta sus actividades diarias. No es consejo médico.';

  @override
  String get moreSheetThisPermanentlyErasesEverythingInHandoff =>
      'Esto borra de forma permanente su trabajo en este navegador (todas las directivas, la copia bloqueada guardada en este dispositivo y cualquier respuesta de IA que esté esperando) y le devuelve a un inicio en blanco. Se conserva su configuración (como el tema y el tamaño del texto).\n\nExporte o imprima primero lo que quiera conservar. No se puede deshacer.';

  @override
  String get audioGuideDescribeYourWishesOutLoudHandoff =>
      'Describa sus deseos en voz alta, adjunte la grabación en su propia IA desde la página Autocompletar y PA MHAD completará su directiva con la respuesta; usted revisa cada campo antes de que se agregue nada.';

  @override
  String get audioGuideToTranscribeYourRecordingIncludingHandoff =>
      'Para transcribirla, usted adjunta su grabación (incluidos los datos personales que diga) en la IA que elija. Gemini acepta grabaciones en su plan gratuito y ChatGPT en los planes de pago; la página Autocompletar muestra qué IA sirven. Se aplican las condiciones de ese servicio, y esta aplicación no puede recuperar lo que envíe. No diga nada que no quiera enviar; siempre puede escribir a mano los campos sensibles.';

  @override
  String get audioGuideTipKeepEachClipShortUnderHandoff =>
      'Grabe una parte a la vez (cada una de menos de unos 8 minutos) y envíe cada una a su IA como un autocompletado aparte: las IA limitan la duración de las grabaciones y cuántos archivos acepta un mensaje.';

  @override
  String get navStartOver => 'Empezar de nuevo';

  @override
  String get wizardAskAboutStep => 'Preguntar a la IA sobre este paso';

  @override
  String readingTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min de lectura',
      one: '1 min de lectura',
    );
    return '$_temp0';
  }

  @override
  String get aiHandoffCopyHelp =>
      'Un mensaje listo que le dice a su IA qué hacer, con los datos de Pensilvania que necesita.';

  @override
  String get aiHandoffCopyAgain => 'Copiar de nuevo';

  @override
  String get aiHandoffYourAi => 'su IA';

  @override
  String aiHandoffStepSend(String service) {
    return 'Envíelo en $service';
  }

  @override
  String aiHandoffSendOpen(String service) {
    return 'Abra $service e inicie un chat nuevo.';
  }

  @override
  String get aiHandoffSendPaste =>
      'Pegue allí el mensaje (Ctrl+V, o mantenga presionado y elija Pegar).';

  @override
  String get aiHandoffAttachDocumentTodo =>
      'Adjunte su documento (una foto, un escaneo o un PDF) al mismo mensaje.';

  @override
  String get aiHandoffAttachAudioTodo =>
      'Adjunte su grabación de voz al mismo mensaje.';

  @override
  String get aiHandoffSendIt => 'Envíelo.';

  @override
  String get aiHandoffPasteHelp =>
      'Su IA responde con un recuadro de código. Cópielo con el botón Copiar del recuadro (o copie toda la respuesta), vuelva aquí y toque Pegar la respuesta.';

  @override
  String get aiHandoffPasteManual => 'Pegarla en un cuadro';

  @override
  String get aiHandoffClipboardBlocked =>
      'No llegó nada de lo que copió; algunos navegadores lo bloquean. Pegue la respuesta en este cuadro (Ctrl+V, o mantenga presionado y elija Pegar) y toque Usar esta respuesta.';

  @override
  String get aiHandoffAnswerThere =>
      'Su IA responde allí; nada vuelve a PA MHAD. Puede hacer más preguntas en el mismo chat.';

  @override
  String get aiHandoffNeedQuestion =>
      'Primero escriba una pregunta arriba o elija una.';

  @override
  String get aiHandoffNeedDescription =>
      'Primero descríbalo arriba en pocas palabras.';

  @override
  String get learnWordsUsedHere => 'Palabras que se usan aquí';

  @override
  String get learnRelatedReading => 'Lecturas relacionadas';

  @override
  String learnShowMeaning(String term) {
    return 'Qué significa “$term”';
  }

  @override
  String get learnOpenInGlossary => 'Abrir en el glosario';

  @override
  String get educationSourceTranslated => 'Traducido del inglés';

  @override
  String get guardianNomConditionsIntroDeclaration =>
      'Si un tribunal nombra a un tutor, elija si el tutor puede revocar, suspender o terminar esta declaración. Cualquier nota que agregue es una orientación para el tribunal.';

  @override
  String exportRenewalReminderBodyNoDate(int days) {
    return 'Su directiva es válida por dos años desde el día en que la firma; más tiempo si usted no puede tomar decisiones de salud mental cuando vencería. PA MHAD no puede enviar recordatorios, así que esto guarda un archivo de calendario con dos recordatorios: $days días antes del vencimiento y el mismo día. Usted elige el día en que firma; el archivo se crea en su dispositivo y solo contiene los títulos de los recordatorios, nunca su nombre ni su directiva.';
  }

  @override
  String get calendarWhenWillYouSign => '¿Cuándo la firmará?';

  @override
  String get moreSheetRevokeADirective => 'Revocar una directiva';

  @override
  String get moreSheetRevokeDetail => 'Cancelar una que firmó y a quién avisar';

  @override
  String get progressChoiceAppBar => 'Antes de empezar';

  @override
  String get progressChoiceTitle =>
      '¿Desea conservar su progreso en este dispositivo?';

  @override
  String get progressChoiceLead =>
      'Si el navegador se cierra o el teléfono vuelve a cargar esta página, una copia guardada le permite continuar donde lo dejó.';

  @override
  String get progressChoiceYesTitle => 'Sí, protegerla con una frase de acceso';

  @override
  String progressChoiceYesBody(int minutes) {
    return 'Se guarda una copia bloqueada en este dispositivo mientras trabaja. Solo su frase de acceso la abre. Vence $minutes minutos después de que usted salga, y PA MHAD la borra la próxima vez que se abra aquí.';
  }

  @override
  String get progressChoiceNoTitle => 'No, no guardar nada';

  @override
  String get progressChoiceNoBody =>
      'No se guarda nada. Su trabajo se borra cuando cierra esta pestaña.';

  @override
  String get progressChoiceDownloadNote =>
      'En cualquier caso, puede descargar su progreso como un archivo bloqueado para terminarlo otro día.';

  @override
  String get progressLocking => 'Bloqueando…';

  @override
  String get passphraseSetupTitle => 'Elija una frase de acceso';

  @override
  String get passphraseSetupLead =>
      'Bloquea su progreso guardado, aquí y en cualquier archivo que descargue.';

  @override
  String get passphraseForgetWarning =>
      'Si la olvida, nadie podrá abrir su progreso guardado: no hay forma de recuperarla. Guárdela en un lugar seguro.';

  @override
  String get passphraseFieldLabel => 'Frase de acceso';

  @override
  String get passphraseConfirmLabel => 'Escríbala otra vez';

  @override
  String get passphraseShow => 'Mostrar la frase de acceso';

  @override
  String get passphraseHide => 'Ocultar la frase de acceso';

  @override
  String get passphraseNeeds => 'Su frase de acceso necesita:';

  @override
  String passphraseRuleMinLength(int count) {
    return 'Al menos $count caracteres';
  }

  @override
  String get passphraseRuleLowercase => 'Una letra minúscula';

  @override
  String get passphraseRuleUppercase => 'Una letra mayúscula';

  @override
  String get passphraseRuleSpecial =>
      'Un símbolo o un espacio (como ! ? # o un espacio)';

  @override
  String get passphraseRuleNotCommon => 'Que no sea una frase de acceso común';

  @override
  String get passphraseRuleMatch => 'Que las dos coincidan';

  @override
  String get passphraseRuleMet => 'cumplido';

  @override
  String get passphraseRuleNotMet => 'pendiente';

  @override
  String passphraseStrength(String level) {
    return 'Seguridad: $level';
  }

  @override
  String get passphraseStrengthWeak => 'Débil';

  @override
  String get passphraseStrengthFair => 'Regular';

  @override
  String get passphraseStrengthGood => 'Buena';

  @override
  String get passphraseStrengthStrong => 'Fuerte';

  @override
  String passphraseCrackTime(String time) {
    return 'Alguien que obtuviera su archivo bloqueado podría adivinarla en $time.';
  }

  @override
  String get crackTimeUnderAMinute => 'menos de un minuto';

  @override
  String get crackTimeMinutes => 'minutos';

  @override
  String get crackTimeHours => 'horas';

  @override
  String get crackTimeDays => 'días';

  @override
  String get crackTimeMonths => 'meses';

  @override
  String get crackTimeYears => 'años';

  @override
  String get crackTimeCenturies => 'siglos';

  @override
  String get passphraseTip =>
      'Consejo: tres o cuatro palabras sin relación entre sí, con una mayúscula y un símbolo, son fáciles de recordar y difíciles de adivinar.';

  @override
  String get passphraseSaveChoice =>
      'Permitir que el administrador de contraseñas de este navegador la guarde';

  @override
  String get passphraseSaveChoiceHelp =>
      'Solo en su propio dispositivo. Si lo deja desactivado, PA MHAD no le pide al navegador que guarde la frase de acceso en esta computadora: escríbala o péguela cada vez y, si el navegador ofrece guardarla de todos modos, no acepte.';

  @override
  String get passphraseExpiringNoManager =>
      'PA MHAD no ofrece esta frase de acceso a los administradores de contraseñas: la conservarían después de que se borre esta copia. Si su navegador ofrece guardarla de todos modos, no acepte. Un archivo que descargue también queda bloqueado con ella; al abrir ese archivo, puede permitir que el administrador de contraseñas la guarde.';

  @override
  String get passphraseLockProgress => 'Bloquear mi progreso';

  @override
  String get passphraseLockAndDownload => 'Bloquear y descargar';

  @override
  String get resumeTitle => 'Le damos la bienvenida otra vez';

  @override
  String resumeSavedAt(String time) {
    return 'Hay progreso guardado en este dispositivo a las $time. Escriba su frase de acceso para continuar.';
  }

  @override
  String resumeOpenUntil(String time) {
    return 'Se puede abrir hasta las $time.';
  }

  @override
  String get resumeUnlock => 'Desbloquear';

  @override
  String get resumeChecking => 'Comprobando…';

  @override
  String resumeWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count intentos incorrectos más borran el progreso guardado.',
      one: 'Un intento incorrecto más borra el progreso guardado.',
    );
    return 'Esa frase de acceso no funcionó. $_temp0';
  }

  @override
  String resumeErased(int count) {
    return 'Para protegerlo, el progreso guardado se borró después de $count frases de acceso incorrectas.';
  }

  @override
  String get resumeGone =>
      'El progreso guardado ya no está: venció o se borró.';

  @override
  String get resumeDelete => 'Borrarlo y empezar de nuevo';

  @override
  String get resumeDeleteConfirmTitle => '¿Borrar el progreso guardado?';

  @override
  String get resumeDeleteConfirmBody =>
      'Se borra de este dispositivo ahora. No se puede deshacer.';

  @override
  String get resumeDeleteConfirm => 'Borrarlo';

  @override
  String get resumeDeleted => 'Se borró el progreso guardado.';

  @override
  String get resumeStartOver => 'Empezar de nuevo';

  @override
  String get progressRestored => 'Su progreso guardado se recuperó.';

  @override
  String get wizardKeptLocked => 'Bloqueado en este dispositivo';

  @override
  String get moreSheetDownloadToFinishLater =>
      'Descargar para terminar después';

  @override
  String get moreSheetDownloadToFinishLaterDetail =>
      'Un archivo bloqueado que puede abrir en cualquier dispositivo';

  @override
  String get moreSheetDeleteSavedProgress => 'Borrar el progreso guardado';

  @override
  String get moreSheetDeleteSavedProgressDetail =>
      'Borrar ahora la copia bloqueada de este dispositivo';

  @override
  String get deleteSavedProgressBody =>
      'La copia bloqueada de este dispositivo se borra ahora y no se guarda nada más al cerrar esta pestaña. Su trabajo sigue abierto en esta pestaña.';

  @override
  String get progressOpenElsewhere =>
      'Esta DASM está abierta en otra pestaña. Los cambios de aquí no se están guardando.';

  @override
  String get progressRefused =>
      'Su navegador no permitió que PA MHAD guarde una copia. Descargue su progreso para conservarlo.';

  @override
  String progressDownloadWeakWarning(String time) {
    return 'Alguien que obtenga este archivo podría adivinar su frase de acceso en $time. Guarde el archivo en un lugar privado.';
  }

  @override
  String get progressDownloadedLocked =>
      'Se descargó el archivo bloqueado. Para seguir editando después, elija “Continuar desde un archivo guardado” y escriba su frase de acceso.';

  @override
  String get importLockedTitle => 'Este archivo está bloqueado';

  @override
  String get importLockedBody =>
      'Escriba la frase de acceso con la que se bloqueó.';

  @override
  String get importLockedWrong =>
      'Esa frase de acceso no funcionó. Revísela e inténtelo de nuevo.';

  @override
  String get importLockedOpen => 'Abrir';

  @override
  String importKeepCopyBody(int minutes) {
    return 'PA MHAD puede guardar una copia bloqueada en este dispositivo mientras trabaja, con la misma frase de acceso que este archivo. Vence $minutes minutos después de que usted salga.';
  }

  @override
  String get importKeepCopyYes => 'Guardar una copia bloqueada';

  @override
  String get importKeepCopyNo => 'No guardar nada';

  @override
  String wizardExitWebBody(int minutes) {
    return 'PA MHAD no conserva su progreso por mucho tiempo.\n\nSi eligió una copia bloqueada, esta queda en este dispositivo, protegida con su frase de acceso, hasta $minutes minutos después de que usted salga. De lo contrario, su trabajo se borra al cerrar esta pestaña. Para terminar otro día, descargue su progreso, o exporte o imprima su documento.';
  }

  @override
  String aiSetupYourDirectiveDataIsHeld(int minutes) {
    return '- Los datos de su directiva se quedan en su navegador: solo en esta pestaña o, si así lo eligió, en una copia bloqueada con su frase de acceso que vence $minutes minutos después de que usted salga; nunca en un servidor\n- Las funciones de IA son opcionales y la aplicación funciona sin ellas\n- Solo sale de su dispositivo el texto que usted envía expresamente por el chat de IA o Sugerencia de IA\n- Esta aplicación no es un servicio médico ni legal\n- Esta aplicación no cumple con HIPAA';
  }

  @override
  String privacyPolicyYourDirectiveDataIsNot(int minutes) {
    return 'Los datos de su directiva NO se transmiten al desarrollador de la aplicación ni a ningún tercero para su almacenamiento.\n\nEsta es una aplicación web: sus datos se guardan en la pestaña de su navegador. Al empezar, usted elige si desea conservar una copia en este dispositivo. Si lo hace, la copia queda bloqueada con una frase de acceso que solo usted conoce (cifrado AES-256) y vence $minutes minutos después de que usted salga; una copia vencida se borra la próxima vez que se abra la aplicación en este navegador. Si no lo hace, su trabajo se borra al cerrar la pestaña. No se escribe nada en un servidor. Descargue su progreso, o exporte o imprima su directiva, para conservar una copia.';
  }

  @override
  String webLandingNoAccountNoCloudIf(int minutes) {
    return 'Sin cuenta ni nube. Al empezar, usted elige: conservar una copia en este dispositivo, bloqueada con su frase de acceso, hasta $minutes minutos después de salir, o no conservar nada al cerrar la pestaña. Para conservar su trabajo más tiempo, descárguelo.';
  }

  @override
  String legalSheetIfYouCloseTheTab(int minutes) {
    return '; nunca se envía a un servidor. Si eligió una copia bloqueada, esta queda en este dispositivo, protegida con su frase de acceso, hasta $minutes minutos después de que usted salga; de lo contrario, se borra al cerrar la pestaña. Exporte o imprima para conservar una copia. Esta aplicación ';
  }

  @override
  String disclaimerYouWorkAnonymouslyInThis(int minutes) {
    return 'Trabaja de forma anónima: sin cuenta, sin nube, sin rastreo. Al empezar, usted elige si desea conservar una copia en este dispositivo, bloqueada con su frase de acceso (vence $minutes minutos después de que usted salga), o no conservar nada al cerrar la pestaña.';
  }

  @override
  String aiHandoffExtend(int minutes) {
    return 'Ampliar $minutes min';
  }
}
