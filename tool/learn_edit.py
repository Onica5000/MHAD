#!/usr/bin/env python3
"""Replace text in a Learn article (English + Spanish) in place, and refresh
the Spanish article's sourceHash so learn_es_test sees it as current.

Spec (UTF-8 JSON): [{"id": "check_revocation",
                     "en": ["old English text", "new English text"],
                     "es": ["texto anterior", "texto nuevo"]}, ...]

Text is replaced inside the raw JSON (no re-serialization, so the files keep
their formatting); each old text must occur exactly once in its file.
sourceHash = sha256(enTitle + "\\n" + enContent)[:12] (learn_es_test).

usage: python tool/learn_edit.py spec.json [--repo .]
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import sys

EN = "assets/data/educational_content.json"
ES = "assets/data/educational_content_es.json"


def raw(s: str) -> str:
    """How the text appears inside a JSON string in these files."""
    return json.dumps(s, ensure_ascii=False)[1:-1]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("spec")
    ap.add_argument("--repo", default=".")
    args = ap.parse_args()
    repo = pathlib.Path(args.repo)
    spec = json.loads(pathlib.Path(args.spec).read_text(encoding="utf-8"))
    en_p, es_p = repo / EN, repo / ES
    en_raw = en_p.read_bytes().decode("utf-8")
    es_raw = es_p.read_bytes().decode("utf-8")
    for item in spec:
        for which, (old, new) in (("en", item["en"]), ("es", item["es"])):
            text = en_raw if which == "en" else es_raw
            n = text.count(raw(old))
            if n != 1:
                raise SystemExit(f"{item['id']} {which}: old text found {n} times")
            text = text.replace(raw(old), raw(new))
            if which == "en":
                en_raw = text
            else:
                es_raw = text
    en = json.loads(en_raw)["sections"]
    es_doc = json.loads(es_raw)
    es = es_doc.get("sections", es_doc)
    for item in spec:
        sid = item["id"]
        sec = en[sid]
        assert item["en"][1] in sec["content"] or item["en"][1] in sec["title"], sid
        assert item["es"][1] in es[sid]["content"] or item["es"][1] in es[sid]["title"], sid
        new_hash = hashlib.sha256(f"{sec['title']}\n{sec['content']}".encode("utf-8")).hexdigest()[:12]
        old_hash = es[sid]["sourceHash"]
        if old_hash != new_hash:
            pat = f'"sourceHash": "{old_hash}"'
            if es_raw.count(pat) != 1:
                raise SystemExit(f"{sid}: sourceHash {old_hash} not unique")
            es_raw = es_raw.replace(pat, f'"sourceHash": "{new_hash}"')
        print(f"{sid}: ok (sourceHash {old_hash} -> {new_hash})")
    json.loads(es_raw)
    en_p.write_bytes(en_raw.encode("utf-8"))
    es_p.write_bytes(es_raw.encode("utf-8"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
