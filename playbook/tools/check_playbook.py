#!/usr/bin/env python3
"""Check that the playbook's examples, works and designs still compile.

Usage:
  python playbook/tools/check_playbook.py [--build]

This is the playbook's regression check. It does not judge music.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(Path(__file__).resolve().parent))

from mpl_report import (  # noqa: E402
    build_program,
    compile_program,
    observe_program,
    validate_design,
)
from melody_report import analyze as analyze_melody  # noqa: E402


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", action="store_true", help="also build each program")
    args = parser.parse_args(argv)

    programs = sorted((REPO / "playbook" / "examples").glob("*.mpl"))
    programs += sorted((REPO / "playbook" / "works").glob("*/*.mpl"))
    designs = sorted((REPO / "playbook" / "works").glob("*/02-design.json"))
    designs += [REPO / "playbook" / "templates" / "design.json"]

    failures = 0
    for program in programs:
        result = compile_program(program)
        rel = program.relative_to(REPO)
        if result["errors"]:
            failures += 1
            print(f"FAIL compile {rel}")
            for d in result["errors"][:5]:
                print(f"  {d.get('code')} line {d.get('line')}: {d.get('message')}")
            continue
        try:
            observe_program(program)
        except SystemExit as exc:
            failures += 1
            print(f"FAIL observe {rel}: {exc}")
            continue
        if args.build:
            built = build_program(program, REPO / "out" / "_playbook-check" / program.stem)
            if built["exit"] != 0:
                failures += 1
                print(f"FAIL build {rel}: {built['stderr'][:300]}")
                continue
        if "lead-sheet" in program.name or "hook-study" in program.name:
            melody = analyze_melody(program, "PianoLead")
            if melody["flags"]:
                failures += 1
                print(f"FAIL long-line {rel}")
                for flag in melody["flags"]:
                    print(f"  {flag}")
                continue
        print(f"ok   {rel}")

    for design in designs:
        program = design.parent / "piece.mpl"
        ok, issues, _ = validate_design(design, program if program.is_file() else None)
        rel = design.relative_to(REPO)
        if not ok:
            failures += 1
            print(f"FAIL design {rel}")
            for issue in issues:
                print(f"  {issue}")
        else:
            print(f"ok   {rel}")

    print(f"\n{failures} failure(s), {len(programs)} program(s), {len(designs)} design(s)")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
