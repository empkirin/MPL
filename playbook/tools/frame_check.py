#!/usr/bin/env python3
"""Check that a musical edit preserved its frame.

A frame is the set of identifiers and global musical facts that must not change during
a local edit: project tempo/meter/key, assets, lets, curves, processors, buses, tracks,
sections, clips and exports.

Usage:
  python playbook/tools/frame_check.py <baseline.mpl> <edited.mpl> [--allow A,B]
  python playbook/tools/frame_check.py ... --allow-global --json

Exit 1 if an identifier in the baseline disappeared without being allowed, or a global
fact changed without --allow-global. Added identifiers are reported as notes (they are
usually legitimate), not failures. This is a text/structure check, not a semantic diff.
"""

from __future__ import annotations

import argparse
import fnmatch
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from mpl_report import parse_source, strip_comments  # noqa: E402

TOP_LEVEL_KEYWORDS = {"asset", "let", "curve", "processor", "bus", "track", "fn"}


def read_source(path: Path) -> str:
    return strip_comments(path.read_text(encoding="utf-8-sig"))


def top_level_names(src: str) -> dict[str, str]:
    """Names declared at brace depth 0, ignoring locals inside functions."""
    out: dict[str, str] = {}
    i, depth = 0, 0
    in_str = False
    while i < len(src):
        c = src[i]
        if in_str:
            if c == "\\" and i + 1 < len(src):
                i += 2
                continue
            if c == '"':
                in_str = False
            i += 1
            continue
        if c == '"':
            in_str = True
            i += 1
            continue
        if c == "{":
            depth += 1
            i += 1
            continue
        if c == "}":
            depth = max(0, depth - 1)
            i += 1
            continue
        if depth == 0 and (c.isalpha() or c == "_"):
            j = i
            while j < len(src) and (src[j].isalnum() or src[j] == "_"):
                j += 1
            word = src[i:j]
            if word in TOP_LEVEL_KEYWORDS:
                k = j
                while k < len(src) and src[k].isspace():
                    k += 1
                m = k
                while m < len(src) and (src[m].isalnum() or src[m] == "_"):
                    m += 1
                if m > k:
                    name = src[k:m]
                    out[f"{word}:{name}"] = name
            i = j
            continue
        i += 1
    return out


def identifiers(path: Path) -> dict[str, str]:
    src = read_source(path)
    parsed = parse_source(path)
    ids: dict[str, str] = top_level_names(src)
    for sec in parsed["sections"]:
        ids[f"section:{sec['name']}"] = sec["name"]
        for clip in sec["clips"]:
            key = clip["name"] or clip["play"] or "?"
            ids[f"clip:{sec['name']}/{clip['track']}/{key}"] = key
    for export in re.finditer(r"\bexport\s+\w+\s*\(\s*\"([^\"]*)\"\s*\)", src):
        ids[f"export:{export.group(1)}"] = export.group(1)
    return ids


def globals_of(path: Path) -> dict:
    p = parse_source(path)["project"]
    return {"tempo": p.get("tempo"), "meter": p.get("meter"), "key": p.get("key")}


def allowed(name: str, patterns: list[str]) -> bool:
    short = name.split(":", 1)[-1]
    return any(fnmatch.fnmatch(name, p) or fnmatch.fnmatch(short, p) for p in patterns)


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("baseline")
    parser.add_argument("edited")
    parser.add_argument("--allow", default="", help="comma-separated identifiers/globs allowed to disappear")
    parser.add_argument("--allow-global", action="store_true", help="allow tempo/meter/key changes")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args(argv)

    base = Path(args.baseline).resolve()
    edited = Path(args.edited).resolve()
    for p in (base, edited):
        if not p.is_file():
            raise SystemExit(f"not found: {p}")
    patterns = [p.strip() for p in args.allow.split(",") if p.strip()]

    before = identifiers(base)
    after = identifiers(edited)
    removed = sorted(set(before) - set(after))
    added = sorted(set(after) - set(before))
    failed_removed = [k for k in removed if not allowed(k, patterns)]
    allowed_removed = [k for k in removed if allowed(k, patterns)]

    gb, ga = globals_of(base), globals_of(edited)
    global_changes = {k: (gb[k], ga[k]) for k in gb if gb[k] != ga[k]}
    if args.allow_global:
        global_fail = {}
    else:
        global_fail = global_changes

    result = {
        "baseline": str(base),
        "edited": str(edited),
        "ok": not failed_removed and not global_fail,
        "removed": removed,
        "added": added,
        "allowedRemoved": allowed_removed,
        "globalChanges": global_changes,
        "allowedGlobal": args.allow_global,
    }

    if args.json:
        print(json.dumps(result, indent=2))
    else:
        print(f"frame: {'PASS' if result['ok'] else 'FAIL'}")
        print(f"  baseline: {base}")
        print(f"  edited:   {edited}")
        if failed_removed:
            print("  removed without permission:")
            for k in failed_removed:
                print(f"    - {k}")
        if allowed_removed:
            print("  removed with permission:")
            for k in allowed_removed:
                print(f"    - {k}")
        if global_fail:
            print("  global changes without --allow-global:")
            for k, (a, b) in global_fail.items():
                print(f"    - {k}: {a} -> {b}")
        if global_changes and args.allow_global:
            print("  global changes allowed:")
            for k, (a, b) in global_changes.items():
                print(f"    - {k}: {a} -> {b}")
        if added:
            print("  added identifiers (usually fine):")
            for k in added:
                print(f"    + {k}")
        if not removed and not global_changes:
            print("  no identifier or global change")
    return 0 if result["ok"] else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
