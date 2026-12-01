#!/usr/bin/env python3
"""Find empty space on every page (user rule 2026-11-30: NOT a fan of empty
space — not to be confused with spacing).

Serves a release build, walks every route (the same list as ui_inventory.py,
plus the welcome gates and the start choice) at desktop, tablet and phone
widths, and screenshots what a person sees on arrival. In each screenshot it
marks the **empty regions**: blocks of one flat colour at least
EMPTY_BLOCK_PX on each side. Gaps between things (spacing) are smaller than
that and aren't marked. Each page gets a score, the share of the screen that
is empty, and the report lists the worst first.

usage: python tool/empty_space_survey.py build/web OUT_DIR [desktop,tablet,phone]
Writes OUT_DIR/<viewport>/<page>.png (with the empty regions tinted red),
OUT_DIR/report.json and OUT_DIR/sheet_<viewport>.png (worst first).
"""
from __future__ import annotations

import functools
import http.server
import json
import pathlib
import re
import sys
import threading

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from ui_inventory import (BASE, ROUTES, click_named, enable_semantics,  # noqa: E402
                          pass_gates)

VIEWPORTS = {"desktop": (1440, 900), "tablet": (1024, 768), "phone": (390, 844)}
# Pages the control inventory doesn't walk but a person reads.
EXTRA_ROUTES = ["/getting-ready?form=combined"]
if len(sys.argv) > 3:  # optional: only these viewports, e.g. "tablet"
    VIEWPORTS = {k: v for k, v in VIEWPORTS.items() if k in sys.argv[3].split(",")}
CELL = 8              # px; a cell is flat when its colours barely vary
EMPTY_BLOCK_PX = 120  # a flat square this big (or bigger) is empty space
FLAT_RANGE = 6        # max-min of a cell's grey values to count as flat


class _Handler(http.server.SimpleHTTPRequestHandler):
    def translate_path(self, path: str) -> str:
        if path.startswith(BASE):
            path = "/" + path[len(BASE):]
        return super().translate_path(path)

    def log_message(self, *args) -> None:
        pass


def empty_mask(img: Image.Image) -> tuple[list[list[bool]], float]:
    """Cells inside a flat square of EMPTY_BLOCK_PX or more; the share of
    the screen they cover."""
    grey = img.convert("L")
    w, h = grey.size
    cols, rows = w // CELL, h // CELL
    px = grey.load()
    flat = [[False] * cols for _ in range(rows)]
    colour = [[0] * cols for _ in range(rows)]
    for r in range(rows):
        for c in range(cols):
            vals = [px[c * CELL + dx, r * CELL + dy]
                    for dy in range(0, CELL, 2) for dx in range(0, CELL, 2)]
            flat[r][c] = max(vals) - min(vals) <= FLAT_RANGE
            colour[r][c] = sum(vals) // len(vals)
    k = EMPTY_BLOCK_PX // CELL
    # A k x k window that is flat and one colour: every cell in it is empty.
    empty = [[False] * cols for _ in range(rows)]
    # Prefix sums of flat cells for O(1) window checks.
    pre = [[0] * (cols + 1) for _ in range(rows + 1)]
    for r in range(rows):
        for c in range(cols):
            pre[r + 1][c + 1] = (pre[r][c + 1] + pre[r + 1][c] - pre[r][c]
                                 + (1 if flat[r][c] else 0))
    for r in range(rows - k + 1):
        for c in range(cols - k + 1):
            n = pre[r + k][c + k] - pre[r][c + k] - pre[r + k][c] + pre[r][c]
            if n != k * k:
                continue
            a = colour[r][c]
            if any(abs(colour[r + i][c + j] - a) > 3
                   for i in (0, k - 1) for j in (0, k - 1)):
                continue
            for i in range(k):
                row = empty[r + i]
                for j in range(k):
                    row[c + j] = True
    total = rows * cols
    share = sum(sum(1 for v in row if v) for row in empty) / total if total else 0
    return empty, share


def tint(img: Image.Image, empty) -> Image.Image:
    out = img.convert("RGB").copy()
    overlay = Image.new("RGBA", out.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(overlay)
    for r, row in enumerate(empty):
        for c, v in enumerate(row):
            if v:
                d.rectangle([c * CELL, r * CELL, c * CELL + CELL - 1,
                             r * CELL + CELL - 1], fill=(220, 40, 40, 70))
    return Image.alpha_composite(out.convert("RGBA"), overlay).convert("RGB")


def slug(route: str) -> str:
    s = re.sub(r"[^a-z0-9]+", "_", route.lower()).strip("_")
    return s or "home"


def shoot(page, out_dir: pathlib.Path, name: str, records: list) -> None:
    path = out_dir / f"{name}.png"
    page.screenshot(path=str(path))
    img = Image.open(path)
    empty, share = empty_mask(img)
    tint(img, empty).save(path)
    records.append({"page": name, "empty": round(share, 3), "file": str(path)})
    print(f"  {name}: {share:.0%} empty", flush=True)


def _start(page) -> bool:
    """Press "Start now", scrolling down to it first (below the fold on
    tablets)."""
    w = page.viewport_size["width"]
    page.mouse.move(w * 0.6, 400)
    for _ in range(8):
        if click_named(page, "button", "Start now", timeout=1500):
            page.wait_for_timeout(2000)
            enable_semantics(page)
            return True
        page.mouse.wheel(0, 300)
        page.wait_for_timeout(300)
        enable_semantics(page)
    return False


def survey(url: str, out: pathlib.Path) -> dict:
    from playwright.sync_api import sync_playwright
    report: dict = {}
    with sync_playwright() as pw:
        browser = pw.chromium.launch()
        for vp, (w, h) in VIEWPORTS.items():
            print(f"[{vp}] {w}x{h}", flush=True)
            vdir = out / vp
            vdir.mkdir(parents=True, exist_ok=True)
            recs: list = []
            page = browser.new_page(viewport={"width": w, "height": h})
            page.goto(url, wait_until="load")
            page.wait_for_selector("flt-glass-pane, flutter-view", timeout=90_000)
            page.wait_for_timeout(3000)
            enable_semantics(page)
            if "#/disclaimer" in page.url:
                shoot(page, vdir, "gate_disclaimer", recs)
            pass_gates_one = page.url
            if "#/disclaimer" in pass_gates_one:
                page.get_by_role("checkbox").first.click()
                click_named(page, "button", "Get started")
                page.wait_for_timeout(1800)
                enable_semantics(page)
            if "#/onboarding" in page.url:
                shoot(page, vdir, "gate_onboarding", recs)
            pass_gates(page)
            page.evaluate("() => { location.hash = '#/'; }")
            page.wait_for_timeout(1800)
            enable_semantics(page)
            shoot(page, vdir, "home_before_start", recs)
            if not _start(page):
                print(f"[{vp}] could not start a directive", file=sys.stderr)
            page.wait_for_timeout(2000)
            enable_semantics(page)
            shoot(page, vdir, "start_choice", recs)
            click_named(page, "button", "No, keep nothing", timeout=4000)
            page.wait_for_timeout(2000)
            for route in ROUTES + EXTRA_ROUTES:
                page.evaluate(f"() => {{ location.hash = '#{route}'; }}")
                # The Export preview draws its PDF pages after the page
                # itself; a blank page mid-render isn't empty space.
                page.wait_for_timeout(6000 if route.startswith("/export") else 2200)
                shoot(page, vdir, slug(route), recs)
            page.close()
            # The passphrase page, in a tab of its own (backing out of it
            # would leave the first tab without a directive).
            ctx = browser.new_context(viewport={"width": w, "height": h})
            page = ctx.new_page()
            page.goto(url, wait_until="load")
            page.wait_for_selector("flt-glass-pane, flutter-view", timeout=90_000)
            page.wait_for_timeout(3000)
            enable_semantics(page)
            pass_gates(page)
            page.evaluate("() => { location.hash = '#/'; }")
            page.wait_for_timeout(1800)
            enable_semantics(page)
            _start(page)
            if click_named(page, "button", "Yes, lock it with a passphrase",
                           timeout=4000):
                page.wait_for_timeout(1800)
                shoot(page, vdir, "passphrase_setup", recs)
            ctx.close()
            recs.sort(key=lambda r: -r["empty"])
            report[vp] = recs
        browser.close()
    return report


def contact_sheet(recs: list, path: pathlib.Path, thumb_w: int) -> None:
    thumbs = []
    for r in recs:
        im = Image.open(r["file"])
        scale = thumb_w / im.width
        thumbs.append((r, im.resize((thumb_w, int(im.height * scale)))))
    cols = 4
    th = max(t.height for _, t in thumbs) + 28
    rows = (len(thumbs) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * (thumb_w + 12) + 12, rows * th + 12), "white")
    d = ImageDraw.Draw(sheet)
    try:
        font = ImageFont.truetype("arial.ttf", 16)
    except OSError:
        font = ImageFont.load_default()
    for i, (r, t) in enumerate(thumbs):
        x = 12 + (i % cols) * (thumb_w + 12)
        y = 12 + (i // cols) * th
        d.text((x, y), f"{r['empty']:.0%}  {r['page']}", fill="black", font=font)
        sheet.paste(t, (x, y + 22))
    sheet.save(path)


def main() -> int:
    if len(sys.argv) not in (3, 4):
        print(__doc__)
        return 2
    root = pathlib.Path(sys.argv[1]).resolve()
    out = pathlib.Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)
    handler = functools.partial(_Handler, directory=str(root))
    server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler)
    threading.Thread(target=server.serve_forever, daemon=True).start()
    url = f"http://127.0.0.1:{server.server_address[1]}{BASE}"
    report = survey(url, out)
    (out / "report.json").write_text(json.dumps(report, indent=1), encoding="utf-8")
    for vp, recs in report.items():
        contact_sheet(recs, out / f"sheet_{vp}.png",
                      thumb_w=360 if vp != "phone" else 180)
        print(f"\n{vp}: worst first")
        for r in recs[:12]:
            print(f"  {r['empty']:4.0%}  {r['page']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
