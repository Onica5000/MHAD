# MHAD Threat Model & Security Scope (OWASP MASVS)

**Date:** 2026-05-19, updated 2026-12-24 · Owner: project maintainer · Review: each release

## Assets
- User-entered mental-health directive PII (names, agents, diagnoses, meds, signatures).
- Private-mode SQLCipher DB encryption key (device secure storage).
- Web: the optional **passphrase-locked progress copy** (2026-11-18) in `localStorage` —
  AES-256-GCM, key from PBKDF2-SHA-256 (600,000 rounds, random salt), derived as a
  non-extractable Web Crypto key; the passphrase is never stored. It expires 30 minutes
  after the page was last open and is erased unopened at the next start once expired
  (a closed tab can't run code); 10 wrong passphrases erase it. Downloaded progress
  files use the same lock without an expiry. **Residual risk:** anyone who copies the
  locked data can guess offline with no try limit — the owner allows passphrases from
  4 characters (lowercase + capital + symbol required, common ones blocked), so the
  strength gauge and the download warning are the mitigation.
- Hidden API path only (off since 2026-11-17): optional **per-provider** AI API keys (Gemini default; Anthropic/OpenAI/xAI optional).
  Each is the user's own key, stored per provider (private: secure storage; public:
  in-memory + 10-min crash-recovery cache), and is only ever sent to that provider's
  own endpoint.

## Trust model
- **Local-first.** No app server, no analytics/ads/tracking SDKs, no data sale.
- Outbound flows:
  1. **AI: none from the app** (since 2026-11-17). The person copies MHAD's instructions into their own ChatGPT,
     Claude, Gemini or Grok and pastes the answer back, after a once-per-session notice. Identifying details are
     filtered out of what is copied (`sanitizeForApi`/`PiiStripper`); a document for autofill is attached by the
     person in that AI, and every pasted field is reviewed before it is saved. The clipboard is cleared after a paste.
     The **hidden API path** (`ai.apiModeVisible: false`), if ever shown again, sends to the provider the person
     picks with their own key, after per-session consent: PII-stripped for chat, suggestions and smart-fill;
     document autofill as-is, by design.
  2. Lookups the person starts — NIH/NLM Clinical Tables (medication / condition / provider-NPI), MedlinePlus
     Connect + RxNav, FDA openFDA, and ZIP fill-in (Zippopotam.us, FCC). Each request carries **only the term,
     code, ZIP or provider name being looked up**, never the directive.
  3. The browser's speech service for dictation, and `fonts.gstatic.com` only when the person types a character no
     bundled font has. Loading the app contacts no outside host; GitHub Pages (the host) logs IP addresses.

## MASVS coverage (deliberate scope)

| MASVS group | Status | Notes |
|---|---|---|
| Storage (MASVS-STORAGE) | ✅ L1/L2 | SQLCipher AES-256 (private), in-memory + optional passphrase-locked copy (public/web), secure keystore for keys |
| Crypto (MASVS-CRYPTO) | ✅ | Platform keystore; random 32-byte key |
| Auth (MASVS-AUTH) | ✅ | Biometric/passcode gate for private mode |
| Network (MASVS-NETWORK) | ✅ | One host list, `lib/services/outside_hosts.dart`: AI providers (Gemini / Anthropic / OpenAI / xAI), NIH/NLM Clinical Tables, MedlinePlus, RxNav, openFDA, Zippopotam.us, the FCC, and the owner's Federal Register watch. **Web:** the page's Content-Security-Policy makes the browser refuse every other host, inline script and eval (2026-11-30, gap audit V5-D3; `csp_test`, `web_smoke`), so a compromised dependency can't send data elsewhere. **Native:** strict TLS + the host-restricted client |
| Platform (MASVS-PLATFORM) | ✅ | FLAG_SECURE screenshot protection; least-permission |
| Code (MASVS-CODE) | ✅ | Release obfuscation + split-debug-info |
| Resilience (MASVS-RESILIENCE) | ⚠️ **Partial — deliberate** | Root/jailbreak warn (non-blocking). **No** anti-Frida/anti-hooking/anti-debug/tamper RASP. |

## MASVS-RESILIENCE deferral rationale (V4-L13)
The app holds **local-only** data the attacker (a device-local adversary) already
controls if the device is compromised; there is no server secret or licensed content to
protect. Full RASP (e.g. freeRASP/Talsec) defends business logic and licensing, not the
user's own data on their own device. Adding it would increase binary size, false
positives, and maintenance for negligible user-data benefit. **Decision: stay at
L1/L2 + non-blocking root warning.** Revisit only if a server component or paid tier is
introduced. This is an explicit, reviewed choice — not an unaddressed gap.

**Web-first pivot note (2026-06):** the shipping surface is now the Chrome/Edge web app
(native is deferred — see CLAUDE.md). RASP is doubly moot there: a web build runs inside
the browser sandbox with no native binary to harden, and the resilience controls in the
table above (FLAG_SECURE, root/jailbreak warning, cert pinning, obfuscation) are
native-only and gracefully absent on web. Web's exposure is instead governed by the
local-first, public-mode-only posture (in-memory DB; nothing persists except the optional passphrase-locked copy) and the network
allowlist — not by anti-tamper RASP. The deferral therefore stands unchanged for the
surface that actually ships.
