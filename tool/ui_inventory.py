#!/usr/bin/env python3
"""Inventory every interactive control on every route, to prove a redesign
removed nothing.

"Nothing removed" is NOT "nothing changed" (user, 2026-11-23): renaming,
rewording, moving or redesigning a control is expected and allowed. This
only guards against LOSING one — a button, link or field that is gone with
nothing doing its job.

Loads the app (the live site or a local release build) in headless Chromium,
turns on Flutter's accessibility tree, walks the disclaimer + intro gates,
creates a directive ("Start now"), then visits each route by changing the URL
hash (so the in-memory data survives) at desktop and phone widths. On each
route it scrolls the page and records every button, link, checkbox, radio,
switch, tab, slider and text field as "role | accessible name"; it taps each
expander ("Show all …") once and records what it reveals as "behind_tap".

Usage:
  python tool/ui_inventory.py --url https://onica5000.github.io/MHAD/ --out before.json
  python tool/ui_inventory.py --build build/web --out after.json
  python tool/ui_inventory.py --diff before.json after.json

The diff sorts every control it can't find under the same name on its page:
  >  moved behind a tap — into the More sheet, or behind "Show all" (fine)
  ~  renamed? — paired with a new control of the same role and a similar name
     (a guess: check each pairing)
  -  not found on this page — with "(also on …)" when it exists elsewhere.
     Explain each (moved to another page, merged) or put it back.
Only "not found" ones make the diff exit 1.
Needs Python Playwright + Chromium (installed on this machine; see
notes/AI_Tools_Reference.md).
"""
from __future__ import annotations

import argparse
import difflib
import os
import functools
import http.server
import json
import pathlib
import sys
import threading

BASE = "/MHAD/"
VIEWPORTS = {"desktop": (1440, 900), "phone": (390, 844)}
ROUTES = (
    ["/", "/education", "/assistant", "/ai-setup", "/settings", "/accessibility",
     "/privacy-policy", "/permissions", "/facilitator", "/audio-guide"]
    + [f"/wizard/1?step={i}" for i in range(11)]
    + ["/upload/1", "/crisis-plan/1", "/ulysses/1", "/side-effects/1",
       "/findable/1", "/ai-check/1",
       # /sign stamps the directive as prepared, so it goes after the draft-only routes.
       "/sign/1", "/export/1", "/revoke/1", "/past/1"]
)
ROLES = ("button", "link", "checkbox", "radio", "switch", "tab", "slider",
         "textbox", "combobox", "menuitem")
# Buttons that reveal more of the same page. What they reveal is one tap away,
# not removed, so the walk taps each once and records it (Learn on phones
# shows a dozen cards, then "Show all (N)").
EXPANDERS = ("Show all",)

COLLECT_JS = """(roles) => {
  const out = new Set();
  const sel = roles.map(r => `[role="${r}"]`).join(',') + ',input,textarea';
  for (const el of document.querySelectorAll(sel)) {
    const role = el.getAttribute('role') || el.tagName.toLowerCase();
    let name = (el.getAttribute('aria-label') || el.textContent || '').trim();
    name = name.replace(/\\s+/g, ' ').slice(0, 90);
    if (name) out.add(role + ' | ' + name);
  }
  return [...out];
}"""


class _Handler(http.server.SimpleHTTPRequestHandler):
    def translate_path(self, path: str) -> str:
        path = path.split("?", 1)[0].split("#", 1)[0]
        if not path.startswith(BASE):
            return str(pathlib.Path(self.directory) / "__not_found__")
        return super().translate_path("/" + path[len(BASE):])

    def log_message(self, *args) -> None:
        pass


def serve(root: str) -> str:
    handler = functools.partial(_Handler, directory=str(pathlib.Path(root).resolve()))
    server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler)
    threading.Thread(target=server.serve_forever, daemon=True).start()
    return f"http://127.0.0.1:{server.server_address[1]}{BASE}"


def enable_semantics(page) -> None:
    page.evaluate("() => { const p = document.querySelector('flt-semantics-placeholder');"
                  " if (p) p.click(); }")
    page.wait_for_timeout(600)


def click_named(page, role: str, name: str, timeout=8000) -> bool:
    try:
        page.get_by_role(role, name=name).first.click(timeout=timeout)
        return True
    except Exception:
        return False


def pass_gates(page) -> None:
    # Disclaimer: tick the consent box, then Get started. Onboarding: Get started.
    for _ in range(3):
        url = page.url
        if "#/disclaimer" in url:
            page.get_by_role("checkbox").first.click()
            click_named(page, "button", "Get started")
        elif "#/onboarding" in url:
            click_named(page, "button", "Get started")
        else:
            return
        page.wait_for_timeout(1500)
        enable_semantics(page)


def collect_route(page) -> list[str]:
    seen: set[str] = set()
    stale = 0
    # Wheel down until 4 steps in a row add nothing (2 was too few: a photo
    # header or a long pull-quote is a stretch with no controls). 400 steps
    # is only a backstop — 30 stopped ~19,500px into a long page and the
    # baseline missed its last controls (code review, 2026-11-23).
    for _ in range(400):
        found = set(page.evaluate(COLLECT_JS, list(ROLES)))
        new = found - seen
        seen |= found
        stale = 0 if new else stale + 1
        if stale >= 4:
            break
        page.mouse.move(page.viewport_size["width"] * 0.6, page.viewport_size["height"] * 0.5)
        page.mouse.wheel(0, 650)
        page.wait_for_timeout(450)
    return sorted(seen)


TAB_JS = """() => {
  const a = document.activeElement;
  if (!a || a === document.body) return '(body)';
  const name = (a.getAttribute('aria-label') || a.textContent || '').trim().replace(/\\s+/g, ' ');
  return (a.getAttribute('role') || a.tagName.toLowerCase()) + ' | ' + name.slice(0, 60);
}"""

UNNAMED_JS = """() => [...document.querySelectorAll('[role="button"]')]
  .filter(e => !(e.getAttribute('aria-label') || e.textContent || '').trim()).length"""


def tab_order(page, stops: int = 15) -> list[str]:
    page.evaluate("() => { if (document.activeElement) document.activeElement.blur(); }")
    order = []
    for _ in range(stops):
        page.keyboard.press("Tab")
        page.wait_for_timeout(120)
        order.append(page.evaluate(TAB_JS))
    return order


def behind_expanders(page, controls: list[str]) -> dict[str, list[str]]:
    """Tap each expander once; record the controls it reveals."""
    out: dict[str, list[str]] = {}
    for c in controls:
        role, _, name = c.partition(" | ")
        if role != "button" or not name.startswith(EXPANDERS):
            continue
        # Back to the top (the walk ended at the bottom), then down until the
        # expander is on screen, so the tap lands on it.
        page.mouse.move(page.viewport_size["width"] * 0.6, page.viewport_size["height"] * 0.5)
        page.mouse.wheel(0, -200_000)
        page.wait_for_timeout(700)
        for _ in range(400):
            if c in page.evaluate(COLLECT_JS, list(ROLES)):
                break
            page.mouse.wheel(0, 650)
            page.wait_for_timeout(300)
        if click_named(page, "button", name, timeout=4000):
            page.wait_for_timeout(1200)
            enable_semantics(page)
            out[name] = sorted(set(collect_route(page)) - set(controls))
    return out


def route_record(page) -> dict:
    controls = collect_route(page)
    rec = {
        "title": page.title(),
        "controls": controls,
        "unnamed_buttons": page.evaluate(UNNAMED_JS),
        "tab": tab_order(page),
    }
    behind = behind_expanders(page, controls)
    if behind:
        rec["behind_tap"] = behind
    return rec


def inventory(url: str) -> dict:
    from playwright.sync_api import sync_playwright
    result: dict = {}
    with sync_playwright() as pw:
        browser = pw.chromium.launch()
        for vp_name, (w, h) in VIEWPORTS.items():
            page = browser.new_page(viewport={"width": w, "height": h})
            page.goto(url, wait_until="load")
            page.wait_for_selector("flt-glass-pane, flutter-view", timeout=90_000)
            page.wait_for_timeout(2500)
            enable_semantics(page)
            pass_gates(page)
            page.evaluate("() => { location.hash = '#/'; }")
            page.wait_for_timeout(1800)
            enable_semantics(page)
            if not click_named(page, "button", "Start now"):
                print(f"[{vp_name}] could not find 'Start now'; per-directive routes may be empty",
                      file=sys.stderr)
            page.wait_for_timeout(2000)
            # The start question (how to keep the work, 2026-11-18): keep
            # nothing outside the tab — no passphrase needed for a survey.
            enable_semantics(page)
            click_named(page, "button", "No, keep nothing", timeout=4000)
            page.wait_for_timeout(2000)
            routes: dict = {}
            for route in ROUTES:
                page.evaluate(f"() => {{ location.hash = '#{route}'; }}")
                page.wait_for_timeout(1800)
                enable_semantics(page)
                routes[route] = route_record(page)
                print(f"[{vp_name}] {route}: {len(routes[route]['controls'])} controls, "
                      f"title {routes[route]['title']!r}", flush=True)
            if vp_name == "phone":
                # Items that only exist after interaction: the bottom nav's More sheet.
                page.evaluate("() => { location.hash = '#/'; }")
                page.wait_for_timeout(1500)
                enable_semantics(page)
                if click_named(page, "button", "More"):
                    page.wait_for_timeout(1200)
                    routes["/" + MORE_SUFFIX] = route_record(page)
                    page.keyboard.press("Escape")
                # The wizard hides the bottom nav on phones; its step header's
                # More opens the same sheet WITH the primary destinations.
                page.evaluate("() => { location.hash = '#/wizard/1?step=0'; }")
                page.wait_for_timeout(1800)
                enable_semantics(page)
                if click_named(page, "button", "More"):
                    page.wait_for_timeout(1200)
                    routes["/wizard/1?step=0" + MORE_SUFFIX] = route_record(page)
                    page.keyboard.press("Escape")
            result[vp_name] = routes
            page.close()
        browser.close()
    return result


MORE_SUFFIX = " (More sheet open)"


def _more_reachable(after_routes: dict, route: str) -> set[str]:
    """Controls one tap away through the route's More sheet (every wizard
    step shares one step header, so they share the step-0 capture)."""
    key = route + MORE_SUFFIX
    if key not in after_routes and route.startswith("/wizard/"):
        key = "/wizard/1?step=0" + MORE_SUFFIX
    return set(_controls(after_routes.get(key, [])))


def _controls(rec) -> list[str]:
    # Older inventories stored a bare list per route.
    return rec if isinstance(rec, list) else rec.get("controls", [])


def _behind_tap(rec) -> dict[str, str]:
    """control -> the expander it sits behind ("Show all (117)")."""
    if not isinstance(rec, dict):
        return {}
    return {c: exp for exp, cs in rec.get("behind_tap", {}).items() for c in cs}


def _all_controls(rec) -> set[str]:
    return set(_controls(rec)) | set(_behind_tap(rec))


def pair_renames(gone: list[str], added: list[str]) -> tuple[list[tuple[str, str]], list[str]]:
    """Guess which missing controls were renamed: same role, a similar name
    (difflib ratio >= 0.6) or the same first 24 characters (a card whose
    preview text changed). Best pairs first; each new control pairs once."""
    def split(c: str) -> tuple[str, str]:
        role, _, name = c.partition(" | ")
        return role, name.lower()

    cands = []
    for g in gone:
        g_role, g_name = split(g)
        for a in added:
            a_role, a_name = split(a)
            if a_role != g_role:
                continue
            score = difflib.SequenceMatcher(None, g_name, a_name).ratio()
            if len(os.path.commonprefix([g_name, a_name])) >= 24:
                score = max(score, 0.95)
            if score >= 0.6:
                cands.append((score, g, a))
    pairs: list[tuple[str, str]] = []
    used_g: set[str] = set()
    used_a: set[str] = set()
    for _, g, a in sorted(cands, reverse=True):
        if g not in used_g and a not in used_a:
            pairs.append((g, a))
            used_g.add(g)
            used_a.add(a)
    return sorted(pairs), [g for g in gone if g not in used_g]


def diff(before_path: str, after_path: str) -> int:
    """Lists what changed so a person can explain it. "Nothing removed" is not
    "nothing changed": a rename, a move or a control now behind a tap is fine.
    Only an unmatched control can be a real loss, so only those fail."""
    before = json.load(open(before_path, encoding="utf-8"))
    after = json.load(open(after_path, encoding="utf-8"))
    n_renamed = n_tap = n_unmatched = 0
    for vp, routes in before.items():
        after_routes = after.get(vp, {})
        # Where each control exists after, for the "also on" hint.
        where: dict[str, list[str]] = {}
        for r, rec_after in after_routes.items():
            if not r.endswith(MORE_SUFFIX):
                for c in _all_controls(rec_after):
                    where.setdefault(c, []).append(r)
        for route, rec in routes.items():
            new = after_routes.get(route, {})
            now = _all_controls(new)
            gone = sorted(_all_controls(rec) - now)
            added = sorted(now - _all_controls(rec))
            more = _more_reachable(after_routes, route)
            tapped = _behind_tap(new)
            # Was on the page itself before, now one tap away on it.
            newly_behind = sorted(c for c in set(_controls(rec)) & set(tapped)
                                  if c not in set(_controls(new)))
            in_more = [g for g in gone if g in more]
            gone = [g for g in gone if g not in more]
            renamed, unmatched = pair_renames(gone, added)
            n_renamed += len(renamed)
            n_tap += len(in_more) + len(newly_behind)
            n_unmatched += len(unmatched)
            if in_more:
                print(f"\n[{vp}] {route}  ({len(in_more)} moved into its More sheet)")
                for g in in_more:
                    print(f"   > {g}")
            if newly_behind:
                exps = sorted({tapped[c] for c in newly_behind})
                print(f"\n[{vp}] {route}  ({len(newly_behind)} now one tap away, behind "
                      + ", ".join(f"'{e}'" for e in exps) + ")")
                for g in newly_behind[:5]:
                    print(f"   > {g}")
                if len(newly_behind) > 5:
                    print(f"   > ... and {len(newly_behind) - 5} more")
            if renamed:
                print(f"\n[{vp}] {route}  ({len(renamed)} renamed? check each pairing)")
                for g, a in renamed:
                    print(f"   ~ {g}")
                    print(f"     -> {a.partition(' | ')[2]}")
            if unmatched:
                print(f"\n[{vp}] {route}  ({len(unmatched)} not found on this page)")
                for g in unmatched:
                    others = [r for r in where.get(g, []) if r != route]
                    hint = ""
                    if others:
                        hint = "   (also on " + ", ".join(others[:3]) + (
                            f" +{len(others) - 3}" if len(others) > 3 else "") + ")"
                    print(f"   - {g}{hint}")
            if isinstance(rec, dict) and isinstance(new, dict):
                if rec.get("title") != new.get("title"):
                    print(f"[{vp}] {route}  title: {rec.get('title')!r} -> {new.get('title')!r}")
                if new.get("unnamed_buttons", 0) > rec.get("unnamed_buttons", 0):
                    print(f"[{vp}] {route}  unnamed buttons: "
                          f"{rec.get('unnamed_buttons')} -> {new.get('unnamed_buttons')}")
    print(f"\n{n_renamed} renamed? / {n_tap} moved behind a tap / "
          f"{n_unmatched} not found on their page.")
    print("Changes are fine; losing a control is not. Check each renamed? pairing; "
          "explain each not-found one (moved to another page, merged) or put it back.")
    return 0 if n_unmatched == 0 else 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    src = ap.add_mutually_exclusive_group()
    src.add_argument("--url", help="app URL ending in /MHAD/")
    src.add_argument("--build", help="local build/web folder to serve under /MHAD/")
    ap.add_argument("--out", help="write the inventory JSON here")
    ap.add_argument("--diff", nargs=2, metavar=("BEFORE", "AFTER"))
    a = ap.parse_args()
    if a.diff:
        return diff(*a.diff)
    if not (a.url or a.build) or not a.out:
        ap.error("give --url or --build, plus --out (or use --diff)")
    url = a.url or serve(a.build)
    data = inventory(url)
    pathlib.Path(a.out).write_text(json.dumps(data, indent=1, ensure_ascii=False), encoding="utf-8")
    print(f"wrote {a.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
