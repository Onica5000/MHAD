import 'package:intl/intl.dart';
import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import 'package:mhad/data/app_data/breach_notice.dart';
import 'package:mhad/data/app_data/localized_text.dart';

export 'package:mhad/data/app_data/breach_notice.dart';
export 'package:mhad/data/app_data/localized_text.dart';

/// A single contact / resource entry (crisis line, advocacy org, etc.).
class ContactEntry {
  final String name;

  /// The name the official 2005 booklet uses, when the organization has been
  /// renamed since (e.g. Pennsylvania Protection & Advocacy).
  final String? formerName;
  final String? phone;
  final String? tdd;
  final String? office;
  final String? web;
  final String? tagline;
  final String? availability;

  const ContactEntry({
    required this.name,
    this.formerName,
    this.phone,
    this.tdd,
    this.office,
    this.web,
    this.tagline,
    this.availability,
  });

  factory ContactEntry.fromJson(Map<String, dynamic> m) => ContactEntry(
        name: (m['name'] ?? '').toString(),
        formerName: m['formerName']?.toString(),
        phone: m['phone']?.toString(),
        tdd: m['tdd']?.toString(),
        office: m['office']?.toString(),
        web: m['web']?.toString(),
        tagline: m['tagline']?.toString(),
        availability: m['availability']?.toString(),
      );
}

/// One place where today's facts differ from the official 2005 booklet
/// (app_data.json "bookletUpdates", VERIFY tier). The booklet's own text stays
/// as written — it is canon — and this note shows under the Learn sections in
/// [sections], in the reader's language, and goes to the AI with them.
class BookletUpdate {
  final String id;

  /// Learn section ids (assets/data/educational_content.json) it belongs to.
  final List<String> sections;

  /// `{"en", "es"}`; `{name:key}` / `{phone:key}` / `{tdd:key}` /
  /// `{office:key}` are filled from the contacts ([AppData.bookletUpdateText]).
  final LocalizedText text;

  /// Where the current fact was checked (a web page).
  final String source;

  const BookletUpdate({
    required this.id,
    required this.sections,
    required this.text,
    required this.source,
  });

  factory BookletUpdate.fromJson(Map<String, dynamic> m) => BookletUpdate(
        id: (m['id'] ?? '').toString(),
        sections: [
          for (final s in (m['sections'] as List?) ?? const []) s.toString(),
        ],
        text: LocalizedText.fromJson(m['text']),
        source: (m['source'] ?? '').toString(),
      );
}

/// A "Get help" referral partner row (a [ContactEntry] plus its display sub).
class ReferralPartner {
  final ContactEntry contact;

  /// One line under the name — `{"en", "es"}` in app_data.json.
  final LocalizedText sub;
  const ReferralPartner({required this.contact, required this.sub});
}

/// Vendor-driven AI facts that drift over time (Google changes models/quotas).
class AiConfig {
  final String model;
  final int maxContextTokens;
  final int rpm;
  final int rpd;
  final int tpm;
  final int maxOutputTokens;

  /// When the rate limits were last verified, e.g. "Dec 2025".
  final String rateLimitsAsOf;

  /// Free-tier requests/day per Gemini model id (Google sets very different
  /// quotas per model — e.g. Flash-Lite ~500 vs Flash ~20 in Oct 2026).
  /// Models not listed use [rpd].
  final Map<String, int> freeTierRpdByModel;

  /// Daily free-tier request limit for [model] (falls back to [rpd]).
  int rpdFor(String? model) =>
      (model == null ? null : freeTierRpdByModel[model]) ?? rpd;

  /// Curated model-picker options per provider, keyed by provider name
  /// (`gemini`/`anthropic`/`openai`/`grok`). Externalized so the admin
  /// propose/approve flow can refresh the picker lists without a code edit;
  /// empty/absent → the consumer falls back to the hardcoded `AiProvider.models`.
  final Map<String, List<String>> providerModels;

  /// Whether the API-key AI (AI setup page, in-app chat, automatic tips,
  /// per-field suggestions) is shown. FALSE since 2026-11-17: the visible AI
  /// is the copy-and-paste handoff to the person's own ChatGPT / Claude /
  /// Gemini / Grok, and the API path stays in the code as a hidden backup
  /// until the owner decides it's needed (e.g. with a dedicated key — which
  /// would need a relay server; a static site can't hide a key).
  final bool apiModeVisible;

  const AiConfig({
    this.model = 'gemini-3.5-flash-lite',
    this.maxContextTokens = 1048576,
    this.rpm = 15,
    this.rpd = 500,
    this.tpm = 1000000,
    this.maxOutputTokens = 65536,
    this.rateLimitsAsOf = '',
    this.providerModels = const {},
    this.freeTierRpdByModel = const {},
    this.apiModeVisible = false,
  });

  /// The curated picker list for [providerName], or null if not externalized.
  List<String>? modelsFor(String providerName) {
    final list = providerModels[providerName];
    return (list != null && list.isNotEmpty) ? list : null;
  }

  factory AiConfig.fromJson(Map<String, dynamic> m) => AiConfig(
        model: (m['model'] ?? 'gemini-3.5-flash-lite').toString(),
        maxContextTokens: (m['maxContextTokens'] as num?)?.toInt() ?? 1048576,
        rpm: (m['rpm'] as num?)?.toInt() ?? 15,
        rpd: (m['rpd'] as num?)?.toInt() ?? 500,
        tpm: (m['tpm'] as num?)?.toInt() ?? 1000000,
        maxOutputTokens: (m['maxOutputTokens'] as num?)?.toInt() ?? 65536,
        rateLimitsAsOf: (m['rateLimitsAsOf'] ?? '').toString(),
        apiModeVisible: m['apiModeVisible'] == true,
        providerModels: _parseProviderModels(m['providerModels']),
        freeTierRpdByModel: {
          if (m['freeTierRpdByModel'] is Map)
            for (final e in (m['freeTierRpdByModel'] as Map).entries)
              if (!e.key.toString().startsWith('_') && e.value is num)
                e.key.toString(): (e.value as num).toInt(),
        },
      );

  static Map<String, List<String>> _parseProviderModels(Object? raw) {
    if (raw is! Map) return const {};
    final out = <String, List<String>>{};
    raw.forEach((k, v) {
      if (v is List) {
        final ids = [
          for (final e in v)
            if (e != null && e.toString().trim().isNotEmpty) e.toString().trim()
        ];
        if (ids.isNotEmpty) out[k.toString()] = ids;
      }
    });
    return out;
  }
}

/// Backend behavioral knobs (timeouts, retries, reminder windows, caps) — the
/// `auto`-tier `config` block. Defaults mirror the previous code constants, so a
/// missing/corrupt block leaves behaviour unchanged. Read via the [appData]
/// singleton at each runtime site so they can be tuned without a code edit.
class AppConfig {
  // AI request timeouts (seconds).
  final int chatTimeoutSeconds;
  final int groundingTimeoutSeconds;
  final int stepSuggestionTimeoutSeconds;
  final int sideEffectsTimeoutSeconds;
  final int documentExtractionTimeoutSeconds;
  final int smartFillTimeoutSeconds;
  final int clinicalApiTimeoutSeconds;
  // Retry / backoff.
  final int retryMaxAttempts;
  final List<int> retryBackoffsMs;
  final int rateLimitBackoffSeconds;
  // Reminder scheduling windows / cooldowns (days).
  final int renewalWindowDays;
  final int checkInWindowDays;
  final int renewalCooldownDays;
  final int checkInCooldownDays;
  // Ephemeral session cache TTL (minutes).
  final int sessionCacheMinutes;
  // How long the passphrase-locked progress copy lasts after the person
  // leaves the page, and how long a copy-and-paste AI answer is waited for
  // (minutes; user decision 2026-11-18 — one setting for both).
  final int progressWindowMinutes;
  // NIH clinical-data service.
  final int clinicalCacheHours;
  final int clinicalMaxCacheEntries;
  final int clinicalMaxRequestsPerSecond;
  // AI input caps.
  final int maxIcdConditions;
  final int maxMedicationsPerCategory;
  final int maxFieldChars;
  final int maxImageDimension;
  final int jpegQuality;
  // Misc.
  final int maxChatMessages;
  final int maxUploadBytes;
  final int textFieldMaxChars;
  final int medicationNoteMaxChars;

  const AppConfig({
    this.chatTimeoutSeconds = 30,
    this.groundingTimeoutSeconds = 40,
    this.stepSuggestionTimeoutSeconds = 20,
    this.sideEffectsTimeoutSeconds = 30,
    this.documentExtractionTimeoutSeconds = 60,
    this.smartFillTimeoutSeconds = 45,
    this.clinicalApiTimeoutSeconds = 5,
    this.retryMaxAttempts = 3,
    this.retryBackoffsMs = const [0, 500, 2000],
    this.rateLimitBackoffSeconds = 10,
    this.renewalWindowDays = 28,
    this.checkInWindowDays = 90,
    this.renewalCooldownDays = 7,
    this.checkInCooldownDays = 90,
    this.sessionCacheMinutes = 10,
    this.progressWindowMinutes = 30,
    this.clinicalCacheHours = 12,
    this.clinicalMaxCacheEntries = 500,
    this.clinicalMaxRequestsPerSecond = 20,
    this.maxIcdConditions = 30,
    this.maxMedicationsPerCategory = 50,
    this.maxFieldChars = 2000,
    this.maxImageDimension = 1024,
    this.jpegQuality = 75,
    this.maxChatMessages = 100,
    this.maxUploadBytes = 10485760,
    this.textFieldMaxChars = 2000,
    this.medicationNoteMaxChars = 500,
  });

  // Convenience Duration accessors for the call sites.
  Duration get chatTimeout => Duration(seconds: chatTimeoutSeconds);
  Duration get groundingTimeout => Duration(seconds: groundingTimeoutSeconds);
  Duration get stepSuggestionTimeout =>
      Duration(seconds: stepSuggestionTimeoutSeconds);
  Duration get sideEffectsTimeout =>
      Duration(seconds: sideEffectsTimeoutSeconds);
  Duration get documentExtractionTimeout =>
      Duration(seconds: documentExtractionTimeoutSeconds);
  Duration get smartFillTimeout => Duration(seconds: smartFillTimeoutSeconds);
  Duration get clinicalApiTimeout =>
      Duration(seconds: clinicalApiTimeoutSeconds);
  Duration get rateLimitBackoff => Duration(seconds: rateLimitBackoffSeconds);
  List<Duration> get retryBackoffs =>
      [for (final ms in retryBackoffsMs) Duration(milliseconds: ms)];
  Duration get sessionCacheTtl => Duration(minutes: sessionCacheMinutes);
  Duration get progressWindow => Duration(minutes: progressWindowMinutes);
  Duration get clinicalCacheTtl => Duration(hours: clinicalCacheHours);

  factory AppConfig.fromJson(Map<String, dynamic> m) {
    final t = (m['timeoutsSeconds'] as Map?)?.cast<String, dynamic>() ?? const {};
    final r = (m['retry'] as Map?)?.cast<String, dynamic>() ?? const {};
    final rem =
        (m['reminders'] as Map?)?.cast<String, dynamic>() ?? const {};
    final cl = (m['clinical'] as Map?)?.cast<String, dynamic>() ?? const {};
    final ai = (m['aiInput'] as Map?)?.cast<String, dynamic>() ?? const {};
    const d = AppConfig();
    int i(Map<String, dynamic> src, String k, int fallback) =>
        (src[k] as num?)?.toInt() ?? fallback;
    return AppConfig(
      chatTimeoutSeconds: i(t, 'chat', d.chatTimeoutSeconds),
      groundingTimeoutSeconds: i(t, 'grounding', d.groundingTimeoutSeconds),
      stepSuggestionTimeoutSeconds:
          i(t, 'stepSuggestion', d.stepSuggestionTimeoutSeconds),
      sideEffectsTimeoutSeconds:
          i(t, 'sideEffects', d.sideEffectsTimeoutSeconds),
      documentExtractionTimeoutSeconds:
          i(t, 'documentExtraction', d.documentExtractionTimeoutSeconds),
      smartFillTimeoutSeconds: i(t, 'smartFill', d.smartFillTimeoutSeconds),
      clinicalApiTimeoutSeconds:
          i(t, 'clinicalApi', d.clinicalApiTimeoutSeconds),
      retryMaxAttempts: i(r, 'maxAttempts', d.retryMaxAttempts),
      retryBackoffsMs: [
        for (final v in (r['backoffsMs'] as List?) ?? d.retryBackoffsMs)
          (v as num).toInt(),
      ],
      rateLimitBackoffSeconds:
          i(r, 'rateLimitBackoffSeconds', d.rateLimitBackoffSeconds),
      renewalWindowDays: i(rem, 'renewalWindowDays', d.renewalWindowDays),
      checkInWindowDays: i(rem, 'checkInWindowDays', d.checkInWindowDays),
      renewalCooldownDays:
          i(rem, 'renewalCooldownDays', d.renewalCooldownDays),
      checkInCooldownDays:
          i(rem, 'checkInCooldownDays', d.checkInCooldownDays),
      sessionCacheMinutes:
          i(m, 'sessionCacheMinutes', d.sessionCacheMinutes),
      progressWindowMinutes:
          i(m, 'progressWindowMinutes', d.progressWindowMinutes),
      clinicalCacheHours: i(cl, 'cacheHours', d.clinicalCacheHours),
      clinicalMaxCacheEntries:
          i(cl, 'maxCacheEntries', d.clinicalMaxCacheEntries),
      clinicalMaxRequestsPerSecond:
          i(cl, 'maxRequestsPerSecond', d.clinicalMaxRequestsPerSecond),
      maxIcdConditions: i(ai, 'maxIcdConditions', d.maxIcdConditions),
      maxMedicationsPerCategory:
          i(ai, 'maxMedicationsPerCategory', d.maxMedicationsPerCategory),
      maxFieldChars: i(ai, 'maxFieldChars', d.maxFieldChars),
      maxImageDimension: i(ai, 'maxImageDimension', d.maxImageDimension),
      jpegQuality: i(ai, 'jpegQuality', d.jpegQuality),
      maxChatMessages: i(m, 'maxChatMessages', d.maxChatMessages),
      maxUploadBytes: i(m, 'maxUploadBytes', d.maxUploadBytes),
      textFieldMaxChars: i(m, 'textFieldMaxChars', d.textFieldMaxChars),
      medicationNoteMaxChars:
          i(m, 'medicationNoteMaxChars', d.medicationNoteMaxChars),
    );
  }
}

/// Canonical PA MHAD legal facts (the `verify`-tier block). These are authored
/// as prose throughout the app; this is the single structured reference and the
/// admin-flow update target — NOT a runtime template. [proseLocations] lists the
/// source files whose prose must be human-verified alongside any change here.
class LegalFacts {
  final String act;
  final String actEffectiveDate;
  final int validityYears;
  final int witnessMinAge;
  final int courtPetitionHours;
  final List<String> ntiDrugs;
  final String ntiCitation;
  final Map<String, int> involuntaryCommitment;
  final Map<String, String> citations;
  final List<String> proseLocations;

  const LegalFacts({
    this.act = '',
    this.actEffectiveDate = '',
    this.validityYears = 2,
    this.witnessMinAge = 18,
    this.courtPetitionHours = 72,
    this.ntiDrugs = const [],
    this.ntiCitation = '',
    this.involuntaryCommitment = const {},
    this.citations = const {},
    this.proseLocations = const [],
  });

  factory LegalFacts.fromJson(Map<String, dynamic> m) => LegalFacts(
        act: (m['act'] ?? '').toString(),
        actEffectiveDate: (m['actEffectiveDate'] ?? '').toString(),
        validityYears: (m['validityYears'] as num?)?.toInt() ?? 2,
        witnessMinAge: (m['witnessMinAge'] as num?)?.toInt() ?? 18,
        courtPetitionHours: (m['courtPetitionHours'] as num?)?.toInt() ?? 72,
        ntiDrugs: [
          for (final d in (m['ntiDrugs'] as List?) ?? const []) d.toString(),
        ],
        ntiCitation: (m['ntiCitation'] ?? '').toString(),
        involuntaryCommitment: {
          for (final e in ((m['involuntaryCommitment'] as Map?)
                      ?.cast<String, dynamic>() ??
                  const {})
              .entries)
            if (e.value is num) e.key: (e.value as num).toInt(),
        },
        citations: {
          for (final e
              in ((m['citations'] as Map?)?.cast<String, dynamic>() ?? const {})
                  .entries)
            e.key: e.value.toString(),
        },
        proseLocations: [
          for (final p in (m['proseLocations'] as List?) ?? const [])
            p.toString(),
        ],
      );
}

/// Learn article languages (app_data.json "learn", VERIFY tier).
class LearnConfig {
  /// Show the Spanish Learn articles (assets/data/educational_content_es.json)
  /// to Spanish readers — on since 2026-11-29.
  final bool spanishArticles;

  const LearnConfig({this.spanishArticles = false});

  factory LearnConfig.fromJson(Map<String, dynamic> m) =>
      LearnConfig(spanishArticles: m['spanishArticles'] == true);
}

/// The app's dynamic, updatable facts — loaded once from
/// `assets/data/app_data.json` at startup (see [load]). This is the source of
/// truth for data that drifts over time (contacts, AI config, legal facts,
/// notes on the booklet) so it can be changed via the admin propose/approve
/// flow without code edits.
///
/// Exposed as a load-once singleton ([instance] / the top-level [appData]
/// getter) because it's read from non-widget code too (PDF generators, AI
/// prompt builders, services) that can't reach a Riverpod provider. The data is
/// immutable at runtime in this phase; when the admin update flow can mutate it
/// live, this can move behind a provider for reactivity.
class AppData {
  final Map<String, ContactEntry> contacts;
  final List<ReferralPartner> referralPartners;
  final AiConfig ai;
  final Map<String, String> urls;
  final LegalFacts legal;
  final LearnConfig learn;
  final AppConfig config;
  final Map<String, String> dated;
  final Map<String, LocalizedText> facts;

  /// Where today's facts differ from the official booklet, in file order.
  final List<BookletUpdate> bookletUpdates;

  /// Active FTC HBNR breach notice, or null (the normal state). See
  /// [BreachNotice] and `docs/BREACH_PLAN.md`.
  final BreachNotice? breachNotice;

  const AppData({
    required this.contacts,
    required this.referralPartners,
    this.ai = const AiConfig(),
    this.urls = const {},
    this.legal = const LegalFacts(),
    this.learn = const LearnConfig(),
    this.config = const AppConfig(),
    this.dated = const {},
    this.facts = const {},
    this.bookletUpdates = const [],
    this.breachNotice,
  });

  /// Public privacy-policy URL (must match the Play Console + developer site).
  String get privacyPolicyUrl => urls['privacyPolicy'] ?? '';

  /// Where users manage their Gemini API key.
  String get geminiApiKeyUrl =>
      urls['geminiApiKeyManagement'] ?? 'https://aistudio.google.com/apikey';

  /// Null-safe lookup into the `dated` block (version/date strings).
  String dateFact(String key) => dated[key] ?? '';

  /// A dated fact for display in [locale]: `yyyy-MM` reads as a month
  /// ("November 2026" / "noviembre de 2026"), `yyyy-MM-dd` as a date; any
  /// other text (e.g. typed on the admin page) is shown as written.
  String dateFactFor(String key, String locale) {
    final raw = dateFact(key);
    final m = RegExp(r'^(\d{4})-(\d{2})(?:-(\d{2}))?$').firstMatch(raw);
    if (m == null) return raw;
    final day = m.group(3);
    final d = DateTime(int.parse(m.group(1)!), int.parse(m.group(2)!),
        day == null ? 1 : int.parse(day));
    return day == null
        ? DateFormat.yMMMM(locale).format(d)
        : DateFormat.yMMMMd(locale).format(d);
  }

  /// Null-safe lookup into the `facts` block (updatable user-facing copy) in
  /// [language] (e.g. `'es'`), falling back to English.
  String fact(String key, {String language = 'en'}) =>
      (facts[key] ?? LocalizedText.empty).forLanguage(language);

  /// Look up a contact by its key (e.g. `'crisis988'`). Returns an empty
  /// [ContactEntry] rather than null so call sites never crash on a missing key.
  ContactEntry contact(String key) =>
      contacts[key] ?? const ContactEntry(name: '');

  /// The organization's current name for [key] — the one definition every
  /// screen, PDF page and AI prompt reads (e.g. `'paProtectionAdvocacy'` is
  /// Disability Rights Pennsylvania now).
  String nameOf(String key) => contact(key).name;

  /// Null-safe phone for [key] — empty string if absent (a `tel:` built from it
  /// just won't launch, rather than crashing or printing "null").
  String phoneOf(String key) => contact(key).phone ?? '';

  /// The [bookletUpdates] for one Learn section, in file order.
  List<BookletUpdate> bookletUpdatesFor(String sectionId) => [
        for (final u in bookletUpdates)
          if (u.sections.contains(sectionId)) u,
      ];

  /// A booklet note in [language], its contact references filled in.
  String bookletUpdateText(BookletUpdate u, String language) =>
      fillContactRefs(u.text.forLanguage(language));

  /// `{name:key}`, `{phone:key}`, `{tdd:key}` or `{office:key}` in data text.
  static final RegExp contactRef =
      RegExp(r'\{(name|phone|tdd|office):(\w+)\}');

  /// Replaces each [contactRef] in [text] with that contact's value, so a
  /// number is written once (in `contacts`) however many notes mention it.
  String fillContactRefs(String text) => text.replaceAllMapped(contactRef, (m) {
        final c = contact(m[2]!);
        return switch (m[1]) {
          'name' => c.name,
          'phone' => c.phone ?? '',
          'tdd' => c.tdd ?? '',
          'office' => c.office ?? '',
          _ => m[0]!,
        };
      });

  /// Null-safe website URL for [key] — empty string if absent.
  String webOf(String key) => contact(key).web ?? '';

  factory AppData.fromJson(Map<String, dynamic> json) {
    final contactsJson =
        (json['contacts'] as Map?)?.cast<String, dynamic>() ?? const {};
    final contacts = <String, ContactEntry>{
      for (final e in contactsJson.entries)
        e.key: ContactEntry.fromJson((e.value as Map).cast<String, dynamic>()),
    };
    final partners = <ReferralPartner>[];
    for (final raw in (json['referralPartners'] as List?) ?? const []) {
      final m = (raw as Map).cast<String, dynamic>();
      final c = contacts[m['contact']?.toString()];
      if (c != null) {
        partners.add(
            ReferralPartner(contact: c, sub: LocalizedText.fromJson(m['sub'])));
      }
    }
    final urls = <String, String>{
      for (final e in ((json['urls'] as Map?)?.cast<String, dynamic>() ??
              const {})
          .entries)
        e.key: e.value.toString(),
    };
    return AppData(
      contacts: contacts,
      referralPartners: partners,
      ai: AiConfig.fromJson(
          (json['ai'] as Map?)?.cast<String, dynamic>() ?? const {}),
      urls: urls,
      legal: LegalFacts.fromJson(
          (json['legal'] as Map?)?.cast<String, dynamic>() ?? const {}),
      learn: LearnConfig.fromJson(
          (json['learn'] as Map?)?.cast<String, dynamic>() ?? const {}),
      config: AppConfig.fromJson(
          (json['config'] as Map?)?.cast<String, dynamic>() ?? const {}),
      dated: _stringMap(json['dated']),
      facts: {
        for (final e in ((json['facts'] as Map?)?.cast<String, dynamic>() ??
                const {})
            .entries)
          if (!e.key.startsWith('_') && e.key != 'autonomy')
            e.key: LocalizedText.fromJson(e.value),
      },
      bookletUpdates: [
        for (final raw in ((json['bookletUpdates'] as Map?)?['notes'] as List?) ??
            const [])
          BookletUpdate.fromJson((raw as Map).cast<String, dynamic>()),
      ],
      breachNotice: BreachNotice.fromJson(json['breachNotice']),
    );
  }

  /// Flatten a JSON object into a String→String map, dropping nested
  /// objects/lists (keeps simple version/fact strings; `_note`/`autonomy`
  /// metadata is harmless to carry).
  static Map<String, String> _stringMap(Object? raw) => {
        for (final e in ((raw as Map?)?.cast<String, dynamic>() ?? const {})
            .entries)
          if (e.value is String || e.value is num || e.value is bool)
            e.key: e.value.toString(),
      };

  /// The loaded data. Initialised to a minimal [_fallback] so reads never throw
  /// before [load] runs (tests, probes) or if the asset fails to parse.
  static AppData instance = _fallback;

  /// The raw bundled JSON map — the base the admin update flow edits before
  /// emitting an updated file to commit.
  static Future<Map<String, dynamic>> loadRawJson() async {
    final raw = await rootBundle.loadString('assets/data/app_data.json');
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  /// Parse `assets/data/app_data.json` and publish it to [instance]. Called
  /// from `main()` before `runApp`. Falls back to [_fallback] on any error so a
  /// corrupt asset can never brick startup.
  static Future<AppData> load() async {
    try {
      final raw = await rootBundle.loadString('assets/data/app_data.json');
      instance = AppData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      instance = _fallback;
    }
    return instance;
  }

  /// Compact safety net: the genuinely critical contacts, so crisis features
  /// keep working even if the asset can't be read (should never happen — it's
  /// bundled). The full set lives in the JSON.
  static final AppData _fallback = AppData.fromJson(const {
    'contacts': {
      'crisis988': {
        'name': '988 Suicide & Crisis Lifeline',
        'phone': '988',
        'tagline': 'Call or text 988',
        'availability': '24/7, free, confidential',
      },
      'crisisTextLine': {
        'name': 'Crisis Text Line',
        'phone': '741741',
        'tagline': 'Text HOME to 741741',
      },
      'paProtectionAdvocacy': {
        'name': 'Disability Rights Pennsylvania',
        'formerName': 'Pennsylvania Protection & Advocacy',
        'phone': '1-800-692-7443',
        'tdd': '1-877-375-7139',
        'web': 'https://www.disabilityrightspa.org/',
        'tagline': 'Your rights under Act 194',
      },
    },
    'referralPartners': [],
  });
}

/// Ergonomic global accessor for the loaded [AppData].
AppData get appData => AppData.instance;
