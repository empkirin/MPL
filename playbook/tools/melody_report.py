#!/usr/bin/env python3
"""Long-form melody report: repetition, breath, phrases and range for one track.

Usage:
  python playbook/tools/melody_report.py <program.mpl> [--track PianoLead] [--json]

This is the missing counterweight to mpl_report's derivation/density view. It detects
the failure mode where a lead is a short cell tiled for the whole piece: repeated
2/4/8-bar blocks, no rests, and no phrase boundaries.

It does not judge whether the melody is good. It makes the long-line facts visible.
"""

from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from mpl_report import (  # noqa: E402
    midi_name,
    observe_program,
    parse_source,
    track_events_from_obs,
)

MIDI_NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]


def fr(value) -> Fraction:
    return Fraction(str(value))


def block_fingerprint(events: list[dict], start: Fraction, length: Fraction) -> tuple:
    subset = [
        e for e in events
        if start <= fr(e["onset"]) < start + length
    ]
    if not subset:
        return ()
    subset.sort(key=lambda e: (fr(e["onset"]), int(e["midi"])))
    base = int(subset[0]["midi"])
    return tuple(
        (
            round(float(fr(e["onset"]) - start) * 16),
            int(e["midi"]) - base,
            round(float(fr(e["duration"])) * 16),
        )
        for e in subset
    )


def blocks(events: list[dict], bars: int, length: int) -> list[dict]:
    out = []
    for i in range(0, bars, length):
        fp = block_fingerprint(events, Fraction(i), Fraction(length))
        out.append({"startBar": i + 1, "endBar": min(i + length, bars),
                    "notes": len(fp), "fingerprint": fp})
    return out


def summarize_blocks(rows: list[dict], label: str) -> dict:
    fps = [r["fingerprint"] for r in rows if r["fingerprint"]]
    counts = Counter(fps)
    max_repeat = max(counts.values(), default=0)
    repeated = []
    for fp, count in counts.most_common():
        if count < 2:
            continue
        where = [r["startBar"] for r in rows if r["fingerprint"] == fp]
        repeated.append({"count": count, "bars": where, "notes": len(fp)})
    # Longest run of the same fingerprint in consecutive blocks.
    run = best = 0
    prev = None
    for fp in fps:
        if fp == prev:
            run += 1
        else:
            run = 1
            prev = fp
        best = max(best, run)
    return {
        "label": label,
        "blocks": len(fps),
        "unique": len(counts),
        "maxRepeat": max_repeat,
        "longestRun": best,
        "repeated": repeated[:8],
    }


def phrase_rows(events: list[dict], threshold: Fraction) -> list[dict]:
    ev = sorted(events, key=lambda e: (fr(e["onset"]), int(e["midi"])))
    phrases = []
    current = []
    for e in ev:
        if current:
            prev = current[-1]
            gap = fr(e["onset"]) - (fr(prev["onset"]) + fr(prev["duration"]))
            if gap >= threshold:
                phrases.append(current)
                current = []
        current.append(e)
    if current:
        phrases.append(current)
    rows = []
    for i, ph in enumerate(phrases, 1):
        start = fr(ph[0]["onset"])
        end = max(fr(e["onset"]) + fr(e["duration"]) for e in ph)
        rows.append({
            "index": i,
            "start": str(start),
            "end": str(end),
            "bars": round(float(end - start), 2),
            "notes": len(ph),
            "first": ph[0].get("pitch", midi_name(int(ph[0]["midi"]))),
            "last": ph[-1].get("pitch", midi_name(int(ph[-1]["midi"]))),
            "lastMidi": int(ph[-1]["midi"]),
        })
    return rows


def analyze(program: Path, track_name: str | None) -> dict:
    src = parse_source(program)
    observed = observe_program(program)
    events_by_track = track_events_from_obs(observed["obs"])
    if not events_by_track:
        raise SystemExit("no track_symbolic_events; compile the program first")
    if track_name:
        if track_name not in events_by_track:
            raise SystemExit(f"track '{track_name}' not found; available: {', '.join(events_by_track)}")
        name = track_name
    else:
        name = max(events_by_track, key=lambda k: len(events_by_track[k]))
    events = events_by_track[name]
    extent = observed["obs"].get("content_extent") or observed["obs"].get("logical_extent") or "0"
    bars = int(fr(extent))
    if not events:
        raise SystemExit(f"track '{name}' has no events")

    rows2 = blocks(events, bars, 2)
    rows4 = blocks(events, bars, 4)
    rows8 = blocks(events, bars, 8)
    rests = []
    ev = sorted(events, key=lambda e: (fr(e["onset"]), int(e["midi"])))
    for a, b in zip(ev, ev[1:]):
        gap = fr(b["onset"]) - (fr(a["onset"]) + fr(a["duration"]))
        if gap >= Fraction(1, 4):
            rests.append({"at": str(fr(a["onset"]) + fr(a["duration"])), "gap": str(gap)})
    phrases = phrase_rows(events, Fraction(1, 2))
    pitch_range = max(int(e["midi"]) for e in events) - min(int(e["midi"]) for e in events)
    intervals = []
    for a, b in zip(ev, ev[1:]):
        if fr(b["onset"]) != fr(a["onset"]):
            intervals.append(int(b["midi"]) - int(a["midi"]))
    repeated_notes = sum(1 for i in intervals if i == 0)
    steps = sum(1 for i in intervals if 0 < abs(i) <= 2)
    leaps = sum(1 for i in intervals if abs(i) >= 5)

    counts2 = Counter(r["fingerprint"] for r in rows2 if r["fingerprint"])
    hook_max = counts2.most_common(1)[0][1] if counts2 else 0
    hook_variants = len(counts2)
    hook_bars = [r["startBar"] for r in rows2 if r["fingerprint"] == counts2.most_common(1)[0][0]] if counts2 else []
    observations = []
    if bars >= 32 and hook_max < 3:
        observations.append(f"no 2-bar cell recurs 3 times; there may be no hook (most common: {hook_max}x)")
    if hook_max >= 3:
        observations.append(f"hook recurs {hook_max}x in {len(rows2)} two-bar blocks, with {hook_variants} variant(s)")

    flags = []
    if rows8 and len(rows8) >= 2:
        unique_ratio = len({r["fingerprint"] for r in rows8 if r["fingerprint"]}) / max(1, len(rows8))
        if unique_ratio < 0.6:
            flags.append(f"only {round(unique_ratio * 100)}% of 8-bar blocks are distinct")
    if bars >= 32 and hook_max < 3:
        flags.append(f"no 2-bar cell recurs 3 times ({hook_max}x); the lead may be hookless")
    if len(rests) < max(2, bars // 16):
        flags.append(f"only {len(rests)} rest(s) of at least 1/4 whole note in {bars} bars")
    if bars >= 32 and len(phrases) < 4:
        flags.append(f"only {len(phrases)} phrase(s) separated by a 1/2 rest")
    if pitch_range > 36:
        flags.append(f"range is {pitch_range} semitones")

    return {
        "program": str(program),
        "track": name,
        "bars": bars,
        "notes": len(events),
        "range": pitch_range,
        "low": midi_name(min(int(e["midi"]) for e in events)),
        "high": midi_name(max(int(e["midi"]) for e in events)),
        "intervalProfile": {
            "steps": steps,
            "leaps": leaps,
            "repeated": repeated_notes,
            "maxLeap": max((abs(i) for i in intervals), default=0),
        },
        "rests": rests,
        "phrases": phrases,
        "blocks2": summarize_blocks(rows2, "2-bar"),
        "blocks4": summarize_blocks(rows4, "4-bar"),
        "blocks8": summarize_blocks(rows8, "8-bar"),
        "hook": {"maxRepeat": hook_max, "variants": hook_variants, "bars": hook_bars},
        "observations": observations,
        "flags": flags,
        "key": src["project"].get("key"),
    }


def render(data: dict) -> str:
    lines = [
        f"# Melody report - {Path(data['program']).name} / {data['track']}",
        "",
        f"**{data['bars']} bars, {data['notes']} notes, range {data['low']}-{data['high']} "
        f"({data['range']} semitones), key {data['key']}**",
        "",
        "## Interval profile",
        "",
        f"- steps (1-2 semitones): {data['intervalProfile']['steps']}",
        f"- leaps (>= 5 semitones): {data['intervalProfile']['leaps']}",
        f"- repeated notes: {data['intervalProfile']['repeated']}",
        f"- max leap: {data['intervalProfile']['maxLeap']}",
        "",
        "## Repetition",
        "",
        "| block | blocks | unique | max repeat | longest run |",
        "| --- | ---: | ---: | ---: | ---: |",
    ]
    for key in ("blocks2", "blocks4", "blocks8"):
        b = data[key]
        lines.append(f"| {b['label']} | {b['blocks']} | {b['unique']} | {b['maxRepeat']} | {b['longestRun']} |")
    lines.append("")
    for key in ("blocks2", "blocks4", "blocks8"):
        b = data[key]
        if b["repeated"]:
            lines.append(f"Repeated {b['label']} blocks:")
            for r in b["repeated"][:4]:
                lines.append(f"- {r['count']}x at bars {', '.join(str(x) for x in r['bars'])}")
            lines.append("")

    lines += ["## Hook", "",
              f"- most common 2-bar cell: {data['hook']['maxRepeat']}x, "
              f"with {data['hook']['variants']} variant(s) across {data['blocks2']['blocks']} blocks",
              f"- occurrences at bars: {', '.join(str(x) for x in data['hook']['bars'][:16])}", ""]

    lines += ["## Breath and phrases", "", f"- rests >= 1/4 whole note: {len(data['rests'])}"]
    for r in data["rests"][:12]:
        lines.append(f"  - at {r['at']}, gap {r['gap']}")
    lines += ["", "| # | start | end | bars | notes | first | last |", "| ---: | ---: | ---: | ---: | ---: | --- | --- |"]
    for p in data["phrases"]:
        lines.append(f"| {p['index']} | {p['start']} | {p['end']} | {p['bars']} | {p['notes']} | {p['first']} | {p['last']} |")
    lines.append("")
    lines += ["## Signals", ""]
    signal_lines = [f"- **warn**: {f}" for f in data["flags"]]
    signal_lines += [f"- **note**: {n}" for n in data["observations"]]
    lines += signal_lines or ["- none"]
    lines += ["", "A long melody needs distinct 8-bar blocks, phrase-ending rests, and a range that is used deliberately. These are facts, not a quality score."]
    return "\n".join(lines)


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("program")
    parser.add_argument("--track")
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args(argv)
    data = analyze(Path(args.program).resolve(), args.track)
    print(json.dumps(data, indent=2) if args.json else render(data))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
