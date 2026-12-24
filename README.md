# PA Mental Health Advance Directive (MHAD)

A free app for creating, managing, and exporting Pennsylvania Mental Health Advance Directives under [PA Act 194 of 2004](https://www.legis.state.pa.us/cfdocs/legis/li/uconsCheck.cfm?yr=2004&sessInd=0&act=194) (codified at [20 Pa.C.S. Ch. 58](https://www.palegis.us/statutes/consolidated/view-statute?iFrame=true&txtType=HTM&ttl=20&div=0&chpt=58)).

**Try it on the web:** [https://onica5000.github.io/MHAD/](https://onica5000.github.io/MHAD/)

## What is a Mental Health Advance Directive?

A Mental Health Advance Directive (MHAD) lets you document your mental-health treatment preferences in advance, so they are honored if you are ever unable to make decisions for yourself. Under Pennsylvania law, you can:

- Specify which treatments, medications, and facilities you prefer or want to avoid.
- Designate an agent (healthcare proxy) to make mental-health decisions on your behalf (POA / Combined forms).
- Nominate a guardian in case a court ever appoints one.

The directive is valid for **2 years** and must be signed in the presence of **two adult witnesses** to be legally binding.

The app supports all three PA Act 194 form types: **Combined Declaration + Power of Attorney**, **Declaration Only**, and **Power of Attorney Only**.

## Features

- **Adaptive guided wizard** with 6 to 11 steps depending on form type — **Combined 11 / Declaration 10 / POA 6**. Steps: `About you`, `When this kicks in`, `People I trust` (Combined/POA), `If a court appoints a guardian`, `Where I want care`, `Diagnoses`, `Allergies & reactions`, `Medications` (these four: Combined/Declaration), `Procedures & research`, `Anything else` (Combined/Declaration), `Review`. Clinical autocomplete is built in (ICD-10-CM diagnoses, RxTerms medications).
- **Editorial visual design** — Instrument Serif italic display, DM Sans body, JetBrains Mono labels (all three font families bundled, no runtime fetch).
- **Navigation:** a floating pill **bottom nav** on mobile (Home · Learn · Ask · Settings · More) and a persistent **WebSidebar** on wide screens (≥1000px). No hamburger drawer.
- **AI help by copy and paste** — entirely optional, no API key. The person copies MHAD's instructions into their own ChatGPT, Claude, Gemini or Grok and pastes the answer back: questions, autofill from a document or recording, suggestions, and a **consistency check** at Review. MHAD itself sends nothing to an AI service. Everything pasted back is reviewed before it is applied, and the check never blocks PDF generation.
- **Crisis plan / wellness toolbox** — optional add-on capturing early warning signs, triggers, what genuinely helps, things to say, and what *not* to do; read by agents and ER staff first.
- **Self-binding (Ulysses) clause** — explicit opt-in acknowledging that a signed directive can't be revoked while you have been found incapable (20 Pa.C.S. §§ 5825, 5839), so it still guides your care if you refuse it during a crisis.
- **Revocation flow** (20 Pa.C.S. §§ 5825, 5839) with a checklist of who to tell, and honest copy about what marking a directive revoked in the app does and does not communicate to providers.
- **Local share sheet** (email · SMS · QR · system share · print) routed through your device's native OS share sheet (`share_plus` / `Printing.sharePdf`) — no verified links, one-time codes, expiry, or read receipts. (The only RFC-style URIs in the app are the crisis contacts' `tel:` / `sms:` links, not the directive share.)
- **Legal-language version** — an Export option that renders the directive in strict statutory-citation language for legal review, alongside the plain-language official form. (A separate clinician-summary view was considered and dropped: the full signed directive / PDF is the authoritative clinician-facing artifact, and a paraphrased summary would only risk misrepresenting it.)
- **Past directives + revocation history** — every superseded directive stays listed with a status pill (Active / Expired / Revoked) and an explicit Delete confirmation. No log is kept of who you shared with.
- **PDF generation** with coordinate-based, pixel-faithful layout matching the official PA MHAD forms, including guardian-relation-aware nominee resolution (same-as-primary / same-as-alternate / specific / no preference).
- **Your choice of saved progress** — everything stays in the browser tab or, if you choose at the start, also in a copy on the device locked with your passphrase (AES-256-GCM) that expires 30 minutes after you leave. (The postponed native builds have a Private Mode instead: SQLCipher AES-256 with biometric / passcode unlock.)
- **Accessibility settings** wired into `MaterialApp` — text-scale slider, language selection, dyslexia-font / high-contrast / reduce-motion / VoiceOver-hints toggles, plus a facilitator-support screen for the *facilitated PAD* workflow.
- **Educational content** sourced verbatim from the PA MHAD booklet (FAQ, glossary, instructions), framed around the research-validated *facilitated PAD* approach, with Ch. 54 (general health care) ↔ Ch. 58 (mental health care) bridge articles and provider-duty (§§ 5804, 5842) explanations.
- **Crisis-availability tooling** addressing the "transmitter/receiver problem": wallet card generator (English or Spanish), QR code, FHIR JSON export, and a post-wizard checklist for distributing copies and making the directive findable in a crisis.
- **988 Suicide & Crisis Lifeline** persistent on every screen.

## Platform

PA MHAD is a **web app** — [onica5000.github.io/MHAD](https://onica5000.github.io/MHAD/), in Chrome or Edge on a computer or a phone. It is the only version; there is no separate app in an app store.

The Android, iOS, macOS and Windows targets stay in the source tree but are postponed indefinitely and are not distributed.

## Privacy, security, and legal posture

- **Local-first.** There is no app server, no cloud sync and no developer-side copy: your directive stays in your browser unless you copy, share or download it.
- **No analytics, no tracking, no cookies, no ads.** Loading the app contacts no outside host; GitHub Pages, which hosts it, logs IP addresses. After that, only what the person starts goes out: reference lookups (NIH/NLM Clinical Tables, MedlinePlus Connect + RxNav, FDA openFDA), ZIP code fill-in (Zippopotam.us, FCC), the browser's own speech service for dictation, and one Google font request if they type a character no bundled font has (an emoji, for example). **Lookups send only the term, code, ZIP or provider name being searched — never your directive.**
- **Enforced by the browser.** A Content-Security-Policy refuses every host not on one list (`lib/services/outside_hosts.dart`), inline script and eval; CI fails on any violation.
- **AI by copy and paste.** Text goes to an AI only when the person pastes it there, under that service's own terms; a privacy notice says so before the first copy of each session, and identifying details are filtered out of what is copied. A document used for autofill is given to that AI by the person, not by MHAD.
- **Saved progress is optional.** At the start you choose to keep nothing outside the tab, or a passphrase-locked copy on the device (AES-256-GCM; key from PBKDF2-SHA-256, 600,000 rounds) that expires 30 minutes after you leave. Either can be erased at any time.
- This app is **not HIPAA-compliant** and is intended for personal use only.
- The app is designed to comply with the amended **FTC Health Breach Notification Rule** (16 CFR Part 318, eff. 2024-07-29). See:
  - [Privacy policy](https://onica5000.github.io/MHAD/privacy.html) — also in the app; [`PRIVACY_POLICY.md`](./PRIVACY_POLICY.md) says how it is maintained.
  - [`docs/BREACH_PLAN.md`](./docs/BREACH_PLAN.md) — amended-rule breach procedure.
  - [`docs/THREAT_MODEL.md`](./docs/THREAT_MODEL.md) — OWASP MASVS scope and deliberate deferrals.
  - [`docs/GAP_ANALYSIS_V5.md`](./docs/GAP_ANALYSIS_V5.md) — current gap & improvement status.

## Not legal or medical advice

This app helps you **document** your mental-health treatment preferences. It does **not** provide legal advice, medical advice, or create any professional relationship. Consult a licensed PA attorney for legal questions and a qualified mental-health professional for treatment decisions.

For assistance with your rights under PA Act 194:

- **Disability Rights Pennsylvania** (the booklet's "PA Protection & Advocacy"): 1-800-692-7443 (toll-free)
- **988 Suicide & Crisis Lifeline:** call or text 988

## Building from source

### Prerequisites

- [Flutter](https://flutter.dev/docs/get-started/install) 3.47.9+ / Dart 3.13.7+
- Only for the postponed native targets: Android SDK, Xcode (macOS), Visual Studio with C++ tools (Windows)

### Build commands

```bash
flutter pub get

# Re-run after any database schema change
flutter pub run build_runner build --delete-conflicting-outputs

# The web app (what ships; CI adds --pwa-strategy=none --source-maps).
# --no-web-resources-cdn: the display engine ships with the app, so a page
# load contacts no outside host (the browser smoke test checks it).
flutter build web --release --base-href "/MHAD/" --no-web-resources-cdn   # run from PowerShell

# Postponed native targets: they still build, but are not distributed
flutter build apk --debug
flutter build windows

# Tests + analysis
flutter test
flutter analyze
```

### Web database file

The web build needs `web/sqlite3.wasm` (SQLite compiled to WebAssembly, already included). It must come from the same [sqlite3.dart release](https://github.com/simolus3/sqlite3.dart/releases) as the `sqlite3` package; `sqlite3_wasm_bundle_test` checks it.

## Tech stack

- **Framework:** Flutter / Dart (3.47.9 / 3.13.7)
- **State management:** Riverpod
- **Database:** Drift + SQLite (in memory on the web; SQLCipher-encrypted in the postponed native builds)
- **Navigation:** GoRouter (no Scaffold drawer; bottom nav on mobile, sidebar on wide)
- **AI:** copy-and-paste handoff to ChatGPT, Claude, Gemini or Grok. A direct API path (bring your own key) stays in the code, hidden
- **PDF:** `pdf` + `printing` packages (coordinate-based layout)
- **Fonts (bundled):** Instrument Serif, DM Sans, JetBrains Mono
- **Medical reference data (free, no key, no PII sent):** NIH/NLM Clinical Tables — RxTerms (medications), ICD-10-CM (conditions), NPI registry (provider lookup); NLM MedlinePlus Connect + RxNav (plain-language condition & medication education); FDA openFDA (drug labels, used to ground the AI side-effects list)

## Project layout

```
lib/
  ai/                                  -- Prompts, answer parsing, handoff/; hidden API path
  data/
    app_data/                          -- Contacts, facts and settings read from assets/data
    database/                          -- Drift schema + generated code
    repository/                        -- DirectiveRepository (snapshot/restore)
  domain/model/directive.dart          -- FormType, WizardStep, AllergySeverity enums
  l10n/                                -- English + Spanish text (ARB)
  providers/                           -- Riverpod providers (accessibility, privacy, theme, …)
  services/                            -- Lookups, saved progress, exports, outside-host list
  ui/
    ai/                                -- Handoff card, Ask AI page
    ai_check/                          -- AI consistency check (cross-step contradictions)
    audio_guide/, getting_ready/       -- Voice questionnaire, Getting ready checklist (+ PDFs)
    crisis_findability/, crisis_plan/  -- Make it findable; crisis/wellness toolbox
    disclaimer/, onboarding/           -- First-visit gates + Settings read-only variant
    education/                         -- FAQ, glossary, articles, Ch. 54 ↔ Ch. 58 bridge
    export/                            -- PDF, wallet card, QR, FHIR, share
    facilitator/                       -- Facilitated-PAD workflow support
    home/, past/, revocation/          -- Dashboard, past directives, revocation flow
    progress/                          -- Passphrase-locked saved progress
    settings/                          -- Settings, accessibility, privacy
    ulysses/                           -- Self-binding clause opt-in
    wizard/                            -- Adaptive 6/10/11-step flow per FormType
    widgets/design/                    -- bottom_nav, web_sidebar, responsive_shell, …
docs/                                  -- Official form, BREACH_PLAN, THREAT_MODEL, GAP_ANALYSIS_V5, …
PRIVACY_POLICY.md                      -- How the privacy policy is maintained and published
```

For deeper architecture and conventions, see [`CLAUDE.md`](./CLAUDE.md).

## CI/CD

GitHub Actions, for the web app:

- **`web-checks.yml`** — every branch and pull request: analyze, tests, privacy-policy sync, release build, browser smoke test.
- **`deploy-web.yml`** — every push to `main`: the same checks, then the deploy to GitHub Pages.

`codemagic.yaml` holds the build jobs for the postponed native targets.

## License

**Source available for review — not open source. All rights reserved.** The code is public so anyone can see how the app works and check its legal content; you may read it and build it privately to review it. Modifying, copying, redistributing, or hosting it (in original or modified form) requires the copyright holder's written permission, because changes could put wrong legal information in front of people. Full terms: [`LICENSE`](./LICENSE). Terms of use: the in-app disclaimer and [`PRIVACY_POLICY.md`](./PRIVACY_POLICY.md).

## Contributing

Issues are welcome. Pull requests are accepted only with prior permission (see [License](#license)) — open an issue first. Please read the in-app disclaimer before contributing — all content related to PA Act 194 must be sourced verbatim from official documents. New contributors should also skim [`CLAUDE.md`](./CLAUDE.md) (project conventions) and [`docs/GAP_ANALYSIS_V5.md`](./docs/GAP_ANALYSIS_V5.md) (current backlog).
