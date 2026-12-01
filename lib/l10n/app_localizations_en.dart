// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navLearn => 'Learn';

  @override
  String get navAsk => 'Ask';

  @override
  String get navSettings => 'Settings';

  @override
  String get navMore => 'More';

  @override
  String get navAutofill => 'Autofill';

  @override
  String get navAiAssistant => 'AI assistant';

  @override
  String get navDownloadPrint => 'Download & print';

  @override
  String get badgeAiReady => 'READY';

  @override
  String get badgeAiSetUp => 'SET UP';

  @override
  String get home => 'Home';

  @override
  String get education => 'Education';

  @override
  String get assistant => 'Assistant';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get done => 'Done';

  @override
  String get delete => 'Delete';

  @override
  String get close => 'Close';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Retry';

  @override
  String get bootErrorTitle => 'The app couldn’t start';

  @override
  String bootErrorBody(Object error) {
    return 'Something needed at startup failed to load. Your saved data has not been changed.\n\n$error';
  }

  @override
  String get required => 'Required';

  @override
  String get personalInfo => 'Personal information';

  @override
  String get fullName => 'Full name';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get address => 'Address';

  @override
  String get city => 'City';

  @override
  String get state => 'State';

  @override
  String get phone => 'Phone number';

  @override
  String get effectiveCondition => 'Effective condition';

  @override
  String get medications => 'Medications';

  @override
  String get drugTrials => 'Drug Trials';

  @override
  String get additionalInstructions => 'Additional instructions';

  @override
  String get alternateAgent => 'Alternate agent';

  @override
  String get agentAuthority => 'Agent authority & limits';

  @override
  String get guardianNomination => 'Guardian nomination';

  @override
  String get review => 'Review';

  @override
  String get draft => 'Draft';

  @override
  String get complete => 'Complete';

  @override
  String get expired => 'Expired';

  @override
  String get revoked => 'Revoked';

  @override
  String get saveAndExit => 'Save & exit';

  @override
  String get previewPdf => 'Preview PDF';

  @override
  String get importFromDocument => 'Import from Document';

  @override
  String stepNOfTotal(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String percentComplete(int percent) {
    return '$percent% complete';
  }

  @override
  String lastEdited(String date) {
    return 'Last edited $date';
  }

  @override
  String nSections(int filled, int total) {
    return '$filled of $total sections';
  }

  @override
  String get procResearchEctLabel => 'Electroconvulsive therapy (ECT)';

  @override
  String get procResearchExperimentalLabel => 'Experimental studies';

  @override
  String get procResearchWhyTheseThree =>
      'Why these three? PA Act 194 specifically calls out ECT, experimental studies, and drug trials as requiring documented consent. Other treatments fall under your general preferences.';

  @override
  String get procResearchAgentAuthority =>
      'Agent authority for these three: your agent cannot consent to ECT, experimental studies, or drug trials on your behalf unless you expressly grant that power below. Without an express grant, only you can consent — or these will not be available during incapacity.';

  @override
  String get procResearchNeverAuthorizedTitle =>
      'Never authorized under PA Act 194';

  @override
  String get procResearchNeverAuthorizedBody =>
      'By statute (20 Pa.C.S. § 5836(b)), this directive can never convey the power to consent to the following — no clause in this document and no decision by your agent can authorize them:';

  @override
  String get procResearchPsychosurgery =>
      'Psychosurgery (brain surgery meant to change mood or behavior)';

  @override
  String get procResearchParentalRights => 'Termination of parental rights';

  @override
  String get signScreenPreparing => 'Preparing signing packet';

  @override
  String get signScreenBackToReview => 'Back to review';

  @override
  String get executionHelpText =>
      'Per 20 Pa.C.S. § 5822 / § 5832, a Mental Health Advance Directive must be dated and signed by you and witnessed by two people aged 18 or older, who should be there when you sign. The app can’t witness it for you — this step walks you through what to do.';

  @override
  String get executionFinalStepLabel => 'Final step · on paper';

  @override
  String get executionHeading => 'Make it legal — with a pen.';

  @override
  String get executionIntro =>
      'Pennsylvania law requires your signature and two witnesses. Signing a printed copy is the safe way to do it — we can’t witness it for you, but here’s exactly what to do.';

  @override
  String get executionWhyNotAppLead => 'Why not sign in the app? ';

  @override
  String get executionWhyNotAppBody =>
      'Under Act 194 you sign and date the directive, and two adult witnesses sign it too. Signing the ';

  @override
  String get executionSamePaperDocument => 'same paper document';

  @override
  String get executionWhyNotAppTail =>
      ', together, is the surest way to have it accepted — this app doesn’t do electronic signatures.';

  @override
  String get executionAnyFormValid =>
      'You don’t have to use a specific form. Pennsylvania’s official forms are recommended, not required — what makes your directive valid is its content and being signed and witnessed correctly. If a facility hands you a different form, this one still counts.';

  @override
  String get executionStep1Title => 'Print the packet';

  @override
  String get executionStep1Body =>
      'Print the PDF we just made. It already has signature lines for you and two witnesses.';

  @override
  String get executionStep2Title => 'Gather two adult witnesses';

  @override
  String get executionStep2Body =>
      'Both must be 18 or older and in the room with you when you sign. (Who can’t witness is below.)';

  @override
  String get executionStep3Title => 'Everyone signs, same place, same time';

  @override
  String get executionStep3Body =>
      'Sign and date the witness page in front of both witnesses. They sign right after you, while you watch.';

  @override
  String get executionWitnessLead => 'A witness ';

  @override
  String get executionWitnessCannot => 'cannot';

  @override
  String get executionWitnessRest =>
      ' be your agent (or, to be safe, your alternate agent) or the person who signs on your behalf, and must be 18 or older.';

  @override
  String get executionInYourPacket => 'In your packet';

  @override
  String get executionPacketMhadTitle => 'Your completed directive';

  @override
  String get executionPacketMhadSub => 'PDF · PA Act 194 format';

  @override
  String get executionPacketSignatureTitle => 'Signature & witness page';

  @override
  String get executionPacketSignatureSub =>
      'Pre-filled with your name and the date lines';

  @override
  String get executionPacketWitnessTitle => 'Witness eligibility guide';

  @override
  String get executionPacketWitnessSub => 'One page — who can and can’t sign';

  @override
  String get executionPacketAfterTitle => 'What to do after signing';

  @override
  String get executionPacketAfterSub =>
      'Who to give copies to, how to distribute';

  @override
  String get executionPreviewPacket => 'Preview & open packet';

  @override
  String get executionNotYetValid =>
      'NOT YET VALID · BECOMES LEGAL ONCE YOU SIGN AND DATE IT IN FRONT OF 2 ADULT WITNESSES WHO ALSO SIGN';

  @override
  String get reviewStepNotProvidedYet => 'Not provided yet';

  @override
  String get reviewStepNoInfoEntered => 'No information entered';

  @override
  String reviewStepA11yNoInfo(String label) {
    return '$label. No information entered.';
  }

  @override
  String get reviewStepPrimaryAgent => 'Primary agent';

  @override
  String get reviewStepMedicalDiagnoses => 'Medical diagnoses';

  @override
  String get reviewStepName => 'Name';

  @override
  String get reviewStepPhone => 'Phone';

  @override
  String get reviewStepRelationship => 'Relationship';

  @override
  String get reviewStepTreatmentFacility => 'Treatment facility';

  @override
  String get reviewStepMedicationConsent => 'Medication consent';

  @override
  String get reviewStepAllergies => 'Allergies';

  @override
  String get reviewStepNeverGive => 'Never give';

  @override
  String get reviewStepWithLimits => 'With limits';

  @override
  String get reviewStepPreferred => 'Preferred';

  @override
  String get reviewStepEctConsent => 'ECT consent';

  @override
  String get reviewStepDrugTrials => 'Drug trials';

  @override
  String get reviewValueAgentAuthorized => 'My agent is authorized';

  @override
  String get reviewValueAgentNotAuthorized => 'My agent is not authorized';

  @override
  String get reviewStepActivities => 'Activities';

  @override
  String get reviewStepDietary => 'Dietary';

  @override
  String get reviewStepReligious => 'Religious';

  @override
  String get reviewStepChildren => 'Children';

  @override
  String get reviewStepRecordsDisclosure => 'Records disclosure';

  @override
  String get reviewStepPetCare => 'Pet care';

  @override
  String get reviewStepOther => 'Other';

  @override
  String reviewStepWhoPhone(String who) {
    return '$who’s phone number';
  }

  @override
  String reviewStepWhoAddress(String who) {
    return '$who’s address';
  }

  @override
  String get reviewStepYourPrimaryAgent => 'your primary agent';

  @override
  String get reviewStepYourAlternateAgent => 'your alternate agent';

  @override
  String get reviewStepYourGuardianNominee => 'your guardian nominee';

  @override
  String get reviewStepOneSectionNeedsAttention =>
      '1 section still needs your attention before signing.';

  @override
  String reviewStepSectionsNeedAttention(int count) {
    return '$count sections still need your attention before signing.';
  }

  @override
  String get reviewStepAllGood =>
      'Everything looks good. All sections reviewed.';

  @override
  String reviewStepOptionalGather(String items) {
    return 'Optional, but worth gathering before you sign: $items. They help your care team reach the people you named — you can still sign without them.';
  }

  @override
  String get reviewStepAtAGlance => 'Your directive at a glance';

  @override
  String get reviewStepOptionalCheck => 'Optional check';

  @override
  String get reviewStepRunConsistencyCheck => 'Run a consistency check';

  @override
  String get reviewStepConsistencyCheckHelp =>
      'Scans your answers for cross-step contradictions (e.g. an agent-consent that conflicts with an avoid list), and — if the AI is set up — adds an optional AI review of gaps to double-check. Optional; you can sign without it.';

  @override
  String get reviewStepReadyToSign => 'Ready to sign?';

  @override
  String get reviewStepReadyToSignBody =>
      'Review all sections above. When satisfied, tap Preview to continue to signing and dating the directive.';

  @override
  String get reviewStepProvidersMustComply => 'Providers must comply ';

  @override
  String get reviewStepProvidersMustComplyBody =>
      'with your directive under PA Act 194 (20 Pa.C.S. §§ 5804, 5842). A provider may decline an instruction only if it is against accepted clinical practice and medical standards, the treatment is unavailable, or the provider’s own policies prevent it — and then must tell you or your agent, record why, and try to transfer you to a provider who will comply.';

  @override
  String get wizardProgressSaved => 'Progress saved';

  @override
  String get wizardUnableToLoad => 'Unable to load this directive.';

  @override
  String get wizardBackToHome => 'Back to home';

  @override
  String get wizardDirectiveNotFound => 'Directive not found.';

  @override
  String get wizardPreview => 'Preview';

  @override
  String get wizardContinue => 'Continue';

  @override
  String get wizardSaved => 'Saved';

  @override
  String get wizardIncompletePrivate =>
      'Some fields are incomplete — you can come back to finish later.';

  @override
  String get wizardIncompletePublic =>
      'Some fields are incomplete — you can fill them in before you finish.';

  @override
  String get wizardExitWithoutSaving => 'Exit Without Saving?';

  @override
  String get wizardExitPublicBody =>
      'You are in Public Mode — your data is stored in memory only and will be lost when the app closes.\n\nExport or print your document before leaving. To save across sessions, use Private Mode instead.';

  @override
  String get wizardStay => 'Stay';

  @override
  String get wizardExit => 'Exit';

  @override
  String get wizardSaveExitBody =>
      'Your progress on this step will be saved. You can return to continue later.';

  @override
  String get wizardYourDirective => 'YOUR DIRECTIVE';

  @override
  String personalInfoStepReuseDetails(String name) {
    return 'Reuse your details from $name?';
  }

  @override
  String get personalInfoStepCopy => 'Copy';

  @override
  String get personalInfoStepZipFirst => 'Enter a 5-digit ZIP first.';

  @override
  String personalInfoStepCountyName(String county) {
    return '$county County';
  }

  @override
  String personalInfoStepFilled(String filled) {
    return 'Filled: $filled';
  }

  @override
  String get personalInfoStepDateFormat => 'Use MM/DD/YYYY format';

  @override
  String get personalInfoStepInvalidDate => 'Invalid date';

  @override
  String get personalInfoStepDobFuture =>
      'Date of birth can’t be in the future';

  @override
  String get personalInfoStepMustBeAdult =>
      'Must be 18 or older (or an emancipated minor) to create a directive';

  @override
  String get personalInfoStepSelectDob => 'Select your date of birth';

  @override
  String get personalInfoStepHelp =>
      'Provide your legal name as it appears on official documents. You must be 18 years of age or older, or an emancipated minor, to create a Mental Health Advance Directive under PA Act 194 of 2004.';

  @override
  String get personalInfoStepFullLegalName => 'Full legal name *';

  @override
  String get personalInfoStepFullLegalNameHelper =>
      'Use your full legal name as it appears on official ID';

  @override
  String get personalInfoStepDobLabel => 'Date of birth *';

  @override
  String get personalInfoStepDobHelper =>
      'Used to verify your identity on the directive';

  @override
  String get personalInfoStepPickDate => 'Pick date';

  @override
  String get personalInfoStepStreetAddress => 'Street address';

  @override
  String get personalInfoStepStreetAddressHelper =>
      'Your current residential address';

  @override
  String get personalInfoStepAddress2 => 'Apt, suite, unit, etc.';

  @override
  String get personalInfoStepCounty => 'County';

  @override
  String get personalInfoStepZip => 'ZIP';

  @override
  String get personalInfoStepZipHint => '12345';

  @override
  String get personalInfoStepZipHelper =>
      'Tap the icon to fill city, county & state';

  @override
  String get personalInfoStepZipTooltip => 'Fill city, county & state from ZIP';

  @override
  String get personalInfoStepPhoneInvalid =>
      'Enter a valid 10-digit phone number';

  @override
  String get peopleTrustPrimaryAgent => 'PRIMARY AGENT';

  @override
  String get peopleTrustAlternateAgent => 'ALTERNATE AGENT';

  @override
  String get peopleTrustWhatCanTheyDecide => 'What can they decide?';

  @override
  String get peopleTrustAuthorityIntro =>
      'Limit or expand your agent’s authority. Default is broad authority.';

  @override
  String get peopleTrustLegendAgentDecides => '“Agent decides”';

  @override
  String get peopleTrustLegendGrants => ' grants the power; ';

  @override
  String get peopleTrustLegendNo => '“No”';

  @override
  String get peopleTrustLegendWithholds => ' withholds it entirely; ';

  @override
  String get peopleTrustLegendIf => '“If…”';

  @override
  String get peopleTrustLegendCondition =>
      ' lets you add a condition in your own words.';

  @override
  String get peopleTrustAddSomeone => 'Add someone';

  @override
  String get peopleTrustOptional => 'Optional';

  @override
  String get peopleTrustContactPicker => 'Contact picker';

  @override
  String get peopleTrustPhoneOnFile => 'Phone on file';

  @override
  String get agentDesigHelp =>
      'Your agent must be 18 or older. Under PA Act 194, they cannot be your mental health care provider or an employee of a mental health care facility or residential facility where you receive care — unless they are related to you. Choose someone you trust to honor your wishes.';

  @override
  String get agentDesigTitle => 'Primary agent designation';

  @override
  String get agentDesigAgentDefinition =>
      'An agent (healthcare proxy) is someone you choose to make mental health care decisions on your behalf when you cannot.';

  @override
  String get agentDesigSpouseNote =>
      'Note: Under PA Act 194 §5838, if you designate your spouse as your agent, that designation is automatically revoked if either spouse files for divorce, unless you state otherwise in this directive.';

  @override
  String get altAgentHelp =>
      'Your agent must be 18 or older. Unless related to you by blood, marriage or adoption, they can’t be your doctor or other mental health care provider, an employee of one, or an owner, operator or employee of a residential facility where you receive care. Choose someone you trust to honor your wishes.';

  @override
  String get altAgentTitle => 'Alternate agent designation';

  @override
  String get altAgentActsIf =>
      'Your alternate agent acts if your primary agent is unable or unwilling to serve.';

  @override
  String get altAgentSameAuthority =>
      'The alternate agent has the same authority as the primary agent but only steps in when the primary agent cannot act.';

  @override
  String get altAgentNotRequired =>
      'You are not required to designate an alternate agent.';

  @override
  String get agentAuthHelp =>
      'Consider carefully before restricting your agent’s authority. Broad authority gives your agent flexibility to respond to situations you may not anticipate.';

  @override
  String get agentAuthIntro =>
      'By default your agent has broad authority to make mental health treatment decisions. You may restrict this authority here.';

  @override
  String get agentAuthScopeTitle =>
      'Important: scope of authority (20 Pa.C.S. § 5836)';

  @override
  String get agentAuthScopeBody =>
      'The checkbox below applies ONLY to general psychiatric medications.\n\nIt does NOT cover:\n  • Electroconvulsive therapy (ECT)\n  • Experimental studies or procedures\n  • Clinical drug trials\n\nYour consent choices for ECT, experimental studies, and drug trials are set on their dedicated pages earlier in this form. Under PA Act 194, your agent CANNOT override those decisions — they are binding regardless of agent authority.';

  @override
  String get agentAuthStandardLead => 'The standard your agent must follow: ';

  @override
  String get agentAuthStandardBody =>
      'under § 5836(d), your agent is legally bound to make the decision you would make if you were competent, guided by what you write in this directive and any clear prior instructions, after consulting with providers. The more you fill in, the closer their decisions can match yours.';

  @override
  String get agentAuthMedication => 'Agent may consent to medication';

  @override
  String get agentAuthMedicationSub =>
      'General psychiatric medications only — does not include ECT';

  @override
  String get agentAuthExamplesField => 'Agent limitations';

  @override
  String get agentAuthExample1 =>
      'My agent may not consent to electroconvulsive therapy (ECT) under any circumstances.';

  @override
  String get agentAuthExample2 =>
      'My agent should consult with my therapist, Dr. Smith, before agreeing to any changes in my medication regimen.';

  @override
  String get agentAuthLimitationsLabel => 'Other limits or instructions';

  @override
  String get guardianNomNoPreference => 'No preference';

  @override
  String get guardianNomNoPreferenceHint =>
      'Let the court decide who to appoint.';

  @override
  String get guardianNomSameAsPrimary => 'Same as my primary agent';

  @override
  String get guardianNomSameAsPrimaryHint =>
      'The simplest path. The court must follow your nomination unless there’s good cause not to.';

  @override
  String get guardianNomSameAsAlternate => 'Same as my alternate agent';

  @override
  String get guardianNomSameAsAlternateHint =>
      'Use this if your alternate would be a better fit for a longer-term guardianship role.';

  @override
  String get guardianNomDifferent => 'Someone different';

  @override
  String get guardianNomDifferentHint =>
      'Choose another person — e.g. an attorney, sibling, or close friend not already named.';

  @override
  String get guardianNomHelp =>
      'If a court ever appoints a guardian, it must follow your most recent nomination, except for good cause or disqualification.';

  @override
  String get guardianNomOptionalIntro =>
      'This section is optional. You may nominate a guardian in case a court ever needs to appoint one for you.';

  @override
  String get guardianNomGuardianVsAgent =>
      'A guardian is different from your agent. A guardian is appointed by a court during formal incapacity proceedings. This nomination tells the court who you prefer.';

  @override
  String get guardianNomPreferredGuardian => 'Preferred guardian';

  @override
  String get guardianNomPickWhatFits =>
      'Pick what fits. The court must follow your nomination unless there’s good cause not to or the person is disqualified.';

  @override
  String get guardianNomNomineeFullName => 'Nominee full name';

  @override
  String get guardianNomRelationshipToYou => 'Relationship to you';

  @override
  String get guardianNomConditionsTitle => 'Conditions on the guardianship';

  @override
  String get guardianNomConditionsIntro =>
      'If a court appoints a guardian, choose whether the guardian may revoke, suspend or end this directive — unless you allow it, the court gives preference to your agent continuing to decide. Any other conditions you add are guidance for the court.';

  @override
  String get guardianNomCanOverride => 'Can override this directive';

  @override
  String get guardianNomCanOverrideSub => 'Revoke, suspend, or terminate it.';

  @override
  String get guardianNomCanOverrideHint =>
      'Any limits on overriding this directive? (optional)';

  @override
  String diagnosesAlreadyAdded(String name) {
    return '$name is already added';
  }

  @override
  String get diagnosesSearchHint => 'Search a condition…';

  @override
  String get diagnosesClearSearch => 'Clear search';

  @override
  String get diagnosesHelpText =>
      'Search for your psychiatric and medical diagnoses using ICD-10 codes. These are the official medical classification codes used by healthcare providers. Adding your diagnoses helps your care team and agent understand your conditions.\n\nPsychiatric diagnoses (F-codes) and medical diagnoses are shown in separate sections.\n\nThis lookup is free and uses the NIH Clinical Tables Service — no AI tokens are used.';

  @override
  String get diagnosesPsychiatric => 'Psychiatric';

  @override
  String get diagnosesMedical => 'Medical';

  @override
  String get diagnosesEmptyTitle => 'No diagnoses added yet';

  @override
  String get diagnosesEmptyBody =>
      'Use the search above to find and add your diagnoses.';

  @override
  String diagnosesAddedOne(int count) {
    return 'Added · $count condition';
  }

  @override
  String diagnosesAddedMany(int count) {
    return 'Added · $count conditions';
  }

  @override
  String diagnosesPsychiatricCount(int count) {
    return 'Psychiatric ($count)';
  }

  @override
  String diagnosesMedicalCount(int count) {
    return 'Medical ($count)';
  }

  @override
  String get diagnosesDoctorSection => 'Primary care doctor · optional';

  @override
  String get diagnosesDoctorName => 'Doctor name';

  @override
  String get diagnosesDoctorNameHint => 'Search by name…';

  @override
  String get diagnosesNpiNote =>
      'Provider names from the NPI registry (NIH Clinical Tables). Verify details before relying on them.';

  @override
  String get diagnosesSpecialty => 'Specialty';

  @override
  String get diagnosesDescribeSemantics =>
      'Describe a condition to find its official name';

  @override
  String get diagnosesDescribeLead => 'Don’t know the official name? ';

  @override
  String get diagnosesDescribeBold => 'Describe how it shows up for you';

  @override
  String get diagnosesDescribeTail =>
      ' and I’ll suggest the closest ICD-10 code for you to confirm.';

  @override
  String get diagnosesTry => 'Try →';

  @override
  String get diagnosesFooter =>
      'You’re not required to list anything. Anything you list goes to whoever you give a copy of your directive to.';

  @override
  String diagnosesAddedName(String name) {
    return 'Added “$name”';
  }

  @override
  String diagnosesAlreadyAddedQuoted(String name) {
    return '“$name” is already added';
  }

  @override
  String get diagnosesDescribeTitle => 'Describe what you experience';

  @override
  String get diagnosesDescribeIntro =>
      'In your own words — symptoms, how it affects you, when it happens. We’ll suggest possible conditions and confirm each against the ICD-10 registry. These are suggestions to review, not a diagnosis.';

  @override
  String get diagnosesDescribeHint =>
      'e.g. long stretches where I feel hopeless and can’t get out of bed';

  @override
  String get diagnosesFinding => 'Finding…';

  @override
  String get diagnosesFindMatches => 'Find matches';

  @override
  String get diagnosesNoMatches =>
      'No close matches. Try adding more detail, or use the search box on the page if you know part of the name.';

  @override
  String get diagnosesSuggestionsNote =>
      'Suggestions only — confirm with your records or your doctor. Codes from NIH Clinical Tables (ICD-10-CM).';

  @override
  String get allergiesKindDrug => 'Drug';

  @override
  String get allergiesKindFood => 'Food';

  @override
  String get allergiesKindMaterial => 'Material';

  @override
  String get allergiesSearchDrugHint => 'Drug or class…';

  @override
  String get allergiesSearchFoodHint => 'Search food allergens…';

  @override
  String get allergiesSearchMaterialHint => 'Search material allergens…';

  @override
  String get allergiesSearchOtherHint => 'Search other allergens…';

  @override
  String allergiesAddedToNeverWant(String name) {
    return 'Added $name to “Medications I never want”.';
  }

  @override
  String get allergiesCodeSevere => 'SEVERE';

  @override
  String get allergiesCodeModerate => 'MOD';

  @override
  String get allergiesCodeMild => 'MILD';

  @override
  String get allergiesHelpText =>
      'List drug allergies, sensitivities, and past adverse reactions. ER staff check this section first. Severity = Mild / Moderate / Severe. Allergies and the “Medications I never want” list are separate sections — add a medication you refuse there yourself.';

  @override
  String get allergiesAddSection => 'Add an allergy';

  @override
  String get allergiesSourceRxTerms => 'RxTerms · NLM clinical tables';

  @override
  String get allergiesSourceIcd => 'ICD-10-CM · NLM clinical tables';

  @override
  String get allergiesSourceNote =>
      'Drug allergies search RxTerms. Food, material & other allergies search ICD-10 (e.g. Z91.01 food allergy, T78.4 unspecified allergy).';

  @override
  String get allergiesSeveritySection => 'Severity & reaction';

  @override
  String get allergiesHowSerious => 'How serious is it?';

  @override
  String get allergiesWhatHappens => 'What happens';

  @override
  String get allergiesReactionsHint => 'e.g. Hives, Swelling, Throat closing';

  @override
  String get allergiesNotesLabel => 'Other notes (optional)';

  @override
  String get allergiesNotesHint => 'e.g. I carry an epinephrine pen';

  @override
  String get allergiesAddButton => 'Add allergy';

  @override
  String allergiesAddedOne(int count) {
    return 'Added · $count allergy';
  }

  @override
  String allergiesAddedMany(int count) {
    return 'Added · $count allergies';
  }

  @override
  String allergiesMatches(int count) {
    return '$count matches';
  }

  @override
  String get allergiesSeverityMild => 'Mild';

  @override
  String get allergiesSeverityMildDesc => 'rash, mild GI';

  @override
  String get allergiesSeverityModerate => 'Moderate';

  @override
  String get allergiesSeverityModerateDesc => 'hives, swelling';

  @override
  String get allergiesSeveritySevere => 'Severe';

  @override
  String get allergiesSeveritySevereDesc => 'anaphylaxis · ER';

  @override
  String allergiesSeveritySemantics(String label) {
    return '$label severity';
  }

  @override
  String medsStepMaxPerCategory(int max) {
    return 'Maximum $max medications per category';
  }

  @override
  String get medsStepHelpText =>
      'List medications by name. Your preferences apply to generic, brand name, and trade name equivalents unless you specify otherwise in the notes — to request brand-name only, note it in the reason field.\n\nNarrow Therapeutic Index (NTI) drugs — ones with only a small safety margin between a helpful dose and a harmful one, like lithium and carbamazepine — have special generic-substitution rules under Pennsylvania’s Generic Equivalent Drug Law. These are marked with an “NTI” badge when you search.';

  @override
  String get medsStepHeadsUpLead => 'Heads up — ';

  @override
  String get medsStepHeadsUpBody =>
      'your refusal of a medication and any limits you set on its use must be followed by your providers (except in the narrow cases in § 5804, when they must try to transfer you), but ';

  @override
  String get medsStepHeadsUpBold =>
      'specific dosage instructions are not binding';

  @override
  String get medsStepHeadsUpTail => ' on the physician — they choose the dose.';

  @override
  String get medsStepAgentDecides =>
      'I have designated an agent to make decisions about my medications';

  @override
  String get medsConsentTitle => 'Consent to medications';

  @override
  String get medsConsentYes =>
      'I consent to the medications that my treating physician recommends.';

  @override
  String get medsConsentYesDescription =>
      'Any exceptions, limits and preferences you list below go with it.';

  @override
  String get medsConsentAgentDescription =>
      'Your agent makes medication decisions for you.';

  @override
  String get medsConsentNo => 'I do not consent to the use of any medications.';

  @override
  String get medsConsentNoDescription =>
      'Your directive says no to all medications.';

  @override
  String get medsConsentConditional => 'I consent under these conditions';

  @override
  String get medsStepCurrentTitle => 'Medications I am currently taking';

  @override
  String get medsStepCurrentSubtitle =>
      'For your care team’s reference — not a preference';

  @override
  String get medsStepNeverTitle => 'Medications I NEVER want';

  @override
  String get medsStepNeverSubtitle =>
      'These medications should not be administered';

  @override
  String get medsStepLimitTitle => 'Medications with limitations';

  @override
  String get medsStepLimitSubtitle => 'May be given but with restrictions';

  @override
  String get medsStepPreferredTitle => 'Preferred medications';

  @override
  String get medsStepPreferredSubtitle =>
      'Medications that have worked well for you';

  @override
  String get medsStepSideEffectsTitle => 'Side effects you may be experiencing';

  @override
  String get medsStepSideEffectsBody =>
      'For the medications you take now, read the official FDA side effects and interactions — no AI needed. With the optional AI assistant you also get a short checklist to tick, so your care team knows what affects your daily activities. Not medical advice.';

  @override
  String medsStepNtiNote(String note) {
    return 'Narrow therapeutic index drug — $note. Pennsylvania law bars generic substitution for these; note any monitoring needs below. (Informational, not medical advice.)';
  }

  @override
  String get medNtiNoteBipolar =>
      'Bipolar disorder — blood level monitoring required';

  @override
  String get medNtiNoteBipolarSeizures =>
      'Bipolar/seizures — blood level monitoring required';

  @override
  String get medNtiNoteSeizures => 'Seizures — blood level monitoring required';

  @override
  String get medNtiNoteBloodThinner =>
      'Blood thinner — commonly co-prescribed, strict monitoring';

  @override
  String get medNtiNoteRespiratory =>
      'Respiratory — commonly co-prescribed, strict monitoring';

  @override
  String get medNtiNoteThyroid =>
      'Thyroid — commonly co-prescribed with lithium';

  @override
  String get medsStepDosageLabel => 'Dosage';

  @override
  String get medsStepDosageHint => 'e.g. 20 mg twice daily';

  @override
  String get medsStepReasonLabel => 'Reason / notes';

  @override
  String medsStepLearnAbout(String name) {
    return 'Learn about $name';
  }

  @override
  String get medsStepMedlineInfo => 'Plain-language info (MedlinePlus)';

  @override
  String get medsStepFdaInfo =>
      'Official FDA label (side effects & interactions)';

  @override
  String get medsStepRemoveDefault => 'Remove medication';

  @override
  String removeNamed(String name) {
    return 'Remove $name';
  }

  @override
  String medsStepAddToList(String title) {
    return 'Add medication to $title list';
  }

  @override
  String get medsStepAddButton => 'Add medication';

  @override
  String get facilityRoommateWomen => 'Women';

  @override
  String get facilityRoommateMen => 'Men';

  @override
  String get facilityRoommateSameAsIdentity => 'Same as my gender identity';

  @override
  String get facilityRoommateSpecify => 'Let me specify';

  @override
  String get facilityHelpText =>
      'You may specify treatment facilities you prefer or want to avoid. These preferences guide your agent and treatment providers but may not always be possible to honor. Both sections are optional.';

  @override
  String get facilityNoPreferenceBanner =>
      'Leave both sections empty if you have no preference. Your directive will indicate “No Preference” for treatment facilities.';

  @override
  String get facilityPreferredTitle => 'Preferred facilities';

  @override
  String get facilityPreferredSubtitle =>
      'Facilities where you would prefer to be treated';

  @override
  String get facilityAvoidTitle => 'Facilities to avoid';

  @override
  String get facilityAvoidSubtitle =>
      'Facilities where you do not want to be treated';

  @override
  String get facilityOtherRoomPrefsLabel => 'Other room preferences';

  @override
  String get facilityOtherRoomPrefsHint =>
      'Anything else about your room or surroundings — e.g. low lighting, near a window, away from loud areas…';

  @override
  String get facilityRoomSingle => 'Single room';

  @override
  String get facilityRoomWindow => 'Window if possible';

  @override
  String get facilityRoomQuietFloor => 'Quiet floor';

  @override
  String get facilityRoomSameGender => 'Same-gender roommate';

  @override
  String get facilityRoomNoRoommate => 'No roommate';

  @override
  String get facilityRoomTransAffirming => 'Trans-affirming staff';

  @override
  String get facilityRoomLowStimulation => 'Low-stimulation unit';

  @override
  String get facilityRoomPrefsTitle => 'Room preferences';

  @override
  String get facilityRoomPrefsSubtitle =>
      'Optional — guides staff if a choice is available.';

  @override
  String get facilityRoommateMatchPrompt =>
      'For “same-gender roommate”, match me with:';

  @override
  String get facilityMatchMeWithLabel => 'Match me with';

  @override
  String get facilityMatchMeWithHint =>
      'Describe your roommate-matching preference';

  @override
  String get facilityNameLabel => 'Facility name';

  @override
  String get facilityNameHint => 'Type to search facilities';

  @override
  String get facilityLocationLabel => 'Location (optional)';

  @override
  String get facilityLocationHint => 'e.g., 123 Main St, Philadelphia, PA';

  @override
  String get facilityRemoveTooltip => 'Remove facility';

  @override
  String facilityAddToSemantics(String title) {
    return 'Add facility to $title';
  }

  @override
  String get facilityAddButton => 'Add facility';

  @override
  String get facilityNpiAttribution =>
      'Facility names from the NPI registry (NIH Clinical Tables). Verify details before relying on them.';

  @override
  String get addlInstrHelpText =>
      'These sections are all optional. Use them to give guidance to your agent and treatment team beyond the basic preferences above.';

  @override
  String get addlInstrExample1 =>
      'I find listening to calming music and going for walks helpful during periods of distress. Please allow me access to my personal music player.';

  @override
  String get addlInstrExample2 =>
      'I am vegetarian for religious reasons. Please ensure my dietary needs are respected during any inpatient stay. I would also like access to a chaplain or spiritual advisor.';

  @override
  String get addlInstrExample3 =>
      'Please notify my sister, Jane Doe, if I am admitted. Do not contact my ex-spouse under any circumstances. My therapist, Dr. Smith, should be informed of any treatment changes.';

  @override
  String get addlInstrActivitiesTitle => 'Activities & environment';

  @override
  String get addlInstrActivitiesHint =>
      'Preferences about daily activities, environment, restraints, seclusion';

  @override
  String get addlInstrActivitiesDescription =>
      'Describe activities that help you feel better (e.g., walking, reading, music) and your preferences about your physical environment during treatment. You can also state whether you consent to or refuse the use of restraints (being physically held or strapped down, or given medication to restrict your movement or behavior — a “chemical restraint”) or seclusion (being confined alone in a room).';

  @override
  String get addlInstrCrisisHint =>
      'What helps or doesn’t help during a crisis';

  @override
  String get addlInstrCrisisDescription =>
      'Based on your past experience, describe what helps you during a mental health crisis and what makes things worse. This helps your treatment team respond in the way that works best for you.';

  @override
  String get addlInstrDeescTitle => 'De-escalation techniques';

  @override
  String get addlInstrDeescHint =>
      'e.g., music, deep breathing, quiet room, weighted blanket';

  @override
  String get addlInstrDeescDescription =>
      'List specific techniques or strategies that help calm you when you are distressed. Examples include listening to music, deep breathing, being in a quiet room, using a weighted blanket, speaking with a specific person, or going for a walk.';

  @override
  String get addlInstrTriggersTitle => 'Potential crisis triggers';

  @override
  String get addlInstrTriggersHint =>
      'e.g., loud environments, specific topics, being alone';

  @override
  String get addlInstrTriggersDescription =>
      'Identify situations, environments, or topics that may trigger or worsen a crisis for you. This helps your treatment team avoid these triggers. Examples: loud environments, being touched without permission, certain conversation topics, being left alone, or specific people.';

  @override
  String get addlInstrHealthHistoryHint =>
      'Relevant mental health history, diagnoses, hospitalizations';

  @override
  String get addlInstrHealthHistoryDescription =>
      'Summarize your relevant mental health history, including past diagnoses, hospitalizations, and treatments that worked well or did not work. This gives your treatment team context about your care history.';

  @override
  String get addlInstrDietaryTitle => 'Dietary preferences';

  @override
  String get addlInstrDietaryHint =>
      'Food restrictions, preferences, religious dietary laws';

  @override
  String get addlInstrDietaryDescription =>
      'List any food allergies, dietary restrictions, or preferences your treatment team should know about. This includes religious dietary laws (e.g., kosher, halal, vegetarian), food intolerances, and any foods to avoid due to medication interactions.';

  @override
  String get addlInstrReligiousTitle => 'Religious & spiritual';

  @override
  String get addlInstrReligiousHint =>
      'Religious practices, spiritual needs, clergy contact';

  @override
  String get addlInstrReligiousDescription =>
      'Describe any religious or spiritual practices that are important to you during treatment. This may include prayer times, clergy or chaplain visits, religious texts or items you would like to have access to, fasting observances, or faith-based coping practices.';

  @override
  String get addlInstrChildrenTitle => 'Children & custody';

  @override
  String get addlInstrChildrenHint =>
      'Instructions regarding care of your minor children';

  @override
  String get addlInstrChildrenDescription =>
      'If you have minor children or dependents, describe who should care for them if you are hospitalized. Include contact information for caregivers, school details, and any custody arrangements your treatment team should be aware of.';

  @override
  String get addlInstrFamilyNotifyTitle => 'Family notification';

  @override
  String get addlInstrFamilyNotifyHint => 'Who should be notified and how';

  @override
  String get addlInstrFamilyNotifyDescription =>
      'Specify who should be notified if you are hospitalized or if your treatment changes. Include how to reach them and what information may be shared. You can also specify people who should NOT be contacted.';

  @override
  String get addlInstrPetCareHint => 'Instructions for care of your pets';

  @override
  String get addlInstrPetCareDescription =>
      'If you have pets, describe who should care for them if you are hospitalized. Include the caregiver’s contact information, feeding and medication schedules, veterinary contacts, and any special care instructions.';

  @override
  String get addlInstrReproTitle => 'Reproductive health care';

  @override
  String get addlInstrReproHint => 'Pregnancy testing, contraception, etc.';

  @override
  String get addlInstrReproDescription =>
      'Describe any reproductive health care preferences your treatment team should know about. This may include whether you want pregnancy testing before medication changes, contraception preferences, or reproductive health conditions that could affect your treatment.';

  @override
  String get addlInstrOtherTitle => 'Other instructions';

  @override
  String get addlInstrOtherHint => 'Any other instructions not covered above';

  @override
  String get addlInstrOtherDescription =>
      'Use this section for any instructions to your treatment team or agent that are not covered by the sections above. This is a catch-all for anything else you want to communicate about your care preferences.';

  @override
  String get addlInstrRecordsTitle => 'Records disclosure & limitations';

  @override
  String get addlInstrRecordsDescription =>
      'Choose who may — and may not — receive copies of your mental health records. Unless you limit it, your agent has the same right you have to see and release your records, and under 20 Pa.C.S. § 5843(b) that right overrides some other Pennsylvania confidentiality laws (drug and alcohol, Mental Health Procedures Act, HIV) — though not federal law — so be specific.';

  @override
  String get addlInstrRecordsReleaseLabel => 'Who may receive my records';

  @override
  String get addlInstrRecordsReleaseHint =>
      'e.g. my agent Jane Doe; my treatment team; Dr. Smith';

  @override
  String get addlInstrRecordsWithholdLabel => 'Who must NOT receive my records';

  @override
  String get addlInstrRecordsWithholdHint =>
      'e.g. my ex-spouse; specific family members';

  @override
  String get addlInstrRecordsOtherLabel => 'Other limitations on disclosure';

  @override
  String get addlInstrRecordsOtherHint =>
      'e.g. release only records from the last 12 months';

  @override
  String get addlInstrOptionalAddOns => 'Optional add-ons';

  @override
  String get addlInstrCrisisPlanSubtitle =>
      'Your early-warning signs, triggers, what genuinely helps, and what not to do. Not required by Act 194 — but it’s the part agents and ER staff read first.';

  @override
  String get addlInstrUlyssesTitle => 'Self-binding (Ulysses) clause';

  @override
  String get addlInstrUlyssesSubtitle =>
      'Acknowledge that, once a psychiatrist and one other professional find you incapable, you can’t revoke what you wrote — it stands even over your in-the-moment protest until you are found capable again (20 Pa.C.S. §§ 5825, 5839).';

  @override
  String get effCondHelpText =>
      'Describe the circumstances under which you want this directive to take effect — for example, “when a psychiatrist and one other professional certify that I lack capacity to make treatment decisions.” Under PA Act 194, the declaration becomes operative when a psychiatrist and one of the following certify you lack capacity: another psychiatrist, a licensed psychologist, your family physician, your attending physician, or another mental health treatment professional.';

  @override
  String get effCondTakeEffectWhen => 'This directive should take effect when…';

  @override
  String get effCondTriggerTwoTitle =>
      'A psychiatrist + one other professional find I lack capacity';

  @override
  String get effCondTriggerTwoSubtitle =>
      'The standard PA trigger — after examining you, a psychiatrist and one other qualified professional find you can’t make mental health treatment decisions.';

  @override
  String get effCondTriggerCourtTitle => 'A court determines I lack capacity';

  @override
  String get effCondTriggerCommitTitle => 'I am involuntarily committed';

  @override
  String get effCondAnythingElseTitle =>
      'Anything else about timing (optional)';

  @override
  String get effCondAnythingElseSubtitle =>
      'Add your own words, or pick an example to start from.';

  @override
  String get effCondExample1 =>
      'This directive takes effect when I am unable to make mental health treatment decisions for myself, as determined by a psychiatrist and one other qualified professional after examining me.';

  @override
  String get effCondExample2 =>
      'This directive becomes effective any time I am admitted to a psychiatric facility or crisis unit, whether voluntary or involuntary, and I am unable to clearly communicate my wishes.';

  @override
  String get effCondExample3 =>
      'This directive takes effect when I am experiencing a severe episode of psychosis, mania, or dissociation that prevents me from understanding my treatment options or communicating my preferences.';

  @override
  String get effCondExample4 =>
      'This directive becomes effective when I tell my agent or treatment provider that I want it activated, or when I am unable to make consistent and informed decisions about my mental health care.';

  @override
  String get effCondExample5 =>
      'This directive is effective when my designated agent, in consultation with any treating professional, determines that I would benefit from having my pre-stated treatment preferences followed.';

  @override
  String get effCondOwnWordsLabel => 'In your own words (optional)';

  @override
  String get effCondDoctorTitle => 'Preferred evaluating doctor (optional)';

  @override
  String get effCondDoctorSubtitle =>
      'If you have a preferred doctor to evaluate your capacity, enter their information below.';

  @override
  String get effCondDoctorNameLabel => 'Name of doctor';

  @override
  String get effCondDoctorContactLabel => 'Address / phone number';

  @override
  String get consentChoiceEctSectionLabel => 'TREATMENT CONSENT';

  @override
  String get consentChoiceEctTitle => 'Electroconvulsive Therapy (ECT)';

  @override
  String get consentChoiceEctSubtitle =>
      'ECT is a psychiatric treatment in which seizures are electrically induced. State your preferences below.';

  @override
  String get consentChoiceEctHelpText =>
      'ECT can be an effective treatment for severe depression and other conditions. Under PA law, you can consent in advance, refuse in advance, or set conditions.';

  @override
  String get consentChoiceEctInfoBannerText =>
      'Under PA Act 194, your agent cannot consent to ECT unless you explicitly authorize it here.';

  @override
  String get consentChoiceEctNoTitle => 'I do not consent to ECT';

  @override
  String get consentChoiceEctNoDescription =>
      'ECT must not be performed on me.';

  @override
  String get consentChoiceEctYesTitle => 'I consent to ECT';

  @override
  String get consentChoiceEctYesDescription =>
      'My provider may perform ECT if indicated.';

  @override
  String get consentChoiceEctAgentTitle => 'My agent will decide about ECT';

  @override
  String get consentChoiceEctAgentDescription =>
      'Authorize your agent to consent to or refuse ECT on your behalf.';

  @override
  String get consentChoiceEctConditionalHint =>
      'e.g., only if other treatments have failed and my agent agrees';

  @override
  String get consentChoiceExperimentalSectionLabel => 'RESEARCH CONSENT';

  @override
  String get consentChoiceExperimentalSubtitle =>
      'State your preferences regarding participation in experimental research during mental health treatment.';

  @override
  String get consentChoiceExperimentalHelpText =>
      'You have the right to consent to or refuse participation in experimental research. Your preferences here will guide your care team and agent.';

  @override
  String get consentChoiceExperimentalInfoBannerText =>
      'Under PA Act 194, your agent cannot consent to experimental research unless you explicitly authorize it here.';

  @override
  String get consentChoiceExperimentalNoDescription =>
      'I refuse participation in experimental studies.';

  @override
  String get consentChoiceExperimentalYesTitle =>
      'I consent to experimental studies';

  @override
  String get consentChoiceExperimentalYesDescription =>
      'I am willing to participate in research studies during treatment.';

  @override
  String get consentChoiceExperimentalConditionalHint =>
      'e.g., only non-invasive studies approved by my agent';

  @override
  String get consentChoiceDrugTrialsSectionLabel => 'CLINICAL TRIALS';

  @override
  String get consentChoiceDrugTrialsSubtitle =>
      'State your preferences regarding participation in clinical drug trials during mental health treatment.';

  @override
  String get consentChoiceDrugTrialsHelpText =>
      'Clinical drug trials test new medications. You can consent, refuse, or set conditions for your participation.';

  @override
  String get consentChoiceDrugTrialsInfoBannerText =>
      'Under PA Act 194, your agent cannot consent to drug trials unless you explicitly authorize it here.';

  @override
  String get consentChoiceDrugTrialsNoDescription =>
      'I refuse participation in drug trials.';

  @override
  String get consentChoiceDrugTrialsYesTitle => 'I consent to drug trials';

  @override
  String get consentChoiceDrugTrialsYesDescription =>
      'I am willing to participate in clinical drug trials.';

  @override
  String get consentChoiceDrugTrialsConditionalHint =>
      'e.g., only trials with an independent safety monitor';

  @override
  String get consentChoiceConditionalTitle =>
      'I consent under specific conditions';

  @override
  String get consentChoiceConditionalDescription =>
      'Describe the conditions in the box below.';

  @override
  String get consentChoiceNoConsentTitle => 'I do not consent';

  @override
  String get consentChoiceConsentTitle => 'I consent';

  @override
  String get consentChoiceEctPoaAuthorized =>
      'My agent is authorized to consent to the administration of electroconvulsive therapy.';

  @override
  String get consentChoiceEctPoaNotAuthorized =>
      'My agent is not authorized to consent to the administration of electroconvulsive therapy.';

  @override
  String get consentChoiceExperimentalPoaAuthorized =>
      'My agent is authorized to consent to my participation in experimental studies if, after consultation with my treating physician and any other individuals my agent deems appropriate, my agent believes that the potential benefits to me outweigh the possible risks to me.';

  @override
  String get consentChoiceExperimentalPoaNotAuthorized =>
      'My agent is not authorized to consent to my participation in experimental studies.';

  @override
  String get consentChoiceDrugTrialsPoaAuthorized =>
      'My agent is authorized to consent to my participation in drug trials if, after consultation with my treating physician and any other individuals my agent deems appropriate, my agent believes that the potential benefits to me outweigh the possible risks to me.';

  @override
  String get consentChoiceDrugTrialsPoaNotAuthorized =>
      'My agent is not authorized to consent to my participation in drug trials.';

  @override
  String get consentChoicePoaAuthorizedNote =>
      'The official form asks you to initial this choice on the printed form — your agent may consent only if you do.';

  @override
  String get consentChoicePoaNotAuthorizedNote =>
      'Your agent can’t consent to this for you.';

  @override
  String get consentChoiceAgentDecidesTitle => 'My agent will decide';

  @override
  String get consentChoiceAgentDecidesDescription =>
      'Authorize your agent to consent or refuse on your behalf.';

  @override
  String get voiceInputOpenDictation => 'Open voice dictation';

  @override
  String get voiceInputDictateText => 'Dictate text';

  @override
  String get savedImportCouldNotRead => 'Could not read that file.';

  @override
  String get savedImportImportedAsDraft =>
      'Imported as an editable draft. After reviewing, re-sign and re-witness it to make it valid again — the previous signature does not carry over.';

  @override
  String get contactPickerBtnMissingName => 'name';

  @override
  String get contactPickerBtnMissingAddress => 'address';

  @override
  String get contactPickerBtnMissingPhone => 'phone number';

  @override
  String contactPickerBtnMissingFields(String fields) {
    return 'Contact is missing: $fields. Please fill in the missing fields manually.';
  }

  @override
  String get contactPickerBtnImportA11y => 'Import from contacts';

  @override
  String get contactPickerBtnImport => 'Import from Contacts';

  @override
  String medAutoSelectA11y(String name) {
    return 'Select medication $name';
  }

  @override
  String medAutoSelectNtiA11y(String name) {
    return 'Select medication $name, narrow therapeutic index drug';
  }

  @override
  String get medAutoNtiTooltip =>
      'Narrow Therapeutic Index (NTI) drug — no generic substitution in PA';

  @override
  String get medAutoNtiBadge => 'NTI';

  @override
  String medAutoSelectStrengthA11y(String medication) {
    return 'Select $medication';
  }

  @override
  String get medAutoFieldLabel => 'Medication name';

  @override
  String get medAutoSearchingA11y => 'Searching medications';

  @override
  String get wizardHelpA11y => 'Help for this step. Opens help sheet.';

  @override
  String get wizardHelpButton => 'Help';

  @override
  String get wizardHelpLearnMore => 'Learn more';

  @override
  String get neverWantCrossAddTitle => 'Add to “Medications I never want”?';

  @override
  String get neverWantCrossAddBodySingle =>
      'You listed a drug allergy. Do you also want to refuse it as a medication, adding it to your “Medications I never want” list?';

  @override
  String get neverWantCrossAddBodyMulti =>
      'You listed these drug allergies. Choose any you also want to refuse as medications — they’ll be added to your “Medications I never want” list.';

  @override
  String get neverWantCrossAddNotNow => 'Not now';

  @override
  String get neverWantCrossAddConfirmSingle => 'Add to never-want';

  @override
  String get neverWantCrossAddConfirmMulti => 'Add selected';

  @override
  String get exampleTextSeeExamples => 'See examples';

  @override
  String exampleTextTitle(String fieldName) {
    return 'Example: $fieldName';
  }

  @override
  String get exampleTextIntro =>
      'Here are some examples of what others have written. Use your own words to describe your specific preferences.';

  @override
  String exampleTextNumbered(int number) {
    return 'Example $number';
  }

  @override
  String get exampleTextDisclaimer =>
      'These are samples only. Your directive should reflect your own wishes and circumstances.';

  @override
  String get exampleTextGotIt => 'Got it';

  @override
  String get quizQ1Headline =>
      'Do you have someone in mind to **speak for you**?';

  @override
  String get quizQ1Sub =>
      'A family member, partner, or close friend who could make treatment decisions if you can’t.';

  @override
  String get quizQ1O1Label => 'Yes — and I trust them completely';

  @override
  String get quizQ1O1Hint => 'You probably want a Combined or POA-only form.';

  @override
  String get quizQ1O2Label => 'Yes, but I want to set firm limits';

  @override
  String get quizQ1O2Hint =>
      'Combined gives you both an agent and a binding declaration.';

  @override
  String get quizQ1O3Label =>
      'No — I want providers to follow my written wishes';

  @override
  String get quizQ1O3Hint => 'Declaration-only is for you.';

  @override
  String get quizQ1O4Label => 'I’m not sure yet';

  @override
  String get quizQ1O4Hint => 'No problem — we can come back to this.';

  @override
  String get quizQ2Headline =>
      'Do you want to **write down** specific treatment preferences?';

  @override
  String get quizQ2Sub =>
      'Medications, facilities, ECT, experimental studies, drug trials.';

  @override
  String get quizQ2O1Label => 'Yes — I have specific things I want or refuse';

  @override
  String get quizQ2O1Hint =>
      'You probably want a Combined or Declaration form.';

  @override
  String get quizQ2O2Label =>
      'Some preferences, but I’d rather my agent decide';

  @override
  String get quizQ2O2Hint =>
      'Combined still works — agent decides where you didn’t write.';

  @override
  String get quizQ2O3Label => 'No — let my agent or doctors decide everything';

  @override
  String get quizQ2O3Hint => 'Power of Attorney only is the lightest path.';

  @override
  String get quizQ2O4Hint => 'No problem — Combined leaves both doors open.';

  @override
  String get quizQ3Headline =>
      'If you can’t decide, **whose voice** should reach the doctors first?';

  @override
  String get quizQ3Sub =>
      'The directive you write today, or the person you trust?';

  @override
  String get quizQ3O1Label =>
      'What I wrote — even over what someone says in the moment';

  @override
  String get quizQ3O1Hint =>
      'Declaration-only or Combined with strong written preferences.';

  @override
  String get quizQ3O2Label =>
      'My agent — they can read the situation in real time';

  @override
  String get quizQ3O2Hint =>
      'POA-only or Combined where the agent has broad authority.';

  @override
  String get quizQ3O3Label => 'Both — what I wrote, with my agent filling gaps';

  @override
  String get quizQ3O3Hint => 'Combined is the strongest fit.';

  @override
  String get quizQ3O4Hint => 'No problem — Combined supports both pathways.';

  @override
  String get quizQ4Headline =>
      'What’s the **most important** thing this document does for you?';

  @override
  String get quizQ4Sub =>
      'There’s no wrong answer — this just confirms what we’re seeing.';

  @override
  String get quizQ4O1Label => 'Names who I trust to speak for me';

  @override
  String get quizQ4O1Hint => 'Combined or POA-only.';

  @override
  String get quizQ4O2Label => 'Locks in specific treatments I want — or refuse';

  @override
  String get quizQ4O2Hint => 'Combined or Declaration-only.';

  @override
  String get quizQ4O3Label => 'Both — equally';

  @override
  String get quizQ4O3Hint => 'Combined.';

  @override
  String get quizQ4O4Label => 'Just having something on file';

  @override
  String get quizQ4O4Hint =>
      'Any form works. Combined gives the broadest coverage.';

  @override
  String quizQuestionEyebrow(int current, int total) {
    return 'Help me choose · question $current of $total';
  }

  @override
  String get quizInYourWords => 'In your words';

  @override
  String get quizResultEyebrow => 'Help me choose · result';

  @override
  String get quizRecommendedForYou => 'Recommended for you';

  @override
  String get quizYouProbablyWant => 'You probably want\n';

  @override
  String get quizLegendDeclaration => 'Declaration only';

  @override
  String get quizLegendPoa => 'Power of Attorney only';

  @override
  String get quizRetake => 'Retake';

  @override
  String quizUseForm(String formName) {
    return 'Use $formName';
  }

  @override
  String get quizFormNamePoa => 'POA';

  @override
  String get quizExplainCombined =>
      'Includes both your treatment preferences AND an agent designation. The most comprehensive option — and what most people choose.';

  @override
  String get quizExplainPoa =>
      'Designates an agent to make decisions for you, without locking in specific treatment preferences. Best when you trust someone completely and want them to decide in the moment.';

  @override
  String get quizExplainDeclaration =>
      'Documents your treatment preferences without naming an agent. Your treatment team will follow your written wishes directly.';

  @override
  String get aiSuggestDraftTitle => 'AI draft';

  @override
  String get aiSuggestYourText => 'Your text:';

  @override
  String get aiSuggestDraftLabel => 'AI draft:';

  @override
  String get aiSuggestSuggestionLabel => 'AI suggestion:';

  @override
  String aiSuggestReviewCarefully(String notAdvice) {
    return '$notAdvice Review carefully.';
  }

  @override
  String get aiSuggestDismiss => 'Dismiss';

  @override
  String get aiSuggestAddToMine => 'Add to mine';

  @override
  String get aiSuggestUseDraft => 'Use this draft';

  @override
  String get aiSuggestUseInstead => 'Use instead';

  @override
  String get aiSuggestAppliedA11y => 'AI suggestion applied. Undo available.';

  @override
  String get aiSuggestApplied => 'AI suggestion applied.';

  @override
  String get aiSuggestUndo => 'Undo';

  @override
  String aiSuggestLoadingA11y(String fieldName) {
    return 'AI Suggest, loading suggestion for $fieldName';
  }

  @override
  String aiSuggestForFieldA11y(String fieldName) {
    return 'Wording help for $fieldName';
  }

  @override
  String get aiSuggestSetupA11y => 'Set up AI Assistant to use suggestions';

  @override
  String get aiSuggestTooltip => 'Get an AI suggestion for this field';

  @override
  String get aiSuggestSetupTooltip => 'Set up AI Assistant to use this feature';

  @override
  String get aiSuggestIconTooltip => 'AI suggestion';

  @override
  String get contactSheetPermissionRequired =>
      'Contact permission is required to import.';

  @override
  String get contactSheetRolePrimaryAgent => 'primary agent';

  @override
  String get contactSheetPickYour => 'Pick your ';

  @override
  String get contactSheetLocalOnly =>
      'From your phone’s contacts. We never upload them — search runs locally.';

  @override
  String get contactSheetSearchHint => 'Search by name or number';

  @override
  String contactSheetContactsCount(int count) {
    return 'Contacts · $count';
  }

  @override
  String get contactSheetPickAContact => 'Pick a contact';

  @override
  String contactSheetUseName(String name) {
    return 'Use $name';
  }

  @override
  String get contactSheetThisContact => 'this contact';

  @override
  String get contactSheetLooksLikeProvider => 'Looks like a provider';

  @override
  String get contactSheetUnder18 => 'Under 18';

  @override
  String contactSheetWarnConfirm(String note) {
    return '⚠ $note — confirm they’re not treating you';
  }

  @override
  String get contactSheetEligible => '✓ Eligible · 18+';

  @override
  String get contactSheetEnterManually => 'Enter someone manually';

  @override
  String get contactSheetHardBlock => 'hard block';

  @override
  String get contactSheetSoftWarn => 'soft warn';

  @override
  String get contactSheetRuleProvider =>
      'Your current treating provider or their employee';

  @override
  String get contactSheetRuleFacilityOwner =>
      'An owner, operator or employee of a residential facility where you receive care';

  @override
  String get contactSheetWhoCantBeAgent => 'Who can’t be your agent';

  @override
  String get contactSheetRulesFootnote =>
      'Under-18 is blocked automatically from the contact’s birthday. We can’t tell who your providers are, so anything that looks like a provider is a soft warning you can override — confirm only if they truly aren’t treating you, or are related to you by blood, marriage or adoption.';

  @override
  String get voiceMicPermission => 'Microphone permission is needed.';

  @override
  String get voiceTranscribeFailed =>
      'Couldn’t transcribe. Try again, or type it instead.';

  @override
  String get voiceSpeechError => 'Speech recognition error.';

  @override
  String get voiceNeedsBrowser => 'Voice needs Chrome, Edge, or Safari.';

  @override
  String get voiceNotAvailable =>
      'Speech recognition is not available on this device.';

  @override
  String get voiceStatusTranscribing => '● Transcribing';

  @override
  String get voiceStatusRecording => '● Recording';

  @override
  String get voiceStatusPaused => '● Paused';

  @override
  String get voiceSayItYourWay => 'Say it your way.';

  @override
  String get voiceExplainAi =>
      'For better accuracy on medication names and conditions, your recording goes to Google’s AI to transcribe. Review the text before saving.';

  @override
  String get voiceExplainBrowser =>
      'To transcribe, your browser sends the audio to its speech service (often Google). We don’t keep the audio or text — edit it before saving.';

  @override
  String get voiceExplainDevice =>
      'Your device turns speech into text. We never store the audio — you can edit before saving.';

  @override
  String get voiceEmptyHintAi =>
      'Tap the red button, speak, then tap stop to transcribe…';

  @override
  String get voiceEmptyHintLive =>
      'Tap the red record button and start speaking…';

  @override
  String get voiceCancelA11y => 'Cancel voice recording';

  @override
  String get voiceConfirmA11y => 'Confirm and use transcript';

  @override
  String get voiceFooterAi =>
      'WE STORE NOTHING · GOOGLE’S AI TRANSCRIBES THE RECORDING';

  @override
  String get voiceFooterBrowser =>
      'WE STORE NOTHING · YOUR BROWSER’S SPEECH SERVICE TRANSCRIBES THE AUDIO';

  @override
  String get voiceFooterDevice =>
      'AUDIO ISN’T SAVED · TRANSCRIPT STAYS IN THIS SESSION';

  @override
  String get voiceTranscribingCard => 'Transcribing your recording…';

  @override
  String get voiceStopRecording => 'Stop recording';

  @override
  String get voiceStartRecording => 'Start recording';

  @override
  String get pipelineGeneratingSuggestions =>
      'AI is generating personalized suggestions…';

  @override
  String get pipelineNoAdditionalSuggestions =>
      'AI could not generate additional suggestions.';

  @override
  String autofillEffectiveConditionFallback(String conditions) {
    return 'This directive becomes effective when I am unable to make mental health treatment decisions as determined by a psychiatrist and one other qualified professional after examining me. Relevant conditions: $conditions.';
  }

  @override
  String get autofillLabelPreferredFacilityType => 'Preferred facility type';

  @override
  String get autofillLabelFacilitySettingsToAvoid =>
      'Facility settings to avoid';

  @override
  String pipelineAutofillProblem(String error) {
    return 'Autofill hit a problem. $error';
  }

  @override
  String pipelineAppliedA11y(int count) {
    return 'Autofill applied $count fields to your directive';
  }

  @override
  String get pipelineAppliedNoneA11y =>
      'Autofill finished — no new fields were added';

  @override
  String get pipelinePastedImage => 'Pasted image';

  @override
  String get pipelineDocument => 'Document';

  @override
  String get pipelineKindPdf => 'PDF';

  @override
  String get pipelineKindPhoto => 'Photo';

  @override
  String get pipelineKindText => 'Text';

  @override
  String get pipelineKindAudio => 'Audio';

  @override
  String get pipelineKindFile => 'File';

  @override
  String get pipelineCancelled => 'Processing cancelled — nothing was applied.';

  @override
  String get pipelineSetupAiTitle => 'Set up AI to read documents';

  @override
  String get pipelineSetupAiBody =>
      'Autofill uses AI to read your uploaded document (photo, PDF, or text) and pull out details to fill your form — medications, conditions, care preferences, and your contact details. It needs an AI key — Gemini’s free tier takes about 30 seconds to set up. You review every field before anything lands in your form.';

  @override
  String get pipelineSetupAi => 'Set up AI';

  @override
  String get pipelineDroppedFile => 'Dropped file';

  @override
  String get pipelineUnsupportedType =>
      'That file type isn’t supported. Use a JPG, PNG, HEIC, PDF, or text file.';

  @override
  String pipelineRpmLimit(int pages, int remaining, int seconds) {
    return 'Processing $pages pages requires $pages requests, but only $remaining requests are available this minute. Please wait $seconds seconds or select fewer pages.';
  }

  @override
  String pipelineRpdLimit(int pages, int remaining, int limit) {
    return 'Processing $pages pages requires $pages requests, but only $remaining requests remain today (daily limit: $limit).';
  }

  @override
  String pipelineFileTooLarge(String name, String sizeMb) {
    return 'File “$name” is too large ($sizeMb MB). Maximum file size is 10 MB per document.';
  }

  @override
  String pipelineExtractingPage(int current, int total) {
    return 'Extracting page $current of $total…';
  }

  @override
  String get pipelineExtractingSingle =>
      'Extracting medical data from document…';

  @override
  String pipelineLooksLikeKind(String kind) {
    return ' (it looks like a $kind)';
  }

  @override
  String pipelineNotMedicalSingle(String kind) {
    return 'This doesn’t look like a health or medical document$kind, so nothing was used. Upload a medical record, medication or allergy list, or an existing advance directive.';
  }

  @override
  String pipelineNotMedicalMulti(String kind) {
    return 'These don’t look like health or medical documents$kind, so nothing was used.';
  }

  @override
  String get pipelineNoMedicalInfoSingle =>
      'No medical information found in this document.';

  @override
  String pipelineNoMedicalInfoMulti(int count) {
    return 'No medical information found in these $count pages.';
  }

  @override
  String get pipelineValidating => 'Validating medications and conditions…';

  @override
  String get pipelinePleaseWait => 'Please wait while processing…';

  @override
  String get pipelineTitleProcessing => 'Processing';

  @override
  String get pipelineTitleReview => 'Review extracted data';

  @override
  String get pipelineTitleGenerating => 'Generating suggestions';

  @override
  String get pipelineTitleResults => 'AI suggestions';

  @override
  String pipelinePickerFailed(String error) {
    return 'Couldn’t open the file picker ($error). Try dragging the file onto the box above instead.';
  }

  @override
  String get pipelineCouldNotRead =>
      'We couldn’t read that file. Please use a PDF, JPG, PNG, WEBP, HEIC, or plain-text file under 10 MB.';

  @override
  String get pipelineFormCombinedSub =>
      'Treatment preferences AND a decision-maker (broadest).';

  @override
  String get pipelineFormDeclarationSub =>
      'Treatment preferences, without naming an agent.';

  @override
  String get pipelineFormPoaSub =>
      'Name a decision-maker, without listing preferences.';

  @override
  String get pipelineWhichForm => 'Which form do you want to fill?';

  @override
  String get pipelineWhichFormBody =>
      'Choose your form first — the AI will then read only the parts that form needs. Combined is the broadest; you can change this later.';

  @override
  String get pickSnapOptional => 'Autofill · optional';

  @override
  String get pickHeadlineLead => 'Have a photo handy? ';

  @override
  String get pickHeadlineAccent => 'We’ll read it.';

  @override
  String get pickIntro =>
      'Drop a photo, PDF, or audio recording — ID, medication list, prescription label, an old directive, or just describe your wishes out loud — and the AI will extract what it can. You review every field before it lands in the form. Or skip and type it all yourself.';

  @override
  String get pickPrivacyNote =>
      'Your privacy: black out anything sensitive before uploading. You never have to upload personal details at all — any field can be typed in by hand to keep it confidential.';

  @override
  String get pickVoiceGuideLink =>
      'Recording a voice file? See the questionnaire & how-to';

  @override
  String get pickSkipTypeAll => 'Skip — I’ll type it all';

  @override
  String get pickContinueStep2 => 'Continue to step 2';

  @override
  String get pickYourDocuments => 'Your documents';

  @override
  String pickFilesKeptInMemory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count FILES · KEPT IN MEMORY',
      one: '1 FILE · KEPT IN MEMORY',
    );
    return '$_temp0';
  }

  @override
  String get pickClearAll => 'Clear all';

  @override
  String get pickHeldWithKey =>
      'Held on this device. Nothing is sent until you tap Read — then it goes to your AI provider to read.';

  @override
  String get pickHeldNoKey =>
      'Held on this device. Reading needs AI set up first (free, ~30 seconds) — nothing is sent until then.';

  @override
  String pickReadWithAi(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Read $count documents with AI',
      one: 'Read this document with AI',
    );
    return '$_temp0';
  }

  @override
  String get pickRemove => 'Remove';

  @override
  String get pickNoKeyTitle => 'AI isn’t set up yet';

  @override
  String get pickNoKeyBody =>
      'You can see how autofill works below, but reading a real photo or PDF needs an AI key (Gemini’s free tier takes about 30 seconds). You review every field before it lands in your form.';

  @override
  String get pickTryAgain => 'Try again';

  @override
  String get pickDropTitleCamera => 'Add a photo of your document';

  @override
  String get pickDropTitle => 'Drop a photo, PDF, or screenshot';

  @override
  String pickFormatsPaste(String shortcut) {
    return 'JPG · PNG · HEIC · PDF · up to 10 MB — or paste with $shortcut';
  }

  @override
  String get pickFormats => 'JPG · PNG · HEIC · PDF · up to 10 MB';

  @override
  String get pickBrowseFiles => 'Browse files';

  @override
  String get pickTakePhoto => 'Take a photo';

  @override
  String get pickSentToProvider =>
      'To autofill, your file — including any personal details in it — is sent to your AI provider to read. The app saves nothing (it’s gone when this tab closes), but the provider may retain it (Gemini’s free tier does). You review everything before it is added to your directive.';

  @override
  String get pickTargetId => 'Photo of ID';

  @override
  String get pickTargetIdSub => 'Name · DOB · address';

  @override
  String get pickTargetRx => 'Rx bottle / label';

  @override
  String get pickTargetRxSub => 'Drug · dose · schedule';

  @override
  String get pickTargetConditions => 'Conditions list';

  @override
  String get pickTargetConditionsSub => 'Diagnoses · allergies';

  @override
  String get pickTargetOther => 'Anything else';

  @override
  String get pickTargetOtherSub => 'Notes · old directive · more';

  @override
  String get pickTargetOtherSubMobile => 'Old directive · notes · more';

  @override
  String get pickWhatYouCanAdd => 'What you can add';

  @override
  String get pickWhatYouCanDrop => 'What you can drop here';

  @override
  String get pickOnAPhone => 'On a phone instead?';

  @override
  String get pickOnAPhoneBody =>
      'Open this page on your phone to snap a page directly with its camera.';

  @override
  String get pickTakePhotoSub =>
      'Opens your camera. Snap your ID, Rx label, anything.';

  @override
  String get pickPickFile => 'Pick a file';

  @override
  String get pickPickFileSub =>
      'From your photos or files. JPG, PNG, HEIC, PDF.';

  @override
  String get pickWhatHelpsMost => 'What helps most';

  @override
  String get pickFastest => 'FASTEST';

  @override
  String get pickSentToProviderShort =>
      'Your file (including any personal details) is sent to your AI provider to read it. The app saves nothing; the provider may retain it (Gemini’s free tier does). You review before anything is added.';

  @override
  String pickReadingDocs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reading $count documents:',
      one: 'Reading 1 document:',
    );
    return '$_temp0';
  }

  @override
  String pickReadByAi(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files read by Google’s AI to autofill.',
      one: 'Read by Google’s AI to autofill.',
    );
    return '$_temp0';
  }

  @override
  String get reviewLabelMedPrefer => 'Preferred medication';

  @override
  String get reviewLabelMedAvoid => 'Medication to avoid';

  @override
  String get reviewLabelMedCurrent => 'Currently taking';

  @override
  String get reviewLabelMedLimit => 'Restricted-use medication';

  @override
  String get reviewLabelCond => 'Condition';

  @override
  String get reviewBadgeRxNormVerified => 'RxNorm verified';

  @override
  String get reviewBadgeUnverified => 'unverified';

  @override
  String get reviewBadgeNoIcdMatch => 'no ICD match';

  @override
  String get reviewBadgeNpiVerified => 'NPI verified';

  @override
  String get reviewValueAgentMayDecideMeds => 'Agent MAY decide medications';

  @override
  String get reviewValueAgentMayNotDecideMeds =>
      'Agent may NOT decide medications';

  @override
  String get reviewValueUlyssesOptin =>
      'Self-binding (Ulysses): follow my directive even if I object';

  @override
  String get reviewValueGuardianMayOverride =>
      'A guardian MAY override this directive';

  @override
  String get reviewValueGuardianMayNotOverride =>
      'A guardian may NOT override this directive';

  @override
  String get smartFillFacilityNotesPreferred => 'Facility notes (preferred)';

  @override
  String get smartFillFacilityNotesAvoid => 'Facility notes (avoid)';

  @override
  String get smartFillEctGuidance => 'ECT guidance';

  @override
  String get smartFillExperimentalGuidance => 'Experimental studies guidance';

  @override
  String get smartFillDrugTrialsGuidance => 'Drug trials guidance';

  @override
  String get smartFillAgentGuidance => 'Guidance for your agent';

  @override
  String get reviewLabelDiag => 'Diagnosis';

  @override
  String get reviewLabelAllergy => 'Allergy';

  @override
  String get reviewLabelHh => 'Health history';

  @override
  String get reviewLabelEffectiveCondition => 'When this kicks in (your words)';

  @override
  String get reviewLabelFacilityPrefer => 'Preferred facility';

  @override
  String get reviewLabelFacilityAvoid => 'Facility to avoid';

  @override
  String get reviewLabelReligious => 'Religious/cultural';

  @override
  String get reviewLabelCrisis => 'Crisis intervention';

  @override
  String get reviewLabelAgentAuthorityLimitations => 'Agent authority limits';

  @override
  String get reviewLabelExperimentalConsent => 'Experimental treatment consent';

  @override
  String get reviewLabelDrugTrialConsent => 'Drug trial consent';

  @override
  String get reviewLabelTriggerTwoProfessionals => 'Trigger: professionals';

  @override
  String get reviewLabelTriggerCourtOrder => 'Trigger: court order';

  @override
  String get reviewLabelTriggerInvoluntaryCommitment =>
      'Trigger: involuntary commitment';

  @override
  String get reviewLabelRoomPrefChips => 'Room options';

  @override
  String get reviewLabelGuardianCanRevoke => 'Guardian: override';

  @override
  String get reviewLabelAuthorityMedication => 'Agent: medications';

  @override
  String get reviewLabelUlyssesOptin => 'Self-binding (Ulysses)';

  @override
  String get reviewLabelChildrenCustody => 'Children / dependents';

  @override
  String get reviewLabelFamilyNotification => 'Who to notify';

  @override
  String get reviewLabelPersonName => 'Your full name';

  @override
  String get reviewLabelPersonAddress2 => 'Apt / suite / unit';

  @override
  String get reviewLabelPersonZip => 'ZIP code';

  @override
  String get reviewLabelPersonPhone => 'Your phone';

  @override
  String get reviewLabelPersonDoctorName => 'Primary doctor';

  @override
  String get reviewLabelPersonDoctorSpecialty => 'Doctor specialty';

  @override
  String get reviewLabelPersonDoctorPhone => 'Doctor’s phone';

  @override
  String get reviewLabelPersonEvalDoctorName => 'Preferred evaluating doctor';

  @override
  String get reviewLabelPersonEvalDoctorContact => 'Evaluating doctor contact';

  @override
  String get reviewLabelAgentName => 'Agent name';

  @override
  String get reviewLabelAgentRelationship => 'Agent relationship';

  @override
  String get reviewLabelAgentAddress1 => 'Agent street address';

  @override
  String get reviewLabelAgentAddress2 => 'Agent apt / suite';

  @override
  String get reviewLabelAgentCity => 'Agent city';

  @override
  String get reviewLabelAgentState => 'Agent state';

  @override
  String get reviewLabelAgentZip => 'Agent ZIP';

  @override
  String get reviewLabelAgentPhone => 'Agent phone';

  @override
  String get reviewLabelAltAgentName => 'Alternate agent name';

  @override
  String get reviewLabelAltAgentRelationship => 'Alternate agent relationship';

  @override
  String get reviewLabelAltAgentAddress1 => 'Alt agent street address';

  @override
  String get reviewLabelAltAgentAddress2 => 'Alt agent apt / suite';

  @override
  String get reviewLabelAltAgentCity => 'Alt agent city';

  @override
  String get reviewLabelAltAgentState => 'Alt agent state';

  @override
  String get reviewLabelAltAgentZip => 'Alt agent ZIP';

  @override
  String get reviewLabelAltAgentPhone => 'Alternate agent phone';

  @override
  String get reviewLabelGuardianName => 'Guardian nominee';

  @override
  String get reviewLabelGuardianRelationship => 'Guardian relationship';

  @override
  String get reviewLabelGuardianAddress1 => 'Guardian street address';

  @override
  String get reviewLabelGuardianAddress2 => 'Guardian apt / suite';

  @override
  String get reviewLabelGuardianCity => 'Guardian city';

  @override
  String get reviewLabelGuardianState => 'Guardian state';

  @override
  String get reviewLabelGuardianZip => 'Guardian ZIP';

  @override
  String get reviewLabelGuardianPhone => 'Guardian phone';

  @override
  String get reviewSectionMedPrefer => 'Preferred meds';

  @override
  String get reviewSectionMedAvoid => 'Meds to avoid';

  @override
  String get reviewSectionMedCurrent => 'Currently taking';

  @override
  String get reviewSectionMedLimit => 'Restricted-use meds';

  @override
  String get reviewSectionCond => 'Conditions';

  @override
  String get reviewSectionPerson => 'Your details';

  @override
  String get reviewSectionAgent => 'Your agent';

  @override
  String get reviewSectionAgentAuthority => 'Agent authority';

  @override
  String get reviewSectionUlyssesOptin => 'Self-binding';

  @override
  String get reviewSectionConsent => 'Consent';

  @override
  String get reviewSectionGuardian => 'Guardian';

  @override
  String get reviewHowToIntro =>
      'These are the details your AI pulled from your document. Here’s how to use this page:';

  @override
  String get reviewFromYourAi => 'FROM YOUR AI';

  @override
  String get reviewHeresWhatYourAiFound => 'Here’s what your AI found.';

  @override
  String get reviewHowToChecked =>
      'A checked box means it will be added to your form. Uncheck anything you don’t want.';

  @override
  String get reviewHowToEdit =>
      'Tap any field to edit its wording before it’s added.';

  @override
  String get reviewHowToGrouped =>
      'Results are grouped by form section (the same steps you’ll see next). A “Replaces what you have” note means it would overwrite something you already entered — those start unchecked.';

  @override
  String reviewHowToFinish(String buttonLabel) {
    return 'When you’re ready, tap “$buttonLabel” at the bottom to fill these into your form and continue — you’ll land in the form to review everything.';
  }

  @override
  String reviewPiiRemoved(String items) {
    return 'PII was detected and removed before analysis: $items';
  }

  @override
  String get reviewPleaseCheckTitle => 'Please check';

  @override
  String get reviewPleaseCheckFromAi =>
      'Your AI flagged these. They come from the AI, not from PA MHAD — compare each one with your document.';

  @override
  String reviewPleaseCheckFormat(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count values below don’t look right, so they start unchecked. Fix them with the pencil, or leave them out.',
      one:
          '1 value below doesn’t look right, so it starts unchecked. Fix it with the pencil, or leave it out.',
    );
    return '$_temp0';
  }

  @override
  String reviewPleaseCheckIgnoredKeys(String keys) {
    return 'Your AI also sent fields PA MHAD doesn’t read, so nothing from them was filled in: $keys. If something is missing below, copy the message again and ask your AI to use its exact format.';
  }

  @override
  String reviewCheckThis(String problem) {
    return 'Check this: $problem';
  }

  @override
  String get reviewAllergySeverityNotStated =>
      'The severity wasn’t stated, so it will be saved as “moderate” — change it on the Allergies step if that isn’t right.';

  @override
  String get reviewDiagnosisCodeNotFound =>
      'This code isn’t in ICD-10-CM. Check it against your document — fix it with the pencil, or delete the code and keep the name.';

  @override
  String reviewMedDoseOnList(String dose) {
    return 'Already on your list as $dose. Unchecked keeps that; checked replaces it with the dose above.';
  }

  @override
  String get reviewMedDoseOnListNoDose =>
      'Already on your list without a dose. Checked adds the dose above to it.';

  @override
  String reviewMedOtherFileDose(String doses) {
    return 'Your files give different doses — another one says $doses. Correct the dose with the pencil if needed, then check it.';
  }

  @override
  String get reviewAddToDirective => 'Add to your directive';

  @override
  String get reviewPhotoDiscarded =>
      'Your photo was sent to the AI to read, then discarded. Nothing is stored after you confirm or discard.';

  @override
  String get reviewPhotoHandoff =>
      'PA MHAD never received your file: you attached it in your own AI, and that service’s terms apply to it. Only the answer you pasted is used here.';

  @override
  String get pipelineAiNotes => 'Your AI noted:';

  @override
  String reviewFieldsReady(int checked, int total) {
    return '$checked of $total fields ready to add';
  }

  @override
  String get reviewYouEntered => 'You entered';

  @override
  String get reviewAutofillFound => 'Autofill found';

  @override
  String get reviewKeepMine => 'Keep mine';

  @override
  String get reviewUseNew => 'Use new';

  @override
  String get reviewAddBoth => 'Add both';

  @override
  String get reviewConsolidateAi => 'Consolidate (AI)';

  @override
  String get reviewIdentityNotMerged =>
      'Identity fields aren’t merged by the AI — double-check this one yourself.';

  @override
  String get reviewWillSave => 'Will save:';

  @override
  String get reviewSetupAiToConsolidate =>
      'Set up the AI assistant first to consolidate.';

  @override
  String get reviewAgentInitialsNote =>
      'This lets your agent decide. Under PA law (§5836(c)) your agent has this power only because you specifically grant it here — the official form asks you to initial it; confirm this is what you want.';

  @override
  String get reviewSmartIntro =>
      'The AI generated these additional suggestions based on your validated conditions and medications. Tap to edit, uncheck to skip. This is not medical or legal advice.';

  @override
  String get reviewGuidanceOnly =>
      'Guidance to read — not saved to your form. Set your choice in Procedures & research.';

  @override
  String get reviewAutofillInformation => 'Autofill information';

  @override
  String get reviewApplyAll => 'Apply all';

  @override
  String get reviewDiscardAll => 'Discard all';

  @override
  String get reviewGenerateMore => 'Generate more';

  @override
  String get reviewIncludeField => 'Include this field';

  @override
  String get reviewNotAdded => 'Not added';

  @override
  String get reviewEdit => 'Edit';

  @override
  String get homeMakeItFindableInA => 'Make it findable in a crisis';

  @override
  String get homeShareCopiesCarryTheWallet =>
      'Share copies, carry the wallet card, tell your people where it is';

  @override
  String get homeSessionRestoredPersonalInfoMust =>
      'Session restored. Personal info must be re-entered.';

  @override
  String get homeDeleteDirective => 'Delete directive?';

  @override
  String get homeAllDataForThisDirective =>
      'All data for this directive will be permanently deleted.';

  @override
  String get homeDirectiveDeleted => 'Directive deleted.';

  @override
  String get homeRenameDirective => 'Rename directive';

  @override
  String get homeRenewDirective => 'Renew Directive?';

  @override
  String get homeThisWillCreateANew =>
      'This will create a new directive with the same treatment preferences and agent designations. Personal information, witnesses, and signatures will need to be re-entered.\n\nThe original directive will remain unchanged.';

  @override
  String get homeRenew => 'Renew';

  @override
  String get homeAmendThisDirective => 'Amend this directive?';

  @override
  String get homeAmendingOpensThisDirectiveSo =>
      'Amending opens this directive so you can change it — your existing answers stay in place.\n\nImportant: an amendment is only valid once you sign and date it again with two adult witnesses, the same way as the original (PA Act 194). Until you re-sign, this directive will show as an unsigned draft, and any printed copies of the old version stay in effect until you replace them.\n\nPrefer to keep the signed original untouched? Use “Renew (copy to new)” instead.';

  @override
  String get homeAmend => 'Amend';

  @override
  String get homePrivateByDesign => 'Private by design';

  @override
  String get homeLetSGetStarted => 'Let’s get started.';

  @override
  String get homeRename => 'Rename';

  @override
  String get homeLabelShownInThisList =>
      'Label shown in this list only — never printed';

  @override
  String get homeRenewCopyToNew => 'Renew (copy to new)';

  @override
  String get homeAmendEditThisOne => 'Amend (edit this one)';

  @override
  String get homeRequiresReSigningReWitnessing =>
      'Requires re-signing & re-witnessing';

  @override
  String get homeRevoke => 'Revoke';

  @override
  String get homeTools => 'Tools';

  @override
  String get homePastDirectives => 'Past directives';

  @override
  String get homeStartANewDirective => 'Start a new directive';

  @override
  String get homeLoadingYourDirectives => 'Loading your directives';

  @override
  String get homeDisplayLabel => 'Display label';

  @override
  String get homeShownOnlyInThisList =>
      'Shown only in this list — never printed on the form. Leave empty to use the name on the directive.';

  @override
  String get homeCouldnTLoadYourDirectives => 'Couldn’t load your directives.';

  @override
  String get homeNothingWasLostThisIs =>
      'Nothing was lost — this is a display problem, not a data one.';

  @override
  String get homeYourVoice => 'Your voice,\n';

  @override
  String get homeInYourWords => 'in your words.';

  @override
  String get homeLetSKeepYourVoice => 'Let’s keep your voice clear.';

  @override
  String get homeStartYourDirective => 'Start your directive';

  @override
  String get homePrivateBodyWeb =>
      'Your directive never leaves this browser — no server, no account, no tracking. It stays in this tab unless you keep a locked copy, and only you choose who to share it with.';

  @override
  String get homePrivateBodyDevice =>
      'Your directive stays on your device. No ads, no tracking, no selling your data — only you choose who to share it with.';

  @override
  String homeHiName(String name) {
    return 'Hi, $name.\n';
  }

  @override
  String homeProfileA11y(String name) {
    return 'Profile $name';
  }

  @override
  String homeCardDraft(int step, int total, String date) {
    return 'Draft · step $step of $total · $date';
  }

  @override
  String homeCardPrepared(String date) {
    return 'Prepared · $date';
  }

  @override
  String get homeCardExpired => 'Expired · revoke or copy to new';

  @override
  String homeCardRevoked(String date) {
    return 'Revoked · $date';
  }

  @override
  String homeCardDirectiveYear(int year) {
    return 'Directive · $year';
  }

  @override
  String homeCardA11y(String name, String status) {
    return '$name. $status. Tap to open.';
  }

  @override
  String get crisisPlanHelpThePeopleAroundYou =>
      'Help the people around you spot trouble early — and know what actually helps you when they do.';

  @override
  String get crisisPlanAdd => 'Add';

  @override
  String get crisisPlanAdd2 => '+ Add';

  @override
  String get crisisPlanOptionalAddOnCrisisPlan =>
      'Optional add-on · Crisis plan';

  @override
  String get crisisPlanEarlyWarningSigns => 'Early warning signs';

  @override
  String get crisisPlanTriggersToWatchFor => 'Triggers to watch for';

  @override
  String get crisisPlanThingsThatGenuinelyHelp => 'Things that genuinely help';

  @override
  String get crisisPlanThingsToSayToMe => 'Things to say to me';

  @override
  String get crisisPlanDonTDoThese => 'Don’t do these';

  @override
  String get crisisPlanTypeAShortNote => 'Type a short note';

  @override
  String get permissionsOverviewPaMhadRequestsSystemPermissions =>
      'PA MHAD requests system permissions only for features you actively use. Nothing is collected in the background. Each section below explains exactly what a permission unlocks, what the app does with the result, and what it never does.';

  @override
  String get permissionsOverviewWebIntro =>
      'PA MHAD asks your browser for two permissions, and only when you use them: the microphone, when you tap it to dictate, and reading what you copied, when you tap “Paste the answer”. Nothing is collected in the background.';

  @override
  String get permissionsOverviewWebIntroApi =>
      'PA MHAD asks your browser for two permissions, and only when you use them: the microphone, when you tap it to dictate or record, and the camera, when you take a photo for Autofill. Nothing is collected in the background.';

  @override
  String get permissionsOverviewWhatThisAppMayAsk =>
      'What this app may ask for';

  @override
  String get permissionsOverviewBiometricsPasscode => 'Biometrics / passcode';

  @override
  String get permissionsOverviewBiometrics => 'Biometrics';

  @override
  String get permissionsOverviewNotifications => 'Notifications';

  @override
  String get permissionsOverviewCamera => 'Camera';

  @override
  String get permissionsOverviewMicrophone => 'Microphone';

  @override
  String get permissionsOverviewContacts => 'Contacts';

  @override
  String get permissionsOverviewClipboard => 'Clipboard';

  @override
  String get permissionsOverviewClipboardWebUsedFor =>
      'Reading the answer you copied from your AI, when you tap “Paste the answer”.';

  @override
  String get permissionsOverviewClipboardOnlyOnTap =>
      'Read only when you tap “Paste the answer” — never in the background';

  @override
  String get permissionsOverviewClipboardCleared =>
      'Cleared after a paste, so the answer doesn’t linger';

  @override
  String get permissionsOverviewClipboardByHand =>
      'Rather not allow it? Paste into the box by hand instead';

  @override
  String get permissionsOverviewClipboardStatus =>
      'Used for “Paste the answer” — your browser may ask first';

  @override
  String get makeItFindableADirectiveOnlyHelpsIf =>
      'A directive only helps if the people treating you can find it when you cannot speak for yourself. Take a few minutes now to put copies where they will be looked for.';

  @override
  String get makeItFindableThisIsGeneralInformationAbout =>
      'This is general information about keeping your directive accessible, not legal advice.';

  @override
  String get makeItFindableCrisisReadiness => 'Crisis readiness';

  @override
  String get makeItFindableDoTheseNow => 'Do these now';

  @override
  String get makeItFindableShareItWithYourAgent =>
      'Share it with your agent and a trusted person';

  @override
  String get makeItFindableTheyShouldEachHaveA =>
      'They should each have a copy before any crisis — not only you.';

  @override
  String get makeItFindableGiveACopyToYour => 'Give a copy to your care team';

  @override
  String get makeItFindableAskYourPsychiatristTherapistPrimary =>
      'Ask your psychiatrist, therapist, primary-care doctor, and any facility to add it to your medical record.';

  @override
  String get makeItFindablePrintAndCarryTheWallet =>
      'Print and carry the wallet card';

  @override
  String get makeItFindableAPocketCardThatTells =>
      'A pocket card that tells responders you have a directive and how to reach your agent.';

  @override
  String get adminUpdateFederalRegisterRelevantFederalRules =>
      'Federal Register — relevant federal rules';

  @override
  String get adminUpdateFederalRulesTheAppReferences =>
      'Federal rules the app references. Use a link as the SOURCE for a verify-tier legal/dated change. State law (PA Act 194) is not covered here.';

  @override
  String get adminUpdateOpen => 'Open';

  @override
  String get adminUpdateSourceLinkCopied => 'Source link copied';

  @override
  String get adminUpdateCopyLink => 'Copy link';

  @override
  String get adminUpdateRestoreFromWhichBackup => 'Restore from which backup?';

  @override
  String get adminUpdateAdminDataUpdate => 'Admin · data update';

  @override
  String get adminUpdateEnterTheAdminPassphrase =>
      'Enter the admin passphrase.';

  @override
  String get adminUpdateUnlock => 'Unlock';

  @override
  String get adminUpdateDescribeTheUpdateTheAi =>
      'Describe the update. The AI drafts changes to the selected file with sources; you review and approve before anything is emitted. Legal/statutory and educational changes always need your explicit sign-off.';

  @override
  String get adminUpdateRevert => 'Revert';

  @override
  String get adminUpdateCheckBestGeminiModel => 'Check best Gemini model';

  @override
  String get adminUpdateCheckAllModels => 'Check models — all providers';

  @override
  String get adminUpdateModelCheckTitle => 'Model check — all providers';

  @override
  String get adminUpdateModelCheckPropose => 'Propose changes';

  @override
  String get adminUpdateCheckFederalRegister => 'Check Federal Register';

  @override
  String get adminUpdateCopiedUpdatedJson => 'Copied updated JSON';

  @override
  String get adminUpdateCopyJson => 'Copy JSON';

  @override
  String get adminUpdateAnotherUpdate => 'Another update';

  @override
  String get adminUpdatePassphrase => 'Passphrase';

  @override
  String get adminUpdateWhatToUpdate => 'What to update';

  @override
  String get adminUpdateAiProvider => 'AI provider';

  @override
  String get adminUpdateModel => 'Model';

  @override
  String get adminUpdateDescribeTheUpdate => 'Describe the update *';

  @override
  String get adminUpdateEGTheTrevorProject =>
      'e.g. “The Trevor Project number changed to …” or “Check Gemini’s current free-tier rate limits”';

  @override
  String get adminUpdateRequiredWhatShouldTheAi =>
      'Required — what should the AI draft a change to?';

  @override
  String get adminUpdateFocusAreaPathOptional => 'Focus area / path (optional)';

  @override
  String get adminUpdateRestrictTheAiToOne =>
      'Restrict the AI to one spot, e.g. “config.timeoutsSeconds” or “sections.faq_valid”.';

  @override
  String get reminderSheetsQuickRenew5Min => 'Quick renew · ~5 min';

  @override
  String get reminderSheetsMostPeopleKeepTheSame =>
      'Most people keep the same answers. We’ll pre-fill all 11 sections from your current directive — tap any card to change it, then print and sign the new copy in ink with two witnesses.';

  @override
  String get reminderSheetsStartQuickRenew => 'Start quick renew';

  @override
  String get reminderSheetsRemindMeNextWeek => 'Remind me next week';

  @override
  String get reminderSheetsWeLlRemindYouAgain =>
      'We’ll remind you again 7 days before expiration.';

  @override
  String get reminderSheetsAnythingChanged => 'Anything changed?';

  @override
  String get reminderSheetsStillAccurateAllGood => 'Still accurate — all good';

  @override
  String get reminderSheetsEditMyDirective => 'Edit my directive';

  @override
  String get reminderSheetsIfYouEditAnythingYou =>
      'If you edit anything, you’ll re-print and sign that updated copy in ink. Small changes can wait for your 2-year renewal.';

  @override
  String get reminderSheets3MonthCheckIn => '● 3-month check-in';

  @override
  String get reminderSheetsCommonThingsThatChange =>
      'Common things that change';

  @override
  String get reminderSheetsStillTheRightPeople => 'Still the right people?';

  @override
  String get reminderSheetsMedicationsUpToDate => 'Medications up to date?';

  @override
  String get reminderSheetsCarePreferencesStillRight =>
      'Care preferences still right?';

  @override
  String get reminderSheetsPaDirectivesExpireAfter2 =>
      'PA directives expire after 2 years. Yours runs out on ';

  @override
  String get reminderSheetsIfYouAreIncapableOf =>
      '. (If you are incapable of making mental health decisions when it would expire, it stays in effect until your capacity returns.)';

  @override
  String get reminderSheetsYourDirectiveIsStillValid =>
      'Your directive is still valid through ';

  @override
  String get reminderSheetsNoSigningNeededJustA =>
      ' — no signing needed. Just a quick gut-check that it still fits your life.';

  @override
  String get revocationMarkedRevokedOnThisDevice =>
      'Marked revoked on this device';

  @override
  String get revocationPer20PaCS =>
      'Per 20 Pa.C.S. §§ 5825 and 5839, revocation is effective only when communicated to your attending physician or provider. Marking this directive revoked here does not communicate it — you still need to tell each recipient.';

  @override
  String get revocationYouPickedTheseRecipientsTo =>
      'You picked these recipients to notify:';

  @override
  String get revocationContactEachRecipientYourselfCall =>
      'Contact each recipient yourself — call or email them — and ask the receiving provider to record the revocation in your chart. Revocation takes effect once your provider has been told.';

  @override
  String get revocationYourDirectiveWillNoLonger =>
      'Your directive will no longer be legally binding once you communicate the revocation to your attending physician or provider (20 Pa.C.S. §§ 5825, 5839). This app marks the directive revoked locally and helps you generate a revocation letter.';

  @override
  String get revocationThisDeclarationMayBeRevoked =>
      'This declaration may be revoked in whole or in part at any time, either orally or in writing, as long as I have not been found to be incapable of making mental health decisions. My revocation will be effective upon communication to my attending physician or other mental health care provider, either by me or a witness to my revocation, of the intent to revoke.';

  @override
  String get revocationNoBatchSendsPickEach =>
      'No batch sends — pick each recipient. The app keeps your choices in front of you as a checklist; you contact each recipient yourself (call, email, or in person).';

  @override
  String get revocationTypeRevokeToConfirm => 'Type REVOKE to confirm';

  @override
  String get revocationHowRevocationWorksInPa => 'How revocation works in PA';

  @override
  String get revocationStatutoryRevocationStatement =>
      'Statutory revocation statement';

  @override
  String get revocationWhoToNotifyOptIn =>
      'Who to notify (opt-in per recipient)';

  @override
  String get revocationPermanentAction => 'Permanent action';

  @override
  String get revocationRevoke => 'REVOKE';

  @override
  String get pastDirectiveDetailDeleteFromThisDevice =>
      'Delete from this device?';

  @override
  String get pastDirectiveDetailThisRemovesTheSavedDirective =>
      'This removes the saved directive from this device. The legal effect of any previously-signed paper copy is unchanged. This cannot be undone.';

  @override
  String get pastDirectiveDetailDirectiveDeletedFromThisDevice =>
      'Directive deleted from this device.';

  @override
  String get pastDirectiveDetailNoShareLogEntriesYet =>
      'No share log entries yet.';

  @override
  String get pastDirectiveDetailWeDonTTrackDelivery =>
      'We don’t track delivery or receipt confirmation (that would need a server). Add entries manually as you distribute copies.';

  @override
  String get pastDirectiveDetailGeneratedOnDemand6Pages =>
      'Generated on demand · ~6 pages';

  @override
  String get pastDirectiveDetailWhoHadACopy => 'Who had a copy';

  @override
  String get pastDirectiveDetailActions => 'Actions';

  @override
  String get pastDirectiveDetailLoadingThisDirective =>
      'Loading this directive';

  @override
  String get pastDirectiveDetailCopyToANewDirective =>
      'Copy to a new directive';

  @override
  String get pastDirectiveDetailStartWithTheseAnswers =>
      'Start a new draft with these answers, then sign it with two witnesses.';

  @override
  String get pastDirectiveDetailCopiedAsDraft =>
      'Copied as a new draft. Review it, then print, sign and date it with two witnesses — the old signature doesn’t carry over.';

  @override
  String get pastDirectiveDetailOpenThePdf => 'Open the PDF';

  @override
  String get pastDirectiveDetailPrintOrSaveForYour =>
      'Print or save for your records';

  @override
  String get pastDirectiveDetailDeleteFromThisDevice2 =>
      'Delete from this device';

  @override
  String get pastDirectiveDetailDeleteOnlyAppCopy =>
      'Removes PA MHAD’s copy only — it doesn’t revoke a signed directive.';

  @override
  String get pastDirectiveDetailSignedBy => 'SIGNED BY';

  @override
  String get pastDirectiveDetailWitness1 => 'WITNESS 1';

  @override
  String get pastDirectiveDetailWitness2 => 'WITNESS 2';

  @override
  String get pastDirectiveDetailDirective => 'Directive · ';

  @override
  String get pinDialogCreatePasscode => 'Create passcode';

  @override
  String get pinDialogBiometricAuthenticationIsNotAvailable =>
      'Biometric authentication is not available on this device. Create a passcode to protect your private data.';

  @override
  String get pinDialogCreate => 'Create';

  @override
  String get pinDialogPaMhad => 'PA MHAD';

  @override
  String get pinDialogPrivateModeLocked => 'PRIVATE MODE · LOCKED';

  @override
  String get pinDialogEnterYourPasscodeToUnlock =>
      'Enter your passcode to unlock private mode.';

  @override
  String get pinDialogSwitchToPublicMode => 'Switch to public mode';

  @override
  String get pinDialogPasscode => 'Passcode';

  @override
  String get pinDialogAtLeast4Characters => 'At least 4 characters';

  @override
  String get pinDialogConfirmPasscode => 'Confirm passcode';

  @override
  String get pinDialogUseYour => 'Use your ';

  @override
  String get pinDialogPasscode2 => 'passcode.';

  @override
  String get modeSelectionAuthenticationFailedOrWasCancelled =>
      'Authentication failed or was cancelled. Please try again.';

  @override
  String get modeSelectionHowShouldWeHandleYour =>
      'How should we handle your data?';

  @override
  String get modeSelectionYouCanChangeThisAnytime =>
      'You can change this anytime in Settings.';

  @override
  String get modeSelectionRecommended => 'RECOMMENDED';

  @override
  String get modeSelectionPrivacySetup => 'Privacy · setup';

  @override
  String get modeSelectionPrivateMode => 'Private mode';

  @override
  String get modeSelectionYourDataStaysOnThis =>
      'Your data stays on this device, encrypted. Unlock with biometrics or a passcode. You can come back to your draft anytime.';

  @override
  String get modeSelectionPublicMode => 'Public mode';

  @override
  String get modeSelectionNoDataIsSavedAfter =>
      'No data is saved after you close the app. Best for shared devices, or one-time use without leaving a trace.';

  @override
  String get sideEffectsForTheMedicationsYouRe =>
      'For the medications you’re currently taking, here are common side effects — check the ones you actually have. Noting them (especially any that affect your daily activities) helps your care team. This is common-side-effect information, not medical advice.';

  @override
  String get sideEffectsWorthDiscussingWithYourDoctor =>
      'Worth discussing with your doctor';

  @override
  String get sideEffectsOptionalAddOn => 'Optional add-on';

  @override
  String get sideEffectsAskYourDoctorOrPharmacist =>
      'Ask your doctor or pharmacist';

  @override
  String get educationCategoryBrowserNoSectionsInThisCategory =>
      'No sections in this category yet.';

  @override
  String get educationMostOfThisComesStraight =>
      'Most of this comes straight from the official PA MHAD booklet, plus a few plain-language explainers. No marketing, no opinions — just the rules and what they mean.';

  @override
  String get educationSearchArticlesGlossaryFaqs =>
      'Search articles, glossary, FAQs…';

  @override
  String get educationYourDirectiveIsYourVoice =>
      '“Your directive is your voice — written in advance, kept safe, honored when you can’t speak for yourself.”';

  @override
  String get educationPaOfficeOfMentalHealth =>
      '— PA OFFICE OF MENTAL HEALTH & SUBSTANCE ABUSE SERVICES · BOOKLET P.3';

  @override
  String get educationTypeToSearchEducationalContent =>
      'Type to search educational content…';

  @override
  String get educationBrowseAllTopics => 'Browse all topics';

  @override
  String get educationUnderstand => 'Understand ';

  @override
  String get educationYouSign => ' you sign.';

  @override
  String get learnAiPanelAskTheAi => 'Ask the AI';

  @override
  String get learnAiPanelSetUpAiAssistant => 'Set up AI assistant';

  @override
  String get learnAiPanelNotLegalOrMedicalAdvice =>
      'Not legal or medical advice.';

  @override
  String get learnAiPanelAskAQuestion => 'Ask a question…';

  @override
  String get educationArticleDetailTryIt => 'TRY IT';

  @override
  String get educationArticleDetailReadyToWriteYours => 'Ready to write yours?';

  @override
  String get educationArticleDetailTheGuidedWizardTakesAbout =>
      'The guided wizard takes about 20 minutes and works anonymously.';

  @override
  String get educationArticleDetailStartMyDirective => 'Start my directive';

  @override
  String get audioGuideCouldnTOpenTheQuestionnaire =>
      'Couldn’t open the questionnaire to print. Please try again.';

  @override
  String get audioGuideRecordYourWishesByVoice => 'Record your wishes by voice';

  @override
  String get audioGuideDescribeYourWishesOutLoud =>
      'Describe your wishes out loud, upload the recording on the Autofill page, and the AI fills your directive — you review every field before anything is added.';

  @override
  String get audioGuidePrintTheQuestionnaire => 'Print the questionnaire';

  @override
  String get audioGuidePrintItToReadAloud =>
      'Print it to read aloud while you record, or to fill in by hand first.';

  @override
  String get audioGuidePrint => 'Print';

  @override
  String get audioGuideSetTheseInTheApp => 'Set these in the app:';

  @override
  String get audioGuideHowToRecord => 'How to record';

  @override
  String get audioGuideWhatTheRecordingCanT => 'What the recording can’t fill';

  @override
  String get ulyssesClauseBeforeYouAcknowledge => 'Before you acknowledge';

  @override
  String get ulyssesClauseThisIsASignificantDecision =>
      'This is a significant decision. Once you are found incapable, the directive cannot be revoked by you until capacity returns. We strongly recommend talking it through with a peer specialist or your clinician before saving.';

  @override
  String get ulyssesClauseIUnderstand => 'I understand';

  @override
  String get ulyssesClauseSometimesDuringACrisisPeople =>
      'Sometimes during a crisis, people refuse treatment that they’d want when well. PA law honors what you wrote today, even if you protest in the moment.';

  @override
  String get ulyssesClauseSelfBindingUlysses => 'SELF-BINDING (“Ulysses”)';

  @override
  String get ulyssesClauseTieMyselfToTheMast => 'Tie myself to the mast.';

  @override
  String get ulyssesClausePerPaAct19420 =>
      'Per PA Act 194 (20 Pa.C.S. §§ 5825, 5839), this directive may be revoked only while I have capacity. Once I’m found incapable, what I wrote here stands — even over my in-the-moment protest — until capacity returns.';

  @override
  String get ulyssesClauseIAcknowledgeThis => 'I acknowledge this';

  @override
  String get ulyssesClauseRecordedInYourDirectivePdf =>
      'Recorded in your directive PDF.';

  @override
  String get ulyssesClauseBoundariesOnThisClause => 'Boundaries on this clause';

  @override
  String get exportCardsBeforeSharingEnsureThisDirective =>
      'Before sharing: ensure this directive has been signed, dated, and witnessed by two adults (18+) as required by PA Act 194. Give copies to your agent, physician, and support people.';

  @override
  String get exportCardsPrincipal => 'The person who made it';

  @override
  String get exportCardsTheExportedPdfIsNot =>
      'The exported PDF is not encrypted. Share only via channels you trust.';

  @override
  String get exportCardsImportantBeforeSharingEnsureThis =>
      'Important: Before sharing, ensure this directive has been signed, dated, and witnessed by two adults as required by PA Act 194. Give copies to your agent, physician, and support people.';

  @override
  String get pdfPreviewUsLetter8511 => 'US LETTER · 8.5 × 11 IN';

  @override
  String get pdfPreviewShare => 'Share';

  @override
  String get pdfPreviewSizedForUsLetter8 =>
      'Sized for US Letter (8.5 × 11 in) with 1-inch margins. The preview fills the width — use − / + to zoom.';

  @override
  String get pdfPreviewPages => 'PAGES';

  @override
  String get pdfPreviewClosePreview => 'Close preview';

  @override
  String get pdfPreviewRenderingPdfPreview => 'Rendering PDF preview';

  @override
  String get pdfPreviewFitPageToWindow => 'Fit page to window';

  @override
  String get pdfPreviewYourDirective => 'Your directive, ';

  @override
  String get pdfPreviewOnPaper => 'on paper.';

  @override
  String get exportSelectAtLeastOneSection =>
      'Select at least one section to include.';

  @override
  String get exportIncompleteDirective => 'Incomplete directive';

  @override
  String get exportGoBack => 'Go back';

  @override
  String get exportEditDirective => 'Edit directive';

  @override
  String get exportExportAnyway => 'Export anyway';

  @override
  String get exportExportedFileIsNotEncrypted =>
      'Exported file is not encrypted';

  @override
  String get exportThePdfYouAreAbout =>
      'The PDF you are about to share contains your full mental-health directive (names, agents, medications, signatures). It is generated unencrypted because the underlying PDF library does not support password protection.\n\nShare only via channels you trust (e.g., direct hand-off, a secure email to a specific provider). Avoid public uploads, cloud links, or untrusted messaging apps.';

  @override
  String get exportCouldnTGenerateThePdf => 'Couldn’t generate the PDF.';

  @override
  String get exportSelectAtLeastOneSection2 =>
      'Select at least one section to preview.';

  @override
  String get exportNothingToDownloadYet => 'Nothing to download yet';

  @override
  String get exportStartADirectiveFirstThen =>
      'Start a directive first — then come back here to preview, download, and print it.';

  @override
  String get exportSelectFormsToInclude => 'Select forms to include:';

  @override
  String get exportAdditionalPages => 'Additional pages:';

  @override
  String get exportPrintABlankFormFill =>
      'Print a blank form (fill in by hand)';

  @override
  String get exportPlainSignable => 'Plain (signable)';

  @override
  String get exportLegalInfoOnly => 'Legal (info only)';

  @override
  String get exportHeadsUpTheLegalLanguage =>
      'Heads up: the legal-language version is for reference only. Sign and use the plain-language official form.';

  @override
  String get exportOpenPdf => 'Open PDF';

  @override
  String get exportOpenWalletCardPdf => 'Open wallet card (PDF)';

  @override
  String get exportWalletCardLanguage => 'Card language';

  @override
  String get exportWalletCardLanguageHelp =>
      'Hospital staff read this card. Choose the language that works for them — you can print one of each.';

  @override
  String get exportDownload => 'Download';

  @override
  String get exportFhirJson => 'FHIR JSON';

  @override
  String get exportFhirXml => 'FHIR XML';

  @override
  String get exportCsv => 'CSV';

  @override
  String get exportZipBundle => '.zip bundle';

  @override
  String get exportDoneBackToHome => 'Done — back to home';

  @override
  String get exportCopiedToClipboard => 'Copied to clipboard.';

  @override
  String get exportCouldnTSaveTheFile =>
      'Couldn’t save the file. Please try again.';

  @override
  String get exportExportedYourDirectiveBundlePdf =>
      'Exported your directive bundle — PDF, JSON, XML and CSV.';

  @override
  String get exportCouldNotBuildTheZip => 'Could not build the .zip bundle.';

  @override
  String get exportCouldnTGenerateTheWallet =>
      'Couldn’t generate the wallet card. Please try again.';

  @override
  String get exportYourOfficialDirective => 'Your official directive';

  @override
  String get exportKeepACopy => 'Keep a copy';

  @override
  String get exportAdvancedDataExports => 'Advanced · data exports';

  @override
  String get exportDeclarationPowerOfAttorneyMost =>
      'Declaration + Power of Attorney (most complete)';

  @override
  String get exportTreatmentPreferencesOnlyNoAgent =>
      'Treatment preferences only (no agent)';

  @override
  String get exportAgentAuthorityOnlyNoPersonal =>
      'Agent authority only (no personal preferences)';

  @override
  String get exportSupplementaryLegalInformation =>
      'Supplementary legal information';

  @override
  String get exportAdditionalLegalReferenceInformation =>
      'Additional legal reference information';

  @override
  String get exportDistributionChecklistNotes =>
      'Distribution checklist & notes';

  @override
  String get exportBlankPagesForHandwrittenNotes =>
      'Blank pages for handwritten notes';

  @override
  String get exportSpanishReferenceCopy => 'Spanish copy for reference';

  @override
  String get exportSpanishReferenceCopyHelp =>
      'Adds a Spanish translation of your filled-in form at the end. Sign only the English form — it is the legal document.';

  @override
  String get pdfMetaTitle => 'PA Mental Health Advance Directive';

  @override
  String get pdfMetaSubject =>
      'Pennsylvania Mental Health Advance Directive — Act 194 of 2004';

  @override
  String get pdfSuppHeader => 'Supplementary Legal Information';

  @override
  String get pdfSuppFooter => 'Supplementary Information — PA Act 194';

  @override
  String get pdfSuppTitle =>
      'SUPPLEMENTARY INFORMATION — PA Act 194 (20 Pa.C.S. Chapter 58)';

  @override
  String get pdfSuppIntro =>
      'The following summarizes key statutory provisions that the official form does not restate. It is provided for information only and is not legal or medical advice — consult a licensed Pennsylvania attorney about your situation.';

  @override
  String get pdfSuppSectionRights =>
      '1 · Your rights and what providers must do';

  @override
  String get pdfSuppComplyTitle => 'Providers must comply (§§ 5804, 5842)';

  @override
  String get pdfSuppComplyBody =>
      'Attending physicians and mental health care providers must comply with your directive, and with your agent’s decisions to the same extent as if you had made them. A provider who cannot comply must promptly tell you (or your agent/guardian), document the reasons, make every reasonable effort to assist a transfer to a provider who will comply — and treat you consistently with the directive while the transfer is pending.';

  @override
  String get pdfSuppAskTitle => 'Asking about your directive (§ 5807)';

  @override
  String get pdfSuppAskBody =>
      'Providers must ask whether you have a directive when you come into their care, may NOT require one as a condition of treatment, and may not accept or refuse you based only on whether you have one.';

  @override
  String get pdfSuppEmergencyTitle =>
      'Emergencies and involuntary treatment (§ 5843(a))';

  @override
  String get pdfSuppEmergencyBody =>
      'Your directive governs your voluntary mental health care. It does not change the separate standards for involuntary emergency examination and treatment under the Mental Health Procedures Act (50 P.S. §§ 7302–7304) — treatment over your refusal is only available through those involuntary-commitment procedures, with their own protections.';

  @override
  String get pdfSuppCourtTitle => 'Urgent court review (§ 5843(d))';

  @override
  String get pdfSuppCourtBody =>
      'If following the directive could cause irreparable harm or death, an interested party may petition the orphans’ court, which must issue an order within 72 hours.';

  @override
  String get pdfSuppSectionAgent => '2 · Your agent';

  @override
  String get pdfSuppDecideTitle =>
      'Your agent decides as YOU would (§ 5836(d))';

  @override
  String get pdfSuppDecideBody =>
      'Your agent must make the decision you would make if you were able — guided by your instructions and known preferences, after consulting your providers about prognosis, alternatives and side effects — not what the agent personally thinks is best.';

  @override
  String get pdfSuppRecordsTitle => 'Records access (§ 5836(e))';

  @override
  String get pdfSuppRecordsBody =>
      'Your agent has the same rights as you to request, examine, copy, and consent (or refuse consent) to disclosure of your mental health records — but may not disclose them except as needed to carry out the agent’s duties.';

  @override
  String get pdfSuppLimitsTitle =>
      'Hard limits on agent authority (§ 5836(b)–(c))';

  @override
  String get pdfSuppLimitsBody =>
      'No agent can ever consent to psychosurgery or the termination of parental rights. Electroconvulsive therapy, experimental procedures, and research require your SPECIFIC authorization in the directive (the initialed items on the form).';

  @override
  String get pdfSuppRemoveTitle => 'Removing an agent (§§ 5837, 5806)';

  @override
  String get pdfSuppRemoveBody =>
      'An agent can be removed for incapacity, willful noncompliance with your directive, assault or threats against you, coercion, voluntary withdrawal, or divorce. Interested parties may challenge an agent in the orphans’ court, and an agent who willfully fails to comply may be removed and liable for damages.';

  @override
  String get pdfSuppDivorceTitle => 'Divorce (§ 5838)';

  @override
  String get pdfSuppDivorceBody =>
      'If your agent is your spouse, the designation is automatically revoked the moment either of you files for divorce — unless your power of attorney clearly says it should continue.';

  @override
  String get pdfSuppGuardianTitle => 'If a court appoints a guardian (§ 5841)';

  @override
  String get pdfSuppGuardianBody =>
      'Your mental health power of attorney stays effective even after a guardianship adjudication, and the court is directed to prefer letting your agent continue making your mental health decisions. A guardian is bound by the same obligations as an agent.';

  @override
  String get pdfSuppSectionForce => '3 · Your directive’s legal force';

  @override
  String get pdfSuppConflictTitle => 'If documents conflict (§ 5844)';

  @override
  String get pdfSuppConflictBody =>
      'Between conflicting mental health instruments, the one signed latest controls. A mental health power of attorney ALWAYS prevails over a general power of attorney, regardless of which was signed first.';

  @override
  String get pdfSuppOutOfStateTitle => 'Out-of-state documents (§ 5845)';

  @override
  String get pdfSuppOutOfStateBody =>
      'A mental health power of attorney executed in another state is valid in Pennsylvania if it conforms to that state’s law, unless the agent’s decisions would conflict with Pennsylvania law.';

  @override
  String get pdfSuppTamperTitle => 'Tampering is a crime (§ 5806)';

  @override
  String get pdfSuppTamperBody =>
      'Willfully concealing, cancelling, altering, defacing or destroying a directive without your consent, forging one so that your care changes, or causing someone to sign one through fraud, duress, or undue influence is a felony of the third degree.';

  @override
  String get pdfNotesHeader => 'Checklist & Notes';

  @override
  String get pdfNotesTitle => 'YOUR MHAD CHECKLIST & NOTES';

  @override
  String get pdfNotesDistribution => 'Distribution — Who Should Get Copies';

  @override
  String get pdfNotesAgent => 'My designated agent';

  @override
  String get pdfNotesAlternate => 'My alternate agent';

  @override
  String get pdfNotesPhysician => 'My attending physician / psychiatrist';

  @override
  String get pdfNotesTherapist => 'My therapist / counselor';

  @override
  String get pdfNotesHospital => 'My local hospital';

  @override
  String get pdfNotesFamily => 'Family members';

  @override
  String get pdfNotesFriends => 'Close friends in my support network';

  @override
  String get pdfNotesClergy => 'Clergy / spiritual advisor';

  @override
  String get pdfNotesAttorney => 'My attorney';

  @override
  String get pdfNotesKeptCopy => 'Kept one copy with my important papers';

  @override
  String get pdfNotesStorage => 'Storage Reminders';

  @override
  String get pdfNotesOriginalSafe =>
      'Original is in a safe, easy-to-find place';

  @override
  String get pdfNotesAgentsKnow =>
      'Agent and alternate agent know where the original is';

  @override
  String get pdfNotesNotDepositBox => 'NOT in a safety deposit box';

  @override
  String get pdfNotesScanned => 'Scanned copy stored online or digitally';

  @override
  String get pdfNotesCopies => 'Made multiple copies';

  @override
  String get pdfNotesCapacity => 'Capacity Protection';

  @override
  String get pdfNotesCapacityLetter =>
      'Obtained letter from treating doctor confirming capacity at time of execution';

  @override
  String get pdfNotesDiscussions => 'Discussions Completed';

  @override
  String get pdfNotesDiscussedAgent => 'Discussed preferences with my agent';

  @override
  String get pdfNotesDiscussedPhysician =>
      'Discussed preferences with my attending physician';

  @override
  String get pdfNotesDiscussedFamily => 'Discussed with family members';

  @override
  String get pdfNotesRenewal => 'Renewal Planning';

  @override
  String get pdfNotesCalendar => 'Marked calendar for 2-year expiration date';

  @override
  String get pdfNotesReexecute =>
      'Plan to review and re-execute before expiration';

  @override
  String get pdfNotesPersonal => 'Personal Notes';

  @override
  String get pdfLegalLangHeader => 'Legal-Language Version (Informational)';

  @override
  String get pdfLegalLangFooter =>
      'Legal-language version · informational only';

  @override
  String get pdfLegalLangTitle => 'LEGAL-LANGUAGE VERSION — INFORMATIONAL ONLY';

  @override
  String get pdfLegalLangNotice =>
      'This is NOT the document you sign. It restates your directive in formal statutory voice for reference only and has not been attorney-reviewed. The official PA MHAD form (your signed copy) is the authoritative, legally valid directive.';

  @override
  String get pdfLegalLangFootnote =>
      'Derived from the same data as your official directive. Verify against counsel before relying on this rendering.';

  @override
  String get pdfLegalLangNamePlaceholder => '(PRINCIPAL NAME)';

  @override
  String get pdfLegalLangAddressPlaceholder => '(address)';

  @override
  String pdfLegalLangAgentClause(String name, String address) {
    return '$name, residing at $address';
  }

  @override
  String pdfLegalLangAgentClauseWithRelationship(
    String name,
    String relationship,
    String address,
  ) {
    return '$name, $relationship, residing at $address';
  }

  @override
  String pdfLegalLangIntro(String name) {
    return 'I, $name, having capacity to make mental health decisions and being at least eighteen (18) years of age or an emancipated minor, do hereby execute this Mental Health Advance Directive pursuant to Pennsylvania Act 194 of 2004, 20 Pa.C.S. Ch. 58.';
  }

  @override
  String get pdfLegalLangEffective =>
      'This Directive shall become effective upon a written determination by a psychiatrist and one of the following: another psychiatrist, a licensed psychologist, a family physician, an attending physician, or a mental health treatment professional (whenever possible, one of whom is a treating professional) that I am incapable of making mental health treatment decisions.';

  @override
  String pdfLegalLangCondition(String condition) {
    return 'I have further stated the following regarding when this Directive takes effect: “$condition”';
  }

  @override
  String pdfLegalLangAgent(String agent) {
    return 'I hereby appoint $agent as my mental health care agent, with the authority enumerated in 20 Pa.C.S. § 5836.';
  }

  @override
  String pdfLegalLangAlternate(String agent) {
    return 'Should my agent be unable or unwilling to serve, I appoint $agent as my alternate mental health care agent.';
  }

  @override
  String get pdfLegalLangTermination =>
      'This Directive shall terminate two (2) years from the date of execution unless, at the time of expiration, I am incapable of making mental health treatment decisions, in which case it shall remain in effect until my capacity returns.';

  @override
  String get pdfLegalLangPreferences =>
      'I have additionally stated preferences regarding treatment modalities, medications, treatment facility, and other instructions in the accompanying official form, which constitutes the complete and authoritative expression of my wishes.';

  @override
  String get exportOpenThePdfDirectiveIn =>
      'Open the PDF directive in your viewer to print or save it';

  @override
  String get exportDownloadAnEditableCopyOf =>
      'Download a locked, editable copy of your directive';

  @override
  String get exportExportAsFhirJsonFor =>
      'Export as FHIR JSON for electronic health records';

  @override
  String get exportExportAsFhirXmlFor =>
      'Export as FHIR XML for electronic health records';

  @override
  String get exportExportAsCsvSpreadsheet => 'Export as CSV spreadsheet';

  @override
  String get exportDownloadEverythingPdfJsonXml =>
      'Download everything (PDF, JSON, XML, CSV) as a zip bundle';

  @override
  String get exportYourDirective => 'Your directive,\n';

  @override
  String get appThemeWarmTeal => 'Warm Teal';

  @override
  String get appThemeBalancedCalmProfessional =>
      'Balanced, calm, professional.';

  @override
  String get appThemeDeepNavy => 'Deep Navy';

  @override
  String get appThemeFormalSteadyHighContrast =>
      'Formal, steady, high-contrast.';

  @override
  String get appThemeSageGreen => 'Sage Green';

  @override
  String get appThemeSoftNaturalApproachable => 'Soft, natural, approachable.';

  @override
  String get aiSetupReplyWithTheSingleWord => 'Reply with the single word: ok';

  @override
  String get aiSetupRemoveApiKey => 'Remove API Key?';

  @override
  String get aiSetupAiFeaturesWillBeDisabled =>
      'AI features will be disabled until a new key is added.';

  @override
  String get aiSetupApiKeyRemoved => 'API key removed';

  @override
  String get aiSetupAiAssistantSetup => 'AI assistant setup';

  @override
  String get aiSetupYourApiKeyWillNot =>
      'Your API key will not be saved permanently. It is kept in memory for this session, with a temporary copy for up to 10 minutes so you can recover it if the app reloads — then discarded when you close the app or clear your data.';

  @override
  String get aiSetupStep1OpenAPrivate =>
      'Step 1: Open a private/incognito window';

  @override
  String get aiSetupYouLlNeedToSign =>
      'You’ll need to sign into your Google account to get an API key. To protect your login on shared or public devices, open a private browsing window first:';

  @override
  String get aiSetupOnAPhoneTapThe =>
      'On a phone: tap the menu (⋮ or ⋯) and select “New Incognito Tab” or “New Private Tab”.';

  @override
  String get aiSetupYourGoogleLoginWillBe =>
      'Your Google login will be automatically forgotten when you close the private window.';

  @override
  String get aiSetupPrivacyNotice => 'Privacy notice';

  @override
  String get aiSetupHowYourDataIsHandled => 'How your data is handled';

  @override
  String get aiSetupCommonQuestions => 'Common questions';

  @override
  String get aiSetupRemoveApiKey2 => 'Remove API key';

  @override
  String get aiSetupCreateAnApiKey => 'Create an API key';

  @override
  String get aiSetupCreateANewApiKey =>
      'Create a new API key on the API keys page; the defaults are fine.';

  @override
  String get aiSetupCopyAndPasteBelow => 'Copy and paste below';

  @override
  String get aiSetupPasteFromClipboard => 'Paste from clipboard';

  @override
  String get aiSetupTestingConnection => 'Testing connection';

  @override
  String get accessibilitySettingsAdjustHowTheAppFeels =>
      'Adjust how the app feels for you. Changes apply everywhere instantly.';

  @override
  String get accessibilitySettingsHowToUseReadAloud => 'How to use read-aloud';

  @override
  String get accessibilitySettingsResetAccessibilitySettings =>
      'Reset accessibility settings';

  @override
  String get accessibilitySettingsReadThisPageAloud => 'Read this page aloud';

  @override
  String get accessibilitySettingsYourBrowserAndDeviceAlready =>
      'Your browser and device already have read-aloud built in — they work better than an in-app reader, so use one of these:';

  @override
  String get accessibilitySettingsPeopleWhoITrustWill =>
      'People who I trust will make my decisions if I can’t.';

  @override
  String get accessibilitySettingsEnglish => 'English';

  @override
  String get accessibilitySettingsEspaOl => 'Español';

  @override
  String get accessibilitySettingsAccessibility => 'Accessibility';

  @override
  String get accessibilitySettingsTextSize => 'Text size';

  @override
  String get accessibilitySettingsDyslexiaFriendlyFont =>
      'Dyslexia-friendly font';

  @override
  String get accessibilitySettingsBoldText => 'Bold text';

  @override
  String get accessibilitySettingsReduceMotion => 'Reduce motion';

  @override
  String get accessibilitySettingsHighContrast => 'High contrast';

  @override
  String get accessibilitySettingsReadAloud => 'Read aloud';

  @override
  String get accessibilitySettingsRightClickThePageRead =>
      'Right-click the page → “Read aloud” (Edge), or use the Reading mode / an extension in Chrome. Edge: Ctrl+Shift+U.';

  @override
  String get accessibilitySettingsSelectTextTapListenOr =>
      'Select text → tap “Listen”, or turn on Settings → Accessibility → Select to Speak / TalkBack.';

  @override
  String get accessibilitySettingsSettingsAccessibilitySpokenContentTurn =>
      'Settings → Accessibility → Spoken Content → turn on “Speak Screen”, then swipe down with two fingers.';

  @override
  String get accessibilitySettingsNarratorCtrlWinEnterOr =>
      'Narrator: Ctrl+Win+Enter. Or use Edge’s Read aloud above.';

  @override
  String get accessibilitySettingsSystemSettingsAccessibilitySpokenContent =>
      'System Settings → Accessibility → Spoken Content → “Speak selection”, then press Option+Esc.';

  @override
  String get privacyPolicyPaMhadAppPrivacyPolicy => 'PA MHAD privacy policy';

  @override
  String get privacyPolicyReviewLegalDisclaimer => 'Review legal disclaimer';

  @override
  String get privacyPolicyDataWeCollect => 'Data we collect';

  @override
  String get privacyPolicyThisAppCollectsOnlyThe =>
      'This app collects only the information you enter into your Mental Health Advance Directive forms, including:\n  - Personal information (name, address, phone, date of birth)\n  - Agent and witness information\n  - Treatment preferences and medication lists\n  - Additional instructions\n\nWe do not collect analytics, crash reports, device identifiers, or location data.';

  @override
  String get privacyPolicyHowDataIsStoredProtected =>
      'How data is stored & protected';

  @override
  String get privacyPolicyAiFeaturesThirdPartyData =>
      'AI features & third-party data sharing';

  @override
  String get privacyPolicyIfYouChooseToUse =>
      'If you choose to use the optional AI features (AI Assistant chat or AI Suggest), text you submit is sent to the AI provider you select — Google Gemini by default, or Anthropic Claude, OpenAI, or xAI Grok if you choose one and add your own key — for processing.\n\nOn Google’s Gemini free tier, Google may:\n  - Use your input/output data to improve their products\n  - Allow human reviewers to read your inputs and outputs\n  - Retain data indefinitely (no automatic expiration)\nOther providers handle your data under their own API data policies — review the policy of whichever provider you use.\n\nThe app strips common personally identifiable information (SSNs, phone numbers, emails, dates of birth, addresses, names, and facility names) before sending your text to any provider, but this is a best-effort filter and cannot guarantee complete removal.\n\nAI features are entirely optional. The app is fully functional without them.';

  @override
  String get privacyPolicyGeminiFreeTierDataPractices =>
      'Gemini free tier data practices';

  @override
  String get privacyPolicyIfYouUseTheAi =>
      'If you use the AI features with Google’s free Gemini tier, be aware of the following:\n\n1. Google retains AI conversation data indefinitely on the free tier. There is no automatic expiration.\n\n2. Human reviewers at Google may read your inputs and outputs as part of their quality and safety processes.\n\n3. Data sent to Gemini cannot be recalled or deleted by you or by this app. Once submitted, it is under Google’s control.\n\n4. If you are concerned about data privacy, consider upgrading to the paid Gemini tier, which offers stronger data protection policies and does not use your data for model training.\n\nIf you select a different provider (Anthropic, OpenAI, or xAI) instead of Gemini, that provider’s own data and retention policy applies — review it before sending sensitive content.\n\nYou can avoid all third-party data sharing by not using the AI features.';

  @override
  String get privacyPolicyHealthDataTitle => 'How we treat your health data';

  @override
  String get privacyPolicyHealthDataPromises =>
      'What you write in your directive is health data. (1) We collect mental-health treatment-preference data **solely** to help you create your advance directive. (2) We **do not sell** your health data — there is no commercial recipient. (3) Besides the lookups you start (a medication or condition name, a doctor’s name, or a ZIP code — see “No third-party tracking”), the only third party that may receive any of your text is the AI provider you choose (Google Gemini by default, or Anthropic, OpenAI, or xAI), and **only** if you opt in to AI features each session. (4) We use no analytics, advertising or tracking code, no tracking pixels and no cookies. (5) You can erase everything in this browser at any time with “Start over”, which also erases a locked copy kept on this device.\n\nFor questions about your privacy rights, contact the developer using the channels listed in the Contact section below.';

  @override
  String get privacyPolicyHealthDataPromisesHandoff =>
      'What you write in your directive is health data. (1) We collect mental-health treatment-preference data **solely** to help you create your advance directive. (2) We **do not sell** your health data — there is no commercial recipient. (3) This app never sends your directive to a third party. The only things it sends are the lookups you start — a medication or condition name, a doctor’s name, or a ZIP code — to the services listed under “No third-party tracking”. If you choose to use the AI help, you copy instructions into an outside AI service yourself; that service receives **only** what you paste or attach there, and before your first copy in a session the app shows a notice that the service’s own terms apply. (4) We use no analytics, advertising or tracking code, no tracking pixels and no cookies. (5) You can erase everything in this browser at any time with “Start over”, which also erases a locked copy kept on this device.\n\nFor questions about your privacy rights, contact the developer using the channels listed in the Contact section below.';

  @override
  String get privacyPolicyMedicalReferenceLookupsUS =>
      'Medical reference lookups (U.S. government data)';

  @override
  String get privacyPolicyToHelpYouFillIn =>
      'To help you fill in and understand your directive, the app looks things up in free, public U.S. government databases. These lookups use ONLY the single term or code needed for that lookup. They never receive your identity (your name, date of birth, address, or phone), the people you name (agents, witnesses, guardian), or your saved directive.\n\nWhat is sent, and to whom:\n  - Medication name you type → NLM RxTerms (autocomplete).\n  - Condition name you type → NLM ICD-10-CM (diagnosis lookup).\n  - A doctor / provider name you type into the optional doctor search → NLM NPI registry, used only to look that provider up in the public registry of healthcare providers.\n  - A condition (by its ICD-10 code) or a medication (by name, resolved to a code via NLM RxNav) → NLM MedlinePlus Connect, to fetch a plain-language explanation.\n  - A medication name → openFDA (U.S. Food & Drug Administration), to fetch that drug’s official FDA label, which is used to ground the side-effects list.\n\nEach request contains only what you typed into that search, or the code it found — nothing else from your directive.\n\nNLM, NIH, and the FDA are not responsible for this product and do not endorse or recommend it. These services are for information only and are not medical advice — consult a qualified professional. The NLM Clinical Table services are rate-limited to 20 requests/second.\n\nSources: U.S. National Library of Medicine (RxTerms, ICD-10-CM, NPI registry, RxNav, MedlinePlus Connect); U.S. Food & Drug Administration (openFDA).';

  @override
  String get privacyPolicyPdfExportSharing => 'PDF export & sharing';

  @override
  String get privacyPolicyWhenYouExportAPdf =>
      'When you export a PDF of your directive, it is generated locally on your device. Sharing the PDF (via email, messaging, etc.) sends it through your device’s standard sharing mechanism. The app cannot control where the PDF is stored once shared.';

  @override
  String get privacyPolicyYourRights => 'Your rights';

  @override
  String get privacyPolicyYouCanDeleteAnyDirective =>
      'You can delete any directive at any time from the home screen. Deleting a directive removes all its data (personal information, agents, medications and treatment choices) from this browser tab.\n\nTo erase a locked copy kept on this device right away, choose “Delete saved progress” or “Start over”, or clear this site’s data in your browser settings.\n\nYou can remove your AI provider API key(s) at any time from the AI Setup screen.';

  @override
  String get privacyPolicyNoThirdPartyTracking => 'No third-party tracking';

  @override
  String get privacyPolicyThisAppDoesNotInclude =>
      'This app does not include any third-party analytics SDKs, advertising frameworks, crash reporting services (such as Firebase, Crashlytics, or Sentry), or tracking pixels.\n\nThe app is downloaded from GitHub Pages; GitHub, which hosts it, logs your IP address for security. When it opens, the app contacts nothing else: its display engine and fonts come with it. The only outside connections it makes after that are:\n  - Your chosen AI provider — Google Gemini (default), Anthropic, OpenAI, or xAI — only when you use AI features\n  - NIH/NLM Clinical Table Search Service — medication, condition, and provider (doctor) lookups\n  - NLM MedlinePlus Connect & RxNav — plain-language condition and medication explanations (sends only an ICD-10 code or a medication name)\n  - openFDA / U.S. FDA — official drug labels used to ground the side-effects list (sends only a medication name)\n  - Zippopotam.us and the U.S. FCC’s Area API — only when you tap to fill city, county and state from a ZIP code (sends the ZIP code, then that area’s map coordinates)\n  - Your browser’s speech recognition — only if you use voice dictation; browsers such as Chrome and Edge send the recording to their maker’s servers to turn it into text.\n  - Google’s servers (fonts.gstatic.com) — only if text you type or paste has a character the app’s fonts lack, such as an emoji or Chinese or Arabic writing: your browser then downloads a font for it. Google sees your IP address and which font was needed, not your text.\n\nEach lookup receives only what you typed into that search, or the code or ZIP code being looked up — never your directive. No data is sent to the app developer at any time.';

  @override
  String get privacyPolicyHipaaCompliance => 'HIPAA & compliance';

  @override
  String get privacyPolicyThisAppIsNotHipaa =>
      'This app is NOT HIPAA-compliant. It is not a covered entity or business associate under HIPAA. The app is intended for personal use by individuals preparing their own mental health advance directives.\n\nWhile this app implements the privacy measures described above, it has not been independently audited or certified for compliance with any privacy regulation. If you require verified regulatory compliance, consult with a privacy professional before use.';

  @override
  String get privacyPolicyBreachNotification => 'Breach notification';

  @override
  String get privacyPolicyInAccordanceWithTheFtc =>
      'In accordance with the FTC Health Breach Notification Rule, if a security breach exposes your health information, we will give notice within 60 calendar days of discovering it. Because the app collects no contact details, that notice is an in-app notice plus a notice posted on the hosted privacy policy page for at least 90 days.\n\nThis app keeps your directive in your browser and has no server-side database, so a breach would most likely involve the code the app is served from or one of the outside services named in this policy. If one of them notifies us of a breach affecting data sent through the app, we will pass that notification along in the same way.';

  @override
  String get privacyPolicyContact => 'Contact';

  @override
  String get settingsBrightness => 'Brightness';

  @override
  String get settingsScreenshotProtection => 'Screenshot protection';

  @override
  String get settingsAdminToolTitle => 'Admin: data update tool';

  @override
  String get settingsAdminToolSubtitle =>
      'Maintainer only — passphrase required. Hidden at launch.';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsPaMentalHealthAdvanceDirective =>
      'PA Mental Health Advance Directive\nUnder Pennsylvania Act 194 of 2004 (effective January 29, 2005)\n\nThis app helps you document your mental health treatment preferences. It is not legal or medical advice, and not a substitute for a licensed attorney or clinician. See the full Legal Disclaimer above for details.\n\nYour directive is valid for two years from the date you sign it — unless you are found incapable of making mental health decisions at the time it would expire, in which case it stays in effect until your capacity returns.\n\nForm content based on the official PA MHAD booklet published by the Disabilities Law Project (2005).';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsLegalPrivacy => 'Legal & privacy';

  @override
  String get settingsChooseAProviderAndAdd =>
      'Choose a provider and add your API key';

  @override
  String get settingsTextSizeDyslexiaFontBold =>
      'Text size, dyslexia font, bold text, contrast, language';

  @override
  String get settingsHowYourDataIsStored =>
      'How your data is stored and protected';

  @override
  String get settingsPrivacyPermissions => 'Privacy & permissions';

  @override
  String get settingsWhatPermissionsTheAppUses =>
      'What permissions the app uses, and what we promise about each';

  @override
  String get settingsLegalDisclaimer => 'Legal disclaimer';

  @override
  String get settingsTermsLimitationsAndYourLegal =>
      'Terms, limitations, and your legal rights';

  @override
  String get assistantMessageWidgetsVerifiedWithWebSearch =>
      'Verified with web search';

  @override
  String get assistantMessageWidgetsSources => 'Sources';

  @override
  String get assistantMessageWidgetsVerifyOnTheWeb => 'Verify on the web';

  @override
  String get assistantMessageWidgetsAiIsTyping => 'AI is typing';

  @override
  String get assistantContextPanelAskAboutFormTypesAgents =>
      'Ask about form types, agents, treatment preferences, or anything in the PA MHAD booklet. Try one of these:';

  @override
  String get assistantContextPanelPiiRedactionOn => 'PII REDACTION ON';

  @override
  String get assistantContextPanelNamesAddressesPhoneNumbersAnd =>
      'Names, addresses, phone numbers, and dates are replaced with placeholders before sending to Gemini. Suggestions come back with placeholders filled in locally.';

  @override
  String get assistantContextPanelContextTheAiSees => 'Context the AI sees';

  @override
  String get assistantContextPanelSuggestedPrompts => 'Suggested prompts';

  @override
  String get assistantContextPanelWhatICanHelpWith => 'What I can help with';

  @override
  String get assistantContextPanelPrivacy => 'Privacy';

  @override
  String get assistantContextPanelFormType => 'Form type';

  @override
  String get assistantContextPanelCurrentStep => 'Current step';

  @override
  String get assistantContextPanelFilledFields => 'Filled fields';

  @override
  String get assistantContextPanelPii => 'PII';

  @override
  String get assistantTheReplyFailed => 'The reply failed.';

  @override
  String get assistantStillFailingCheckYourConnection =>
      'Still failing — check your connection or key.';

  @override
  String get assistantClearConversation => 'Clear conversation?';

  @override
  String get assistantThisWillEraseAllMessages =>
      'This will erase all messages. This cannot be undone.';

  @override
  String get assistantClear => 'Clear';

  @override
  String get assistantToUseTheAiAssistant =>
      'To use the AI assistant, set up an AI key — Gemini’s free tier works.';

  @override
  String get assistantSetUpFree => 'Set Up (Free)';

  @override
  String get assistantPersonalInfoRemoved => 'Personal info removed';

  @override
  String get assistantAskMeAnythingAboutYour =>
      'Ask me anything about your\nPA Mental Health Advance Directive';

  @override
  String get assistantSuggestedQuestions => 'Suggested questions:';

  @override
  String get assistantClearConversation2 => 'Clear conversation';

  @override
  String get assistantApiKeySettings => 'API key settings';

  @override
  String get assistantAskAQuestionAboutYour =>
      'Ask a question about your directive…';

  @override
  String get assistantSend => 'Send';

  @override
  String get directiveFormChoiceWithAPoaOnlyForm =>
      'With a POA-only form, your agent will have authority to make mental health care decisions on your behalf, but the document will not include your personal treatment preferences.\n\nConsider using the Combined form instead to document both your preferences AND appoint an agent. This gives your care team the most guidance.';

  @override
  String get directiveFormChoiceContinueWithPoa => 'Continue with POA';

  @override
  String get directiveFormChoiceYouCanSwitchFormTypes =>
      'You can switch form types later if you change your mind — Combined is the broadest.';

  @override
  String get directiveFormChoiceCombinedDirective => 'Combined directive';

  @override
  String get directiveFormChoiceTreatmentPreferencesAndATrusted =>
      'Treatment preferences and a trusted decision-maker, in one document. 11 short steps · about 20 minutes.';

  @override
  String get directiveFormChoiceStartNow => 'Start now';

  @override
  String get directiveFormChoiceNotSureWhichFormFits =>
      'Not sure which form fits? Take the 4-question quiz.';

  @override
  String get directiveFormChoiceHelpMeChoose => 'Help me choose →';

  @override
  String get directiveFormChoicePowerOfAttorneyOnly => 'Power of attorney only';

  @override
  String get directiveFormChoiceTakeThe4QuestionQuiz =>
      'Take the 4-question quiz to choose a form';

  @override
  String get webLandingALegalDocumentThatTells =>
      'A legal document that tells doctors, family, and a person you trust how to care for you if you can’t speak for yourself. Free, anonymous, and takes about 20 minutes.';

  @override
  String get webLandingYouReWorkingAnonymouslyNothing =>
      'You’re working anonymously. Nothing is saved unless you choose.';

  @override
  String get webLandingHowThisWorks => 'HOW THIS WORKS →';

  @override
  String get webLandingAnMhadIsYourVoice =>
      '“An MHAD is your voice when you can’t speak for yourself.”';

  @override
  String get webLandingPaMhadBookletOfficeOf =>
      '— PA MHAD booklet · Office of Mental Health';

  @override
  String get webLandingReadTheBasics => 'Read the basics →';

  @override
  String get webLandingPennsylvaniaAct194Of2004 =>
      'Pennsylvania · Act 194 of 2004';

  @override
  String get webLandingOurPrivacyPromise => 'Our privacy promise';

  @override
  String get webLandingFromTheBooklet => 'From the booklet';

  @override
  String get webLandingPrintBlankForm => 'Print blank form';

  @override
  String get webLandingTheBasics => 'The basics';

  @override
  String get webLandingMakeAMentalHealth => 'Make a mental health ';

  @override
  String get webLandingAdvanceDirective => 'advance directive.';

  @override
  String get homeToolsGridCrisisHelp => 'Crisis help';

  @override
  String get homeDirectiveHeroDraft => '● Draft';

  @override
  String get homeDirectiveHeroContinueWhereYouLeftOff =>
      'Continue where you left off';

  @override
  String get facilitatorGetHelpEvidenceBased => 'Find support · evidence-based';

  @override
  String get facilitatorTalkToSomeoneTrained => 'Talk to someone trained';

  @override
  String get facilitatorPennsylvaniaPeerSpecialistsAndRights =>
      'Pennsylvania peer specialists and rights advocates help walk you through the form. Free; no booking system inside this app — call or visit a partner below.';

  @override
  String get facilitatorPrintReviewItTogether => 'Print + review it together';

  @override
  String get facilitatorPrintOrScreenShareYour =>
      'Print or screen-share your draft and walk through it with a friend, family member, or peer. They can’t change anything in your app — that stays in your hands.';

  @override
  String get facilitatorEmailADraftToMy => 'Email a draft to my clinician';

  @override
  String get facilitatorGenerateThePdfInExport =>
      'Generate the PDF in Export, then send it via your phone’s email app. Ask your therapist or psychiatrist for comments. You’ll transcribe their suggestions back into the form yourself — this app doesn’t connect to their EHR.';

  @override
  String get facilitatorCall => 'Call';

  @override
  String get facilitatorOpenWebsite => 'Open website';

  @override
  String get legalSheetFullLegalDisclosure => 'Full legal disclosure';

  @override
  String get legalSheetTheEightSectionsBelowWere =>
      'The eight sections below were accepted at first launch. Tap to expand.';

  @override
  String get legalSheetFullLegalSections => 'Full legal sections';

  @override
  String get legalSheetNotLegalOrMedicalAdvice => 'Not legal or medical advice';

  @override
  String get legalSheetNoProfessionalRelationship =>
      'No professional relationship';

  @override
  String get legalSheetUseAtYourOwnRisk => 'Use at your own risk';

  @override
  String get legalSheetRequirementsForAValidDirective =>
      'Requirements for a valid directive';

  @override
  String get legalSheetTwoYearValidity => 'Two-year validity';

  @override
  String get legalSheetRevocation => 'Revocation';

  @override
  String get legalSheetPrivacyAiFeatures => 'Privacy & AI features';

  @override
  String get legalSheetResourcesAssistance => 'Resources & assistance';

  @override
  String get legalSheet988SuicideCrisisLifeline =>
      '988 Suicide & Crisis Lifeline';

  @override
  String get legalSheetThisAppHelpsPennsylvaniaResidents =>
      'This app helps Pennsylvania residents document their treatment preferences under ';

  @override
  String get legalSheetPaAct194Of2004 => 'PA Act 194 of 2004';

  @override
  String get legalSheetTheInformationIsForInformational =>
      '. The information is for informational purposes only and does ';

  @override
  String get legalSheetConstituteLegalOrMedicalAdvice =>
      ' constitute legal or medical advice.';

  @override
  String get legalSheetItIsNotAMedical =>
      'It is not a medical device. It does not diagnose, treat, cure, or prevent any condition. For treatment decisions, consult a qualified mental health professional. For legal questions, consult a licensed PA attorney.';

  @override
  String get legalSheetUseOfThisAppDoes => 'Use of this app does ';

  @override
  String get legalSheetCreateAnAttorneyClientRelationship =>
      ' create an attorney–client relationship, a provider–patient relationship, or any other professional relationship between you and the developer.';

  @override
  String get legalSheetYouAreSolelyResponsibleFor =>
      'You are solely responsible for making sure your directive meets all legal requirements under PA law, including proper execution with witnesses.';

  @override
  String get legalSheetInPlainTermsThisApp =>
      'In plain terms: this app helps you put your own wishes into a directive, and you use it at your own risk. Please review the finished document for accuracy — mistakes can happen, and details you entered may be out of date or incomplete. If you are ever unsure whether something is legally right for your situation, feel free to talk with an attorney. The formal version:';

  @override
  String get legalSheetThisAppIsProvided => 'This app is provided ';

  @override
  String get legalSheetAsIs => '“as is”';

  @override
  String get legalSheetWithoutWarrantiesOfAnyKind =>
      ', without warranties of any kind, and you use it at your own risk. To the fullest extent permitted by law, the developer is not liable for any damages arising from use of the app or any document created with it. You are responsible for reviewing your directive for accuracy and completeness; for legal questions specific to your situation, consult a licensed Pennsylvania attorney.';

  @override
  String get legalSheetAPaMentalHealthAdvance =>
      'A PA Mental Health Advance Directive is legally valid ';

  @override
  String get legalSheetWhen => ' when:';

  @override
  String get legalSheetYouThePrincipalHaveLegal =>
      'You (the principal) have legal capacity at the time of signing';

  @override
  String get legalSheetItIsSignedInThe => 'It is signed in the presence of ';

  @override
  String get legalSheetBothWitnessesMeetEligibilityRequirements =>
      'Both witnesses meet eligibility requirements under Act 194';

  @override
  String get legalSheetYourDesignatedAgentOrAlternate =>
      'your agent (or, to be safe, your alternate agent) or the person who signs on your behalf.';

  @override
  String get legalSheetThisAppCapturesTouchDrawn =>
      'This app doesn’t sign for you. The ';

  @override
  String get legalSheetDirectiveMustBeSignedIn =>
      ' directive must be signed and dated by you in the presence of your two witnesses, who sign it too.';

  @override
  String get legalSheetOnceSignedProvidersAndYour =>
      'Once it is in effect and your providers have a copy, they and your agent ';

  @override
  String get legalSheetWithYourDirective20Pa =>
      ' with your directive (20 Pa.C.S. §§ 5804, 5842). A provider who can’t in good conscience follow an instruction — because it is against accepted clinical practice and medical standards, the treatment is unavailable, or the provider’s own policies prevent it — must tell you or your agent, record why, and try to transfer you to a provider who will comply.';

  @override
  String get legalSheetUnderPaAct194An =>
      'Under PA Act 194, an MHAD is valid for ';

  @override
  String get legalSheetFromTheDateOfExecution =>
      ' from the date of execution unless revoked earlier — ';

  @override
  String get legalSheetOfMakingMentalHealthDecisions =>
      ' of making mental health decisions at the time it would expire, in which case it remains in effect until capacity returns. To be reminded, add the dates to your calendar from the “Download & print” page.';

  @override
  String get legalSheetYouMayRevokeThisDirective =>
      'You may revoke this directive at any time while you have legal capacity by:';

  @override
  String get legalSheetNotifyingYourHealthcareProviderOr =>
      'Telling your doctor or other mental health care provider — yourself or through a witness, orally or in writing';

  @override
  String get legalSheetExecutingANewDirective =>
      'Making and signing a new directive (where the two conflict, the newer one controls)';

  @override
  String get legalSheetNotifyEveryoneWhoHasCopies =>
      'Then tell everyone who has a copy, and destroy old copies or mark them “REVOKED”.';

  @override
  String get legalSheetThisIsAWebApp =>
      'This is a web app: your directive stays in your browser and is ';

  @override
  String get legalSheetHipaaCompliant => ' HIPAA-compliant.';

  @override
  String get legalSheetIfYouUseTheOptional =>
      'If you use the optional AI Assistant, text you send is transmitted to the AI provider you choose (Google Gemini by default; or Anthropic, OpenAI, or xAI). On Gemini’s free tier, Google may use this data to improve their products and human reviewers may read inputs; other providers handle your data under their own API policies.';

  @override
  String get legalSheetToProtectYouTheApp => 'To protect you, the app ';

  @override
  String get legalSheetYourNameDateOfBirth =>
      ' — your name, date of birth, address, and the names and contact details of your agents and guardian are never included, and an automatic filter removes names, phone numbers, email addresses and similar details from anything you wrote in your own words (it can miss some). Only non-identifying context (such as conditions, medications, and care preferences) is shared, and only if you choose to use the assistant. (Uploading a document for autofill is the one exception, described next.)';

  @override
  String get legalSheetDocumentsYouUploadForAutofill =>
      'Documents you upload for autofill are different: the whole file is sent to your chosen AI provider as-is, and to fill in your directive the AI reads the personal details in it (your name, date of birth, address, and your agent’s or guardian’s details). You review everything before it is saved. ';

  @override
  String get legalSheetBlackOutAnythingYouDon =>
      ' — black out anything you don’t want sent, or simply type any field by hand to keep it private. Also avoid typing personal identifiers (full name, SSN, date of birth, address) directly into chat messages.';

  @override
  String get legalSheetSeparatelyToHelpYouFill =>
      'Separately, to help you fill in and understand your directive, the app looks up medications, conditions, and (optionally) your doctor in free, public U.S. government databases — the NIH/NLM Clinical Tables, MedlinePlus, and the FDA’s openFDA — and can fill in your city, county and state from a ZIP code (Zippopotam.us and the FCC). ';

  @override
  String get legalSheetNeverYourIdentityThePeople =>
      ' — never your name, the people you name, or your saved directive. They are reference information, not medical advice.';

  @override
  String get legalSheetAiSuggestionsAreNotLegal =>
      'AI suggestions are not legal or medical advice — review carefully before accepting.';

  @override
  String get disclaimerAFewThingsToUnderstand => 'A few things to understand.';

  @override
  String get disclaimerThisToolHelpsYouWrite =>
      'This tool helps you write a Pennsylvania Mental Health Advance Directive under Act 194. Please read these before continuing.';

  @override
  String get disclaimerReadFullDisclaimer => 'Read full disclaimer';

  @override
  String get disclaimerGetStarted => 'Get started';

  @override
  String get disclaimerIM18OrOlder =>
      'I’m 18 or older (or an emancipated minor), and I understand and want to continue.';

  @override
  String get disclaimerBeforeYouBegin => 'Before you begin';

  @override
  String get disclaimerThisIsNotLegalAdvice => 'This is not legal advice';

  @override
  String get disclaimerWeGivePlainLanguageHelp =>
      'We give plain-language help, not legal counsel. For complex situations, talk to an attorney or advocate.';

  @override
  String get disclaimerItBecomesValidOnlyWhen =>
      'It becomes valid only when signed, dated and witnessed';

  @override
  String get disclaimerPaLawRequiresYourSignature =>
      'PA law requires your signature (or someone signing at your direction), the date, and two witnesses aged 18 or older who watch you sign. Print it and sign it in ink — the app can’t sign for you.';

  @override
  String get disclaimerNothingIsSavedOrSent =>
      'Nothing is sent to us — and nothing is saved unless you choose';

  @override
  String get disclaimerYouCanStopOrChange =>
      'You can stop or change anything, anytime';

  @override
  String get disclaimerSkipQuestionsGoBackOr =>
      'Skip questions, go back, or revoke later. This is your voice — you stay in control.';

  @override
  String get onboardingWeLlWalkYouThrough =>
      'We’ll walk you through it, step by step and in plain language: how you want to be treated during a mental health crisis — so your wishes are honored even when you can’t speak for yourself.';

  @override
  String get onboardingValidTwoYearsFromSigning =>
      'Valid two years from signing — unless you are incapable when it would expire, when it stays in effect until your capacity returns. (PA Act 194, effective 2005.)';

  @override
  String get onboardingUploadADocumentToAutofill =>
      'Upload a document to autofill';

  @override
  String get onboardingContinueFromASavedFile => 'Continue from a saved file';

  @override
  String get onboardingFreeNoAccountNoTracking =>
      'Free · no account · no tracking';

  @override
  String get onboardingPaMhadAct194 => 'PA MHAD · Act 194';

  @override
  String get onboardingInYour => 'In your\n';

  @override
  String get onboardingWords => 'words.';

  @override
  String get onboardingMakingThisChangesNothingToday =>
      'Making this changes nothing today. ';

  @override
  String get onboardingYouKeepEveryDecision => 'You keep every decision';

  @override
  String get onboardingUntilTwoProfessionalsFindYou =>
      ' until a psychiatrist and one other professional find you unable to decide for yourself (or a condition you choose is met).';

  @override
  String get aiConsistencyTheAiIsReviewingYour =>
      'The AI is reviewing your directive…';

  @override
  String get aiConsistencyAiReviewSkippedYouCan =>
      'AI review skipped — you can re-run it any time.';

  @override
  String get aiConsistencyRunAiReview => 'Run AI review';

  @override
  String get aiConsistencyIgnoreContinue => 'Ignore & continue';

  @override
  String get aiConsistencyResolveInWizard => 'Resolve in wizard';

  @override
  String get aiConsistencyLooksGoodContinue => 'Looks good — continue';

  @override
  String get aiConsistencyKeepBoth => 'Keep both';

  @override
  String get aiConsistencyAiReview => 'AI review';

  @override
  String get aiConsistencyConsistencyCheckCheckedAtReview =>
      'Consistency check · checked at Review';

  @override
  String get aiConsistencyCheckingYourDirective => 'Checking your directive';

  @override
  String get aiConsistencyYouSaidYourAgentDecides =>
      'You said your agent decides your medications, but the form says your agent is NOT authorized to consent to medications.';

  @override
  String get aiConsistencyTheseCancelEachOtherOut =>
      'These cancel each other out. The official form lets you set your own medication preferences and your agent’s authority separately — both are allowed — but as entered they oppose each other. Authorize your agent to consent to medications, or change the medication choice so they agree.';

  @override
  String get aiConsistencyYouDonTConsentTo =>
      'You don’t consent to any medications, but your agent is authorized to consent to them.';

  @override
  String get aiConsistencyTheOfficialFormLetsYou =>
      'The official form lets you set your own preference and your agent’s authority separately — both are valid — but as entered they oppose each other: your refusal of all medications versus your agent’s power to consent to any. Decide which should control and adjust the other.';

  @override
  String get aiConsistencyINoticed => 'I noticed ';

  @override
  String get draftRecoveryDialogRecoverUnsavedWork => 'Recover Unsaved Work?';

  @override
  String get draftRecoveryDialogDiscard => 'Discard';

  @override
  String get draftRecoveryDialogRestore => 'Restore';

  @override
  String get draftRecoveryDialogDraftRestoredPersonalInformationWill =>
      'Draft restored. Personal information will need to be re-entered.';

  @override
  String get draftRecoveryDialogCouldnTRestoreTheDraft =>
      'Couldn’t restore the draft.';

  @override
  String get moreSheetResetAndStartFresh => 'Start over?';

  @override
  String get moreSheetThisPermanentlyErasesEverythingIn =>
      'This permanently erases your work in this browser — all directives, a locked copy kept on this device, your AI key, and chat history — and returns you to a blank start. Your settings (such as theme and text size) stay.\n\nExport or print anything you want to keep first. This cannot be undone.';

  @override
  String get moreSheetResetEverything => 'Erase and start over';

  @override
  String get moreSheetEverythingElseYouCanDo =>
      'Everything else you can do here.';

  @override
  String get moreSheetGetHelp => 'Find support';

  @override
  String get crisisSheet247FreeConfidential => '24/7 FREE, CONFIDENTIAL';

  @override
  String get crisisSheetRealPeopleAreStandingBy =>
      'Real people are standing by — phone, text, or chat.';

  @override
  String get crisisSheetCalling988ConnectsYouTo =>
      'Calling 988 connects you to a trained counselor in your area. It is free, confidential, and available 24 hours a day. Calling will not result in police being dispatched in most cases.';

  @override
  String get crisisSheetWhyTheseNumbers => 'Why these numbers?';

  @override
  String get crisisSheetIfYouOrSomeoneElse =>
      'If you or someone else is in immediate danger, call ';

  @override
  String get walletCardMh => 'MH';

  @override
  String get walletCardPaMhadAct194 => 'PA MHAD · ACT 194';

  @override
  String get walletCardHasAnActiveDirectiveOn =>
      'Has an active directive on file';

  @override
  String get walletCardAgent => 'AGENT';

  @override
  String get walletCardExp => 'EXP';

  @override
  String get webSidebarAct1942004 => 'ACT 194 · 2004';

  @override
  String get webSidebar247Lifeline => '24/7 LIFELINE';

  @override
  String get webSidebar988CrisisHelp => '988 · Crisis help';

  @override
  String get webSidebarClickForMoreInformation => 'Click for more information';

  @override
  String get webSidebarPeerSupportAdvocatesReferrals =>
      'Peer support · advocates · referrals';

  @override
  String get medlinePlusDialogNoPlainLanguageSummaryIs =>
      'No plain-language summary is available for this right now. You can search it on MedlinePlus.';

  @override
  String get medlinePlusDialogPlainLanguageInformationFromThe =>
      'Plain-language information from the U.S. National Library of Medicine (MedlinePlus). Educational only — not medical advice.';

  @override
  String get medlinePlusDialogReadMoreOnMedlineplus =>
      'Read more on MedlinePlus';

  @override
  String get fdaLabelDialogNoFdaLabelInformationIs =>
      'No FDA label information is available for this medication right now. Brand and generic spellings can differ — try the other one, or ask your pharmacist.';

  @override
  String get fdaLabelDialogOfficialUSFdaDrug =>
      'Official U.S. FDA drug-label text (openFDA). Reference only — not medical advice, and not personalized to you. Discuss anything here with your doctor or pharmacist.';

  @override
  String get aiConsentDialogBeforeYouUpload => 'Before you upload';

  @override
  String get aiConsentDialogNothingIsSavedToYour =>
      'Nothing is saved to your directive automatically — you review every field the AI fills in before it is applied.';

  @override
  String get aiConsentDialogUploadingIsOnlyAShortcut =>
      'Uploading is only a shortcut, never required:\n• Black out anything you don’t want sent (ID or card numbers, other people’s details) before uploading.\n• Or skip the upload and type any field by hand — typed fields stay on your device and are never sent to the AI.';

  @override
  String get aiConsentDialogSendToTheAi => 'Send to the AI';

  @override
  String get aiConsentDialogTranscribeWithAi => 'Transcribe with AI';

  @override
  String get aiConsentDialogYouReviewTheTextBefore =>
      'You review the text before it goes into your form. Prefer not to? Tap Cancel to use your device’s built-in dictation instead, or just type — neither sends audio to the AI.';

  @override
  String get aiConsentDialogUseAi => 'Use AI';

  @override
  String get aiConsentDialogAiDataNotice => 'AI data notice';

  @override
  String get aiConsentDialogImportantPleaseReadBeforeContinuing =>
      'Important: Please read before continuing.\n';

  @override
  String get aiConsentDialogThisAiAssistantIsNot =>
      '• This AI assistant is NOT a therapist, doctor, or lawyer. It provides general information about PA Mental Health Advance Directives only.\n';

  @override
  String get aiConsentDialogNeverEnterPersonalInformationFull =>
      'NEVER enter personal information (full name, date of birth, Social Security number, address, phone number, email) into the AI chat or AI-powered features.\n\nThe app automatically strips common personal data, but this is not guaranteed. Personal information fields must be filled in manually — they are stored on your device only and never sent to the AI.';

  @override
  String get aiConsentDialogIAuthorize => 'I authorize';

  @override
  String get addressFieldsTapTheIconToFill =>
      'Tap the icon to fill city & state';

  @override
  String get addressFieldsFillCityStateFromZip => 'Fill city & state from ZIP';

  @override
  String get mainAppTitle => 'PA Mental Health Advance Directive';

  @override
  String get aiConsistencyStepsProcedures => 'Procedures + Agent authority';

  @override
  String get aiConsistencyStepsMeds => 'Medications + Agent authority';

  @override
  String aiConsistencyProcTitle(String name) {
    return 'You consented to $name yourself — the printed form will also state your agent is NOT authorized to consent to $name.';
  }

  @override
  String aiConsistencyProcBody(String name) {
    return 'Pennsylvania’s form lets you do both: give your own consent AND authorize your agent to consent on your behalf (your agent can consent only if you specifically grant it, § 5836(c)). As entered, only your own consent is recorded, so the document says your agent may not consent to $name. That is allowed and may be exactly what you intend — keep both if so. If you also want your agent able to consent (e.g. if you later can’t decide), choose “My agent will decide” for $name.';
  }

  @override
  String aiConsistencyProcA(String name) {
    return 'You consent to $name';
  }

  @override
  String aiConsistencyProcB(String name) {
    return 'Agent not authorized: $name';
  }

  @override
  String aiConsistencyProcAction(String name) {
    return 'Review $name choice';
  }

  @override
  String get aiConsistencyProcEct => 'ECT';

  @override
  String get aiConsistencyProcExperimental => 'experimental studies';

  @override
  String get aiConsistencyProcDrugTrials => 'drug trials';

  @override
  String get aiConsistencyAgentDecidesMeds => 'Agent decides medications';

  @override
  String get aiConsistencyAgentNotAuthorizedMeds =>
      'Agent not authorized: medications';

  @override
  String get aiConsistencyEditMedications => 'Edit medications';

  @override
  String get aiConsistencyEditAgentAuthority => 'Edit Agent authority';

  @override
  String get aiConsistencyNoMedsYou => 'No medications (you)';

  @override
  String get aiConsistencyAgentMayConsentMeds =>
      'Agent may consent: medications';

  @override
  String get aiConsistencySetupAiInvite =>
      'Set up the free AI assistant for an additional AI-powered review that suggests gaps and things to double-check. Optional — the rule-based check above always runs without it.';

  @override
  String get aiConsistencyNoSuggestions =>
      'The AI did not return any suggestions.';

  @override
  String aiConsistencyNotAdviceOptional(String notAdvice) {
    return '$notAdvice Optional suggestions based only on what you entered.';
  }

  @override
  String get aiNotAdvice => 'AI-generated — not legal or medical advice.';

  @override
  String aiConsistencyCheckFailed(String error) {
    return 'Couldn’t run the consistency check.\n$error';
  }

  @override
  String aiConsistencyThingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things',
      one: '1 thing',
    );
    return '$_temp0';
  }

  @override
  String get aiConsistencyAllConsistent =>
      'Everything looks internally consistent.';

  @override
  String get aiConsistencyWarningsOnly =>
      'These won’t block you from generating the PDF — they are warnings you can fix or ignore.';

  @override
  String get aiConsistencyNoContradictions =>
      'No cross-step contradictions detected.';

  @override
  String get aiConsistencyRulesExplainer =>
      'The contradiction check above is built-in rules. When the AI assistant is set up, an additional AI review adds optional suggestions. Review anything before accepting — this screen warns; it doesn’t block PDF generation.';

  @override
  String aiConsistencyConflictHeader(int number, String steps) {
    return 'CONFLICT · $number · $steps';
  }

  @override
  String get aiConsistencyVs => 'vs';

  @override
  String get crisisPlanHowIKnowIM => 'How I know I’m not okay';

  @override
  String get crisisPlanHeadsUpThisSectionIs =>
      'Heads up: this section is yours alone — it isn’t required by PA Act 194, but in practice it’s the part agents and ER staff read first.';

  @override
  String get permissionsOverviewOnlyWhatWeNeed => 'Only what we need.';

  @override
  String get permissionsOverviewPermissionsAreManagedByYour =>
      'Permissions are managed by your device, not by this app. Open your device’s Settings → PA MHAD to grant, revoke, or review any of the above at any time.';

  @override
  String get permissionsOverviewManagedByBrowser =>
      'Permissions are managed by your browser, not by this app. Use the site settings next to the address bar to review them or turn any of them off.';

  @override
  String get permissionsOverviewNoAnalyticsNoTrackingPixels =>
      'No analytics. No tracking pixels. No cookies. No third-party SDKs for advertising or measurement. Opening the app contacts no server but its host; the only outside connections are the lookups you start (medical terms to U.S. government databases, a ZIP code to fill in your address) and a font from Google’s servers if you type a character the app’s fonts lack. The privacy policy lists them all.';

  @override
  String get makeItFindableMakeItFindableInA => 'Make it findable in a crisis.';

  @override
  String get makeItFindablePennsylvaniaHasNoStatewideDirective =>
      'Pennsylvania has no statewide directive registry, so the people in your life are the registry: make sure your agent, a trusted person, and your providers all know you have a directive and where to find it.';

  @override
  String get makeItFindableUnderPaAct194A =>
      'Under PA Act 194, a valid directive your care team can find is meant to be followed. Findability is what makes it work.';

  @override
  String get revocationAreYouSure => 'Are you sure?';

  @override
  String get revocationPutItInWritingSign =>
      'Put it in writing — sign and date a short statement that you are revoking this directive.';

  @override
  String get revocationTellYourAgentYourProviders =>
      'Tell your agent, your providers, and anyone holding a copy.';

  @override
  String get revocationDestroyOldCopiesOrClearly =>
      'Destroy old copies, or clearly mark them “REVOKED”.';

  @override
  String get revocationIfYouHaveAnyFurther =>
      'If you have any further questions about how revocation applies to you, it is wise to consult an attorney for clarification.';

  @override
  String get pastDirectiveDetailNoShareHistoryIsKept =>
      'No share history is kept, so this list is empty by design.';

  @override
  String get wizardAiRailFullView => 'Full view';

  @override
  String get wizardAiRailYourApiKeyStaysOn =>
      'Your API key stays on this device and is only used to answer your questions. You can fill out the whole wizard without it.';

  @override
  String get wizardAiRailReadingThisStep => 'Reading this step…';

  @override
  String get wizardAiRailSuggestedForThisStep => 'SUGGESTED FOR THIS STEP';

  @override
  String get wizardAiRailAskAnythingAboutThisStep =>
      'Ask anything about this step — answers appear here, and in the full assistant.';

  @override
  String get wizardAiRailOptionalHelpTitle => 'Optional AI help';

  @override
  String get wizardAiRailOptionalHelpBody =>
      'Set up AI to get a heads-up on each step, suggested questions, photo auto-fill, and the chat below.';

  @override
  String get wizardAiRailCheckingThisStep => 'Checking this step';

  @override
  String get wizardAiRailFindAPaFacilityBy =>
      'Find a PA facility by name or county…';

  @override
  String get wizardAiRailThinking => 'Thinking…';

  @override
  String get wizardAiRailAskAboutThisStep => 'Ask about this step…';

  @override
  String get wizardAiRailSending => 'Sending';

  @override
  String get sideEffectsBringAnythingYouCheckAnd =>
      'Bring anything you check — and especially anything marked “discuss with your doctor” — to your doctor or pharmacist. This list never tells you to start, stop, or change a medication.';

  @override
  String get sideEffectsTheseArePossibleInteractionsDrawn =>
      'These are possible interactions drawn from the medications’ FDA labels, written as questions to ask. They are not a warning to stop or change anything yourself — only your doctor or pharmacist can advise on your specific case.';

  @override
  String get sideEffectsAddTheMedicationsYouRe =>
      'Add the medications you’re currently taking on the Medications step first, then come back here to check their common side effects.';

  @override
  String get sideEffectsNoMedsTitle => 'No medications listed yet';

  @override
  String get sideEffectsGoToMedications => 'Add your medications';

  @override
  String get sideEffectsPreviewHeading => 'Once your medications are listed';

  @override
  String get sideEffectsPreviewChecklistBody =>
      'Your AI can turn the labels into a short list of common side effects you can tick.';

  @override
  String get sideEffectsPreviewInteractionsBody =>
      'When you take two or more, the checklist also names combinations worth asking about.';

  @override
  String get audioGuideToTranscribeYourRecordingIncluding =>
      'To transcribe, your recording — including any personal details you speak — is sent to Google’s AI. On the free tier it may be retained and reviewed, and can’t be recalled. Don’t say anything you’re not comfortable sending; you can always type sensitive fields by hand instead.';

  @override
  String get ulyssesClauseIfFutureMeRefuses => 'If future-me refuses…';

  @override
  String get ulyssesClauseStronglyRecommendedTalkWithA =>
      'Strongly recommended: talk with a peer specialist or clinician before you add it. See “Find support” in the menu.';

  @override
  String get aiSetupIsTheApiKeyReally => 'Is the API key really free?';

  @override
  String get aiSetupYesGoogleOffersAGenerous =>
      'Yes. Google’s free tier for Gemini needs no credit card. It has daily limits: the app’s default model (Gemini Flash-Lite) allows a few hundred requests a day, which covers normal use; the stronger Flash models allow far fewer (about 20 a day).';

  @override
  String get aiSetupWhatGoogleAccountShouldI =>
      'What Google account should I use?';

  @override
  String get aiSetupAnyGoogleAccountWorksA =>
      'Any Google account works — a personal Gmail is fine. You do not need a Google Cloud billing account.';

  @override
  String get aiSetupCanIRevokeTheKey => 'Can I revoke the key later?';

  @override
  String get aiSetupYesVisitAistudioGoogleCom =>
      'Yes. Visit aistudio.google.com/apikey at any time to delete or regenerate your key. You can also remove it from this app using the trash icon in the top-right.';

  @override
  String get aiSetupWhatIfIDonT => 'What if I don’t add a key?';

  @override
  String get aiSetupTheAppWorksFullyWithout =>
      'The app works fully without AI. The form wizard, PDF generation, educational content, and all other features do not require an API key. AI is purely optional.';

  @override
  String get accessibilitySettingsMakeItReadable => 'Make it readable.';

  @override
  String get accessibilitySettingsLegalTextIsAlwaysRendered =>
      'Legal text is always rendered in English to preserve PA Act 194 wording.';

  @override
  String get facilitatorYouDonTHaveTo => 'You don’t have to do this alone.';

  @override
  String get facilitatorPeerSpecialistAdvocateReferral =>
      'Peer specialist / advocate referral';

  @override
  String get facilitatorSomeoneIAlreadyTrust => 'Someone I already trust';

  @override
  String get facilitatorMyCareTeam => 'My care team';

  @override
  String get facilitatorPreferToDoItYourself =>
      'Prefer to do it yourself? That’s fine — keep going from where you left off.';

  @override
  String get moreSheetCallOrText98824 => 'Call or text 988 · 24/7 support';

  @override
  String get moreSheetUploadADocumentPhotoOr =>
      'Upload a document, photo, or recording';

  @override
  String get moreSheetPreviewAndExportYourDirective =>
      'Preview and export your directive packet';

  @override
  String get moreSheetEraseThisSessionAndStart =>
      'Erase this session and start fresh';

  @override
  String get crisisSheetYouAreNotAlone => 'You are not alone.';

  @override
  String get crisisSheetCall988Press1 => 'Call 988, press 1';

  @override
  String get crisisSheet988Spanish => 'Spanish: press 2, or text AYUDA to 988';

  @override
  String get crisisSheetCallTextChat => 'Call · text · chat';

  @override
  String get crisisSheetTrevorProjectName =>
      'The Trevor Project (LGBTQ+ youth)';

  @override
  String get assistantSenderYou => 'You';

  @override
  String get aiSetupApiKeySetForThis => 'API key set for this session';

  @override
  String get aiSetupApiKeySaved => 'API key saved';

  @override
  String get aiSetupGetYourFreeGeminiApi => 'Get your free Gemini API key';

  @override
  String aiSetupAddYourApiKey(Object label) {
    return 'Add your $label API key';
  }

  @override
  String get aiSetupTheAssistantUsesGoogleS =>
      'The assistant uses Google’s Gemini model. You need a free API key from Google AI Studio — it takes about 30 seconds.';

  @override
  String aiSetupYouBringYourOwnApi(Object label) {
    return 'You bring your own $label API key. Your provider’s usage limits and billing apply — this app never sees or charges for your usage. Gemini stays the free default if you’d rather not pay.';
  }

  @override
  String get aiSetupOpenGoogleAiStudioIn =>
      'Open Google AI Studio (in your private window)';

  @override
  String aiSetupOpenInYourPrivateWindow(Object label) {
    return 'Open $label (in your private window)';
  }

  @override
  String get aiSetupUseAnyGoogleAccountPersonal =>
      'Use any Google account (personal Gmail works fine)';

  @override
  String get aiSetupSignInThenOpenThe => 'Sign in, then open the API keys page';

  @override
  String get aiSetupOpenAiStudio => 'Open AI Studio';

  @override
  String aiSetupOpen(Object label) {
    return 'Open $label';
  }

  @override
  String get aiSetupSignInWithGoogle => 'Sign in with Google';

  @override
  String aiSetupSignInTo(Object label) {
    return 'Sign in to $label';
  }

  @override
  String get aiSetupNoCreditCardOrPayment =>
      'No credit card or payment is needed. The free tier has daily limits; the app’s default model (Flash-Lite) is chosen to fit normal use.';

  @override
  String get aiSetupMostProvidersRequireAPaid =>
      'Most providers require a paid account with credits to use the API. Your provider bills you directly.';

  @override
  String get aiSetupKeySetForThisSession => 'Key set for this session';

  @override
  String get aiSetupKeySaved => 'Key saved';

  @override
  String get aiSetupShowApiKey => 'Show API key';

  @override
  String get aiSetupHideApiKey => 'Hide API key';

  @override
  String get aiSetupUseKeyForThisSession => 'Use key for this session';

  @override
  String get aiSetupSaveApiKey => 'Save API key';

  @override
  String get aiSetupTesting => 'Testing…';

  @override
  String get aiSetupTestConnection => 'Test connection';

  @override
  String aiSetupThatDoesnTLookLike(Object label, Object keyHint) {
    return 'That doesn’t look like a valid $label key ($keyHint).';
  }

  @override
  String aiSetupCouldNotPasteTryPasting(Object pasteShortcutLabel) {
    return 'Could not paste. Try pasting manually ($pasteShortcutLabel).';
  }

  @override
  String aiSetupMayBeBlockedByYour(Object label) {
    return '$label may be blocked by your browser’s security (CORS) on the web. If it doesn’t respond, pick Gemini or Claude — both work in the browser.';
  }

  @override
  String aiSetupTheKeyLooksLikeCopy(Object keyHint) {
    return 'The key looks like “$keyHint” — copy it, then use the paste button or paste it manually.';
  }

  @override
  String aiSetupApiKey(Object label) {
    return '$label API key';
  }

  @override
  String get adminUpdateBlankUseTheAppS =>
      'Blank = use the app’s saved key for this provider. Not stored.';

  @override
  String get adminUpdateDrafting => 'Drafting…';

  @override
  String get adminUpdateStartUpdateWithAi => 'Start update with AI';

  @override
  String adminUpdateRestoreFromBackupFieldS(
    Object changesLength,
    Object assetPath,
  ) {
    return 'Restore from backup: $changesLength field(s) differ from the previous version of $assetPath. Tick the part(s) to roll back (all pre-ticked = full revert).';
  }

  @override
  String adminUpdateProposedChangeSReviewEach(Object changesLength) {
    return '$changesLength proposed change(s). Review each — tick VERIFY items only if you have confirmed them.';
  }

  @override
  String adminUpdateVerifyTierChangeSNot(Object verifyCount) {
    return '$verifyCount verify-tier change(s) not yet approved';
  }

  @override
  String get adminUpdateReady => 'Ready';

  @override
  String get adminUpdateBuildRestoredJson => 'Build restored JSON';

  @override
  String get adminUpdateBuildUpdatedJson => 'Build updated JSON';

  @override
  String adminUpdateContextInOut(
    Object displayName,
    Object note,
    Object inputTokenLimit,
    Object outputTokenLimit,
  ) {
    return '$displayName\n$note\ncontext $inputTokenLimit in / $outputTokenLimit out';
  }

  @override
  String adminUpdateBestGeminiModelNow(Object currentModel) {
    return 'Best Gemini model (now: $currentModel)';
  }

  @override
  String adminUpdateCheckTheNewestModelsLive(Object label) {
    return 'Check the newest $label models (live API)';
  }

  @override
  String adminUpdateApiKey(Object label) {
    return '$label API key';
  }

  @override
  String adminUpdateSource(Object source) {
    return 'Source: $source';
  }

  @override
  String adminUpdateRestoredTheSelectedFieldS(Object assetPath) {
    return 'RESTORED — the selected field(s) have been rolled back to the backup. Commit this over $assetPath to apply the roll-back.';
  }

  @override
  String adminUpdateUpdatedReplaceThatFileWith(Object assetPath) {
    return 'Updated $assetPath. Replace that file with this and commit — the release makes it live for everyone.';
  }

  @override
  String get reminderSheetsTimeToRenew => 'Time to renew.';

  @override
  String reminderSheetsTimeToRenew2(Object firstName) {
    return 'Time to renew, $firstName.';
  }

  @override
  String reminderSheetsExpires(Object dayLabel) {
    return '● Expires $dayLabel';
  }

  @override
  String get revocationWillBeReferencedInYour =>
      'Will be referenced in your revocation letter';

  @override
  String get revocationTapToInclude => 'Tap to include';

  @override
  String get revocationRevoking => 'Revoking…';

  @override
  String get revocationRevokeNow => 'Revoke now';

  @override
  String get pinDialogShowPasscode => 'Show passcode';

  @override
  String get pinDialogHidePasscode => 'Hide passcode';

  @override
  String get modeSelectionOnTheWebYourData =>
      'On the web your data is kept in memory only and is never sent to a server, so encrypted on-device (Private mode) storage is not available here.';

  @override
  String get modeSelectionThisAppIsNotHipaa =>
      'This app is not HIPAA-compliant. Nothing is sent to a server for storage.';

  @override
  String modeSelectionSelect(Object title, Object recommended) {
    return 'Select $title$recommended';
  }

  @override
  String sideEffectsCheckingCovers(Object currentMedsJoin) {
    return 'Checking covers: $currentMedsJoin';
  }

  @override
  String sideEffectsReCheckFor(Object currentMedsJoin) {
    return 'Re-check for: $currentMedsJoin';
  }

  @override
  String get sideEffectsCheckSideEffects => 'Check side effects';

  @override
  String get sideEffectsReCheck => 'Re-check';

  @override
  String sideEffectsMayAffect(Object adlImpact) {
    return 'May affect: $adlImpact';
  }

  @override
  String educationCategoryBrowserSections(
    Object title,
    Object count,
    Object sub,
  ) {
    return '$title, $count sections. $sub';
  }

  @override
  String get learnAiPanelAskAQuestionToGet =>
      'Ask a question to get started — e.g. “What’s the difference between a declaration and a power of attorney?”';

  @override
  String get learnAiPanelSetUpTheFreeAi =>
      'Set up the free AI assistant to ask questions while you read.';

  @override
  String learnAiPanelPiiStripped(Object nameToUpperCase) {
    return '● $nameToUpperCase · PII STRIPPED';
  }

  @override
  String audioGuideExample(Object example) {
    return 'Example (don’t read this aloud): $example';
  }

  @override
  String exportCardsExecuted(Object executionDate) {
    return 'Executed: $executionDate';
  }

  @override
  String exportCardsExpires(Object expirationDate) {
    return 'Expires: $expirationDate';
  }

  @override
  String pdfPreviewPageOf(Object current, Object pageCount) {
    return 'Page $current of $pageCount';
  }

  @override
  String pdfPreviewGoToPage(Object i) {
    return 'Go to page $i';
  }

  @override
  String pdfPreviewPage(Object i) {
    return 'Page $i';
  }

  @override
  String get exportGeneratingPdfPreview => 'Generating PDF preview';

  @override
  String get exportPreviewPdfBeforeSharing => 'Preview PDF before sharing';

  @override
  String exportTheFollowingFieldsAreEmpty(Object n) {
    return 'The following fields are empty or missing:\n\n$n\n\nBlank optional sections are fine, but the directive needs your treatment choices (and, for a power of attorney, your agent) to work as intended. Export anyway?';
  }

  @override
  String privacyPolicyLastUpdated(
    Object privacyPolicyUpdated,
    Object privacyPolicyVersion,
  ) {
    return 'Last updated: $privacyPolicyUpdated ($privacyPolicyVersion)';
  }

  @override
  String privacyPolicyYouCanReachTheDeveloper(Object privacyPolicyUrl) {
    return 'Under the FTC Health Breach Notification Rule, notice goes by mail or email — or, when there are no contact details, as here (the app collects none), by a substitute notice posted for 90 days. We provide:\n\n  - In-app: a breach notice shown the next time you open the app if a breach affects you.\n  - Online: $privacyPolicyUrl (where the substitute notice is posted for at least 90 days).';
  }

  @override
  String get settingsScreenshotsAreBlocked => 'Screenshots are blocked';

  @override
  String get settingsScreenshotsAreAllowed => 'Screenshots are allowed';

  @override
  String assistantMessageWidgetsAt(
    Object sender,
    Object timeStr,
    Object content,
  ) {
    return '$sender at $timeStr: $content';
  }

  @override
  String assistantActiveTextPiiStrippedBefore(Object model) {
    return '● ACTIVE · $model · TEXT PII STRIPPED BEFORE SEND';
  }

  @override
  String get assistantNotSetUpAddA => '○ NOT SET UP · ADD A KEY TO USE THE AI';

  @override
  String assistantOlderMessagesWereTrimmedTo(Object trimmedCount) {
    return '$trimmedCount older messages were trimmed to fit within the AI’s context limit. Recent messages are preserved.';
  }

  @override
  String assistantFreeTierRequestsMinRequests(
    Object model,
    Object maxRpm,
    Object maxRpd,
    Object tpmK,
    Object contextK,
  ) {
    return '$model free tier:\n$maxRpm requests/min\n$maxRpd requests/day\n${tpmK}K tokens/min\n${contextK}K max context';
  }

  @override
  String get homeToolsGridSuggestsChecks => 'Suggests + checks';

  @override
  String get homeToolsGridShareCarry => 'Share + carry';

  @override
  String get homeToolsGridNoDirectiveYet => 'No directive yet';

  @override
  String homeDirectiveHeroContinueYourLastEdited(
    Object formLabel,
    Object pctLabel,
    Object lastEdited,
  ) {
    return 'Continue your $formLabel — $pctLabel, last edited $lastEdited';
  }

  @override
  String homeDirectiveHeroStepOf(Object currentStep, Object totalSteps) {
    return 'Step $currentStep of $totalSteps';
  }

  @override
  String homeDirectiveHeroLastEdited(Object formLabel, Object lastEdited) {
    return '$formLabel · last edited $lastEdited';
  }

  @override
  String facilitatorPickTheKindOfSupport(Object facilitatorCompletionStat) {
    return '$facilitatorCompletionStat Pick the kind of support that fits today.';
  }

  @override
  String get disclaimerNoAccountNoCloudNo =>
      'No account, no cloud, no tracking — nothing goes to our servers. Anything you save stays encrypted on this device, where only you can open it.';

  @override
  String draftRecoveryDialogItLooksLikeTheApp(Object ageDescription) {
    return 'It looks like the app closed unexpectedly. An auto-saved draft was found from $ageDescription.\n\nThis draft contains your treatment preferences and medical data (no personal information was saved).\n\nWould you like to restore it?';
  }

  @override
  String stepDotsStepOf(Object current, Object total) {
    return 'Step $current of $total';
  }

  @override
  String stepDotsGoToStepOf(Object i, Object total) {
    return 'Go to step $i of $total';
  }

  @override
  String healthChipLearnAbout(Object label) {
    return 'Learn about $label';
  }

  @override
  String healthChipRemove(Object label) {
    return 'Remove $label';
  }

  @override
  String crisisSheetTextHomeTo(Object crisisTextLine) {
    return 'Text HOME to $crisisTextLine';
  }

  @override
  String crisisSheetTreatmentReferrals(Object samhsa) {
    return '$samhsa · treatment referrals';
  }

  @override
  String crisisSheetKnowYourRights(Object paProtectionAdvocacy) {
    return '$paProtectionAdvocacy · know your rights';
  }

  @override
  String fdaLabelDialogFdaLabel(Object medName) {
    return '$medName — FDA label';
  }

  @override
  String nlmAttributionSourceUSNationalLibrary(Object medicalDisclaimer) {
    return 'Source: U.S. National Library of Medicine. $medicalDisclaimer';
  }

  @override
  String get nlmNoMedicalAdvice =>
      'NLM does not provide specific medical advice. Consult with a qualified physician for medical advice.';

  @override
  String aiConsentDialogToAutofillYourDirectiveThe(Object label) {
    return 'To autofill your directive, the whole document — including any personal details on it (names, dates of birth, addresses, phone numbers) — is sent to $label so it can read it and fill in your fields.';
  }

  @override
  String aiConsentDialogForMoreAccurateTranscriptionEspecially(Object label) {
    return 'For more accurate transcription (especially medication names and conditions), your voice recording — including any personal details you say — is sent to $label to turn into text.';
  }

  @override
  String aiConsentDialogTextYouEnterWillBe(Object label, Object provider) {
    return '• Text you enter will be sent to $label for AI processing. $provider\n';
  }

  @override
  String aiConsentDialogByTappingIAuthorizeYou(Object label) {
    return '\nBy tapping “I Authorize,” you consent to sending your text to $label for AI processing under these terms.\n\nThis notice appears once per session.';
  }

  @override
  String get exportDraftModeFinal => 'Final copy';

  @override
  String get exportDraftModeSignedExists => 'Draft · signed copy exists';

  @override
  String exportOpenedManyPdfs(int count) {
    return 'Opened $count PDFs in new tabs — print or save each from your PDF viewer.';
  }

  @override
  String get exportOpenedOnePdf =>
      'Opened in a new tab — use Print or Download in your PDF viewer.';

  @override
  String get exportNoAgentDesignated =>
      'No agent designated — agent sections will be blank';

  @override
  String get exportWalletYourName => 'Your name';

  @override
  String get exportWalletSignToActivate => 'sign to activate';

  @override
  String get exportWitnessSignatures => 'Witness signatures';

  @override
  String get exportPrintedCopyType => 'Printed copy type';

  @override
  String get exportADraftPrintsALight =>
      'A draft prints a light “DRAFT” watermark on every page — for sending a copy while you keep the signed paper original. Tick as many as you like — Download gives you one PDF of each.';

  @override
  String get exportDocumentLanguage => 'Document language';

  @override
  String get exportThePlainLanguageOfficialForm =>
      'The plain-language official form is the one you sign and use — it is the legally valid directive. The legal-language version restates it in formal statutory wording for reference only and is not the document you sign.';

  @override
  String get exportThisOpensYourDirectiveIn =>
      'This opens your directive in your PDF viewer (a new browser tab), where you can Print it or save/Download it — it will NOT download automatically.';

  @override
  String get exportWalletCard => 'Wallet card';

  @override
  String get exportACreditCardSizedSummary =>
      'A credit-card-sized summary you can print and carry.';

  @override
  String get exportSaveAnEditableCopy => 'Save an editable copy';

  @override
  String get exportNotAFinishedDocumentThis =>
      'Not a finished document — this is how you keep your progress for another day. The file is locked with your passphrase: open it later with “Continue from a saved file”, here or on another device. Nothing is stored online.';

  @override
  String get exportMachineReadableFormats => 'Machine-readable formats';

  @override
  String get exportYourPdfAboveIsThe =>
      'Your PDF above is the document you sign — these are data exports for your records, a spreadsheet, or a health system. FHIR is the standard format hospitals use to exchange medical records; CSV is a spreadsheet file (opens in Excel or Google Sheets).';

  @override
  String aiSetupTestOk(String provider) {
    return '$provider responded. This key and model work.';
  }

  @override
  String get aiSetupPrivacyLeadGemini =>
      'On the Gemini free tier, Google may use data you send to improve their AI products, and human reviewers may read your inputs.';

  @override
  String aiSetupPrivacyLeadOther(String provider) {
    return 'Your $provider key sends data to $provider; their data-use and retention policy applies.';
  }

  @override
  String get aiSetupPrivacyKeyEphemeral =>
      'Your API key is kept in memory for this session, with a temporary copy for up to 10 minutes (for crash recovery); it is discarded when the session ends.';

  @override
  String get aiSetupPrivacyKeyStored =>
      'Your API key is stored securely on this device only and is never shared with anyone other than your AI provider.';

  @override
  String aiSetupPrivacyNoticeBody(String lead, String keyLine) {
    return '$lead\n\nThe AI features in this app send text you enter in form fields and chat messages to your AI provider’s servers. Do not include personally identifying details (full legal name, Social Security number, date of birth, etc.) in AI chat or when using AI Suggest.\n\n$keyLine';
  }

  @override
  String get aiSetupDuckDuckGoNote =>
      'All browsing is private (Fire Button clears)';

  @override
  String aiSetupProviderFree(String provider) {
    return '$provider (free)';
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
    return '$browser:  $macShortcut  (Mac only)';
  }

  @override
  String get feAiUnreachable =>
      'Couldn’t reach the AI service. Check your internet connection. This provider may also be blocked by your browser’s security policy — Gemini and Claude both work in the browser.';

  @override
  String get feNoInternet =>
      'No internet connection. Please check your network and try again.';

  @override
  String get feTimeout =>
      'The request timed out. Please check your connection and try again.';

  @override
  String get feBlocked =>
      'Couldn’t reach the AI service — the request was blocked or the connection failed. Check your internet connection, or try Gemini or Claude, which work in the browser.';

  @override
  String get feRateLimited =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get feKeyRejected =>
      'Your API key was rejected. Open AI setup and check the key is correct, still active, and belongs to the selected provider.';

  @override
  String get feModelUnavailable =>
      'The selected AI model isn’t available — it may have been retired. Pick a different model in AI setup.';

  @override
  String get feEmptyResponse =>
      'The AI returned no results. Try again or enter the information manually.';

  @override
  String get feBadFormat =>
      'The AI response was not in the expected format. Please try again.';

  @override
  String get feServiceError =>
      'The AI service encountered an error. Please try again later.';

  @override
  String get fePermission =>
      'Permission was not granted. Please check your device settings.';

  @override
  String get feGeneric => 'Something went wrong. Please try again.';

  @override
  String assistantSendError(String error) {
    return 'Sorry, I encountered an error: $error';
  }

  @override
  String assistantVerifyError(String error) {
    return 'Sorry, I couldn’t verify that on the web: $error';
  }

  @override
  String get permissionsOverviewUnlockingEncryptedOnDeviceStorage =>
      'Unlocking encrypted storage on this device.';

  @override
  String get permissionsOverviewUsedOnlyToVerifyYour =>
      'Used only to verify your identity on unlock';

  @override
  String get permissionsOverviewBiometricDataNeverLeavesThe =>
      'Biometric data never leaves the OS keystore';

  @override
  String get permissionsOverviewNoBiometricDataIsSent =>
      'No biometric data is sent to any server';

  @override
  String get permissionsOverviewFallsBackToAPasscode =>
      'Falls back to a passcode you choose if biometrics fail';

  @override
  String get permissionsOverviewNotApplicableOnThisPlatform =>
      'Not applicable on this platform';

  @override
  String get permissionsOverviewNotUsed => 'Not used by PA MHAD';

  @override
  String get permissionsOverviewBiometricsWebUsedFor =>
      'PA MHAD never asks for your fingerprint or face. The passphrase that can lock your saved progress is separate: it’s used only in your browser and never stored.';

  @override
  String get permissionsOverviewNotificationsWebUsedFor =>
      'PA MHAD doesn’t send notifications. For a reminder before your directive’s two-year date, save the calendar file on Download & print.';

  @override
  String get permissionsOverviewCameraWebUsedFor =>
      'PA MHAD doesn’t use your camera. To fill in from a photo, attach it in your own AI on the Autofill page — on a phone, your AI’s app can take the photo.';

  @override
  String get permissionsOverviewCameraApiUsedFor =>
      'Taking a photo of a document for Autofill (the “Take a photo” button).';

  @override
  String get permissionsOverviewCameraApiStatus =>
      'Used for Autofill photos — your browser asks first';

  @override
  String get permissionsOverviewContactsWebUsedFor =>
      'PA MHAD never reads your address book. You enter each person’s details, or Autofill fills them from a document you attach in your own AI.';

  @override
  String get permissionsOverviewRemindingYouAboutWitnessSigning =>
      'Reminding you about witness signing, renewals, and check-ins.';

  @override
  String get permissionsOverviewYouChooseWhichRemindersTo =>
      'You choose which reminders to enable';

  @override
  String get permissionsOverviewNotificationsAreScheduledLocallyOn =>
      'Notifications are scheduled locally on this device';

  @override
  String get permissionsOverviewNoContentPiiDirectiveText =>
      'No content (PII, directive text) is in any notification body';

  @override
  String get permissionsOverviewDisablePerCategoryInDevice =>
      'Disable per-category in device Settings → Notifications';

  @override
  String get permissionsOverviewSnappingAPhotoOfYour =>
      'Snapping a photo of your ID, medication labels, or condition lists for Autofill.';

  @override
  String get permissionsOverviewPhotoIsSentToAi =>
      'Photo is sent to AI only to read it';

  @override
  String get permissionsOverviewPhotoIsDiscardedRightAfter =>
      'Photo is discarded right after extraction';

  @override
  String get permissionsOverviewNothingIsSavedToYour =>
      'Nothing is saved to your device’s photo library by default';

  @override
  String get permissionsOverviewYouReviewEveryFieldBefore =>
      'You review every field before it’s used';

  @override
  String get permissionsOverviewNotYetWiredFeatureIn => 'Not available';

  @override
  String get permissionsOverviewSpeakingLongFormAnswersE =>
      'Speaking long-form answers (e.g. “anything else”) instead of typing.';

  @override
  String get permissionsOverviewMicWebUsedFor =>
      'Dictating an answer instead of typing it (the microphone button by a field).';

  @override
  String get permissionsOverviewMicWebAsksFirst =>
      'Your browser asks before the microphone is used';

  @override
  String get permissionsOverviewMicWebSpeechService =>
      'Your browser’s speech service turns speech into text (Chrome sends the audio to Google, Edge to Microsoft)';

  @override
  String get permissionsOverviewMicWebNothingKept =>
      'PA MHAD keeps no audio — you review the text in the field';

  @override
  String get permissionsOverviewMicApiNote =>
      'With your own AI key set up, a recording can also be sent to that AI service to transcribe';

  @override
  String get permissionsOverviewMicWebStatus =>
      'Used for dictation — your browser asks first';

  @override
  String get permissionsOverviewAudioIsProcessedOnDevice =>
      'Audio is processed on-device when possible';

  @override
  String get permissionsOverviewIfSentToAiFor =>
      'If sent to AI for transcription, it isn’t stored';

  @override
  String get permissionsOverviewTranscriptStaysInYourSession =>
      'Transcript stays in your session — never uploaded';

  @override
  String get permissionsOverviewToggleOffAtAnyTime =>
      'Toggle off at any time in Settings';

  @override
  String get permissionsOverviewPickingAnAgentOrWitness =>
      'Picking an agent or witness from your address book instead of typing their details.';

  @override
  String get permissionsOverviewWeNeverUploadYourContacts =>
      'We never upload your contacts';

  @override
  String get permissionsOverviewSearchRunsLocallyOnThis =>
      'Search runs locally on this device';

  @override
  String get permissionsOverviewOnlyTheContactYouPick =>
      'Only the contact you pick is brought into the directive';

  @override
  String get permissionsOverviewYouCanRevokeAccessIn =>
      'You can revoke access in Settings any time';

  @override
  String get permissionsOverviewAvailableOsManaged => 'Available · OS-managed';

  @override
  String get eduBrowseIntroduction => 'Introduction';

  @override
  String get eduBrowseWhatAnMhadIsAnd =>
      'What an MHAD is and who should sign one';

  @override
  String get eduBrowseCombinedForm => 'Combined form';

  @override
  String get eduBrowseBothAnAgentAndTreatment =>
      'Both an agent and treatment preferences';

  @override
  String get eduBrowseTreatmentPreferencesWithoutAnAgent =>
      'Treatment preferences without an agent';

  @override
  String get eduBrowseAgentDesignationWithoutPreferences =>
      'Agent designation without preferences';

  @override
  String get eduBrowseFrequentlyAsked => 'Frequently asked';

  @override
  String get eduBrowseCommonQuestionsAboutMhads =>
      'Common questions about MHADs';

  @override
  String get eduBrowseGlossary => 'Glossary';

  @override
  String get eduBrowseEveryLegalTermDefined => 'Every legal term, defined';

  @override
  String get eduBrowseBeyondTheBooklet => 'Beyond the booklet';

  @override
  String get eduBrowseTopicsNotCoveredInThe =>
      'Topics not covered in the official PA booklet';

  @override
  String get eduBrowseYourChecklist => 'Your checklist';

  @override
  String get eduBrowseStepByStepDistributionRevocation =>
      'Step-by-step distribution + revocation guides';

  @override
  String get webLandingPreferPaperOpenAnyOf =>
      'Prefer paper? Open any of the three empty official forms to print and fill in by hand — no account or wizard needed.';

  @override
  String get webLandingNoAccountRequired => 'No account required';

  @override
  String get webLandingNoEmailNoPasswordNo =>
      'No email, no password, no sign-up.';

  @override
  String get webLandingWeNeverSeeYourAnswers => 'We never see your answers';

  @override
  String get webLandingTheyStayInThisBrowser =>
      'They stay in this browser. Only what you choose leaves it — a lookup, dictation, or text you copy into an AI.';

  @override
  String get webLandingNoCookiesNoTracking => 'No cookies, no tracking';

  @override
  String get webLandingNoAnalyticsNoAds => 'No analytics, no ads, no trackers.';

  @override
  String get webLandingYouKeepTheFile => 'You keep the file';

  @override
  String get webLandingSaveThePdfFromYour =>
      'Save the PDF from your viewer — we never keep a copy.';

  @override
  String get pinDialogPasscodeTooShort =>
      'Passcode must be at least 4 characters.';

  @override
  String get pinDialogPasscodesDontMatch => 'Passcodes do not match.';

  @override
  String get pinDialogUnlockPrivateMode => 'Unlock private mode';

  @override
  String get pinDialogEnterPasscode => 'Please enter your passcode.';

  @override
  String get pinDialogTooManyAttempts =>
      'Too many attempts. Please wait 30 seconds.';

  @override
  String get pinDialogIncorrectPasscode =>
      'Incorrect passcode. Please try again.';

  @override
  String get deviceSecurityWarningTitle => 'Device security warning';

  @override
  String get deviceSecurityWarningBody =>
      'Your device appears to be rooted/jailbroken. This may put your sensitive health data at risk. Consider using a non-modified device for storing advance directives.';

  @override
  String get blankFormPrintTitle => 'Print a blank form';

  @override
  String blankFormPrintError(String error) {
    return 'Could not open the blank form to print: $error';
  }

  @override
  String launchCopiedToClipboard(String value) {
    return '$value copied to clipboard';
  }

  @override
  String get reminderRenewMetricSections => 'sections';

  @override
  String get reminderRenewMetricWetInk => 'wet-ink';

  @override
  String get reminderRenewMetricSigning => 'signing';

  @override
  String get reminderRenewMetricMin => 'min';

  @override
  String get educationBefore => 'before';

  @override
  String get assistantGeneralQuestion => 'General question';

  @override
  String get assistantContextPanelStrippedBeforeSend => 'Stripped before send';

  @override
  String get assistantSuggestWalkMeThroughFillingOut =>
      'Walk me through filling out my directive step by step';

  @override
  String get assistantSuggestWhatIsAMentalHealth =>
      'What is a Mental Health Advance Directive?';

  @override
  String get assistantSuggestWhatSTheDifferenceBetween =>
      'What’s the difference between Combined, Declaration, and POA?';

  @override
  String get assistantSuggestWhoCanBeMyAgent => 'Who can be my agent?';

  @override
  String get assistantSuggestWhatMedicationsShouldIList =>
      'What medications should I list?';

  @override
  String get assistantSuggestWhatDoesEctMean => 'What does ECT mean?';

  @override
  String get assistantSuggestHowLongIsTheDirective =>
      'How long is the directive valid?';

  @override
  String get assistantSuggestCanIChangeMyDirective =>
      'Can I change my directive later?';

  @override
  String get ulyssesOnlyAppliesOnceIHave =>
      'Only applies once I have been formally found to lack capacity';

  @override
  String get ulyssesOnlyForTreatmentsIExplicitly =>
      'Only for treatments I explicitly named (medications, ECT, facility)';

  @override
  String get ulyssesDoesNotAuthorizePhysicalRestraint =>
      'Does not authorize physical restraint';

  @override
  String get ulyssesACourtAppointedGuardianNot =>
      'A court-appointed guardian (not the agent) may revoke, suspend, or terminate';

  @override
  String get ulyssesMyDirectiveStillTerminatesAt =>
      'My directive still terminates at 2 years — unless I am incapable when it would expire, in which case it remains in effect (§§ 5824(e), 5834(c))';

  @override
  String homeHeroPercentComplete(int percent) {
    return '$percent% complete';
  }

  @override
  String get homeHeroReadyToReviewSign => 'Ready to review & sign';

  @override
  String homeHeroMoreSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '~ $count more steps',
      one: '~ 1 more step',
    );
    return '$_temp0';
  }

  @override
  String homeHeroNamedMhad(String name) {
    return '$name’s MHAD';
  }

  @override
  String get homeHeroYourMhad => 'Your directive';

  @override
  String get educationNoResultsFound => 'No results found.';

  @override
  String learnShowAllCards(int count) {
    return 'Show all ($count)';
  }

  @override
  String educationNoResultsFor(String query) {
    return 'No results for “$query”';
  }

  @override
  String get relativeJustNow => 'just now';

  @override
  String relativeMinsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mins ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String relativeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String relativeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get revocationNotifyPrimaryCareDoctor => 'Primary care doctor';

  @override
  String get revocationNotifyPsychiatristTherapist =>
      'Psychiatrist / therapist';

  @override
  String get revocationNotifyNearestHospitalEr => 'Nearest hospital ER';

  @override
  String get revocationNotifyPharmacy => 'Pharmacy';

  @override
  String get revocationNotifyLocalRightsAdvocate => 'Local rights advocate';

  @override
  String get legalSheetBoldNot => 'not';

  @override
  String get legalSheetBoldOnly => 'only';

  @override
  String get legalSheetBoldTwoAdultWitnesses => 'two adult witnesses';

  @override
  String get legalSheetBoldWitnessesCannotBe => 'Witnesses cannot be: ';

  @override
  String get legalSheetBoldPrinted => 'printed';

  @override
  String get legalSheetBoldMustComply => 'must comply';

  @override
  String get legalSheetBoldTwoYears => 'two years';

  @override
  String get legalSheetBoldUnlessYouAreFoundIncapable =>
      'unless you are found incapable';

  @override
  String get legalSheetBoldNotSavedPermanently => 'not saved permanently';

  @override
  String get legalSheetBoldAutomaticallyKeepsIdentifyingDetailsOut =>
      'automatically keeps identifying details out of what it sends to the AI assistant and its suggestions';

  @override
  String get legalSheetBoldUploadingIsNeverRequired =>
      'Uploading is never required';

  @override
  String get legalSheetBoldTheseLookupsSendOnlyThe =>
      'These lookups send only the term, code, name or ZIP code being searched';

  @override
  String get legalSheetYourRightsUnderAct194 => 'Your rights under Act 194';

  @override
  String questionsContactOrg(String org, String phone) {
    return 'Questions? Contact $org: $phone';
  }

  @override
  String notLegalAdviceContactOrg(String org, String phone) {
    return 'Not legal or medical advice. For legal questions, contact $org: $phone';
  }

  @override
  String contactFormerlyNamed(String name) {
    return 'Formerly $name';
  }

  @override
  String get legalSheet247FreeConfidential => '24/7, free, confidential';

  @override
  String get legalSheetCallOrText988 => 'Call or text 988';

  @override
  String get crisisPlanTheFirstThingsINotice =>
      'The first things I notice when my mood shifts.';

  @override
  String get crisisPlanExternalThingsThatHaveSet =>
      'External things that have set off episodes before.';

  @override
  String get crisisPlanSpecificConcreteNotSelfCare =>
      'Specific, concrete. Not “self-care” — what actually works.';

  @override
  String get crisisPlanWordsThatGroundMeUseful =>
      'Words that ground me. Useful for staff, EMS, family.';

  @override
  String get crisisPlanApproachesThatEscalateMeBe =>
      'Approaches that escalate me. Be specific.';

  @override
  String get reminderSheetsAgentsPrimaryAndAlternate =>
      'Agents — primary and alternate';

  @override
  String get reminderSheetsCurrentMedsOnesYouDon =>
      'Current meds, ones you don’t want, allergies';

  @override
  String get reminderSheetsPreferredFacilityRoomEnvironment =>
      'Preferred facility, room environment';

  @override
  String get accessibilitySettingsAtkinsonHyperlegibleClearerEasierLetter =>
      'Atkinson Hyperlegible — clearer, easier letter shapes';

  @override
  String get accessibilitySettingsHeavierTextWeightEverywhere =>
      'Heavier text weight everywhere';

  @override
  String get accessibilitySettingsRemovesScreenTransitionsAndAnimations =>
      'Removes screen transitions and animations';

  @override
  String get accessibilitySettingsMaximizesSeparationBetweenTextAnd =>
      'Maximizes separation between text and background';

  @override
  String get accessibilitySettingsUseYourBrowserOrDevice =>
      'Use your browser or device read-aloud — see the guide below';

  @override
  String get accessibilitySettingsChromeEdgeDesktop =>
      'Chrome / Edge (desktop)';

  @override
  String get directiveFormChoiceTreatmentPreferencesWithoutNamingAn =>
      'Treatment preferences without naming an agent.';

  @override
  String get directiveFormChoiceNameADecisionMakerWithout =>
      'Name a decision-maker without listing preferences.';

  @override
  String get homeToolsGridFaqGlossary => 'FAQ, glossary';

  @override
  String get homeToolsGrid988More => '988 + more';

  @override
  String get facilitator45Min => '~45 min';

  @override
  String get facilitatorFree => 'Free';

  @override
  String get facilitatorPaBased => 'PA-based';

  @override
  String get facilitatorInPerson => 'In person';

  @override
  String get facilitatorYouStayInControl => 'You stay in control';

  @override
  String get facilitatorEmailComposer => 'Email composer';

  @override
  String get facilitatorManualTranscribeBack => 'Manual transcribe back';

  @override
  String get modeSelectionBiometrics => 'Biometrics';

  @override
  String get modeSelectionAes256 => 'AES-256';

  @override
  String get modeSelectionSaveDrafts => 'Save drafts';

  @override
  String get modeSelectionAcrossSessions => 'Across sessions';

  @override
  String get modeSelectionNothingSaved => 'Nothing saved';

  @override
  String get modeSelectionInMemoryOnly => 'In-memory only';

  @override
  String get modeSelectionSingleSession => 'Single session';

  @override
  String get pdfPreviewLoading => 'Loading…';

  @override
  String get pdfPreviewSelectASectionToPreview =>
      'Select a section to preview.';

  @override
  String get pdfPreviewCouldNotRenderThePreview =>
      'Could not render the preview.';

  @override
  String reminderSheetsStepN(int n) {
    return 'Step $n';
  }

  @override
  String get sideEffectsNoneFound =>
      'We couldn’t find common side effects to list right now. You can add anything you’re experiencing in the Anything-else step, and always raise side-effect concerns with your doctor.';

  @override
  String get sideEffectsGenerateError =>
      'Something went wrong generating the list. Please try again, or note side effects yourself.';

  @override
  String get inputZipInvalid => 'Enter a 5-digit or 5+4-digit ZIP';

  @override
  String get audioGuideTipQualityDoesnTMatterAny =>
      'Quality doesn’t matter much. Any phone voice memo works — a quiet room and clear speech help more than a high-quality file.';

  @override
  String get audioGuideTipKeepEachClipShortUnder =>
      'Record one part at a time — each under about 8 minutes — and upload each on the Autofill page; the app adds each one to your directive.';

  @override
  String get audioGuideTipSayMedicationAndDoctorNames =>
      'Say medication and doctor names slowly and spell them. The AI won’t guess a drug or condition it didn’t clearly hear.';

  @override
  String get audioQTitle => 'Voice questionnaire';

  @override
  String get gettingReadyTitle => 'Getting ready';

  @override
  String get gettingReadyLead =>
      'Everything you need to complete your directive: first what makes it valid, then what to gather step by step, then what to do after you sign.';

  @override
  String get gettingReadyPrintCta => 'Print the checklist';

  @override
  String get gettingReadyPrintError =>
      'Couldn’t open the checklist to print. Please try again.';

  @override
  String gettingReadyForForm(String form) {
    return 'Matched to your form: $form.';
  }

  @override
  String get gettingReadyAllForms =>
      'This covers every form. Items for only some forms say which.';

  @override
  String get gettingReadyTierValid => '1. What makes it valid';

  @override
  String get gettingReadyTierValidLead =>
      'Without these, your directive isn’t valid.';

  @override
  String get gettingReadyTierGather => '2. What to gather';

  @override
  String get gettingReadyTierGatherLead =>
      'In the order the app asks for it. The more you fill in, the more your care team knows.';

  @override
  String get gettingReadyTierAfter => '3. After you sign';

  @override
  String get gettingReadyTierAfterLead =>
      'So your directive can be found and followed.';

  @override
  String gettingReadyStepTag(String step) {
    return 'In the app: $step';
  }

  @override
  String get gettingReadyFormsAgent => 'Combined or Power of Attorney form';

  @override
  String get gettingReadyFormsPreferences => 'Combined or Declaration form';

  @override
  String get grValidAge => 'You are 18 or older, or an emancipated minor.';

  @override
  String get grValidStatus =>
      'When you make it, you are not under a guardianship a court appointed after finding you incapacitated, and not under an involuntary commitment.';

  @override
  String get grValidChoices =>
      'It states your choices about mental health treatment — or, on a power of attorney, names your agent and what they may decide.';

  @override
  String get grValidSign =>
      'You sign and date it. If you can’t sign, someone may sign for you at your direction — that person can’t be a witness.';

  @override
  String get grValidWitnesses =>
      'Two witnesses, each 18 or older, are physically present when you sign, and sign it too. No notary is needed.';

  @override
  String get grValidWitnessWho =>
      'Neither witness is your agent or the person signing for you — to be safe, not your alternate agent either. Your doctor, other providers and relatives may be witnesses.';

  @override
  String get grValidAgent =>
      'Your agent is an adult — not your doctor or other mental health care provider or their employee, and not an owner, operator or employee of a residential facility where you receive care, unless they are your relative.';

  @override
  String get grGatherAboutYou =>
      'Your full legal name, date of birth, home address with county, and phone. Have your ID handy — autofill can read it.';

  @override
  String get grGatherWhen =>
      'When it should take effect — usually when a psychiatrist and one other professional find you can’t make your mental health decisions — and, if you want, a doctor you’d prefer to evaluate your capacity.';

  @override
  String get grGatherAgent =>
      'Your agent and an alternate: names, how they’re related to you, addresses and phones. Ask them first and talk through your wishes.';

  @override
  String get grGatherAuthority =>
      'What your agent may decide: whether they may consent to medication, and any limits.';

  @override
  String get grGatherGuardian =>
      'Whether to nominate a guardian in case a court ever appoints one, and whether a guardian could override your directive.';

  @override
  String get grGatherCare =>
      'Hospitals or treatment centers you prefer or want to avoid (names and towns), and room preferences.';

  @override
  String get grGatherDiagnoses =>
      'Your diagnoses, and your primary doctor’s name, specialty and phone.';

  @override
  String get grGatherAllergies =>
      'Each allergy, how serious it is, and what happens.';

  @override
  String get grGatherMeds =>
      'Your current medications and doses (pill bottles or a pharmacy list help), ones that worked, ones you never want and why, and any limits.';

  @override
  String get grGatherProcedures =>
      'Your choice about electroconvulsive therapy (ECT), experimental studies and drug trials.';

  @override
  String get grGatherProceduresPoa =>
      'Whether your agent is authorized to consent to electroconvulsive therapy (ECT), experimental studies and drug trials.';

  @override
  String get grGatherElse =>
      'Anything else: what helps in a crisis and what makes it worse, who to notify, who may see your records, care of children and pets, food and faith.';

  @override
  String get grGatherCapacityLetter =>
      'Optional: a letter from your treating doctor, from the time you sign, saying you had capacity — so it is harder to challenge later.';

  @override
  String get grGatherVoice =>
      'Rather talk than type? Record your answers with the voice questionnaire.';

  @override
  String get grGatherVoiceCta => 'Open the voice questionnaire';

  @override
  String get grAfterCopies =>
      'Give copies to your agent and alternate, your doctors, your mental health care provider, and anyone who should be told if you can’t make decisions.';

  @override
  String get grAfterKeep =>
      'Keep the original in a safe place and tell someone you trust where it is, so it can reach your doctor in a crisis. Carry a wallet card saying you have a directive and who to call.';

  @override
  String get grAfterExpiry =>
      'It is valid for two years from the date you sign it, unless you can’t make mental health decisions when it would expire — then it stays in effect until you can.';

  @override
  String get grAfterRevoke =>
      'You can revoke it at any time, out loud or in writing — unless you have been found unable to make these decisions or are involuntarily committed. It ends once your doctor or mental health care provider is told. If you change or cancel it, tell everyone who has a copy.';

  @override
  String get homeGettingReadyLead =>
      'Before you start: see what you’ll need, and what makes your directive valid.';

  @override
  String get moreSheetGettingReadyDetail =>
      'What you’ll need, and what makes it valid';

  @override
  String get moreSheetVoiceDetail =>
      'Answer out loud, then autofill from the recording';

  @override
  String get audioQPart1Title => 'Part 1 — You and the people you trust';

  @override
  String get audioQPart2Title => 'Part 2 — Your care';

  @override
  String get audioQPart3Title => 'Part 3 — Anything else and your crisis plan';

  @override
  String audioQPartHow(int part) {
    return 'One recording. Start it by saying “Part $part”.';
  }

  @override
  String get audioQFormsAgent =>
      'Only if you name an agent: Combined or Power of Attorney form';

  @override
  String get audioQFormsPreferences => 'Combined or Declaration form only';

  @override
  String get audioQAllForms =>
      'This shows every section. Open it from your directive’s Autofill page to see only your form’s steps, numbered as in the app.';

  @override
  String audioQForForm(String form) {
    return 'Matched to your form: $form. The step numbers are the app’s.';
  }

  @override
  String audioQLabeled(String label, String hint) {
    return '“$label” — $hint';
  }

  @override
  String get audioQAboutName => 'Your full legal name.';

  @override
  String get audioQAboutDob =>
      'Your date of birth: say the month as a word, then the day and the year.';

  @override
  String get audioQAboutAddress =>
      'Your home address: street and number, apartment or unit, city, county, state and ZIP code.';

  @override
  String get audioQAboutPhone => 'A phone number where you can be reached.';

  @override
  String get audioQAboutExample =>
      'My name is Jane Quincy Public. I was born March 15th, 1975. I live at 123 Main Street, apartment 4B, Philadelphia, Philadelphia County, Pennsylvania, 19103. My phone is (215) 555-1234.';

  @override
  String audioQWhenTriggers(String two, String court, String commit) {
    return 'Which of these should make your directive take effect? Say each one you want: “$two”, “$court”, “$commit”.';
  }

  @override
  String get audioQWhenOwnWords =>
      'If you like, say in your own words when it should take effect.';

  @override
  String get audioQWhenDoctor =>
      'The doctor you’d prefer to evaluate your capacity, if any: their name, and their address or phone number.';

  @override
  String get audioQWhenNote =>
      'This is about when your directive takes effect — your diagnoses come in Part 2.';

  @override
  String get audioQAgent =>
      'Your agent: full name, how they’re related to you, address — street, apartment or unit, city, state and ZIP — and phone number.';

  @override
  String get audioQAlternate =>
      'Your alternate agent, if you have one: the same details.';

  @override
  String audioQAgentMeds(String label) {
    return '“$label” — everyday psychiatric medications, not ECT: say yes or no.';
  }

  @override
  String get audioQAgentLimits => 'Any limits or instructions for your agent.';

  @override
  String get audioQAgentExample =>
      'My agent is John Public, my husband, at the same address, cell (215) 555-5678. My alternate is Mary Public, my sister, 50 Oak Lane, Pittsburgh, PA 15201, (412) 555-0100.';

  @override
  String get audioQAgentNote =>
      'Ask them first: your agent and alternate should agree to serve.';

  @override
  String audioQGuardianWho(String primary, String alternate, String none) {
    return 'Who you’d want as your guardian if a court ever appoints one: “$primary”, “$alternate”, someone else (their name, relationship, address and phone), or “$none”.';
  }

  @override
  String audioQGuardianWhoNoAgent(String none) {
    return 'Who you’d want as your guardian if a court ever appoints one — their name, relationship, address and phone — or “$none”.';
  }

  @override
  String audioQGuardianOverride(String label) {
    return '“$label”: say yes or no, and any limit.';
  }

  @override
  String audioQCarePrefer(String label) {
    return '“$label”: hospitals or treatment centers you prefer, and where they are.';
  }

  @override
  String audioQCareAvoid(String label) {
    return '“$label”: any you want to avoid.';
  }

  @override
  String audioQCareRoom(String chips) {
    return 'Room preferences — say any you want: $chips.';
  }

  @override
  String audioQCareRoommateMatch(String women, String men, String same) {
    return 'If you want a same-gender roommate, say who you’d want to be matched with: “$women”, “$men”, “$same”, or describe it.';
  }

  @override
  String audioQCareRoomOther(String label) {
    return '“$label”: anything else about your room.';
  }

  @override
  String get audioQDiagList =>
      'Your diagnoses or conditions, by name — the app looks up each one’s code. If you know a code, say it too.';

  @override
  String get audioQDiagDoctor =>
      'Your primary doctor: name, specialty and phone number.';

  @override
  String get audioQDiagExample =>
      'I have bipolar disorder type 1 and generalized anxiety disorder.';

  @override
  String audioQAllergyEach(
    String drug,
    String food,
    String material,
    String mild,
    String moderate,
    String severe,
  ) {
    return 'Each allergy: what it is — “$drug”, “$food”, “$material” or something else — how serious (“$mild”, “$moderate” or “$severe”), what happens, and any other notes.';
  }

  @override
  String get audioQAllergyExample =>
      'I’m allergic to penicillin — severe, causes anaphylaxis. Latex — moderate, causes hives.';

  @override
  String audioQMedsCurrent(String label) {
    return '“$label”: each one’s name, dose and how often, and what it’s for.';
  }

  @override
  String audioQMedsPreferred(String label) {
    return '“$label”: ones that have worked well for you, and why.';
  }

  @override
  String audioQMedsNever(String label) {
    return '“$label”: say each one and why.';
  }

  @override
  String audioQMedsLimit(String label) {
    return '“$label”: say each one and its limits — when or how it may be given.';
  }

  @override
  String audioQMedsConsent(String yes, String agent, String no) {
    return 'Your consent to medications — say one of these: “$yes”, “$agent”, or “$no”';
  }

  @override
  String audioQMedsConsentNoAgent(String yes, String no) {
    return 'Your consent to medications — say one of these: “$yes” or “$no”';
  }

  @override
  String get audioQMedsNote =>
      'Say doses if you know them — they help your care team, but dose instructions aren’t binding on your doctor. Check every dose in the app afterward.';

  @override
  String get audioQMedsExample =>
      'I take lithium, 300 milligrams twice a day, for bipolar disorder. I prefer quetiapine — it has worked well. I never want haloperidol: it caused a severe reaction. Clozapine only with weekly blood tests.';

  @override
  String audioQProcEach(
    String yes,
    String no,
    String agent,
    String conditional,
  ) {
    return 'For each one — electroconvulsive therapy (ECT), experimental studies and drug trials — say: “$yes”, “$no”, “$agent”, or “$conditional” and the conditions.';
  }

  @override
  String audioQProcEachNoAgent(String yes, String no, String conditional) {
    return 'For each one — electroconvulsive therapy (ECT), experimental studies and drug trials — say: “$yes”, “$no”, or “$conditional” and the conditions.';
  }

  @override
  String get audioQProcEachPoa =>
      'For each one — electroconvulsive therapy (ECT), experimental studies and drug trials — say whether your agent is authorized to consent to it, or is not authorized.';

  @override
  String get audioQProcNote =>
      'If you choose “my agent decides” for any of these three, the official form asks you to initial that choice on the PRINTED form (Pennsylvania law, § 5836(c), lets your agent decide these only if you specifically say so) — the recording captures your choice, but it can’t initial for you.';

  @override
  String get audioQProcNotePoa =>
      'If you authorize your agent for any of these three, the official form asks you to initial that choice on the PRINTED form — the recording captures your choice, but it can’t initial for you.';

  @override
  String get audioQProcExample =>
      'For ECT, I do not consent. For experimental studies, I want my agent to decide. For drug trials, I do not consent.';

  @override
  String get audioQProcExampleNoAgent =>
      'For ECT, I do not consent. For experimental studies, I do not consent. For drug trials, I consent only if my doctor agrees.';

  @override
  String get audioQProcExamplePoa =>
      'For ECT, my agent is not authorized. For experimental studies, my agent is authorized. For drug trials, my agent is not authorized.';

  @override
  String get audioQElseLead =>
      'Say any of these that apply, in your own words — say “skip” for the rest.';

  @override
  String audioQRecords(String title, String who, String whoNot, String other) {
    return '“$title”: “$who”, “$whoNot” and “$other”.';
  }

  @override
  String audioQUlysses(String label) {
    return '“$label” — only if you want it: say that your directive should be followed even if you object during a future crisis. Read about it in the app first.';
  }

  @override
  String audioQCrisisPlan(
    String early,
    String triggers,
    String helps,
    String say,
    String dont,
  ) {
    return 'Say a few of each: “$early”, “$triggers”, “$helps”, “$say” and “$dont”.';
  }

  @override
  String get audioQCrisisPlanNote =>
      'The crisis plan is its own page in the app; autofill fills it from this part too.';

  @override
  String get audioQIntroApi =>
      'Use this alongside the app: each section below is a step of the form, in the same order and with the same names. Read the prompts aloud and answer in your own words. Record one part at a time, then upload each recording on the Autofill page. The AI turns what you say into your directive — and you review every field before anything is added.';

  @override
  String get audioQIntroHandoff =>
      'Use this alongside the app: each section below is a step of the form, in the same order and with the same names. Read the prompts aloud and answer in your own words. Record one part at a time; then, on the Autofill page, attach that recording in your own AI and bring its answer back. PA MHAD fills in your directive, and you review every field before anything is added.';

  @override
  String get audioQIntroTips =>
      'Speak naturally — exact wording doesn’t matter. Say “skip” for anything that doesn’t apply. Say unusual medication, doctor and place names slowly, then spell them. Don’t read the examples aloud. Keep each part under about 8 minutes.';

  @override
  String get audioQPrintSubtitle =>
      'Read aloud to record an audio file that autofills your PA Mental Health Advance Directive.';

  @override
  String audioQNote(String note) {
    return 'Note: $note';
  }

  @override
  String get audioQCantDoSignatures =>
      'Your signature, the date and your two witnesses’ signatures — they go on the printed directive.';

  @override
  String get audioQCantDoInitials =>
      'Your initials on the printed form when you let your agent decide ECT, experimental studies or drug trials — the official form asks for them.';

  @override
  String get audioQCantDoSideEffects =>
      'The side-effects checklist is built in the app — autofill doesn’t complete it. Open and fill in (or review) that section yourself.';

  @override
  String get audioQClosing =>
      'Always review every autofilled field before you add it — correct any misheard medications, conditions, names, or numbers.';

  @override
  String get stepSubtitleAboutYou =>
      'Just the basics so this document is uniquely yours. Have your ID handy? Autofill can fill these in from a photo of it.';

  @override
  String get stepSubtitleWhenItKicksIn =>
      'The conditions under which your directive becomes active. You can pick more than one.';

  @override
  String get stepSubtitlePeopleITrust =>
      'They speak for you if you can’t. You can name a primary, an alternate, and set limits on what they decide.';

  @override
  String get stepSubtitleGuardianNomination =>
      'Rare, but worth planning for: who a court should appoint as your guardian, and whether a guardian could override this directive.';

  @override
  String get stepSubtitleWhereIWantCare =>
      'Facilities you prefer — and any you specifically want to avoid — plus room and environment preferences.';

  @override
  String get stepSubtitleDiagnoses =>
      'Help your care team see the whole picture in a crisis. Search by name — we attach the ICD-10 code your doctors use.';

  @override
  String get stepSubtitleMedications =>
      'What you take now (for your care team), plus the medications you refuse, limit, or prefer.';

  @override
  String get stepSubtitleAllergies =>
      'Drug allergies, sensitivities, past adverse reactions. This is the most-checked section by ER staff.';

  @override
  String get stepSubtitleProceduresResearch =>
      'Under PA law, these three treatments need your specific instructions — set each one.';

  @override
  String get stepSubtitleAnythingElse =>
      'Free-form preferences not covered above. This is your voice — write it how you’d say it.';

  @override
  String get stepSubtitleReviewAndSign =>
      'One last look, then we’ll make your signing packet. Tap any section to edit.';

  @override
  String get formTypeNameCombined => 'Combined Declaration & Power of Attorney';

  @override
  String get formTypeNameDeclaration => 'Declaration Only';

  @override
  String get formTypeNamePoa => 'Power of Attorney Only';

  @override
  String get formTypeShortCombined => 'Combined';

  @override
  String get formTypeShortDeclaration => 'Declaration';

  @override
  String get formTypeShortPoa => 'Power of Attorney';

  @override
  String get stepTitleAboutYou => 'About you';

  @override
  String get stepTitleWhenItKicksIn => 'When this kicks in';

  @override
  String get stepTitlePeopleITrust => 'People I trust';

  @override
  String get stepTitleGuardianNomination => 'If a court appoints a guardian';

  @override
  String get stepTitleWhereIWantCare => 'Where I want care';

  @override
  String get stepTitleDiagnoses => 'Diagnoses';

  @override
  String get stepTitleAllergies => 'Allergies & reactions';

  @override
  String get stepTitleProceduresResearch => 'Procedures & research';

  @override
  String get stepTitleAnythingElse => 'Anything else';

  @override
  String get stepTitleReviewAndSign => 'Review';

  @override
  String get directiveStatusActive => 'Active';

  @override
  String pastDirectiveSignedOn(String date) {
    return 'signed $date';
  }

  @override
  String pastDirectiveExpiredOn(String date) {
    return 'expired $date';
  }

  @override
  String pastDirectiveExpiresOn(String date) {
    return 'expires $date';
  }

  @override
  String get settingsDefaultUserName => 'PA MHAD user';

  @override
  String rateDailyLimitUsed(int max) {
    return 'You’ve used all $max free requests for today. The limit resets at midnight. Consider upgrading to a paid API key for higher limits.';
  }

  @override
  String rateTooManyThisMinute(int max, int seconds) {
    return 'Too many requests this minute (limit: $max/min). Please wait $seconds seconds.';
  }

  @override
  String rateTokenLimitThisMinute(int thousands) {
    return 'Token limit reached this minute (${thousands}K/min). Please wait a moment before sending another request.';
  }

  @override
  String get rateDailyLimitReached => 'Daily limit reached';

  @override
  String rateWaitStatus(int seconds, int remaining) {
    return 'Wait ${seconds}s • $remaining requests left today';
  }

  @override
  String rateRemainingStatus(int remainingToday, int remainingMinute) {
    return '$remainingToday requests left today • $remainingMinute this minute';
  }

  @override
  String llmHeicUnsupported(String provider) {
    return '$provider can’t read HEIC/HEIF photos (the iPhone default). Switch to Gemini, or re-save the photo as JPEG or PNG first.';
  }

  @override
  String llmPdfUnsupported(String provider) {
    return '$provider can’t read PDFs here — switch to Gemini or Claude, or paste the document text instead.';
  }

  @override
  String llmFileTypeUnsupported(String provider, String mimeType) {
    return '$provider can’t read $mimeType files here — switch to Gemini, or paste the text instead.';
  }

  @override
  String llmRateLimited(String provider) {
    return 'Too many requests to $provider. Please wait a minute and try again.';
  }

  @override
  String llmGeminiKeyRejected(String provider) {
    return '$provider rejected your API key. Open AI setup and check the key is correct, still active, and has the Generative Language API enabled.';
  }

  @override
  String llmGeminiModelNotFound(String provider, String model) {
    return '$provider doesn’t recognise the model “$model” — it may have been retired. Pick a different model in AI setup.';
  }

  @override
  String llmNetworkError(String provider, String detail) {
    return 'Couldn’t reach $provider ($detail). Check your internet connection. This provider may also be blocked by your browser’s CORS policy — Gemini and Claude both work in the browser.';
  }

  @override
  String llmKeyRejected(String provider) {
    return '$provider rejected your API key. Open AI setup and check the key is correct, still active, and belongs to $provider.';
  }

  @override
  String llmModelNotFound(String provider, String model) {
    return '$provider doesn’t recognise the model “$model”. Pick a different model in AI setup.';
  }

  @override
  String get importFileUnreadable =>
      'Could not read the file — it is corrupted or not an MHAD directive file.';

  @override
  String get importFileUnrecognized =>
      'This file is not a recognized directive file.';

  @override
  String get importFileCorrupted => 'The file is corrupted.';

  @override
  String get importNotDirectiveFile => 'This is not a directive file.';

  @override
  String get importNotMhadFile => 'This is not an MHAD directive file.';

  @override
  String get importNewerVersion =>
      'This file was saved by a newer version of PA MHAD. Reload this page to get the latest version, then open the file again.';

  @override
  String get importNoDirectiveData => 'The file contains no directive data.';

  @override
  String get breachNoticeDefaultTitle => 'Notice of a data security incident';

  @override
  String get breachNoticeWhatHappened => 'What happened';

  @override
  String get breachNoticeInformationInvolved => 'What information was involved';

  @override
  String get breachNoticeThirdParties => 'Who obtained the information';

  @override
  String get breachNoticeWhatWeAreDoing => 'What we are doing';

  @override
  String get breachNoticeWhatYouCanDo => 'What you can do';

  @override
  String get breachNoticeContactUs => 'How to contact us';

  @override
  String get breachNoticeAcknowledge => 'I have read this notice';

  @override
  String get dateInputHint => 'MM/DD/YYYY';

  @override
  String get facilitatorGuidedTag => 'Guided session · in the app';

  @override
  String get facilitatorGuidedTitle =>
      'Talk it through, one question at a time';

  @override
  String get facilitatorGuidedBody =>
      'The AI assistant asks the questions a trained facilitator would, in the same order: what a crisis looks like for you, what has helped or made things worse, who you trust, and then your choices. You fill in the form yourself — the assistant explains, it doesn’t decide.';

  @override
  String get facilitatorGuidedMetaPace => 'Stop any time';

  @override
  String get facilitatorGuidedMetaAi => 'Uses your AI key';

  @override
  String get facilitatorGuidedStart => 'Start a guided session';

  @override
  String get facilitatorHelperStart => 'I’m helping someone';

  @override
  String get facilitatorGuidedOpeningPrompt =>
      'I’d like a guided session. Please walk me through my advance directive one question at a time, starting with what a crisis looks like for me.';

  @override
  String get facilitatorHelperOpeningPrompt =>
      'I’m helping someone complete their advance directive. Please guide us through it one question at a time, starting with what a crisis looks like for them.';

  @override
  String get assistantContextGuidedSession => 'Guided session';

  @override
  String get assistantContextHelperSession =>
      'Guided session · helping someone';

  @override
  String get accessibilitySettingsSectionReading => 'Reading';

  @override
  String get accessibilitySettingsSectionLanguage => 'Language';

  @override
  String get accessibilitySettingsTextSizeSmall => 'Small';

  @override
  String get accessibilitySettingsTextSizeDefault => 'Default';

  @override
  String get accessibilitySettingsTextSizeLarge => 'Large';

  @override
  String get accessibilitySettingsTextSizeHuge => 'Huge';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String settingsStatusNative(String mode, String auth) {
    return '● $mode MODE · $auth';
  }

  @override
  String get settingsStatusPrivate => 'PRIVATE';

  @override
  String get settingsStatusPublic => 'PUBLIC';

  @override
  String get settingsStatusNoSession => 'NO SESSION';

  @override
  String get settingsStatusBiometrics => 'BIOMETRICS';

  @override
  String get settingsStatusEphemeral => 'EPHEMERAL';

  @override
  String get pinDialogAuthenticating => 'AUTHENTICATING…';

  @override
  String get pinDialogLockedWait => 'LOCKED · WAIT 30S';

  @override
  String pinDialogAttempt(int count, int max) {
    return 'ATTEMPT $count / $max';
  }

  @override
  String get modeSelectionRecommendedSuffix => ' (recommended)';

  @override
  String get onboardingPillValidTwoYears => 'Valid 2 years';

  @override
  String get onboardingPillTwoWitnesses => '2 witnesses';

  @override
  String get onboardingPillAct194 => 'PA Act 194';

  @override
  String get onboardingPillNothingSaved => 'Nothing saved unless you choose';

  @override
  String get onboardingPillStaysOnDevice => 'Stays on your device';

  @override
  String get educationTabAll => 'All';

  @override
  String get educationTabArticles => 'Articles';

  @override
  String get educationTabFaq => 'FAQ';

  @override
  String get educationTabChecklists => 'Checklists';

  @override
  String get educationCategoryFaq => 'FAQ';

  @override
  String get educationSourceBeyondBooklet => 'BEYOND THE BOOKLET';

  @override
  String get educationSourceOfficialBooklet => 'FROM THE OFFICIAL BOOKLET';

  @override
  String get learnCurrentInfoTitle => 'Current information';

  @override
  String learnCurrentInfoChecked(String date) {
    return 'Checked $date';
  }

  @override
  String learnCurrentInfoOpenSource(String site) {
    return 'Open $site';
  }

  @override
  String get commonLoading => 'Loading';

  @override
  String get fdaLabelDialogAdverseReactions =>
      'Adverse reactions (side effects)';

  @override
  String get fdaLabelDialogDrugInteractions => 'Drug interactions';

  @override
  String get addressFieldsZipLookupFailed =>
      'Couldn’t look up that ZIP — you can type it in.';

  @override
  String addressFieldsFilled(String place) {
    return 'Filled: $place';
  }

  @override
  String get aiConsentDialogGeminiCaveat =>
      'On the Gemini free tier, Google may retain your data and use it to improve their AI, human reviewers may see it, and what is sent cannot be recalled or deleted afterward.';

  @override
  String aiConsentDialogProviderCaveat(String provider) {
    return 'Your data is sent to $provider and handled under their API data policy; what is sent cannot be recalled or deleted by you or this app.';
  }

  @override
  String get reminderSheetsExpiresSoon => 'soon';

  @override
  String get reminderSheetsExpiresToday => 'today';

  @override
  String reminderSheetsExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get reminderSheetsYourRenewalDate => 'your renewal date';

  @override
  String get exportShareSubjectEditable => 'MHAD editable directive copy';

  @override
  String get exportShareSubjectFhirJson => 'MHAD FHIR Consent Resource';

  @override
  String get exportShareSubjectFhirXml => 'MHAD FHIR Consent Resource (XML)';

  @override
  String get exportShareSubjectCsv => 'MHAD directive (CSV)';

  @override
  String get exportShareSubjectBundle => 'PA MHAD directive bundle';

  @override
  String get assistantContextLearning => 'Learning';

  @override
  String get educationArticlesInEnglishNotice =>
      'The articles below reproduce the official Pennsylvania booklet and are available in English only for now.';

  @override
  String get sideEffectsOfficialLabelsHeading => 'Official FDA labels';

  @override
  String get sideEffectsOfficialLabelsIntro =>
      'Straight from each medication’s FDA label (openFDA). No AI needed. Tap a medication to read its side effects and drug interactions.';

  @override
  String get sideEffectsChecklistOptionalTitle =>
      'Want a short checklist? (optional)';

  @override
  String get sideEffectsChecklistOptionalBody =>
      'The FDA labels below work without AI. If you set up the free AI assistant, it can also turn them into a short checklist you can tick, with possible interactions written as questions for your doctor.';

  @override
  String llmRefusal(String provider) {
    return '$provider declined to answer this. If you’re in crisis or thinking about harming yourself, call or text 988 now. Otherwise, try rephrasing, or choose a different model in AI setup.';
  }

  @override
  String llmTruncated(String provider) {
    return '$provider ran out of room before it could answer. Please try again; if it keeps happening, choose a different model in AI setup.';
  }

  @override
  String get crisisBannerTitle => 'You don’t have to wait for the AI';

  @override
  String get crisisBannerBody =>
      'If you’re thinking about suicide or hurting yourself, or you’re in crisis, call or text 988 now — free, confidential, 24/7. If you’re in immediate danger, call 911.';

  @override
  String get crisisBannerCall => 'Call 988';

  @override
  String get crisisBannerText => 'Text 988';

  @override
  String get crisisBannerMore => 'More help';

  @override
  String get exportRenewalReminderTitle =>
      'Add a renewal reminder to your calendar';

  @override
  String get exportAddToCalendar => 'Add to calendar';

  @override
  String get exportAddToCalendarSemantics =>
      'Download a calendar file with reminders to renew your directive';

  @override
  String get calendarRenewSoonTitle => 'Renew your advance directive';

  @override
  String get calendarExpiresTodayTitle =>
      'Your advance directive expires today';

  @override
  String get calendarReminderDescription =>
      'Your Pennsylvania advance directive is valid for 2 years from the day you sign it — longer if you can’t make mental health decisions when it would expire. Open the PA MHAD app to make a new one and sign it with two adult witnesses.';

  @override
  String tabTitle(String page) {
    return '$page · PA MHAD';
  }

  @override
  String get tabPageWelcome => 'Welcome';

  @override
  String get tabPageAiSetup => 'AI setup';

  @override
  String get tabPagePrivacyPolicy => 'Privacy policy';

  @override
  String get tabPageAdmin => 'Admin tool';

  @override
  String get tabPageSign => 'Sign on paper';

  @override
  String get tabPageCrisisPlan => 'Crisis plan';

  @override
  String get tabPageUlysses => 'Ulysses clause';

  @override
  String get tabPageSideEffects => 'Side effects';

  @override
  String get tabPageRevoke => 'Revoke a directive';

  @override
  String get tabPageFindable => 'Make it findable';

  @override
  String get tabPageAiCheck => 'AI consistency check';

  @override
  String get tabPagePast => 'Past directive';

  @override
  String get homeOtherWaysToStart => 'Other ways to start';

  @override
  String get homeStartUploadBody =>
      'Have an earlier directive or form? Upload it to fill in matching answers, then review each one.';

  @override
  String get homeStartUploadCta => 'Upload a document';

  @override
  String get homeStartResumeBody =>
      'Open a directive file you saved from this app earlier and pick up where you left off.';

  @override
  String get homeStartResumeCta => 'Open a file';

  @override
  String get aiSetupHeroLead =>
      'Optional: connect an AI provider to get help while you fill out your directive. Everything else works without it.';

  @override
  String get wizardKeptInThisTab => 'Kept in this tab';

  @override
  String get aiHandoffChooseAi => 'Choose your AI';

  @override
  String get aiHandoffStepCopy => 'Copy the message for your AI';

  @override
  String get aiHandoffCopyButton => 'Copy message';

  @override
  String aiHandoffOpenService(String service) {
    return 'Open $service';
  }

  @override
  String aiHandoffCopied(String service) {
    return 'Copied. Next, send it in $service.';
  }

  @override
  String get aiHandoffSeeIncluded => 'See exactly what’s included';

  @override
  String get aiHandoffHideIncluded => 'Hide what’s included';

  @override
  String get aiHandoffStepPaste => 'Bring the answer back';

  @override
  String get aiHandoffPasteButton => 'Paste the answer';

  @override
  String get aiHandoffPasteHint => 'Paste your AI’s answer here';

  @override
  String get aiHandoffUseAnswer => 'Use this answer';

  @override
  String get aiHandoffWordingNote =>
      'When it answers, copy the wording it suggests, then tap “Paste the wording into the field” below.';

  @override
  String aiHandoffWaiting(int minutes) {
    return 'Waiting for your answer · $minutes min left';
  }

  @override
  String aiHandoffExpiring(int minutes) {
    return 'The wait for your AI’s answer ends in $minutes min. Extend it if you need more time.';
  }

  @override
  String get aiHandoffBackToPaste => 'Back to paste your AI answer';

  @override
  String get aiHandoffDone =>
      'Done. Review what was filled in before you go on.';

  @override
  String get aiHandoffProblemEmpty =>
      'Nothing was pasted. Copy your AI’s whole answer and try again.';

  @override
  String get aiHandoffProblemPromptBack =>
      'That’s the message you sent, not your AI’s answer. In your AI, copy its reply (the code box), then paste it here.';

  @override
  String get aiHandoffProblemNotJson =>
      'We couldn’t read that answer. Ask your AI to reply with only the code box.';

  @override
  String get aiHandoffProblemTruncated =>
      'The answer looks cut off. Ask your AI to send the whole code box again.';

  @override
  String get aiHandoffProblemWrongTask =>
      'That answer is for a different task. Copy the answer to this message.';

  @override
  String get aiHandoffProblemWrongRef =>
      'That answer is for a different directive. Start a fresh copy and paste from this page.';

  @override
  String get aiHandoffProblemNoAttachment =>
      'The AI says nothing was attached. Attach your document or recording in the AI and send again.';

  @override
  String get aiHandoffFixItButton => 'Copy a fix-it message';

  @override
  String get aiHandoffFixItCopied =>
      'Fix-it message copied. Paste it into your AI.';

  @override
  String aiHandoffFixItMessage(String task, String ref) {
    return 'PA MHAD couldn\'t read your last reply. Please reply again with ONLY one JSON code block that starts with \"mhad_task\": \"$task\" and \"mhad_ref\": \"$ref\", with no other text.';
  }

  @override
  String get aiHandoffFreshAttempt =>
      'Still not working? Start fresh: copy the message again and paste it into a new chat. For your security, an old answer is never reused.';

  @override
  String get aiHandoffAudioPaid => 'Audio: paid plans';

  @override
  String get aiHandoffAudioNo => 'No audio';

  @override
  String get aiHandoffAudioMaybe => 'Audio: may not work';

  @override
  String get aiHandoffChooseFirst => 'Choose an AI first.';

  @override
  String get aiHandoffPrivacyTitle => 'Before you use an outside AI';

  @override
  String aiHandoffPrivacyBody(String service) {
    return 'You’re about to copy a message to paste into $service, a separate service you choose. PA MHAD’s privacy promise covers this app only: $service’s own privacy terms apply to anything you share there, and using it is your choice.';
  }

  @override
  String get aiHandoffPrivacyPrivateTitle =>
      'For more privacy, use a private chat';

  @override
  String get aiHandoffPrivacyPrivateModes =>
      'ChatGPT: Temporary Chat · Claude: Incognito chat · Gemini: Temporary chat · Grok: Private Chat';

  @override
  String get aiHandoffPrivacyHowTitle => 'How it works';

  @override
  String aiHandoffPrivacyHowSteps(String service) {
    return '1. Copy the message.\n2. In $service, paste it into a new chat (attach any document there) and send.\n3. Read the answer there — or, when PA MHAD asks for it, copy it and paste it back here.';
  }

  @override
  String get aiHandoffPrivacyKept =>
      'While you’re away, your work here is kept for 30 minutes. You can extend it.';

  @override
  String get aiHandoffPrivacyContinue => 'I understand, continue';

  @override
  String get askAiEyebrow => 'AI help · optional';

  @override
  String get askAiLead =>
      'Type your question, copy it into the AI you already use, and read the answer there. PA MHAD adds the Pennsylvania facts it needs.';

  @override
  String get askAiQuestionLabel => 'Your question';

  @override
  String get askAiPanelTitle => 'Ask your AI';

  @override
  String get askAiPanelSubtitle =>
      'Your question goes with the Pennsylvania facts it needs. Names, addresses, and phone numbers are removed.';

  @override
  String get navAskAi => 'Ask AI';

  @override
  String get autofillHandoffLead =>
      'Have a photo, PDF, or recording — an ID, a medication list, a prescription label, an old directive? Your AI reads it and PA MHAD fills in what it found. You review every field first. Or skip and type it yourself.';

  @override
  String get autofillWhatWillYouShare => 'What will you share with your AI?';

  @override
  String get autofillShareDocument => 'A document';

  @override
  String get autofillShareRecording => 'A recording';

  @override
  String get autofillHandoffTitle => 'Autofill with your AI';

  @override
  String get autofillHandoffSubtitle =>
      'You attach your document in your AI — it never passes through PA MHAD. You review every field before anything is filled in.';

  @override
  String get autofillWhatWorksWell => 'What works well';

  @override
  String get aiStepHelpTitle => 'AI help for this step';

  @override
  String get aiStepHelpSubtitle =>
      'Optional. Your own AI answers — nothing is filled in for you.';

  @override
  String get aiStepHelpPanelTitle => 'Ask your AI about this step';

  @override
  String get aiStepHelpPanelSubtitle =>
      'Your question goes with this step and what you’ve filled in so far — names, addresses, and phone numbers removed.';

  @override
  String get aiStepQAboutYou1 =>
      'Why does the directive ask for my date of birth and address?';

  @override
  String get aiStepQAboutYou2 => 'Who should have a copy of my directive?';

  @override
  String get aiStepQAboutYou3 => 'Can someone help me fill this out?';

  @override
  String get aiStepQWhenItKicksIn1 =>
      'What does it mean to be found unable to make mental health decisions?';

  @override
  String get aiStepQWhenItKicksIn2 =>
      'Who decides when my directive takes effect?';

  @override
  String get aiStepQWhenItKicksIn3 =>
      'Can I choose more than one situation for when it applies?';

  @override
  String get aiStepQPeopleITrust1 => 'What does a mental health care agent do?';

  @override
  String get aiStepQPeopleITrust2 => 'Who can — and can’t — be my agent?';

  @override
  String get aiStepQPeopleITrust3 => 'Should I name an alternate agent?';

  @override
  String get aiStepQGuardian1 =>
      'What’s the difference between a guardian and an agent?';

  @override
  String get aiStepQGuardian2 => 'Do I have to nominate a guardian?';

  @override
  String get aiStepQGuardian3 => 'How does a court choose a guardian?';

  @override
  String get aiStepQWhereIWantCare1 =>
      'How do I find mental health facilities near me?';

  @override
  String get aiStepQWhereIWantCare2 =>
      'Can I name facilities I don’t want to go to?';

  @override
  String get aiStepQWhereIWantCare3 =>
      'What room and environment preferences can I list?';

  @override
  String get aiStepQDiagnoses1 => 'Do I have to list my diagnoses?';

  @override
  String get aiStepQDiagnoses2 =>
      'How do I find the official name of a condition?';

  @override
  String get aiStepQDiagnoses3 => 'Who will see the diagnoses I list?';

  @override
  String get aiStepQMedications1 =>
      'Are my medication preferences binding on doctors?';

  @override
  String get aiStepQMedications2 =>
      'What should I write about medications I refuse?';

  @override
  String get aiStepQMedications3 => 'Can I set limits on a medication?';

  @override
  String get aiStepQAllergies1 =>
      'What’s the difference between an allergy and a side effect?';

  @override
  String get aiStepQAllergies2 =>
      'Why does this section matter so much in an emergency?';

  @override
  String get aiStepQAllergies3 => 'How should I describe a past bad reaction?';

  @override
  String get aiStepQProcedures1 =>
      'What is ECT, and what does consenting to it mean?';

  @override
  String get aiStepQProcedures2 =>
      'What happens if I say nothing about research studies?';

  @override
  String get aiStepQProcedures3 => 'Can my agent consent to these for me?';

  @override
  String get aiStepQAnythingElse1 =>
      'What else do people include in a mental health directive?';

  @override
  String get aiStepQAnythingElse2 =>
      'How do I write a crisis plan my care team can use?';

  @override
  String get aiStepQAnythingElse3 =>
      'Can I include instructions about my children or pets?';

  @override
  String get aiStepQReview1 => 'Who can be a witness when I sign?';

  @override
  String get aiStepQReview2 => 'What should I do with copies after I sign?';

  @override
  String get aiStepQReview3 => 'How do I change or revoke my directive later?';

  @override
  String get learnAskAiTitle => 'Ask AI about what you’re reading';

  @override
  String get learnAskAiSubtitle =>
      'Optional. Your own AI answers, with the Pennsylvania facts it needs.';

  @override
  String get articleAskAiButton => 'Ask AI about this article';

  @override
  String get articleAskAiQ1 => 'Explain this in simpler words.';

  @override
  String get articleAskAiQ2 => 'What does this mean for my directive?';

  @override
  String get articleAskAiQ3 =>
      'What should I ask my doctor or agent about this?';

  @override
  String get sideEffectsHandoffTitle => 'Check side effects with your AI';

  @override
  String get sideEffectsHandoffSubtitle =>
      'PA MHAD adds the official FDA label text for your medications. Your AI turns it into a checklist you can tick.';

  @override
  String get sideEffectsGettingLabels => 'Getting the official FDA label text…';

  @override
  String get diagnosesHandoffTitle => 'Find the official name with your AI';

  @override
  String aiWordingTitle(String field) {
    return 'Wording help: $field';
  }

  @override
  String get aiWordingPanelTitle => 'Get suggested wording from your AI';

  @override
  String get aiWordingPasteButton => 'Paste the wording into the field';

  @override
  String get aiCheckHandoffTitle => 'Get a second opinion from your AI';

  @override
  String get aiCheckHandoffSubtitle =>
      'Optional. Your AI reviews a summary of your directive (names and contact details taken out) for gaps and anything to double-check. The built-in check above always runs.';

  @override
  String get smartFillHandoffTitle => 'AI suggestions for your preferences';

  @override
  String get smartFillHandoffPanelTitle => 'Ask your AI for suggestions';

  @override
  String get smartFillHandoffSubtitle =>
      'Based on the conditions and medications found (identifying details removed). You review every suggestion before it’s added.';

  @override
  String get homeToolsAskAiSub => 'Ask questions with your own AI';

  @override
  String get aiConsistencyRulesExplainerHandoff =>
      'The contradiction check above uses built-in rules. Anything your AI suggests is optional — review it before you change your directive. This screen warns; it doesn’t block making the PDF.';

  @override
  String get privacyPolicyIfYouChooseToUseHandoff =>
      'The AI help is optional, and this app never sends anything to an AI service itself. If you choose to use it, the app writes instructions that you copy and paste into an AI chat service you choose — ChatGPT, Claude, Gemini or Grok — and you attach any document or recording there yourself. You then copy the answer back into this app.\n\nWhat you paste or attach in that service is handled under that service’s own terms and privacy policy, not this one. Depending on the service and your settings, it may:\n  - Keep your conversations, with or without an automatic expiration\n  - Use them to improve its products\n  - Let human reviewers read them\nMost services offer a private or temporary chat that keeps less — see “Outside AI services” below.\n\nThe instructions this app writes leave out common identifying details (SSNs, phone numbers, emails, dates of birth, addresses, names, and facility names). This is a best-effort filter and cannot guarantee complete removal. A document or recording you attach yourself reaches the service as it is.\n\nAI help is entirely optional. The app is fully functional without it.';

  @override
  String get privacyPolicyOutsideAiServices => 'Outside AI services';

  @override
  String get privacyPolicyIfYouUseTheAiHandoff =>
      'If you use an outside AI service with this app, be aware of the following:\n\n1. That service decides how long it keeps what you send, and whether people or its AI models learn from it. Review its privacy policy and settings before you send sensitive content.\n\n2. Data you send to that service cannot be recalled or deleted by this app. Once sent, it is under that service’s control.\n\n3. For more privacy, use a private chat: ChatGPT’s Temporary Chat, Claude’s Incognito chat, Gemini’s Temporary chat, or Grok’s Private Chat.\n\nYou can avoid all third-party data sharing by not using the AI help.';

  @override
  String get privacyPolicyYouCanDeleteAnyDirectiveHandoff =>
      'You can delete any directive at any time from the home screen. Deleting a directive removes all its data (personal information, agents, medications and treatment choices) from this browser tab.\n\nTo erase a locked copy kept on this device right away, choose “Delete saved progress” or “Start over”, or clear this site’s data in your browser settings.\n\nConversations in an outside AI service are kept or deleted with that service’s own controls.';

  @override
  String get privacyPolicyThisAppDoesNotIncludeHandoff =>
      'This app does not include any third-party analytics SDKs, advertising frameworks, crash reporting services (such as Firebase, Crashlytics, or Sentry), or tracking pixels.\n\nThe app is downloaded from GitHub Pages; GitHub, which hosts it, logs your IP address for security. When it opens, the app contacts nothing else: its display engine and fonts come with it. The only outside connections it makes after that are:\n  - NIH/NLM Clinical Table Search Service — medication, condition, and provider (doctor) lookups\n  - NLM MedlinePlus Connect & RxNav — plain-language condition and medication explanations (sends only an ICD-10 code or a medication name)\n  - openFDA / U.S. FDA — official drug labels used to ground the side-effects list (sends only a medication name)\n  - Zippopotam.us and the U.S. FCC’s Area API — only when you tap to fill city, county and state from a ZIP code (sends the ZIP code, then that area’s map coordinates)\n  - Your browser’s speech recognition — only if you use voice dictation; browsers such as Chrome and Edge send the recording to their maker’s servers to turn it into text.\n  - Google’s servers (fonts.gstatic.com) — only if text you type or paste has a character the app’s fonts lack, such as an emoji or Chinese or Arabic writing: your browser then downloads a font for it. Google sees your IP address and which font was needed, not your text.\n\nEach lookup receives only what you typed into that search, or the code or ZIP code being looked up — never your directive. The app never connects to an AI service: when you use the AI help, you open that service yourself. No data is sent to the app developer at any time.';

  @override
  String get legalSheetIfYouUseTheOptionalHandoff =>
      'If you use the optional AI help, you copy instructions from this app into an AI chat service you choose (ChatGPT, Claude, Gemini or Grok) — the app never sends anything to an AI service itself. What you paste or attach there is handled under that service’s own terms: some keep conversations, use them to improve their products, or let human reviewers read them.';

  @override
  String get legalSheetBoldAutomaticallyKeepsIdentifyingDetailsOutHandoff =>
      'automatically keeps identifying details out of the instructions it writes for your AI';

  @override
  String get legalSheetYourNameDateOfBirthHandoff =>
      ' — your name, date of birth, address, and the names and contact details of your agents and guardian are never included, and an automatic filter removes names, phone numbers, email addresses and similar details from anything you wrote in your own words (it can miss some, so look over what you paste). Only non-identifying context (such as conditions, medications, and care preferences) goes in, and only if you choose to use the AI help. (A document you attach for autofill is the one exception, described next.)';

  @override
  String get legalSheetDocumentsYouUploadForAutofillHandoff =>
      'Documents you attach for autofill are different: you attach the whole file in your AI service yourself, and to fill in your directive the AI reads the personal details in it (your name, date of birth, address, and your agent’s or guardian’s details). You review everything before it is added. ';

  @override
  String get facilitatorGuidedBodyHandoff =>
      'Your own AI (ChatGPT, Claude, Gemini or Grok) asks the questions a trained facilitator would, in the same order: what a crisis looks like for you, what has helped or made things worse, who you trust, and then your choices. You fill in the form yourself — the AI explains, it doesn’t decide.';

  @override
  String get facilitatorGuidedMetaAiHandoff => 'Your own AI, by copy and paste';

  @override
  String get medsStepSideEffectsBodyHandoff =>
      'For the medications you take now, read the official FDA side effects and interactions — no AI needed. With your own AI (copy and paste), you can also get a short checklist to tick, so your care team knows what affects your daily activities. Not medical advice.';

  @override
  String get moreSheetThisPermanentlyErasesEverythingInHandoff =>
      'This permanently erases your work in this browser — all directives, a locked copy kept on this device, and any AI answer you’re waiting for — and returns you to a blank start. Your settings (such as theme and text size) stay.\n\nExport or print anything you want to keep first. This cannot be undone.';

  @override
  String get audioGuideDescribeYourWishesOutLoudHandoff =>
      'Describe your wishes out loud, attach the recording in your own AI from the Autofill page, and PA MHAD fills in your directive from its answer — you review every field before anything is added.';

  @override
  String get audioGuideToTranscribeYourRecordingIncludingHandoff =>
      'To transcribe it, you attach your recording — including any personal details you speak — in the AI you choose. Gemini takes recordings on its free plan and ChatGPT on paid plans; the Autofill page shows which AIs fit. That service’s own terms apply, and this app can’t recall what you send. Don’t say anything you’re not comfortable sending; you can always type sensitive fields by hand instead.';

  @override
  String get audioGuideTipKeepEachClipShortUnderHandoff =>
      'Record one part at a time — each under about 8 minutes — and send each one to your AI as its own autofill: AIs limit how long a recording, and how many files, one message can take.';

  @override
  String get navStartOver => 'Start over';

  @override
  String get wizardAskAboutStep => 'Ask AI about this step';

  @override
  String readingTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min read',
      one: '1 min read',
    );
    return '$_temp0';
  }

  @override
  String get aiHandoffCopyHelp =>
      'A ready-made message that tells your AI what to do, with the Pennsylvania facts it needs.';

  @override
  String get aiHandoffCopyAgain => 'Copy again';

  @override
  String get aiHandoffYourAi => 'your AI';

  @override
  String aiHandoffStepSend(String service) {
    return 'Send it in $service';
  }

  @override
  String aiHandoffSendOpen(String service) {
    return 'Open $service and start a new chat.';
  }

  @override
  String get aiHandoffSendPaste =>
      'Paste the message there (Ctrl+V, or press and hold, then Paste).';

  @override
  String get aiHandoffAttachDocumentTodo =>
      'Attach your document (a photo, scan, or PDF) to the same message.';

  @override
  String get aiHandoffAttachAudioTodo =>
      'Attach your voice recording to the same message.';

  @override
  String get aiHandoffSendIt => 'Send it.';

  @override
  String get aiHandoffPasteHelp =>
      'Your AI replies with a code box. Copy it with the box’s Copy button (or copy the whole reply), then come back and tap Paste the answer.';

  @override
  String get aiHandoffPasteManual => 'Paste it into a box instead';

  @override
  String get aiHandoffClipboardBlocked =>
      'Nothing came through from what you copied — some browsers block this. Paste the answer into this box (Ctrl+V, or press and hold, then Paste), then tap Use this answer.';

  @override
  String get aiHandoffAnswerThere =>
      'Your AI answers there — nothing comes back to PA MHAD. You can ask follow-up questions in the same chat.';

  @override
  String get aiHandoffNeedQuestion =>
      'Type a question above, or pick one, first.';

  @override
  String get aiHandoffNeedDescription =>
      'Describe it in a few words above first.';

  @override
  String get learnWordsUsedHere => 'Words used here';

  @override
  String get learnRelatedReading => 'Related reading';

  @override
  String learnShowMeaning(String term) {
    return 'What “$term” means';
  }

  @override
  String get learnOpenInGlossary => 'Open in the glossary';

  @override
  String get educationSourceTranslated => 'Translated from English';

  @override
  String get guardianNomConditionsIntroDeclaration =>
      'If a court appoints a guardian, choose whether the guardian may revoke, suspend or end this declaration. Any notes you add are guidance for the court.';

  @override
  String exportRenewalReminderBodyNoDate(int days) {
    return 'Your directive is valid for two years from the day you sign it — longer if you can’t make mental health decisions when it would expire. PA MHAD can’t send reminders, so this saves a calendar file with two reminders: $days days before it expires, and on the day itself. You pick the day you sign; the file is made on your device and holds only the reminder titles, never your name or your directive.';
  }

  @override
  String get calendarWhenWillYouSign => 'When will you sign it?';

  @override
  String get moreSheetRevokeADirective => 'Revoke a directive';

  @override
  String get moreSheetRevokeDetail => 'Cancel one you signed, and who to tell';

  @override
  String get progressChoiceAppBar => 'Before you start';

  @override
  String get progressChoiceTitle => 'Keep your progress on this device?';

  @override
  String get progressChoiceLead =>
      'If your browser closes or your phone reloads this page, a saved copy lets you pick up where you left off.';

  @override
  String get progressChoiceYesTitle => 'Yes, lock it with a passphrase';

  @override
  String progressChoiceYesBody(int minutes) {
    return 'A locked copy is kept on this device while you work. Only your passphrase opens it. It expires $minutes minutes after you leave, and PA MHAD erases it the next time it’s opened here.';
  }

  @override
  String get progressChoiceNoTitle => 'No, keep nothing';

  @override
  String get progressChoiceNoBody =>
      'Nothing is saved. Your work is erased when you close this tab.';

  @override
  String get progressChoiceDownloadNote =>
      'Either way, you can download your progress as a locked file to finish another day.';

  @override
  String get progressLocking => 'Locking…';

  @override
  String get passphraseSetupTitle => 'Choose a passphrase';

  @override
  String get passphraseSetupLead =>
      'It locks your saved progress, here and in any file you download.';

  @override
  String get passphraseForgetWarning =>
      'If you forget it, nobody can open your saved progress — there’s no way to recover it. Keep it somewhere safe.';

  @override
  String get passphraseFieldLabel => 'Passphrase';

  @override
  String get passphraseConfirmLabel => 'Type it again';

  @override
  String get passphraseShow => 'Show passphrase';

  @override
  String get passphraseHide => 'Hide passphrase';

  @override
  String get passphraseNeeds => 'Your passphrase needs:';

  @override
  String passphraseRuleMinLength(int count) {
    return 'At least $count characters';
  }

  @override
  String get passphraseRuleLowercase => 'A lowercase letter';

  @override
  String get passphraseRuleUppercase => 'A capital letter';

  @override
  String get passphraseRuleSpecial =>
      'A symbol or a space (like ! ? # or a space)';

  @override
  String get passphraseRuleNotCommon => 'Not to be a common passphrase';

  @override
  String get passphraseRuleMatch => 'Both entries to match';

  @override
  String get passphraseRuleMet => 'done';

  @override
  String get passphraseRuleNotMet => 'not yet';

  @override
  String passphraseStrength(String level) {
    return 'Strength: $level';
  }

  @override
  String get passphraseStrengthWeak => 'Weak';

  @override
  String get passphraseStrengthFair => 'Fair';

  @override
  String get passphraseStrengthGood => 'Good';

  @override
  String get passphraseStrengthStrong => 'Strong';

  @override
  String passphraseCrackTime(String time) {
    return 'Someone who got your locked file could guess it in $time.';
  }

  @override
  String get crackTimeUnderAMinute => 'less than a minute';

  @override
  String get crackTimeMinutes => 'minutes';

  @override
  String get crackTimeHours => 'hours';

  @override
  String get crackTimeDays => 'days';

  @override
  String get crackTimeMonths => 'months';

  @override
  String get crackTimeYears => 'years';

  @override
  String get crackTimeCenturies => 'centuries';

  @override
  String get passphraseTip =>
      'Tip: three or four unrelated words, with a capital and a symbol, are easy to remember and hard to guess.';

  @override
  String get passphraseSaveChoice =>
      'Let this browser’s password manager save it';

  @override
  String get passphraseSaveChoiceHelp =>
      'Only on your own device. Left off, PA MHAD doesn’t ask the browser to keep the passphrase on this computer: type or paste it each time, and if the browser offers to save it anyway, decline.';

  @override
  String get passphraseExpiringNoManager =>
      'PA MHAD doesn’t offer this passphrase to password managers: one would keep it after this copy is erased. If your browser offers to save it anyway, decline. A file you download is locked with it too; when you open that file, you can let the password manager save it.';

  @override
  String get passphraseLockProgress => 'Lock my progress';

  @override
  String get passphraseLockAndDownload => 'Lock and download';

  @override
  String get resumeTitle => 'Welcome back';

  @override
  String resumeSavedAt(String time) {
    return 'There’s progress saved on this device from $time. Enter your passphrase to continue.';
  }

  @override
  String resumeOpenUntil(String time) {
    return 'It can be opened until $time.';
  }

  @override
  String get resumeUnlock => 'Unlock';

  @override
  String get resumeChecking => 'Checking…';

  @override
  String resumeWrong(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more wrong tries erase the saved progress.',
      one: '1 more wrong try erases the saved progress.',
    );
    return 'That passphrase didn’t work. $_temp0';
  }

  @override
  String resumeErased(int count) {
    return 'To protect it, the saved progress was erased after $count wrong passphrases.';
  }

  @override
  String get resumeGone =>
      'The saved progress is gone: it expired or was erased.';

  @override
  String get resumeDelete => 'Delete it and start over';

  @override
  String get resumeDeleteConfirmTitle => 'Delete the saved progress?';

  @override
  String get resumeDeleteConfirmBody =>
      'It’s erased from this device now. This can’t be undone.';

  @override
  String get resumeDeleteConfirm => 'Delete it';

  @override
  String get resumeDeleted => 'The saved progress was deleted.';

  @override
  String get resumeStartOver => 'Start over';

  @override
  String get progressRestored => 'Your saved progress is back.';

  @override
  String get wizardKeptLocked => 'Locked on this device';

  @override
  String get moreSheetDownloadToFinishLater => 'Download to finish later';

  @override
  String get moreSheetDownloadToFinishLaterDetail =>
      'A locked file you can open on any device';

  @override
  String get moreSheetDeleteSavedProgress => 'Delete saved progress';

  @override
  String get moreSheetDeleteSavedProgressDetail =>
      'Erase the locked copy on this device now';

  @override
  String get deleteSavedProgressBody =>
      'The locked copy on this device is erased now, and nothing more is kept after this tab closes. Your work stays open in this tab.';

  @override
  String get progressOpenElsewhere =>
      'This directive is open in another tab. Changes here aren’t being kept.';

  @override
  String get progressRefused =>
      'Your browser didn’t let PA MHAD keep a copy. Download your progress to keep it.';

  @override
  String progressDownloadWeakWarning(String time) {
    return 'Someone who gets this file could guess your passphrase in $time. Keep the file somewhere private.';
  }

  @override
  String get progressDownloadedLocked =>
      'Locked file downloaded. To keep editing later, choose “Continue from a saved file” and enter your passphrase.';

  @override
  String get importLockedTitle => 'This file is locked';

  @override
  String get importLockedBody => 'Enter the passphrase it was locked with.';

  @override
  String get importLockedWrong =>
      'That passphrase didn’t work. Check it and try again.';

  @override
  String get importLockedOpen => 'Open';

  @override
  String importKeepCopyBody(int minutes) {
    return 'PA MHAD can keep a locked copy on this device while you work, with the same passphrase as this file. It expires $minutes minutes after you leave.';
  }

  @override
  String get importKeepCopyYes => 'Keep a locked copy';

  @override
  String get importKeepCopyNo => 'Keep nothing';

  @override
  String wizardExitWebBody(int minutes) {
    return 'PA MHAD doesn’t keep your progress for long.\n\nIf you chose a locked copy, it stays on this device, locked with your passphrase, until $minutes minutes after you leave. Otherwise your work is erased when you close this tab. To finish another day, download your progress, or export or print your document.';
  }

  @override
  String aiSetupYourDirectiveDataIsHeld(int minutes) {
    return '- Your directive data stays in your browser: in this tab only or, if you chose, in a copy locked with your passphrase that expires $minutes minutes after you leave; never on a server\n- AI features are optional and the app works without them\n- Only text you explicitly send via AI chat or AI Suggest leaves your device\n- This app is not a medical or legal service\n- This app is not HIPAA-compliant';
  }

  @override
  String privacyPolicyYourDirectiveDataIsNot(int minutes) {
    return 'Your directive data is NOT transmitted to the app developer or any third party for storage.\n\nThis is a web app: your data is held in your browser tab. When you start, you choose whether to keep a copy on this device. If you do, it is locked with a passphrase only you know (AES-256 encryption) and expires $minutes minutes after you leave; an expired copy is erased the next time the app is opened in this browser. If you don’t, your work is erased when you close the tab. Nothing is written to a server. Download your progress, or export or print your directive, to keep a copy.';
  }

  @override
  String webLandingNoAccountNoCloudIf(int minutes) {
    return 'No account, no cloud. When you start, you choose: keep a copy on this device, locked with your passphrase, until $minutes minutes after you leave — or keep nothing once you close the tab. To keep your work longer, download it.';
  }

  @override
  String legalSheetIfYouCloseTheTab(int minutes) {
    return ' — it is never sent to a server. If you chose a locked copy, it stays on this device, locked with your passphrase, until $minutes minutes after you leave; otherwise it is erased when you close the tab. Export or print to keep a copy. This app is ';
  }

  @override
  String disclaimerYouWorkAnonymouslyInThis(int minutes) {
    return 'You work anonymously — no account, no cloud, no tracking. When you start, you choose whether to keep a copy on this device, locked with your passphrase (it expires $minutes minutes after you leave), or to keep nothing once you close the tab.';
  }

  @override
  String aiHandoffExtend(int minutes) {
    return 'Extend $minutes min';
  }
}
