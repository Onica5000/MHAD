/// Every outside host PA MHAD itself calls — ONE definition (gap audit V5-D3).
///
/// - Web: the page's Content-Security-Policy (`web/index.html`, `connect-src`)
///   lets the browser connect to these hosts and no others, so the list is
///   enforced, not advisory. `csp_test` keeps the two identical and fails when
///   code calls a host that is not here.
/// - Native (postponed): the host-restricted HTTP client allows exactly these.
/// - The privacy policy ("No third-party tracking") names every service the
///   person can reach; the admin-only Federal Register watch is the owner's.
///
/// Links the person opens (a key page, a statute, an organization) are not
/// connections the app makes and are not listed here.
library;

/// AI providers for the hidden API path and the owner's model upkeep (the
/// person brings their own key). Keep in step with `AiProvider.host`.
const kAiProviderHosts = {
  'generativelanguage.googleapis.com', // Google Gemini
  'api.anthropic.com', // Anthropic Claude
  'api.openai.com', // OpenAI
  'api.x.ai', // xAI Grok
};

/// Free public lookups the person starts (only a term, code or ZIP is sent).
const kLookupHosts = {
  'clinicaltables.nlm.nih.gov', // NIH/NLM Clinical Tables: medications, conditions, doctors
  'connect.medlineplus.gov', // NLM MedlinePlus Connect: plain-language explanations
  'rxnav.nlm.nih.gov', // NLM RxNav: drug name → RxCUI for MedlinePlus
  'api.fda.gov', // openFDA: drug labels that ground the side-effects list
  'api.zippopotam.us', // ZIP → city and state
  'geo.fcc.gov', // FCC Area API: coordinates → county
};

/// The owner-only admin screen's law watch (Federal Register API).
const kAdminHosts = {
  'www.federalregister.gov',
};

/// Every host above.
const kOutsideHosts = {...kAiProviderHosts, ...kLookupHosts, ...kAdminHosts};

/// Where Flutter web downloads a font for a character no bundled font has (an
/// emoji, Chinese or Arabic writing) — only when the person types or pastes
/// one (privacy policy; gap audit V5-D1). Web only; in the CSP, not in
/// [kOutsideHosts], because app code never calls it.
const kFontFallbackHost = 'fonts.gstatic.com';
