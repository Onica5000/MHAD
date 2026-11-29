#!/usr/bin/env python3
"""Edit lib/l10n/app_en.arb + app_es.arb in place from a small JSON spec,
without re-serializing them (a json.dump rewrite reformats the whole file).

Spec (UTF-8 JSON):
  {
    "set":    {"key": ["English", "Spanish"], ...},          # change values
    "add":    [{"key": "newKey", "after": "existingKey",
                "en": "English", "es": "Spanish",
                "description": "for translators (English file only)",
                "meta": {"placeholders": {"count": {"type": "int"}}}}],
    "remove": ["oldKey", ...]                                  # + its @oldKey block
  }

Each file keeps its own line endings (app_en.arb is LF, app_es.arb CRLF) and
must still parse as JSON afterwards; any anchor that is missing or ambiguous
stops the run before anything is written. Run gen-l10n afterwards.

usage: python tool/arb_edit.py spec.json [--repo .]
"""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import sys

LANGS = {"en": "lib/l10n/app_en.arb", "es": "lib/l10n/app_es.arb"}


def _entry_span(lines: list[str], key: str) -> tuple[int, int]:
    """(first, last) line index of `"key": ...` plus its `"@key": {...}` block."""
    pat = re.compile(r'^\s*"' + re.escape(key) + r'"\s*:')
    hits = [i for i, ln in enumerate(lines) if pat.match(ln)]
    if len(hits) != 1:
        raise SystemExit(f"key {key!r}: found {len(hits)} times")
    start = end = hits[0]
    meta = re.compile(r'^\s*"@' + re.escape(key) + r'"\s*:\s*\{')
    if end + 1 < len(lines) and meta.match(lines[end + 1]):
        depth = 0
        for j in range(end + 1, len(lines)):
            depth += lines[j].count("{") - lines[j].count("}")
            if depth == 0:
                end = j
                break
        else:
            raise SystemExit(f"@{key}: unclosed block")
    return start, end


def _value_line(key: str, value: str) -> str:
    return f"  {json.dumps(key)}: {json.dumps(value, ensure_ascii=False)},"


def _meta_lines(key: str, description: str | None, meta: dict | None) -> list[str]:
    block: dict = {}
    if description:
        block["description"] = description
    if meta:
        block.update(meta)
    if not block:
        return []
    body = json.dumps({f"@{key}": block}, ensure_ascii=False, indent=2).splitlines()[1:-1]
    body[-1] = body[-1] + ","
    return body


def edit(text: str, lang: str, spec: dict) -> str:
    nl = "\r\n" if "\r\n" in text else "\n"
    lines = text.split(nl)
    for key, pair in spec.get("set", {}).items():
        start, _ = _entry_span(lines, key)
        old = lines[start]
        comma = "," if old.rstrip().endswith(",") else ""
        lines[start] = _value_line(key, pair[0 if lang == "en" else 1])[:-1] + comma
    for key in spec.get("remove", []):
        start, end = _entry_span(lines, key)
        del lines[start:end + 1]
    for item in spec.get("add", []):
        _, end = _entry_span(lines, item["after"])
        if not lines[end].rstrip().endswith(","):
            raise SystemExit(f"anchor {item['after']!r} is the last entry; pick another")
        new = [_value_line(item["key"], item[lang])]
        if lang == "en":
            new += _meta_lines(item["key"], item.get("description"), item.get("meta"))
        lines[end + 1:end + 1] = new
    out = nl.join(lines)
    data = json.loads(out)  # still valid JSON?
    for key, pair in spec.get("set", {}).items():
        assert data[key] == pair[0 if lang == "en" else 1], key
    for item in spec.get("add", []):
        assert data[item["key"]] == item[lang], item["key"]
    for key in spec.get("remove", []):
        assert key not in data and f"@{key}" not in data, key
    return out


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("spec")
    ap.add_argument("--repo", default=".")
    args = ap.parse_args()
    spec = json.loads(pathlib.Path(args.spec).read_text(encoding="utf-8"))
    repo = pathlib.Path(args.repo)
    results = {}
    for lang, rel in LANGS.items():
        path = repo / rel
        raw = path.read_bytes().decode("utf-8")
        bom = raw.startswith("﻿")
        results[lang] = (path, ("﻿" if bom else "") + edit(raw.lstrip("﻿"), lang, spec))
    for lang, (path, text) in results.items():  # write only when both succeeded
        path.write_bytes(text.encode("utf-8"))
        print(f"{lang} ok")
    return 0


if __name__ == "__main__":
    sys.exit(main())
