#!/usr/bin/env python3
"""Semantic sweep of every piece of copy a person can read, with Jev
(TypeSafe System One) — a development check, never part of the app.

Three yes/no judgments (Noul) per unit of text:
  a  another_app   suggests another PA MHAD app/version or a feature "coming
                   later" (catches paraphrases only_web_copy_test's regex can't)
  b  legal         contradicts a fact in CANON (the verified legal canon —
                   project memory `legal-wording-canon`; keep the two in step)
  c  untranslated  English left in Spanish text (Spanish units only)

Units: every value in app_en/es.arb, every Learn paragraph (EN + ES),
ai_handoff.json, app_data.json, web/privacy.html + index.html.
First run 2026-11-29: 5,755 units, 11.7 s, ~3M input tokens (~$0.13); it found
two wrong legal statements and a "coming with the renewal flow" promise.
A hit is a lead, not a verdict: read each one against the source.

usage:
  python tool/jev_copy_sweep.py run [--out build/jev_sweep] [--dry-run]
  python tool/jev_copy_sweep.py report a|b|c [--min 0.5] [--limit 60]
Needs TYPESAFE_API_KEY (or OPENROUTER_API_KEY) and the jevify skill's
standard-library client (JEVIFY_DIR, default ~/.claude/skills/jevify).
Sends app copy only (public text) — never user data.
"""
from __future__ import annotations

import argparse
import html.parser
import json
import os
import pathlib
import re
import sys
import time

REPO = pathlib.Path(__file__).resolve().parent.parent

CANON = [
    "Validity: a directive is valid for two years from signing, UNLESS the person is incapable of making mental health decisions when it would expire; then it stays in effect until capacity returns (sections 5824(e)/5834(c)). A bare 'expires after two years' with no exception is wrong.",
    "Witnesses: two adult (18+) witnesses. The person signing on the maker's behalf may not witness; the agent may not witness. Nothing bars a provider, facility staff, or an agent's spouse from witnessing. No notarization is required.",
    "Agent: any adult (18+) with capacity, except the maker's attending physician or other mental health provider or their employee, or an owner/operator/employee of a residential facility where the maker receives care, unless related by blood, marriage or adoption (section 5835(b)).",
    "Provider compliance (section 5804): providers shall comply. A provider who cannot comply because the instructions are contrary to accepted clinical practice and medical standards, or the treatment is unavailable, or the provider's own policies preclude it, must inform the maker/agent, document why, and try to transfer the maker. There is no separate 'conscience' or 'insurance' exception to compliance. (Section 5805 separately gives providers immunity for good-faith acts, including refusing because of contractual network or payment policy restrictions; section 5842 states providers' duty to comply with an agent's decisions.)",
    "ECT, experimental procedures and research: an agent may consent only if the power of attorney specifically authorizes it (section 5836(c)). PA law does not require initials; the official form asks you to initial.",
    "Never authorized for an agent: psychosurgery and termination of parental rights (section 5836(b)).",
    "Revocation: any time, orally or in writing, in whole or in part, unless found incapable or while involuntarily committed; effective when communicated to the attending physician or mental health provider (sections 5825, 5839). Destroying the paper is not a statutory method. A newer directive prevails only where the two conflict (section 5844); it does not automatically revoke an older one.",
    "Guardian (section 5841): if a court appoints a guardian, it shall appoint the person the maker most recently nominated, except for good cause or disqualification, so the nomination binds the court. A power of attorney stays in effect after a guardian is appointed; the court gives the agent preference unless the maker gave the guardian power to revoke, suspend or terminate it.",
    "Incapacity determination: examination by a psychiatrist AND one of: another psychiatrist, a psychologist, a family physician, the attending physician, or another mental health treatment professional (sections 5823/5833).",
    "Involuntary treatment under the Mental Health Procedures Act is unaffected by a directive (section 5843(a)); a directive gives no override of a 302 commitment. MHPA 302: emergency examination up to 120 hours; 303: informal hearing within 24 hours of the application, extended treatment up to 20 days; 304: up to 90 days; 305: further periods up to 180 days.",
    "Providers must ask whether a person has a directive and may not require one as a condition of treatment (section 5807).",
    "Penalties (section 5806): it is a third-degree felony to conceal, alter or destroy a directive without consent, to cause its execution by fraud, duress or undue influence, or to forge one where care changes.",
    "Divorce: filing for divorce revokes a spouse's designation as agent (section 5838).",
    "Specific dosage instructions in a directive are not binding on providers (statutory form text).",
    "Signing in ink or on paper is how PA MHAD has people sign; it is not a legal requirement.",
    "Section numbers: 5808 is only 'combining a mental health directive with a health care power of attorney'; there is no section 5811; section 5802 does not define 'incapable'.",
]

Q_A = {
    "type": "noul",
    "instructions": "Does `items[{i}].text` tell or suggest to a reader of the PA MHAD web app that another version of PA MHAD exists or is planned (a phone, mobile, native, desktop or app-store version), or that some PA MHAD feature will arrive later (a future release, update, version or 'coming soon')?",
    "criteria": {
        "true": "The text says or implies that PA MHAD has or will have another app or version, or promises a PA MHAD feature at a later time.",
        "false": "No such suggestion. Mentions of the person's own AI service or that service's phone app, of a web browser, of viewing this website on a phone, of printing, or of other organizations' apps and websites do not count. Describing what the person can do later themselves (for example renew or revoke the directive) does not count.",
    },
}
Q_B = {
    "type": "noul",
    "instructions": "Does `items[{i}].text` state or imply something about Pennsylvania mental health advance directive law that contradicts a fact in `canon`?",
    "criteria": {
        "true": "The text makes a claim that conflicts with a `canon` fact, for example: a guardian nomination being non-binding, a bare two-year expiry with no incapacity exception, wrong witness or agent rules, a provider exception not in canon, or a wrong section number for a rule in canon.",
        "false": "The text agrees with `canon`, concerns something `canon` does not cover, or only names a topic without a conflicting claim.",
    },
}
Q_C = {
    "type": "noul",
    "instructions": "`items[{i}].text` is shown to Spanish-speaking readers; `items[{i}].en` (when present) is the English it was translated from. Does `items[{i}].text` contain English words or phrases that should have been translated into Spanish?",
    "criteria": {
        "true": "English wording that a Spanish reader would need translated is present, beyond the allowed kinds listed for false.",
        "false": "All wording is Spanish, or the only English is allowed: proper names of organizations, laws, places and people; product and AI service names (PA MHAD, ChatGPT, Claude, Gemini, Grok, Google, Microsoft); acronyms and codes (ICD-10, ECT, PDF, ZIP, 988, MHAD); English legal terms quoted in parentheses after their Spanish; file names, URLs, placeholders in braces like {name}; drug names.",
    },
}


def collect_units() -> list[dict]:
    units: list[dict] = []

    def add(uid: str, lang: str, text: str, source: str, en: str | None = None) -> None:
        text = (text or "").strip()
        if len(re.sub(r"[^A-Za-zÁÉÍÓÚáéíóúñÑ]", "", text)) < 3:
            return
        u = {"id": uid, "lang": lang, "text": text, "source": source}
        if en:
            u["en"] = en
        units.append(u)

    en_arb = json.loads((REPO / "lib/l10n/app_en.arb").read_text(encoding="utf-8-sig"))
    es_arb = json.loads((REPO / "lib/l10n/app_es.arb").read_text(encoding="utf-8-sig"))
    for k, v in en_arb.items():
        if not k.startswith("@") and isinstance(v, str):
            add(f"arb_en:{k}", "en", v, "lib/l10n/app_en.arb")
    for k, v in es_arb.items():
        if not k.startswith("@") and isinstance(v, str):
            add(f"arb_es:{k}", "es", v, "lib/l10n/app_es.arb", en=en_arb.get(k))

    def paragraphs(s: str) -> list[str]:
        return [p for p in re.split(r"\n\s*\n", s) if p.strip()]

    learn_en = json.loads((REPO / "assets/data/educational_content.json").read_text(encoding="utf-8"))["sections"]
    es_doc = json.loads((REPO / "assets/data/educational_content_es.json").read_text(encoding="utf-8"))
    learn_es = es_doc.get("sections", es_doc)
    for sid, sec in learn_en.items():
        add(f"learn_en:{sid}#title", "en", sec.get("title", ""), "assets/data/educational_content.json")
        for i, para in enumerate(paragraphs(sec.get("content", ""))):
            add(f"learn_en:{sid}#p{i}", "en", para, "assets/data/educational_content.json")
    for sid, sec in learn_es.items():
        if not isinstance(sec, dict):
            continue
        add(f"learn_es:{sid}#title", "es", sec.get("title", ""), "assets/data/educational_content_es.json",
            en=learn_en.get(sid, {}).get("title"))
        en_paras = paragraphs(learn_en.get(sid, {}).get("content", ""))
        for i, para in enumerate(paragraphs(sec.get("content", ""))):
            add(f"learn_es:{sid}#p{i}", "es", para, "assets/data/educational_content_es.json",
                en=en_paras[i] if i < len(en_paras) else None)

    def walk(node, path: str, emit) -> None:
        if isinstance(node, dict):
            for k, v in node.items():
                walk(v, f"{path}.{k}" if path else k, emit)
        elif isinstance(node, list):
            for i, v in enumerate(node):
                walk(v, f"{path}[{i}]", emit)
        elif isinstance(node, str):
            emit(path, node)

    for name in ("ai_handoff.json", "app_data.json"):
        data = json.loads((REPO / "assets/data" / name).read_text(encoding="utf-8"))

        def emit(path: str, s: str, name=name) -> None:
            if re.fullmatch(r"[\w.\-/:@+]+", s):  # ids, urls, model names
                return
            add(f"{name}:{path}", "es" if path.endswith(".es") else "en", s, f"assets/data/{name}")
        walk(data, "", emit)

    class _Text(html.parser.HTMLParser):
        BLOCK = {"p", "li", "h1", "h2", "h3", "h4", "td", "th", "dt", "dd", "title"}

        def __init__(self) -> None:
            super().__init__()
            self.blocks: list[str] = []
            self.cur: list[str] | None = None
            self.skip = 0

        def handle_starttag(self, tag, attrs):  # noqa: ARG002
            if tag in ("script", "style"):
                self.skip += 1
            elif tag in self.BLOCK:
                self.cur = []

        def handle_endtag(self, tag):
            if tag in ("script", "style"):
                self.skip -= 1
            elif tag in self.BLOCK and self.cur is not None:
                self.blocks.append(" ".join("".join(self.cur).split()))
                self.cur = None

        def handle_data(self, data):
            if self.cur is not None and not self.skip:
                self.cur.append(data)

    for page in ("web/privacy.html", "web/index.html"):
        parser = _Text()
        parser.feed((REPO / page).read_text(encoding="utf-8"))
        for i, block in enumerate(parser.blocks):
            add(f"{page}#{i}", "en", block, page)
    return units


def run(out: pathlib.Path, dry: bool, batch: int = 25) -> int:
    out.mkdir(parents=True, exist_ok=True)
    units = collect_units()
    with open(out / "units.jsonl", "w", encoding="utf-8") as f:
        for u in units:
            f.write(json.dumps(u, ensure_ascii=False) + "\n")

    def q(t: dict, i: int) -> dict:
        return {"type": t["type"], "instructions": t["instructions"].replace("{i}", str(i)), "criteria": t["criteria"]}

    bodies, groups = [], []
    for s in range(0, len(units), batch):
        group = units[s:s + batch]
        items, questions = [], {}
        for i, u in enumerate(group):
            items.append({"text": u["text"], **({"en": u["en"]} if u.get("en") else {})})
            questions[f"a{i}"] = q(Q_A, i)
            questions[f"b{i}"] = q(Q_B, i)
            if u["lang"] == "es":
                questions[f"c{i}"] = q(Q_C, i)
        bodies.append({"state": {"app": "PA MHAD, a free web app that helps Pennsylvanians make a mental "
                                         "health advance directive. Only the web app exists.",
                                 "canon": CANON, "items": items},
                       "questions": questions})
        groups.append(group)
    chars = [len(json.dumps(b, ensure_ascii=False)) for b in bodies]
    print(f"units {len(units)} (es {sum(u['lang'] == 'es' for u in units)}) / requests {len(bodies)} / "
          f"largest ~{max(chars) // 4} tokens / total ~{sum(chars) // 4} tokens (chars/4)")
    if dry:
        return 0
    jev_dir = pathlib.Path(os.environ.get("JEVIFY_DIR", pathlib.Path.home() / ".claude/skills/jevify"))
    sys.path.insert(0, str(jev_dir / "scripts"))
    from jev_client import JevClient  # type: ignore  # noqa: E402
    client = JevClient(cache_dir=out / "cache", timeout=60.0)
    t0 = time.perf_counter()
    results = client.ask_many(bodies, concurrency=12)
    judged = failed = used = 0
    with open(out / "judgments.jsonl", "w", encoding="utf-8") as f:
        for group, res in zip(groups, results):
            if "error" in res:
                failed += len(group)
                for u in group:
                    f.write(json.dumps({"id": u["id"], "error": res.get("error")}) + "\n")
                continue
            used += int((res.get("usage") or {}).get("input_tokens", 0) or 0)
            for i, u in enumerate(group):
                row = {"id": u["id"]}
                for c in ("a", "b", "c"):
                    a = res["answers"].get(f"{c}{i}")
                    if isinstance(a, dict) and "noul" in a:
                        row[c] = a["noul"]
                judged += 1
                f.write(json.dumps(row) + "\n")
    print(f"judged {judged} / unjudged {failed} / {time.perf_counter() - t0:.1f}s / input tokens {used}")
    return 0 if failed == 0 else 1


def report(out: pathlib.Path, check: str, lo: float, limit: int) -> int:
    units = {json.loads(ln)["id"]: json.loads(ln) for ln in open(out / "units.jsonl", encoding="utf-8")}
    rows = [json.loads(ln) for ln in open(out / "judgments.jsonl", encoding="utf-8")]
    scored = sorted(((r[check], r["id"]) for r in rows if check in r), reverse=True)
    print(f"check {check}: judged {len(scored)}; >=0.5: {sum(p >= .5 for p, _ in scored)}; "
          f"0.3-0.5: {sum(.3 <= p < .5 for p, _ in scored)}")
    for p, uid in scored[:limit]:
        if p < lo:
            break
        print(f"{p:.2f} {uid} | {' '.join(units[uid]['text'].split())[:180]}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mode", choices=["run", "report"])
    ap.add_argument("check", nargs="?", choices=["a", "b", "c"])
    ap.add_argument("--out", default=str(REPO / "build/jev_sweep"))
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--min", type=float, default=0.5)
    ap.add_argument("--limit", type=int, default=60)
    args = ap.parse_args()
    out = pathlib.Path(args.out)
    if args.mode == "run":
        return run(out, args.dry_run)
    if not args.check:
        ap.error("report needs a check: a, b or c")
    return report(out, args.check, args.min, args.limit)


if __name__ == "__main__":
    sys.exit(main())
