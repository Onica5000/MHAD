#!/usr/bin/env python3
"""What makes main.dart.js big: bytes per package and app folder, from the
build's source map (build with --source-maps, as CI does).

  python tool/bundle_sizes.py build/web          # top 40
  python tool/bundle_sizes.py build/web 80 --app # more rows, app files split deeper

Use it when tool/web_smoke.py reports the first load over its budget
(gap audit V5-G1). About 60% of the file maps to a source; the rest is
names, separators and runtime glue. Measured 2026-11-30 (7.25 MB): Flutter
15%, the Dart SDK 13%, translations 5% (both languages), image 3%,
pointycastle 3% (via encrypt), archive 1.4%, pdf 0.9%.
"""

import collections
import json
import pathlib
import re
import sys

B64 = {c: i for i, c in
       enumerate("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")}


def _vlq(seg: str) -> list[int]:
    out, val, shift = [], 0, 0
    for ch in seg:
        d = B64[ch]
        val += (d & 31) << shift
        if d & 32:
            shift += 5
        else:
            out.append(-(val >> 1) if val & 1 else val >> 1)
            val, shift = 0, 0
    return out


def _bucket(src: str, app_depth: int) -> str:
    s = src.replace("\\", "/")
    m = re.search(r"/pub\.dev/([a-z0-9_]+)-[^/]+/", s)
    if m:
        return "package " + m.group(1)
    m = re.search(r"/packages/(flutter|flutter_localizations|flutter_web_plugins)/lib/", s)
    if m:
        return "flutter " + m.group(1)
    if "org-dartlang-sdk" in s or "/lib/_internal/" in s:
        return "dart sdk"
    m = re.search(r"(?:^|/)lib/(.*)$", s)
    if m:
        parts = m.group(1).split("/")
        return "app lib/" + "/".join(parts[:app_depth])
    return "other " + s[-50:]


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    web = pathlib.Path(sys.argv[1])
    top = next((int(a) for a in sys.argv[2:] if a.isdigit()), 40)
    depth = 3 if "--app" in sys.argv else 2
    js = (web / "main.dart.js").read_text(encoding="utf-8", errors="replace")
    smap = json.loads((web / "main.dart.js.map").read_text(encoding="utf-8"))
    sources = smap["sources"]
    sizes: collections.Counter[str] = collections.Counter()
    src_idx = 0
    for line, segs in zip(js.split("\n"), smap["mappings"].split(";")):
        gen_col, points = 0, []
        for seg in segs.split(","):
            if not seg:
                continue
            v = _vlq(seg)
            gen_col += v[0]
            if len(v) >= 4:
                src_idx += v[1]
                points.append((gen_col, src_idx))
            else:
                points.append((gen_col, None))
        for i, (col, si) in enumerate(points):
            end = points[i + 1][0] if i + 1 < len(points) else len(line)
            if si is not None and end > col:
                sizes[_bucket(sources[si], depth)] += end - col
    total = len(js)
    mapped = sum(sizes.values())
    print(f"main.dart.js {total:,} bytes; {mapped / total:.0%} mapped to a source")
    for name, n in sizes.most_common(top):
        print(f"{n:>10,}  {n / total:6.1%}  {name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
