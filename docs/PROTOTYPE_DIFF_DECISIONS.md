# Prototype-Diff Decisions Log

> ℹ️ **Historical — preserved as the binding decisions reference.**
> This is the canonical record of every decision made during the first
> prototype walkthrough (50 numbered decisions). Code comments in `lib/`
> still cite specific § numbers from this document (e.g. `§ D.5`,
> `§ B.4`), so the file stays in place even though the broader audit it
> companioned (`PROTOTYPE_DIFF_AUDIT.md`) and the follow-up coverage docs
> have been removed. The old Claude Design artboard/handoff bundle and its
> parity tracker (`docs/PROTOTYPE_AUDIT.md`) were also removed on 2026-06-28 —
> the artboard is stale and the shipped UI/UX in `lib/ui/` is now the source
> of truth. This log is kept only because the § numbering is load-bearing.
>
> 🔄 **Read with these caveats:** (1) "Submit to Claude Design" / "submission list (item #N)" in a row means the
> design was still open then. Those screens were since built or dropped, so the queue was removed 2026-12-24
> (`git show 5ab931d:docs/PROTOTYPE_DIFF_DECISIONS.md`). (2) Decisions framed around **App Store / Play /
> `.pkpass`** are **deferred** per the 2026-06-16 web-first pivot. (3) Allergies now come *before* Medications, the
> Declaration has 10 steps (it includes the guardian step), and Medications has a "prefer" list again:
> `FormType.steps` is the current truth.
> The **§ numbering is load-bearing (code cites it) — do not renumber.**

Originally a companion to a deleted `PROTOTYPE_DIFF_AUDIT.md`. Records
each decision the user makes while walking through the audit, plus the
running list of items submitted back to Claude Design for clarification.

**Started:** 2026-05-28
**Guiding principle:** Visually, the prototype takes precedence (the user
wants the UI/UX to look EXACTLY like the prototype). Functionally, the
current app takes precedence — no functional regressions.

**Architectural constraint (set 2026-05-28 at decision 40):**
> **No remote storage of any kind.** This is a hard constraint across the
> entire app, applied retroactively to every prior decision in this log.
> Every prototype feature that implied a server, hosted URL, verified-link
> system, read-receipt, share-history backend, hosted-QR endpoint, or
> over-the-wire token exchange must be re-spec'd as local-only — typically
> via QR-scan handoff between devices, system mail/SMS composers, or signed
> local files that the user transmits manually. Items #17 (Share Sheet +
> Wallet QR), #24 (Past directive share history), #26 (Revocation
> notifications), and the Agent Acceptance Receipt all inherit this
> constraint. The privacy-policy URL (V4-C1) is the only HTTP endpoint
> we'll host — it's a static page for Play/App Store compliance, not app
> data.

---

## Status key

- ✅ Decided — implement as noted
- ⏸ Deferred — not now, revisit later
- ❓ Needed Claude Design input at the time (queue removed 2026-12-24)
- ⛔ Skip — explicitly not doing
- 🛠 In progress
- ✔ Implemented (commit ref)

---

## Decisions

| § | Item | Decision | Notes |
|---|---|---|---|
| A.2 | Default palette on first launch | ✅ **Deep Navy** | Match prototype's parked DEFAULTS block. One-line change in theme controller; only affects fresh installs (existing users keep their saved palette). |
| B.2 | Web sidebar item labels | ✅ **Adopt prototype exactly** | Start · Learn · AI assistant · Download & print · Settings. Drop "New directive" as a top-level item — directive creation lives behind the "Start" landing CTAs. 🛡 Keep the READY/SET UP badge on "AI assistant". |
| B.3 | Web sidebar footer | ✅ **Match prototype exactly** | Dashed Lock tile + "Anonymous session" / MONO "NOTHING SAVED · NO ACCOUNT" (letter-spacing 0.4). Audit current `web_sidebar.dart` footer against this spec when implementing. |
| B.4 | Wizard AppBar action icons | ✅ **Collapse into a single `⋮` overflow menu** | Top row becomes `‹ Back` ……… `⋮ Save & exit`. Menu items: Smart Fill · Import a document · Ask the AI · Close & save draft. Closest visual match to the prototype while keeping all four destinations one tap away. Supersedes the V4-M10c "keep four icons" decision. |
| C | Wizard step model | ✅ **Move to 11 steps, with user-defined reordering** | See "11-step model (user-overridden)" subsection below. Major structural change — DB migration, NLM API client, three new PDF sections, cross-step warning engine. |
| C-extra | Review vs Sign & Witness | ✅ **Drop the digital Sign screen entirely** | PA Act 194 requires wet-ink signatures with two adult witnesses present (per the app's own disclaimer). Digital signature pads were always a UI fiction. Step 11 = Review only. PDF renders empty signature lines for wet-ink. Drops: `execution_step.dart` signature pads, full-screen signature canvas, witness picker, the `signature` package's drag UX. Moots V4-M9 (WCAG 2.2 § 2.5.7 Dragging Movements). |
| D.1 | Welcome / Onboarding | ✅ **Single screen (match prototype) + tertiary "Learn more →" link** | Primary view exactly matches `ScrWelcome` — editorial hero "In your words.", 4 icon chips, primary "Get started" + ghost "I already have a directive". Add a small tertiary text link **"Learn more about MHADs →"** below the two CTAs. Tapping it opens a full-height modal sheet containing the existing 3 informational sections (What You Can Include · What to Have Ready · Takes About 20–40 Minutes), reformatted as scrollable sections rather than a paginated carousel. Drops the PageView dots and Skip/Next chrome. |
| D.5 | Form-type tag pill counts | ✅ **Combined 11 / Declaration 9 / POA 6** (provisional, awaiting Claude Design) | Use realistic derivation: Combined includes all 11; Declaration drops People I trust (3) and Guardian (4) → 9; POA drops Care (5), Diagnoses (6), Medications (7), Allergies (8), Procedures (9) → 6. Pills update if Claude Design returns different canonical numbers. Already on the submission list (item #1). |
| D.6 | Help-me-choose quiz | ✅ **Rebuild to prototype spec + submit gaps to Claude Design** | Rebuild `form_type_quiz.dart` to the prototype's 4-radio-card + confidence-meter + result-preview pattern. The prototype only shows question 2 of 4 — the other 3 questions, the result screen, and the confidence-math are unspecified. Added to submission list (item #6). |
| E.1 | Step 1 · Smart Fill hero placement | ✅ **Option A — Hero on step 1 AND keep in ⋮ menu** | Solid-primary hero card at the top of step 1 (italic "AI" watermark, 2×2 capture grid with START HERE badge on ID, privacy footnote, "or by hand" divider before the manual fields). `⋮` menu retains "Snap to fill" on every step as a mid-wizard re-launch. Capture-tile state model (`empty` / `done`) wired to the actual capture flow. |
| E.1b | SourcePill provenance badges | ✅ **Implement** | Small MONO badge (e.g. `✓ ID PHOTO`, `✓ CONTACTS`) next to each filled field's label. Build trust + let user re-verify the value. Tied to the capture flow's per-field source metadata. |
| E.2 | Step 2 · Replace free-text with 3-checkbox trigger pattern | ✅ **Replace** | Canonical PA Act 194 triggers: (1) "Two providers find me unable to decide" (2) "A court determines I lack capacity" (3) "I'm involuntarily committed (§§ 302/303/304)". Each is a 1.5 px border row that turns primary when checked. Validator: at least one trigger required. Keep the multiline "Anything else providers should know" free-text below. Data model: 3 booleans + optional free text. Migration: existing free-text `effective_condition` values map to the new free-text field; triggers default false. |
| E.2b | Diagnoses-chip sub-section in Step 2 | ✅ **Drop from Step 2** | Diagnoses now have their own dedicated Step 6. |
| E.2c | Preferred-doctor sub-section | ✅ **Move into Step 6 (Diagnoses)** | Step 6 already shows diagnosis provenance ("Dr. Patel (UPMC)"). Add a dedicated "Primary care doctor" sub-section there (name + contact). Step 2 stays focused on activation triggers. Submit to Claude Design for visual placement within Step 6 — added to submission list. |
| E.3 | Step 3 · ConsentRow question set | ⏸ **Submit to Claude Design for canonical PA-aligned wording** | Build the visual pattern now (5 ConsentRow rows under "What can they decide?"), placeholder questions matching the prototype temporarily. Final wording awaits Claude Design's response on item #8. |
| E.3b | "✓ Phone verified" chip on agent card | ✅ **Drop** | App doesn't verify agent phone numbers; chip would be aspirational/dishonest. Expanded-card footer keeps only `✓ Contact picker` (when applicable) and `Edit details`. |
| E.4 | Step 4 · Guardian layout | ⏸ **Submit to Claude Design** | The 4-radio + 3-ConsentRow pattern is correct; missing specs are (a) the inline name-field expansion for "Someone different" and (b) confirmation that Declaration-only skips Step 4 entirely. Added to submission list (item #9). Build a placeholder version now using free-text + ConsentRow questions; rebuild to canonical when spec returns. |
| E.5 | Step 5 · Care layout | ✅ **Adopt structure + expanded room-preference chips (submit chip set to Claude Design)** | Two-list Preferred / Avoid pattern with green/red dot markers, MONO "N ADDED" counters, dashed-add buttons. Add `directive_facilities` table (kind: preferred/avoid; name; notes; order_index). Free-text "Anything else about location" stays. **Room-preference chips: expand the prototype's binary-gender chip into a more inclusive set** — Single room · Window if possible · Quiet floor · Same-gender roommate · No roommate · Trans-affirming staff (or final set per Claude Design). Submit final canonical chip set to Claude Design — added to submission list (item #10). |
| E.6 | Step 6 · Diagnoses (ICD-10) | ✅ **Build full spec** | NLM Clinical Tables ICD-10-CM API client (no auth) + `directive_diagnoses` table (icd10_code, label, sub_category, diagnosed_year, provider_name, source). UI: glowing SearchField with ICD-10 badge, AutoComplete dropdown with code chips + query highlight + `↵` hint, added-chips with X to remove, AI fallback callout, italic privacy footer. Offline: "Connect to look up codes — or type manually" + `MANUAL-` source path. Primary-care-doctor sub-section placement: placeholder until Claude Design item #7 returns. PDF section: "Supplementary · Patient Context" (not statutory). |
| E.7 | Step 7 · Medications (Current + Avoid) | ✅ **Build Section A in full + placeholder Section B + submit Section-B visual spec** | Section A "Current medications" (informational): RxTerms autocomplete + HealthChip rows + Snap-to-fill dashed-add. Section B "Avoid" (binding): stacked red-tone Avoid list (placeholder until Claude Design item #3 returns). Backward-link badge from step 8 (`← From Allergies (step 8)` MONO) deferred to after item #2 returns. |
| E.7b | Latin pharmacy abbreviations | ✅ **Plain-language input → Latin output mapping** | User selects/enters dose frequency in plain English ("Once daily", "Twice daily", "Three times daily", "Four times daily", "Every 4/6/8 hours", "At bedtime", "Every morning", "As needed"). Internal storage = Latin (`QD` `BID` `TID` `QID` `Q4H` `Q6H` `Q8H` `QHS` `QAM` `PRN`). PDF + JSON/FHIR export = Latin. HealthChip in wizard = plain language (so the user recognizes their own selection). **Safety flag:** ISMP "Do Not Use" list discourages `QD` and `QOD` (misread risk → "QID" / "OD"); modern best practice writes `daily` / `every other day`. User chose QD/BID/TID explicitly; revisit if best-practice override is desired. |
| E.8 | Step 8 · Allergies & reactions | ✅ **Build prototype spec + RxTerms now; submit dual-API UX to Claude Design** | Severity (Mild/Mod/Severe tone-coded), reaction chips, HealthChip rows with source tags, warn callout (reworded for backward-nudge direction). RxTerms autocomplete works immediately. ICD-10 fallback via free-text until Claude Design item #4 returns canonical dual-source UI. DB: `directive_allergies` table (kind: drug/food/material/environmental/other; substance; code; code_source; severity; reactions jsonb; notes; source). Backward nudge: sticky warn card *"You marked {substance} as Severe. Want to add it to your Avoid list in step 7?"* + primary "Go to step 7 →" link. If user accepts, the step-7 chip gets a `← From Allergies (step 8)` MONO pill. |
| E.9 | Step 9 · Procedures & research | ✅ **Rebuild to exact 3-tile prototype pattern** | Three stacked Tile cards (Zap/Flask/Pill icon tiles + title + Info icon + description + ConsentRow + italic confirmation line reflecting selection). Dashed-bordered surface callout at bottom: *"**Why these three?** PA Act 194 specifically calls out ECT, experimental studies, and drug trials as requiring documented consent. Other treatments fall under your general preferences."* Drug Trials renamed → "Research drug trials" per microcopy table. ConsentRow hides "Agent decides" when `hasAgent=false` (Declaration-only). |
| E.10 | Step 10 · Anything Else | ⏸ **Submit to Claude Design** | Question: is the single-textarea + prompt-seeds pattern intentional (each prompt inserts a header into the textarea), or do the prompts expand inline into sub-textareas (effectively the app's current 9-field model)? Build a temporary single-textarea + 6 prompts until Claude Design clarifies. Added to submission list (item #11). |
| E.11 | Step 11 · Review | ✅ **Build prototype layout; CTA = "Generate PDF" (provisional)** | Editorial *"Almost there."* + sub *"One last look before you sign."* + completeness status banner + 10-row list (steps 1–10) each with serif numeral + summary + green-check / amber-warn + Edit pencil. Sticky bottom: ghost `Preview PDF` (left) + primary `Generate PDF` (right, with trailing Arrow). Final canonical CTA awaits Claude Design item #5. |
| E.13 | Done screen | ⏸ **Submit full re-spec to Claude Design; placeholder for now** | Placeholder shows: editorial heading TBD, single line *"Your PDF is ready. Print and sign in ink with two adult witnesses."*, single primary `Download PDF` button. Wallet card + share checklist + multi-button action row HIDDEN until Claude Design item #5 returns the post-wet-ink-signing reframe. |
| F.1 | Mobile Learn hub | ✅ **All articles as cards in a searchable grid + submit to Claude Design for content-type mapping** | Build the 2-column grid: first article = solid teal featured card with translucent "?" watermark; rest = secondary cards with primaryTint icon tile. Search pill at top filters live. Pull-quote card at the bottom or between groups. Editorial header *"Understand **before** you sign."* + sub *"Everything below comes verbatim from the PA MHAD booklet."* Submit to Claude Design for canonical mapping of the app's content types (articles vs glossary entries vs FAQs vs supplementary sections vs checklists) into the card grid — added to submission list (item #12). |
| F.2 | Article reader 🆕 | ⏸ **Submit to Claude Design before building** | Keep current dialog/detail render until Claude Design confirms: article data model (attribution, dek, embedded_cta config, related_ids), curation rules for "Up next" (next-in-category vs editor-curated vs analytics), and which articles get the "TRY IT" embedded CTA. Added to submission list (item #13). |
| G.1 | AI assistant (mobile) | ✅ **Full visual + functional rebuild** | Match prototype chrome: card header with Sparkles tile + `● ON · GEMINI · PII STRIPPED` MONO sub. First-time warn-amber consent banner with `Privacy details` / `Turn off` links. Avatars + MONO labels per role (`GEMINI · NOT LEGAL ADVICE` vs `YOU`). User bubble teal/onPrimary; AI bubble standard card. **Structured suggestion cards** — extend Gemini system prompt to wrap actionable suggestions in a structured tag; chat UI parses and renders primaryTint cards with `SUGGESTED FOR STEP N` MONO label + italic suggested text + `Use this` (deep-links into the field) + `Edit` (opens the field with the suggestion pre-filled, user can tweak). **Per-message PII-redaction badge** — pii_stripper returns redaction count; MONO label shows `GEMINI · 🔒 N FIELDS REDACTED` when N > 0. Suggested-prompt chips below messages. Pinned input bar (rounded-100 pill, Sparkles leading, placeholder *"Ask about your directive…"*, Mic icon, primary round send). |
| G.2 | AI consistency warning 🆕 | ⏸ **Submit to Claude Design before building** | Don't build until Claude Design returns: (a) canonical rule set (which cross-step contradictions to check), (b) trigger model (on-save / on-review / manual), (c) surface (separate route / Review step inset / overlay on Generate PDF). Added to submission list (item #14). |
| H.1 | Export / Data Export hub | ✅ **Build full 5-card UI; PDF + JSON + CSV + ZIP ship now; FHIR + .pkpass + encryption gated on Claude Design** | Editorial *"Take it with you."* + SectionLabel `Pick a format` + 5 `Format` cards (PDF/JSON/FHIR/pkpass/CSV) + dashed bundle `.zip` card + encrypt callout. PDF card: rethemed wrapper around existing generator + RECOMMENDED badge. JSON: serialize full directive data model. CSV: flat Q+A table. ZIP: archive of all generated formats. **FHIR + .pkpass cards** render in the grid but disabled with "Spec pending · awaiting design" sub-line until Claude Design item #15 returns (FHIR profile + Google Wallet equivalent). **Encryption callout** rendered as primaryTint card but disabled until Claude Design item #16 confirms canonical surface (native PDF encryption vs encrypted .zip). |
| H.2 | PDF preview (mobile + web) | ✅ **Build full in-app preview** | Use `syncfusion_flutter_pdfviewer` (free, MIT) or `pdfx`. Mobile: full-screen non-scrolling shell with X close, MONO `PAGE N OF M`, Search + DotsH icons, paper sheet body, page-thumbnail row, Save/Print/Share tonal bottom bar. Web: 1fr + 320px grid — left paper sheet (max-width 620, mock Times/serif PDF render) + right control pane (section checkboxes, wallet card preview, full-width Download PDF, warn-amber "Download before you close" callout). In-PDF search (Search icon) deferred to phase 2. |
| H.3 | In-app Share Sheet 🆕 | ⏸ **Submit to Claude Design for local-only-compatible re-spec** | Don't build until Claude Design returns a re-spec that drops the verified-link / one-time-code / read-receipts / 7-day-expiry features (incompatible with the app's local-first / anonymous architecture). Local primitives expected: Email composer / SMS composer / QR of PDF / Print. Added to submission list (item #17). |
| H.4 | Apple Wallet (.pkpass) handoff screen | ⏸ **Defer with item #15** | The handoff screen is meaningless without the `.pkpass` data spec (submission item #15) and an Apple Developer Organization account (V4-C2). Don't build until both prerequisites are resolved. |
| H.5 | PDF wallet card + QR verifier view 🆕 | ⏸ **Submit to Claude Design (rolled into item #17)** | The prototype's QR points to `qr.mhad.pa.gov` — server-hosted, incompatible with the app's local-first architecture. Local-only alternative: inline-encoded QR carrying a compact JSON payload (name, primary agent + phone, expiry, top 5 treatment flags, signed manifest). Same architectural reconciliation as the Share Sheet — add to submission item #17 (re-spec for local-first). The dark-themed paramedic-side verifier view also needs canonical spec — what's visible at scan-time vs what requires an additional gate? |
| I.1 | Settings · groups + downstream surfaces | ⏸ **Submit entire Settings section to Claude Design** | All four prototype groups (My directive / Data & privacy / Reminders / About) plus the Appearance question deferred. Build a placeholder Settings screen with the current Appearance + AI & Privacy groups intact until Claude Design item #18 returns. |
| I.2 | Accessibility settings 🆕 | ⏸ **Submit to Claude Design** | Don't build until Claude Design returns canonical phased-rollout plan + technical specs. Build a minimal stub Accessibility screen with just the Text size slider (Flutter `MediaQuery.textScaler` override) until item #19 returns. |
| J.faceid | Face ID unlock screen 🆕 | ✅ **Build with generic greeting** | Build branded welcome-back surface that frames the OS biometric prompt. Greeting = generic *"Welcome back."* (no named greeting before unlock — honors encryption boundary). After successful biometric unlock, optionally flash *"Welcome back, {name}."* briefly during the route to home. Store `last_unlock_at` (timestamp, secure storage) for the *"Last unlocked X ago"* footer. *"Use passcode instead"* and *"Switch to public mode"* CTAs route to PIN dialog and mode selection respectively. |
| J.empty | First-time empty home 🆕 | ⏸ **Submit to Claude Design** | Don't build until Claude Design returns updated copy + time estimates. The prototype's *"Nine steps, plain language"* line is stale (we're at 11). The 3 time-estimate rows (Smart-fill 5 min / Agents 6 min / Preferences 4 min) need re-derivation. Greeting copy needs reconciling with the name-unknown-pre-step-1 state. Added to submission list (item #20). |
| J.public | Public-mode home 🆕 | ⏸ **Submit to Claude Design** | Don't build until Claude Design confirms the 4 green-check privacy-promise claims accurately reflect what the app does (Nothing saved to disk · No analytics, no tracking · Wipes on lock / close / 5 min idle · AI assistant is off by default). The 5-min idle-wipe claim in particular needs verification — if the app doesn't currently honor it, either implement or revise the claim. Added to submission list (item #21). |
| J.scan | Snap-to-fill camera screen 🆕 | ✅ **Option B — OS image picker (existing); skip the in-app camera UI** | The prototype's full-screen black camera UI with live AI-callouts becomes aspirational. Replace with OS image picker (camera + gallery, native iOS / Android). Smart Fill capture-tile rows still wire to the image picker; the prototype's target-picker pills (ID · Rx label · Conditions · Other) become a pre-picker chooser that sets the extraction context Gemini receives. **Privacy copy must change** — the prototype's "Photo stays on this device" is no longer accurate; replace with honest copy: *"Photo is sent to Google Gemini for text extraction. Nothing is stored on our end. You review every field before it's added."* Image sends gated by the existing AI consent dialog. |
| J.snap-review | AI extraction review 🆕 | ✅ **Build full prototype spec** | Build the snap-review screen exactly per prototype: provenance card (photo thumbnail + confidence pill + view-full-text + delete-photo), "Add to your directive" extracted-field list with checkboxes + value + sub + `→ Step N · …` routing pill + edit pencil, AI follow-up callout, privacy reassurance row, footer outline `Discard` + primary `Add N fields`. Gemini response parses into structured field-extraction shape (re-use the structured suggestion protocol from § G.1). |
| J.permission | Camera permission prompt 🆕 | ✅ **Defer / drop with Snap-to-fill** | Per Option B, the in-app camera UI isn't built — the OS image picker handles its own camera/gallery permissions natively. The prototype's branded camera-permission sheet is no longer needed. If on-device camera is reintroduced later, the branded permission sheet can be built then. |
| J.voice | Voice input recording overlay 🆕 | ⏸ **Submit to Claude Design** | Don't build until Claude Design returns a canonical privacy posture for voice input. The prototype's *"ON-DEVICE TRANSCRIPTION · NEVER SENT"* footer is likely inaccurate against platform reality (iOS Speech can be on-device for some languages since iOS 13; Android needs offline models pre-installed). Need decision: honest "cloud STT acknowledged" copy + optional on-device toggle, OR feature-gated to on-device-only platforms, OR drop. Existing voice icon buttons in fields (`voice_input_button.dart`) remain in place until then. Added to submission list (item #22). |
| J.contacts | Contact picker with eligibility 🆕 | ⏸ **Submit to Claude Design** | Don't build until Claude Design returns canonical eligibility rules + provider-detection approach. The prototype's "Ineligible · your healthcare provider" requires automatic detection that contacts API doesn't directly support — "Dr." prefix pattern is unreliable. Build the visual using current `contact_picker_button.dart` with no eligibility filtering for now; add eligibility per spec when item #23 returns. |
| J.past | Past directive detail 🆕 | ⏸ **Submit to Claude Design** | The "Who had a copy" share-history section requires a new `share_log` table; this introduces a privacy question in public mode (where nothing should persist). Don't build until Claude Design returns scope + share-log persistence model. Added to submission list (item #24). |
| J.renew | Renewal nudge + quarterly check-in 🆕 | ⏸ **Submit to Claude Design (two distinct surfaces)** | User specified two surfaces: (1) **Hard renewal nudge** near 2-year expiration emphasizing legal deadline + Quick Renew; (2) **Soft quarterly check-in** every 3 months emphasizing *"Anything changed?"* + Quick Review. Don't build until Claude Design returns both surfaces with copy + lead-time + visual differentiation. Added to submission list (item #25). |
| J.revoke | Revocation flow 🆕 | ⏸ **Submit to Claude Design (expanded scope)** | User specified: (a) confirm canonical revocation wording per PA Act 194 § 5803; (b) **only auto-notify on explicit user approval** (no auto-send without OK); (c) generate a properly worded **revocation PDF** (separate document type from directive PDF) that can be downloaded, printed, and emailed; (d) **two provider lists** to choose from when notifying — specific (providers named in the directive + providers stored in the app) and generic (suggested categories of providers/hospitals to consider informing); (e) email path that sends the revocation as an attachment via system mail composer (no server). Added to submission list (item #26). |
| J.invite | Agent invite acceptance 🆕 | ✅ **Build local-only QR-scan handoff** | Per architectural constraint: no server. Mechanism: principal generates a QR on their device encoding a signed acceptance-request payload (agent's name, relationship, primary/alternate role, authority summary, expiry timestamp + cryptographic signature). Agent scans it (in the MHAD app or via a deep link that opens app or web page). Agent reviews the summary screen exactly per prototype (principal card, "If Alex can't decide" list, warn note). Tapping "I accept" generates a signed acceptance-receipt PDF that the agent emails/messages back to the principal manually (the principal then drops it into the Past Directive's share history when received). Drops the "qr.mhad.pa.gov" verified-link header — replaces with "Scanned from {Principal's name} · MHAD" header. Drops the 7-day expiry display (or surfaces the expiry encoded in the QR signature). |
| J.crisisplan | Crisis plan & wellness toolbox 🆕 P0 | ⏸ **Submit to Claude Design** | The prototype shows StepDots `5 of 10` which doesn't reconcile with the 11-step model. Don't build until Claude Design confirms canonical placement: (a) 12th wizard step (after Step 10, before Review), (b) standalone optional add-on reachable from Step 10/Home/Settings, or (c) something else. Crisis-plan content is evidence-based (crisis-planning research / V4-L12 facilitation) — net-new product value. Five-section pattern (Early warning signs / Triggers / Things that help / Things to say to me / Don't do these) is well-spec'd visually. Added to submission list (item #27). |
| J.lockcard | Lock-screen Live Activity 🆕 P0 | ⛔ **Don't build** | ActivityKit (iOS 16.1+) + Android persistent-notification work is significant for marginal user reach. Users reach the wallet card and 988 via the in-app Tools tile, the Crisis sheet, and the persistent CrisisTopBar — those channels already cover the same surfaces. |
| J.facilitator | Facilitator mode 🆕 P0 | ⏸ **Submit to Claude Design** | The prototype's 3 pathways don't all reconcile with the no-remote-storage constraint: Pathway 1 (Book a peer) implies a booking system, Pathway 2 (Real-time co-edit) is impossible without a server, Pathway 3 (Send to clinician) needs an honest local-only framing. Don't build until Claude Design returns reworked pathways + a canonical PA facilitator-referral partner list (PA P&A, PA MHCA, MHA-PA, NRC-PAD are candidates). Added to submission list (item #28). |
| J.clinician | Clinician view 🆕 P1 | ✗ **DROPPED 2026-06-17** | Will not build. A clinician-summary screen is redundant against — and risks misrepresenting — the full signed directive / PDF, which is the authoritative clinician-facing artifact. The paired wallet-QR verifier half (item #29) also cannot work without a server, so the unified spec is withdrawn, not pending. (Supersedes the earlier "submit to Claude Design" plan.) |
| J.legaltoggle | Plain ⇄ Legal toggle 🆕 P1 | ⏸ **Submit to Claude Design** | The Legal-language rendering needs PA-Act-194-attorney-reviewed templates before claiming "Both versions are legally identical." Don't build until Claude Design returns template spec + identifies an attorney-review pathway. Added to submission list (item #30). |
| J.ulysses | Self-binding (Ulysses) clause 🆕 P1 | ⏸ **Submit to Claude Design** | Distinctive PA Act 194 feature (§§ 5802-5805 permit pre-consent to treatment the future-self may refuse). High clinical-legal weight. Don't build until Claude Design returns: (a) canonical placement (standalone vs wizard step) reconciling with the 11-step model; (b) PA-statutory wording for the rendered clause + confirmation that the 5 listed boundaries match § 5802-5805; (c) recommended interaction with the facilitator-mode safeguard. Added to submission list (item #31). |
| J.agentaccept | Agent acceptance receipt 🆕 P2 | ⏸ **Submit to Claude Design** | The other side of J.invite (Decision 40). Receipt-PDF schema needs to be canonical so the agent's app generates the structure the principal's app expects. Don't build until Claude Design returns: (a) receipt-PDF JSON/PDF schema; (b) telemetry scope under local-only constraint (which fields are honestly captured by the agent's app — dwell time + Face ID match + checkbox state + signature, vs aspirational); (c) updated "Read full directive · X sections · X min" copy for the 11-step model; (d) the agent-side "How to use this directive" guide content. Added to submission list (item #32). |
| K | Web-app surfaces (K.1–K.9) | ⏸ **Submit to Claude Design for responsive breakpoints + mobile-vs-desktop divergence** | Don't build the web-specific surfaces until Claude Design returns canonical responsive breakpoints. Items inherit decisions from corresponding mobile surfaces where applicable. **Webcam on desktop (K.4): dropped.** Picture-taking only on mobile (incl mobile web via `<input capture>`) per user spec. Desktop snap/upload uses file picker + drag-drop + ⌘V paste only. Added to submission list (item #33). |
| L | Canonical microcopy table | ⏸ **Submit final microcopy table to Claude Design for verification** | Each string needs verification against the no-remote-storage constraint and the Option-B image-extraction reality. In particular: (a) Smart Fill privacy footnote must NOT claim "Photo stays on this device" (false under Option B); (b) Public-mode home's 4 privacy promises (item #21); (c) any "ON-DEVICE" / "NEVER SENT" labels on voice (item #22) and snap (Decision 34); (d) "verified link" / "expires in N days" copy on share + agent invite (no server). Added to submission list (item #34). |
| M | Functionality protections (all 14) | ✅ **All confirmed kept via prior decisions** | Onboarding slides (D.1), Wizard AppBar actions (B.4), Form-type extras (D.5), People-I-Trust statutory fields (E.3), Step 5 preferred-doctor moved to Step 6 (E.2c), Step 10 structured fields (E.10), Done "What to do next" (E.13), Settings Appearance (I.1), Education depth (F.1), AI consent dialog (G.1), Privacy Policy screen, Public-mode mechanism (J.public), Screenshot protection (kept in Settings), PIN entry + 5-attempt lockout (J.faceid "Use passcode instead" route). |

### 11-step model (user-overridden from prototype)

User overrode the prototype's order for steps 6-8 and changed the Medications
content. Final spec:

| # | Title | Notes |
|---|---|---|
| 1 | About you | Unchanged |
| 2 | When this kicks in | Unchanged |
| 3 | People I trust | Combined / POA only |
| 4 | If a court appoints a guardian | Unchanged |
| 5 | Where I want care | Unchanged |
| **6** | **Diagnoses (ICD-10 autocomplete)** | NEW. NLM Clinical Tables `/icd10cm/v3/search`. |
| **7** | **Medications (Current + Avoid only)** | NEW pattern. **Drops the prototype's "Prefer" section.** Section A = current meds (informational, RxTerms autocomplete); Section B = avoid (binding, no auto-link inbound because Allergies now comes AFTER). |
| **8** | **Allergies & reactions (ICD-10 + RxTerms autocomplete)** | NEW. Dual-API: RxTerms for drug allergies, ICD-10 for non-drug allergies + Z88/T78 reaction-history status codes. Severity Mild/Mod/Severe + reaction chips. **Cross-step warning:** marking a substance Severe in step 8 surfaces a banner "Add to Avoid in step 7?" with a `Go back →` link. |
| 9 | Procedures & research | Renumber only |
| 10 | Anything else | Renumber only |
| 11 | Review | Renumber only; Sign & witness becomes its own destination after Review (per § E12 — pending) |

**Implementation gates:**
- DB migration: add `directive_diagnoses` table (icd10_code, label,
  diagnosed_year, provider_name, source); add `directive_allergies` table
  (kind: drug/food/material/other; substance; rxterms_or_icd10_code;
  severity; reactions json array; source); add `is_current` boolean to
  `directive_medications` (informational vs binding).
- NLM Clinical Tables HTTP client (no auth required; both ICD-10-CM and
  RxTerms endpoints). Offline-graceful — public mode + web still allow free
  text entry without autocomplete.
- Existing data migration: any rows in the current Medications step's
  "Reactions" tab → copy into the new `directive_allergies` table with
  `severity = Moderate`, `reactions = [free_text]`, `source = legacy`.
- Form-type step counts: settled in `FormType.steps` (Combined 11, Declaration 10, POA 6).

---

## Items kept against the prototype (functional protections)

Where we explicitly keep the current app's behavior even though the prototype
shows a simpler/different surface. Each entry should reference both files and
why.

| Surface | Prototype shows | App keeps | Why |
|---|---|---|---|
| Web sidebar "AI assistant" item | Plain label | READY / SET UP badge | Tells the user whether their Gemini key is set without leaving the sidebar. Functional, not decorative. |

---

## Decisions moved from the retired audits (2026-12-24)

The finished audits were removed from `docs/`; their full text is at commit `5ab931d`.

**Owner's decisions**, quoted as recorded:

| Date | Decision | Recorded in | Status |
|---|---|---|---|
| 2026-07-11 | "browser autofill stays DISABLED on PII fields (deliberate privacy stance — documented, not "fixed")" | `UX_AUDIT_2026-07-11.md` | In force (`personal_info_step.dart`) |
| 2026-07-11 | "disclaimer/onboarding gates keep re-showing every web visit (no localStorage flag)" | `UX_AUDIT_2026-07-11.md` | In force |
| 2026-07-11 | "orphaned `/legal-toggle/:id` screen DELETED" | `UX_AUDIT_2026-07-11.md` | Done; the legal-language version is an Export option |
| 2026-07-09 | PDF fidelity rule: "pixel-identical to the pre-refactor baseline except itemized deliberate fixes; improvements allowed where they better match the official booklet" | `PDF_AUDIT_2026-07-09.md` | In force for the English form (`tool/pdf_compare.py`) |
| 2026-07-08 | A loading splash while the web app downloads, and a start-up error screen with Retry | `CODE_REVIEW_2026-07-08.md` | Done |
| 2026-06 | The in-app "View this policy online" link stays removed | `GAP_ANALYSIS_V4.md` (V4-C1) | In force; a Play Store release would need it back |
| 2026-06-15 | "Kept direct-to-main (solo workflow)" | `DEV_WORKFLOW.md` | Superseded in practice: work has gone through pull requests since November 2026 |

**Design choices the audits recorded** (not owner rulings):

- The three PDF renderers stay separate: each mirrors a different official form, and the statutory wording differs mid-sentence.
- Autofill never fills witnesses, signing dates or the agent-acceptance log. ECT / experimental / drug-trial guidance is shown, never written into the form.
- The disclaimer has no decline path, and crisis help is reachable from many places, both on purpose.
- The admin page stays hidden behind a long press on About.
