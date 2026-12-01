# PA MHAD Gap Analysis V5 — 2026-11-29

**Supersedes** `GAP_ANALYSIS_V4.md` (May 2026). V4's items are all closed or deferred to native,
so it no longer says what is missing.

**Scope:** the shipping web app on `main` after PR #28, audited read-only. Nothing in this
document has been fixed yet; fixes wait for the owner's go (audit, then scope).

**Rule:** only Pennsylvania law applies to this MHAD (owner, 2026-11-29). Legal findings
cover 20 Pa.C.S. Chapter 58 and the PA law it touches; other states' laws are out of scope.

**Method:**
- Live checks of every outside link and phone number.
- PA statutes read on palegis.us.
- Code and build inspection.
- Accessibility measured on the release build with Playwright: every inventory route, desktop 1440 px and phone 390 px.
- Load measured on the live site.

Severity: **High** — a person is sent somewhere broken or told something wrong.
**Medium** — a real gap in reach, language or privacy. **Low** — polish or hardening.
**Decision** — the owner's call. **Waiting** — blocked on the owner's input.

## Summary

| Severity | Count | Items |
|---|---|---|
| High | 2 | A1, A2 (dead links) |
| Medium | 5 | C1, C2, D1, G1, H1 |
| Low | 8 | A3, D2, D3, D4, E1, E2, H2, H3 |
| Improvement / watch | 2 | B1, B2 |
| Decision | 3 | B3, C3, C4 |
| Waiting on the owner | 1 | F1 |
| Manual check | 1 | E3 |

## Status (updated 2026-11-30, after the owner's answers)

| Status | Items |
|---|---|
| **Fixed** (PR #29, merged 2026-11-29) | **A1** (NAMI Keystone Pennsylvania), **A2** (SAMHSA's practical guide), **A3** (final URLs). **B1** (guardianship paragraph in the app's own guardian article, EN + ES). **B3**: removed, as the owner decided. The state-law paragraph is gone, and the HIPAA paragraph no longer names CCPA or MHMDA. The app's five health-data promises stay as their own section, with no law named. The **GDPR section is removed** too (owner, 2026-11-29); everything it said about seeing, erasing and exporting your data is already elsewhere in the policy. Privacy policy v1.6; `web/privacy.html` regenerated. **C2** (988's Spanish option on the crisis sheet). **C4a**: the wallet card now names Disability Rights Pennsylvania. **D2** (no-referrer policy). **E1**: the rail's Get help and 988 buttons are now 48×48, and the step dots have a 24 px tap band. The "Grok" chip already has a 44 px minimum; its 22 px reading was a clipping artifact. **H1** (README web-only), **H2** (historical banners), **H3** (V4 marked superseded). |
| **Checked, no change** | **E2**: pasting into the passphrase field works on the web build. It is a real password input, and the pasted text arrives intact, so 3.3.8 is met. Letting a password manager save it is a privacy trade-off; see the decisions. |
| **Fixed** (PR #30, merged 2026-11-30) | **C3**: option 2 (owner, 2026-11-29). The English form stays the legal document. Export can append a Spanish copy of the filled-in form (on by default in Spanish), translated from the English canon. Every page is marked as a translation for reference, and it has no signature lines. The English output is unchanged pixel for pixel. |
| **Fixed** (branch `feat/gap-v5-batch-2`) | **D1**: a page load now contacts no outside host. The display engine (CanvasKit) and its Roboto font ship with the app (`--no-web-resources-cdn` in both CI builds), and the nine signs the text fonts lack (☐ ✓ ● ○ ⚠ → ⋮ ⋯ ⌘) are bundled as ~18 KB Noto subsets (`tool/fonts/build_symbol_fonts.py`). Checked in a browser: 0 outside requests across every route, in English and Spanish, as a Windows and a Mac browser. `web_smoke` now allows no outside host on load, and `font_coverage_test` fails on app text no bundled font has. Privacy policy v1.7: it now names GitHub Pages (the host logs IP addresses) and says Google's font servers are contacted only if the person types an emoji or Chinese or Arabic writing. Also found and fixed: the bundled fonts had no license notice (`assets/licenses/fonts-ofl.txt`, SIL OFL); buttons, chips and snackbars ignored the dyslexia-friendly font; two `RichText` widgets ignored the text size (`rich_text_rule_test`). **D3**: `web/index.html` now has a Content-Security-Policy. The browser refuses every host not in `lib/services/outside_hosts.dart` (one list for the CSP, the app's host checks and `csp_test`; it gained the ZIP, FCC and Federal Register hosts the old advisory list lacked), all inline script (start-up code moved to `web/boot.js`) and eval; WebAssembly may compile (`'wasm-unsafe-eval'`, which every browser Flutter supports has). The printing package loads pdf.js through two fixed `window.eval` calls, which broke the preview; `boot.js` answers those two without eval (`pdfjs_bundle_test` fails if printing changes them). `web_smoke` fails on any violation and now checks that the PDF preview renders. Checked in Chromium: every lookup host answers, a request to an unlisted host is refused, and the PDF preview, a download, Open PDF (Chrome's PDF viewer in a new tab), typing, Enter and an emoji all run with no violation. Also checked in Firefox (the app, lookups, the preview, and Open PDF in Firefox's PDF viewer) and in WebKit, Safari's engine (the app, lookups and the preview; WebKit on Windows can't show a PDF tab). Because that PDF tab inherits the policy and Safari shows PDFs through a plugin, `object-src` allows only `blob:`. |
| **Fixed** (branch `feat/gap-v5-batch-2`) | **E2** (owner, 2026-11-30): password managers never get the passphrase of the copy kept on this device, since a saved password would outlive the copy; a downloaded file's passphrase can be saved, opt-in, and otherwise is used without being saved on the machine. Details in the E2 row. **C4b**: the person picks the wallet card's language (English or Spanish). Details in the C4 row. |
| **Fixed** (branch `feat/gap-v5-batch-2`) | **C1**: the app-made PDF pages the person reads follow the app language; the attachments get a Spanish copy in the reference appendix. Details in the C1 row. |
| **Later (owner)** | **F1** (the batch-2 AI tests). |
| **Mostly fixed** (branch `feat/gap-v5-batch-2`) | **D4**: every upgrade within the current version ranges (owner, 2026-11-30: a few hundred KB is fine if it works better), including `flutter_riverpod` 3.5 (rebuild-error and listener-leak fixes), `archive` 4.7 and `image` 4.13; and three majors: `go_router` 18 (the side rail is no longer hidden from screen readers by a route's barrier; web text fields keep focus when an autocomplete opens in a shell route), `record` 7 and `cupertino_icons` 2. `main.dart.js` 7.05 → 7.25 MB. **Found:** a plain upgrade also moved `analyzer` (dev only) to 10.2, and code generation then silently dropped all 8 foreign keys from `app_database.g.dart`; `analyzer` is pinned below 10 and `generated_database_test` catches it. New: `sqlcipher_flutter_libs` is end-of-life (native only, postponed). |
| **Fixed** (branch `feat/gap-v5-batch-2`) | **G1**: the first frame on an emulated 9 Mbps phone is back to the live site's time (5.08 s vs 5.09 s) although everything now comes from the app's own host: the app scripts, fonts and data files are preloaded. A size budget in `web_smoke` and `tool/bundle_sizes.py` guard against growth. Details in the G1 row. **B2** closed 2026-12-01: HB 78 died with the 2025–26 session (below). |
| **Fixed** (branch `feat/gap-v5-batch-2`) | **E3**, keyboard part: keyboard focus is scrolled into view and shown with one visible ring everywhere; the progress card is a button to screen readers. Details in the E3 row. |
| **Fixed** (branch `feat/gap-v5-batch-2`) | **D4** rest: `drift` 2.35 + `sqlite3` 3.9 (web memory-safety fixes). Details in the D4 row. |
| **Open** | **D4**, blocked upstream: `pointycastle` 4 (by `encrypt`), `desktop_drop` 0.9 / `cross_file` 0.4 (by `image_picker`, `file_picker`); `flutter_local_notifications` 23 (native only). **E3** (an NVDA pass by a person). |

## A — Contacts and outside links

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| A1 | High | The NAMI link goes to `namipa.org`, which no longer resolves (no DNS; checked with curl and Chromium). NAMI's Pennsylvania state organization has been NAMI Keystone Pennsylvania since 2016. | `app_data.json` `contacts.nami.web`; Learn `supp_resources` (EN + ES) | Use `https://www.namikeystonepa.org/` (200). The national HelpLine, 1-800-950-6264, is unchanged. |
| A2 | High | The SAMHSA advance-directives link returns 404 (`samhsa.gov/mental-health/mental-health-treatment/advance-directives`). | Learn `supp_resources` (EN + ES) | Use SAMHSA's "A Practical Guide to Psychiatric Advance Directives": `https://www.samhsa.gov/resource/ebp/practical-guide-psychiatric-advance-directives` (200). |
| A3 | Low | Two links work only through a redirect. The FHIR export cites the old legislature URL for Act 194 (301 to palegis). The Claude key link goes to `console.anthropic.com`, which now redirects to `platform.claude.com`. | `fhir_export_service.dart:70`, `ai_provider.dart:38` | Point both at the final URLs. |

**Checked and current:**
- 988 (call or text). Veterans: 988, then press 1, or text 838255.
- Crisis Text Line (HOME to 741741).
- SAMHSA National Helpline, 1-800-662-4357.
- The Trevor Project, 1-866-488-7386.
- NAMI HelpLine and PA 211.
- The booklet's organizations: Disability Rights Pennsylvania, PMHCA and MHAPA, corrected in PR #28.
- The app never mentions 988's "press 3" LGBTQ+ youth option, which ended in July 2025.

## B — Pennsylvania law

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| B1 | Improvement | 20 Pa.C.S. § 5512.1 says the court "shall prefer less restrictive alternatives to guardianship". Before ordering guardianship it must find each one insufficient. The listed alternatives include advance directives (powers of attorney), living wills, health care powers of attorney and health care representatives. A directive can therefore be part of avoiding guardianship. | Learn guardian sections; wizard guardian step help | One sentence in English and Spanish, worded from the statute (legal canon check). |
| B2 | Watch | PA HB 78, the Consumer Data Privacy Act, passed the House on 2025-10-01 (127–76) and was amended in the Senate in June 2026. **Re-checked 2026-11-30** (palegis.us, page generated 10:16 AM): second consideration in the Senate on 2026-06-25, laid on the table and removed from it on 2026-10-06, no Senate final passage. It is not law, and the 2025–26 session ends today, so unless both chambers pass it today it dies and would have to be reintroduced. The app keeps no personal data on a server, so it is likely out of scope even if enacted. **Closed 2026-12-01** (palegis.us, page generated 12/01/2026 9:44 AM): last action still “Removed from table, Oct. 6, 2026”; no Senate final passage, no signature, no Act number. The session ended on 2026-11-30, so the bill died. Privacy policy unchanged. | — | Look for a reintroduced bill in the 2027–28 session at the next audit. |
| B3 | Decision | The privacy policy names other states' laws (Washington MHMDA, Connecticut CTDPA, Nevada SB 370, California CCPA/CPRA). They were added on 2026-09-30 for V4-H4, before the PA-only rule. | `privacyPolicyThisAppMayBeSubject(+Handoff)` | Owner's call: keep or remove. |

**Checked:**
- 20 Pa.C.S. Chapter 58 has never been amended. All 29 sections carry only the 2004 enactment note.
- § 5511, which the forms cite for guardian nomination, is still "Petition and hearing; independent evaluation".
- Where today's facts differ from the 2005 booklet, the app now says so in "Current information" notes (PR #28).

## C — Language (the person's language wherever possible)

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| C1 | Medium | The PDF pages the app makes itself are English for Spanish readers: about 75 strings. Legal summary ~25, checklist and notes ~18, crisis-plan attachment headings ~12, wallet card ~6, legal-language page ~5, PDF metadata ~5. The Getting-ready and questionnaire PDFs already use `AppLocalizations`, so the pattern exists. | `lib/ui/export/pdf/` (`supplementary_pdf`, `notes_pdf`, `attachments_pdf`, `wallet_card_generator`, `legal_language_pdf`, `pdf_generator`) | Move the strings to the ARB files. Legal-summary wording goes through the legal canon. The official form stays English (canon). **Done 2026-11-30** (branch `feat/gap-v5-batch-2`): the legal summary, the checklist and the legal-language version follow the app language (80 ARB keys, EN + ES, terms from `docs/SPANISH_STYLE.md`; Spanish header band and draft marks, no reference-copy marks). The attachments (allergies, crisis plan, self-binding) form part of the signed directive, so they stay English like the form, and the Spanish reference copy now carries them too (kinds and severities translated; the person's own words as written). The English PDF is unchanged pixel for pixel. Still English: the wallet card (C4b, owner's choice). |
| C2 | Medium | Spanish readers are never told that 988 answers in Spanish (press 2, or text AYUDA to 988). The crisis sheet's 988 row only says "call or text 988". | `crisisSheet*`, `legalSheet988*` | Add a Spanish-language line. English readers could also get "Para español, marque 2". |
| C3 | Decision | A Spanish official form. PA DHS's 2008 Spanish edition differs significantly from the English (see the comparison report), so a Spanish form would be translated from the English canon. | `docs/PA MHAD - Spanish.pdf` | Owner's call. |
| C4 | Decision | The wallet card: (a) it still says "contact Pennsylvania Protection and Advocacy", as the booklet does; the number reaches Disability Rights Pennsylvania. (b) If C1 is done, which language? The card is read by providers. | `wallet_card_generator.dart` | Owner's call: current name? Spanish, English or bilingual? **Done 2026-11-30** (branch `feat/gap-v5-batch-2`): (a) the card names Disability Rights Pennsylvania (2026-11-29). (b) Both options (owner): Export has a card-language choice, English or Spanish, starting in the app language; the on-screen preview follows it. The Spanish card uses `docs/SPANISH_STYLE.md` terms and Spanish dates; names and numbers stay as written. |

**Checked:** `<html lang>` switches from `en` to `es` with the app language, and tab titles are translated.

## D — Security and privacy

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| D1 | Medium | Every page load contacts Google: CanvasKit from `www.gstatic.com` and fonts from `fonts.gstatic.com`. This is disclosed, but a mental-health app could load nothing from outside hosts. | `web_smoke.py` `LOAD_HOSTS`; privacy policy | Evaluate bundling CanvasKit (the build's no-CDN web-resources option) and the fonts as assets, then tighten `LOAD_HOSTS` to none and update the policy. |
| D2 | Low | There is no referrer policy, so NIH, MedlinePlus, openFDA, Zippopotam.us and FCC lookups learn the request came from the MHAD site. | `web/index.html` | `<meta name="referrer" content="no-referrer">` |
| D3 | Low | There is no Content-Security-Policy. GitHub Pages can't send headers, but a `<meta>` CSP with an allow-list of hosts would make "only the named hosts" browser-enforced. | `web/index.html` | A meta CSP that allows what Flutter needs (wasm, gstatic, inline styles), proved by `web_smoke`. |
| D4 | Low | 26 direct packages are behind. Major upgrades held back: go_router 18, sqlite3 3 / sqlite3_web 0.9 (pinned to match `web/sqlite3.wasm`), record 7, flutter_local_notifications 23, pointycastle 4. The transitive `js` package is discontinued. pub reports no security advisories, and pdf.js 6.2.108 is current. | `flutter pub outdated` | A planned upgrade pass: minor versions first; sqlite3 3 needs the wasm swap. **Done 2026-11-30** (rest): `drift` 2.35.4 + `sqlite3` 3.9.2 + `drift_dev` 2.35.3. sqlite3 3 bundles SQLite through a build hook, so the end-of-life `sqlcipher_flutter_libs` plugin and the unused `sqlite3_web` are gone; native builds get SQLCipher from the hook (`hooks: user_defines`), and `requireSqlCipher` refuses to open the encrypted database on plain SQLite (`sqlcipher_test` checks a keyed file is unreadable). New `web/sqlite3.wasm` from the sqlite3-3.9.2 release (sha256 checked against the package, `sqlite3_wasm_bundle_test`); the unused, stale `web/drift_worker.js` removed. The `analyzer` pin is lifted (13.3); the regenerated database code keeps all 8 foreign keys. Checked: every test, `web_smoke`, and the locked-progress walk in Firefox and WebKit. |

**Checked:** the threat model was updated on 2026-11-18 (locked progress, handoff, clipboard); the breach plan is in place.

## E — Accessibility (WCAG 2.2 AA)

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| E1 | Low | Target size (2.5.8): 158 of 1,415 measured controls are under 24 px, in three real patterns. 1) In the desktop wizard's icon rail, "988 · Crisis help" and "Find support" are 22 px wide; the crisis entry should be generous. 2) On phones, the wizard step dots ("Go to step N of 11") are 28×20; they may pass the spacing exception. 3) A "Grok" chip is 71×22. Nodes 1–9 px tall were cut off at a scroll edge, not defects. | Wizard rail, step header, AI handoff chips | Rail buttons ≥44 px wide (the rail is 72 px); dots ≥24 px tall; a target-size check in `web_smoke`. |
| E2 | Low | The passphrase fields have no autofill hints, so password managers can't save or fill them (3.3.8, accessible authentication). | `passphrase_form.dart:113–130` | `AutofillHints.newPassword` / `.password` in an `AutofillGroup`; confirm paste works on web. **Done 2026-11-30** (owner: password managers mustn't keep a passphrase past the copy's expiry; a document passphrase needs a way to be used without being saved on the machine). A page can't make a saved password expire, so the copy kept here is never offered to one: no autofill hint (`autocomplete="off"`), nothing submitted, and a note says to decline if a browser offers anyway. A downloaded file's passphrase (choosing it for a download, opening a file) carries `new-password` / `current-password` so a password manager can fill it, with a "let this browser's password manager save it" choice, off by default; the browser is asked to save only when ticked and the file opened. Paste works throughout (3.3.8). |
| E3 | Manual | Can't be automated here: focus not obscured (2.4.11) under the sticky wizard bar, and a real screen-reader pass. **Keyboard part done 2026-11-30** (Playwright, Tab through all 11 wizard steps, Home, Learn, Settings, Export, at 390 and 1440 px): (1) with the accessibility tree on, Tab could focus a control scrolled out of view without scrolling back (the AI panel's suggested questions on every desktop step; cards and links on phones) — `KeepFocusVisible` now scrolls keyboard focus into view, by the least amount; nothing focused was hidden by the wizard bar; (2) several controls showed no focus at all (the wizard's step list — its InkWells painted under the panel's color — white buttons on navy, the progress card) — `FocusRing` draws one two-tone ring around whatever has keyboard focus, and the step list got its own Material; (3) the progress card was announced as a progress bar instead of a button (its bar's value merged in) — fixed. No keyboard traps. | `lib/ui/widgets/` | Still needed: a real NVDA + Chrome pass by a person. |

**Checked:** contrast (palette tests, light and dark), reduced motion, text scaling, accessible names (0 unnamed buttons), tab titles, page language.

## F — Completeness

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| F1 | Waiting | Field audit O1 (one home for de-escalation and triggers) and O5 (what each AI accepts) wait on the batch-2 results from the desktop AI test kit. | `FIELD_AND_AI_AUDIT_2026-11-21.md` | Run the kit, paste the replies, score them. |

**Checked:** all 81 fields are mapped to AI keys, review rows and tests (2026-11-21 audit).

## G — Performance, tests, CI

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| G1 | Medium | The first load is heavy for a phone in a crisis: `main.dart.js` 7.0 MB, CanvasKit 5.4 MB and `sqlite3.wasm` 0.7 MB (decoded sizes; compression shrinks the transfer). First frame: 1.7 s on desktop, **5.2 s on emulated 9 Mbps 4G** (live site, 2026-11-29). | Build output | Deferred imports for PDF export, admin, AI providers and image/archive code; try a `--wasm` build; a load-time budget in CI. **Done 2026-11-30 (branch `feat/gap-v5-batch-2`):** loading everything from the app's own host (D1) made the first frame 0.7 s later on an emulated 9 Mbps phone (5.87 s vs the live 5.19 s): GitHub Pages gzips the display engine, Google's CDN uses brotli. Preloading what the first frame waits for (the two app scripts in `index.html`; fonts and data from `boot.js`, except on Apple's WebKit, which fetched them twice) brought it back to parity: 5.08 s vs live 5.09 s, median of 3. `web_smoke` now fails past a size budget (first load 13.8 of 16 MB, `main.dart.js` 7.25 of 8 MB) and `tool/bundle_sizes.py` shows what grew. Not done, on purpose: splitting rarely used code (image, encrypt/pointycastle, PDF, admin, about 0.8 MB of `main.dart.js`) into deferred parts — on GitHub Pages a deploy while a tab is open can leave that tab asking for parts that no longer match, and the owner judged a few hundred KB minor; a WebAssembly build — several plugins aren't ready for it. |

**Checked:**
- 1,048 tests: 81 unit files, 12 widget, 6 AI, 1 nav and 18 top-level.
- CI takes about 6.5 min: analyze, tests, privacy sync, release build and the browser smoke test.
- Deploy takes about 7 min.

## H — Docs

| ID | Sev | Finding | Where | Fix |
|---|---|---|---|---|
| H1 | Medium | The README, public on GitHub, says Android "APK available" and lists APK builds as current. That contradicts "only the web app exists" (owner, 2026-11-23). | `README.md:43, 89–90` | A web-only platform table; native commands under a "postponed" note. |
| H2 | Low | Two docs describe June flows. `USER_DECISION_FLOW.md` (2026-06-24) predates the progress choice and the copy-and-paste AI. `AUDIO_QUESTIONNAIRE.md` (2026-06-21) is v1; v2 lives in `audio_questionnaire_content.dart`. | `docs/` | Mark them historical with a pointer, or regenerate. |
| H3 | Low | V4's summary still says Spanish Learn is "off until" a native-speaker review, and that the AI-fields branch is "not merged". Both are false. | `GAP_ANALYSIS_V4.md` | Superseded by this file. |

## Suggested order

1. **Quick wins (minutes):**
   - A1 and A2 (dead links).
   - H1 (the README).
   - D2 (the referrer policy).
   - A3 (the redirects).
2. **Small:**
   - C2 (988 in Spanish).
   - E1 and E2 (tap targets and the passphrase fields).
   - B1 (the guardianship sentence, after a legal-canon check).
   - H2 (old docs).
3. **Medium:**
   - C1 (the PDF pages in Spanish; needs C4 decided).
   - D1 and D3 (nothing loaded from outside hosts, plus a CSP; test carefully with the smoke test).
4. **Larger:**
   - G1 (deferred loading).
   - D4 (the dependency upgrade pass).
