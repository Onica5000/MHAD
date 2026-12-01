#!/usr/bin/env python3
"""Cut the bundled symbol fonts (assets/fonts/Noto*-MhadSubset.ttf).

The app's text fonts (DM Sans, Instrument Serif, JetBrains Mono, Atkinson
Hyperlegible) lack a few signs it shows: ☐ ✓ ● ○ ⚠ → ⋮ ⋯ ⌘. Flutter web would
fetch whole Noto fonts from Google's servers for them on first use, so the app
bundles just those glyphs (~16 KB in all) as the fallback families
`MHAD Symbols 2`, `MHAD Symbols` and `MHAD Math` (pubspec.yaml,
`kSymbolFallbacks` in lib/ui/theme/app_theme.dart) — gap audit V5-D1.

`test/unit/font_coverage_test.dart` fails when app text uses a character no
bundled font has. Add it to WANT below, rerun, and commit the fonts:

  uv run --with fonttools python tool/fonts/build_symbol_fonts.py

Sources are the official Noto fonts in github.com/google/fonts (SIL OFL 1.1;
copyright lines and the license are in assets/licenses/fonts-ofl.txt). Each
code point goes to the first source that has it. Variable fonts are pinned to
the regular weight first. Safe to run twice: it rewrites the same files.
"""

import io
import pathlib
import sys
import urllib.request

from fontTools import subset
from fontTools.ttLib import TTFont
from fontTools.varLib import instancer

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "assets" / "fonts"
RAW = "https://github.com/google/fonts/raw/main/ofl/"

# (source, output file) — first match wins for each code point.
SOURCES = [
    ("notosanssymbols2/NotoSansSymbols2-Regular.ttf", "NotoSansSymbols2-MhadSubset.ttf"),
    ("notosanssymbols/NotoSansSymbols%5Bwght%5D.ttf", "NotoSansSymbols-MhadSubset.ttf"),
    ("notosansmath/NotoSansMath-Regular.ttf", "NotoSansMath-MhadSubset.ttf"),
]

# What the app shows that its text fonts lack, plus close relatives the copy
# may use later. Keep the comment beside each so the list stays readable.
WANT = [
    0x2610, 0x2611, 0x2612,  # ☐ ☑ ☒ ballot boxes
    0x2713, 0x2714, 0x2717,  # ✓ ✔ ✗ check / cross marks
    0x25CF, 0x25CB, 0x25E6,  # ● ○ ◦ circles and bullets
    0x26A0,                  # ⚠ warning sign
    0x2190, 0x2191, 0x2192, 0x2193,  # ← ↑ → ↓ arrows
    0x22EE, 0x22EF,          # ⋮ ⋯ menu signs
    0x2318,                  # ⌘ the Apple paste shortcut label "⌘V"
]


def load(path: str) -> TTFont:
    with urllib.request.urlopen(RAW + path, timeout=60) as r:  # noqa: S310 (fixed https URL)
        font = TTFont(io.BytesIO(r.read()))
    if "fvar" in font:
        font = instancer.instantiateVariableFont(font, {"wght": 400})
    return font


def main() -> int:
    remaining = set(WANT)
    for src, name in SOURCES:
        font = load(src)
        cmap = font.getBestCmap() or {}
        have = sorted(cp for cp in remaining if cp in cmap)
        if not have:
            print(f"{src}: nothing needed")
            continue
        opts = subset.Options()
        opts.layout_features = ["*"]
        opts.name_IDs = ["*"]  # keep the copyright and license fields
        opts.notdef_outline = True
        sub = subset.Subsetter(opts)
        sub.populate(unicodes=have)
        sub.subset(font)
        font.flavor = None
        out = OUT / name
        font.save(str(out))
        chars = " ".join(chr(c) for c in have)
        print(f"{name}: {len(have)} glyphs, {out.stat().st_size} bytes — {chars}")
        remaining -= set(have)
    if remaining:
        print("NOT IN ANY SOURCE:", " ".join(f"U+{c:04X}" for c in sorted(remaining)))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
