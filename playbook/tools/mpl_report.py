#!/usr/bin/env python3
"""MPL creation report: compile a program, read its symbolic output, and print
a compact digest for a composing agent or a human reviewer.

This tool does not judge musical quality. It exposes the facts a critic needs:
form, material reuse, pitch/rhythm statistics, arrangement density, harmony,
production settings and a few explicit signals. Flags are questions, not grades.

Usage:
  python playbook/tools/mpl_report.py report <program.mpl> [--build] [--json]
  python playbook/tools/mpl_report.py design <design.json> [--program <program.mpl>]

Artifacts from --build go to out/_report/<name>/ by default (gitignored).
No third-party dependencies.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
MIDI_NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]


# ---------------------------------------------------------------------------
# process helpers
# ---------------------------------------------------------------------------

def find_binary(name: str) -> Path:
    env = os.environ.get("MPLC") if name.startswith("mplc") else None
    if env:
        p = Path(env)
        if name.startswith("mplc") and p.is_file():
            return p.resolve()
    names = [name]
    if os.name == "nt" and not name.endswith(".exe"):
        names.append(name + ".exe")
    candidates = [
        REPO / "build" / cfg / n
        for cfg in ("Release", "Debug")
        for n in names
    ] + [
        REPO / "build-core-only" / cfg / n
        for cfg in ("Release", "Debug")
        for n in names
    ] + [
        REPO / "build-dist" / "Release" / n for n in names
    ]
    for c in candidates:
        if c.is_file():
            return c
    found = shutil.which(name)
    if found:
        return Path(found)
    raise SystemExit(f"could not find {name}; build it or set MPLC/MPL_LAB")


def run(cmd: list[str], cwd: Path | None = None) -> tuple[int, str, str]:
    proc = subprocess.run(
        cmd,
        cwd=str(cwd or REPO),
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
    )
    return proc.returncode, proc.stdout, proc.stderr


def load_json(text: str, what: str):
    text = text.strip().lstrip("\ufeff")
    if not text:
        return None
    try:
        return json.loads(text)
    except json.JSONDecodeError as exc:
        raise SystemExit(f"could not parse {what} as JSON: {exc}") from exc


# ---------------------------------------------------------------------------
# source structure
# ---------------------------------------------------------------------------

def strip_comments(src: str) -> str:
    out: list[str] = []
    i, n = 0, len(src)
    in_str = in_line = in_block = False
    while i < n:
        c = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if in_line:
            if c == "\n":
                in_line = False
                out.append(c)
            i += 1
            continue
        if in_block:
            if c == "*" and nxt == "/":
                in_block = False
                i += 2
            else:
                i += 1
            continue
        if in_str:
            out.append(c)
            if c == "\\" and i + 1 < n:
                out.append(src[i + 1])
                i += 2
                continue
            if c == '"':
                in_str = False
            i += 1
            continue
        if c == "/" and nxt == "/":
            in_line = True
            i += 2
            continue
        if c == "/" and nxt == "*":
            in_block = True
            i += 2
            continue
        if c == '"':
            in_str = True
        out.append(c)
        i += 1
    return "".join(out)


def find_block(src: str, open_index: int) -> tuple[str, int]:
    """Return (body, index after the matching close brace)."""
    depth = 0
    i = open_index
    while i < len(src):
        c = src[i]
        if c == '"':
            i += 1
            while i < len(src):
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == '"':
                    break
                i += 1
        elif c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                return src[open_index + 1:i], i + 1
        i += 1
    return src[open_index + 1:], len(src)


def parse_number(text: str) -> Fraction:
    text = text.strip()
    if not text:
        return Fraction(0)
    if " " in text:
        whole, rest = text.split(" ", 1)
        return Fraction(int(whole)) + Fraction(rest)
    return Fraction(text)


def parse_duration(text: str, meter: Fraction) -> Fraction:
    """Duration text -> whole notes. meter is whole notes per bar."""
    text = text.strip()
    m = re.match(r"(-?[0-9]+(?:\.[0-9]+)?)\s*(whole|bars|bar|beats|beat)?", text)
    if not m:
        return Fraction(0)
    value = Fraction(m.group(1))
    unit = m.group(2) or "whole"
    if unit.startswith("bar"):
        return value * meter
    if unit.startswith("beat"):
        return value / 4
    return value


def parse_meter(text: str) -> Fraction:
    num, den = text.split("/")
    return Fraction(int(num), int(den))


def parse_source(path: Path) -> dict:
    raw = path.read_text(encoding="utf-8-sig")
    src = strip_comments(raw)
    out: dict = {
        "project": {"name": "", "tempo": None, "meter": None, "key": None},
        "sections": [],
        "arrangement": [],
        "assets": [],
        "tracks": [],
        "clips": 0,
    }

    m = re.search(r"\bproject\s+([A-Za-z_]\w*)?\s*\{", src)
    if m:
        out["project"]["name"] = m.group(1) or ""
        body, _ = find_block(src, m.end() - 1)
        tm = re.search(r"tempo\s*=\s*([0-9.]+)\s*bpm", body)
        mm = re.search(r"meter\s*=\s*(\d+\s*/\s*\d+)", body)
        km = re.search(r"key\s*=\s*([A-G][#b]?)\s+(major|minor)", body)
        out["project"]["tempo"] = float(tm.group(1)) if tm else None
        out["project"]["meter"] = re.sub(r"\s+", "", mm.group(1)) if mm else None
        out["project"]["key"] = f"{km.group(1)} {km.group(2)}" if km else None

    for m in re.finditer(r"\basset\s+([A-Za-z_]\w*)\s*=\s*(instrument|sample)\s*\(\s*\"([^\"]*)\"\s*\)\s*;", src):
        out["assets"].append({"name": m.group(1), "kind": m.group(2), "preset": m.group(3)})

    for m in re.finditer(r"\btrack\s+([A-Za-z_]\w*)\s*\{", src):
        body, _ = find_block(src, m.end() - 1)
        am = re.search(r"asset\s*=\s*([A-Za-z_]\w*)", body)
        rm = re.search(r"role\s*=\s*([A-Za-z_]\w*)", body)
        out["tracks"].append({
            "name": m.group(1),
            "asset": am.group(1) if am else "",
            "role": rm.group(1) if rm else "",
        })

    # sections, in declaration order
    for m in re.finditer(r"\bsection\s+([A-Za-z_]\w*)\s*\(([^)]*)\)", src):
        header_start = m.end()
        brace = src.find("{", header_start)
        if brace < 0:
            continue
        header = src[header_start:brace]
        body, _ = find_block(src, brace)
        sm = re.search(r"meter\s+(\d+\s*/\s*\d+)", header)
        gm = re.search(r"grouping\s+([0-9+\s]+)", header)
        clips = []
        for cm in re.finditer(
            r"\bclip\s+([A-Za-z_]\w*)\s*(?:\"([^\"]*)\")?\s*(?:at\s+([^{};]+?))?\s*\{([^{}]*)\}",
            body,
            re.S,
        ):
            play = re.search(r"\bplay\s+([^;]+);", cm.group(4))
            clips.append({
                "track": cm.group(1),
                "name": cm.group(2) or "",
                "at": (cm.group(3) or "").strip(),
                "play": (play.group(1).strip() if play else ""),
            })
        out["sections"].append({
            "name": m.group(1),
            "bars_text": m.group(2).strip(),
            "meter": re.sub(r"\s+", "", sm.group(1)) if sm else (out["project"]["meter"] or "4/4"),
            "grouping": re.sub(r"\s+", "", gm.group(1)) if gm else "",
            "clips": clips,
        })
        out["clips"] += len(clips)

    am = re.search(r"\barrangement\s*\{", src)
    if am:
        body, _ = find_block(src, am.end() - 1)
        out["arrangement"] = re.findall(r"\bplay\s+([A-Za-z_]\w*)\s*;", body)

    return out


# ---------------------------------------------------------------------------
# compiler / lab
# ---------------------------------------------------------------------------

def compile_program(program: Path) -> dict:
    mplc = find_binary("mplc")
    code, out, err = run([str(mplc), "check", str(program), "--json"])
    diags = load_json(out, "mplc diagnostics") or []
    if not isinstance(diags, list):
        diags = []
    errors = [d for d in diags if str(d.get("severity", "")).lower() == "error"]
    warnings = [d for d in diags if str(d.get("severity", "")).lower() != "error"]
    return {
        "exit": code,
        "mplc": str(mplc),
        "diagnostics": diags,
        "errors": errors,
        "warnings": warnings,
        "stderr": err.strip(),
    }


def observe_program(program: Path) -> dict:
    lab = find_binary("mpl_lab")
    code, out, err = run([str(lab), "observe", str(program)])
    data = load_json(out, "mpl_lab observe")
    if code != 0 or not isinstance(data, dict):
        raise SystemExit(f"mpl_lab observe failed ({code}): {err.strip() or out.strip()[:400]}")
    obs = {}
    for item in data.get("observations", []):
        name = item.get("name", "")
        if item.get("available") and item.get("value") is not None:
            try:
                obs[name] = json.loads(item["value"])
            except (TypeError, json.JSONDecodeError):
                obs[name] = item["value"]
        else:
            obs[name] = None
    return {"raw": data, "obs": obs, "lab": str(lab)}


def build_program(program: Path, outdir: Path) -> dict:
    mplc = find_binary("mplc")
    outdir.mkdir(parents=True, exist_ok=True)
    code, out, err = run([str(mplc), "build", str(program), "-o", str(outdir), "--quiet"])
    result = {"exit": code, "outdir": str(outdir), "stdout": out.strip(), "stderr": err.strip()}
    for kind in ("production", "music"):
        hits = sorted(outdir.glob(f"*.{kind}.ir"))
        result[kind] = str(hits[0]) if hits else None
    wavs = sorted(outdir.glob("*.wav"))
    result["wav"] = str(wavs[0]) if wavs else None
    return result


def analyze_audio(wav: Path) -> dict | None:
    if not wav or not wav.is_file():
        return None
    mplc = find_binary("mplc")
    code, out, err = run([str(mplc), "analyze", str(wav), "--json"])
    data = load_json(out, "mplc analyze")
    if code != 0 or not isinstance(data, dict):
        return None
    return data


# ---------------------------------------------------------------------------
# musical statistics
# ---------------------------------------------------------------------------

def midi_name(midi: int) -> str:
    if 0 <= midi <= 127:
        return f"{MIDI_NAMES[midi % 12]}{midi // 12 - 1}"
    return str(midi)


def pitch_stats(midis: list[int]) -> dict:
    if not midis:
        return {"n": 0, "low": None, "high": None, "range": 0}
    return {
        "n": len(midis),
        "low": midi_name(min(midis)),
        "high": midi_name(max(midis)),
        "range": max(midis) - min(midis),
        "lowMidi": min(midis),
        "highMidi": max(midis),
    }


def interval_stats(events: list[dict]) -> dict:
    """Monophonic assumptions: events sorted by onset, overlaps are still counted."""
    if len(events) < 2:
        return {"intervals": 0, "stepwise": 0, "leaps": 0, "repeated": 0,
                "ascending": 0, "maxLeap": 0, "meanAbs": 0}
    ev = sorted(events, key=lambda e: (Fraction(e["onset"]), e.get("midi", 0)))
    intervals = []
    for a, b in zip(ev, ev[1:]):
        intervals.append(int(b["midi"]) - int(a["midi"]))
    non_zero = [i for i in intervals if i != 0]
    return {
        "intervals": len(intervals),
        "stepwise": sum(1 for i in intervals if 0 < abs(i) <= 2),
        "leaps": sum(1 for i in intervals if abs(i) >= 5),
        "repeated": sum(1 for i in intervals if i == 0),
        "ascending": sum(1 for i in intervals if i > 0),
        "maxLeap": max((abs(i) for i in intervals), default=0),
        "meanAbs": round(sum(abs(i) for i in non_zero) / len(non_zero), 2) if non_zero else 0,
    }


def velocity_stats(events: list[dict]) -> dict:
    vels = [int(e.get("velocity", 0)) for e in events]
    if not vels:
        return {"mean": 0, "min": 0, "max": 0, "range": 0}
    return {
        "mean": round(sum(vels) / len(vels), 1),
        "min": min(vels),
        "max": max(vels),
        "range": max(vels) - min(vels),
    }


def duration_counts(events: list[dict]) -> Counter:
    return Counter(str(e.get("duration", "")) for e in events)


def meter_segments(production: dict | None, project_meter: str, total: Fraction) -> list[tuple[Fraction, Fraction, str]]:
    """Return [(bar_start, bar_end, meter)] in whole notes, covering [0,total)."""
    total = max(total, Fraction(0))
    if production and production.get("meterMap"):
        raw = production["meterMap"]
        points = []
        for item in raw:
            at = parse_number(str(item.get("atWholeNotes", "0")))
            meter = str(item.get("meter", project_meter))
            points.append((at, meter))
        points.sort()
    else:
        points = [(Fraction(0), project_meter)]
    bars: list[tuple[Fraction, Fraction, str]] = []
    for idx, (start, meter) in enumerate(points):
        end = points[idx + 1][0] if idx + 1 < len(points) else total
        if end <= start:
            continue
        bar_len = parse_meter(meter)
        pos = start
        while pos < end:
            nxt = pos + bar_len
            if nxt > end and bars:
                # A meter change mid-bar: close the segment at the change point.
                bars.append((pos, end, meter))
                break
            bars.append((pos, nxt, meter))
            pos = nxt
            if pos >= total:
                break
        if start >= total:
            break
    return [(a, b, m) for a, b, m in bars if a < total]


def object_graph(music: dict | None) -> dict:
    if not music or not isinstance(music.get("objects"), list):
        return {"objects": 0, "literals": 0, "derived": 0, "maxDepth": 0, "ops": {},
                "labels": {}, "edges": []}
    objs = {int(o["id"]): o for o in music["objects"] if "id" in o}
    memo: dict[int, int] = {}

    def depth(i: int, seen: set[int]) -> int:
        if i in memo:
            return memo[i]
        if i in seen:
            return 0
        seen.add(i)
        inputs = objs.get(i, {}).get("inputs", []) or []
        d = 0 if not inputs else 1 + max(depth(int(x), seen) for x in inputs)
        memo[i] = d
        return d

    labels = {}
    edges = []
    for i, o in objs.items():
        if o.get("label"):
            value = o.get("value") or {}
            labels[o["label"]] = {
                "id": i,
                "kind": o.get("kind", ""),
                "notes": value.get("noteCount", 0),
                "duration": value.get("duration", ""),
                "inputs": o.get("inputs", []) or [],
            }
        if o.get("inputs"):
            edges.append({
                "label": o.get("label", ""),
                "id": i,
                "kind": o.get("kind", ""),
                "inputs": [
                    (objs.get(int(x), {}).get("label") or f"#{x}")
                    for x in o["inputs"]
                ],
            })
    return {
        "objects": len(objs),
        "literals": sum(1 for o in objs.values() if o.get("kind") == "literal"),
        "derived": sum(1 for o in objs.values() if o.get("kind") != "literal"),
        "maxDepth": max((depth(i, set()) for i in objs), default=0),
        "ops": dict(Counter(o.get("kind", "") for o in objs.values() if o.get("kind") != "literal")),
        "labels": labels,
        "edges": edges,
    }


def track_events_from_obs(obs: dict) -> dict[str, list[dict]]:
    tracks = {}
    raw = obs.get("track_symbolic_events")
    if isinstance(raw, list):
        for item in raw:
            tracks[str(item.get("track", ""))] = item.get("events", []) or []
    return tracks


def clip_rows(production: dict | None) -> list[dict]:
    rows = []
    if not production:
        return rows
    for track in production.get("tracks", []):
        for clip in track.get("clips", []):
            start = parse_number(str(clip.get("startWholeNotes", "0")))
            dur = parse_number(str(clip.get("durationWholeNotes", "0")))
            notes = clip.get("notes", []) or []
            rows.append({
                "track": track.get("name", ""),
                "name": clip.get("name", ""),
                "sourceLabel": clip.get("sourceLabel", ""),
                "start": start,
                "end": start + dur,
                "duration": dur,
                "notes": notes,
                "noteCount": len(notes),
                "instrument": track.get("instrument", ""),
                "role": track.get("role", ""),
            })
    return rows


def note_pitch_stats(notes: list[dict]) -> dict:
    midis = [int(n["midi"]) for n in notes if "midi" in n]
    return pitch_stats(midis)


def arrangement_density(clips: list[dict], bars: list[tuple[Fraction, Fraction, str]]) -> dict:
    counts = []
    track_sets = []
    for start, end, _ in bars:
        n = 0
        active = set()
        for c in clips:
            if c["end"] <= start or c["start"] >= end:
                continue
            active.add(c["track"])
            for note in c["notes"]:
                off = parse_number(str(note.get("offsetWholeNotes", "0")))
                pos = c["start"] + off
                if start <= pos < end:
                    n += 1
        counts.append(n)
        track_sets.append(active)
    return {"counts": counts, "activeTracks": [len(s) for s in track_sets]}


def sparkline(values: list[int], width: int | None = None) -> str:
    if not values:
        return ""
    chars = " .:-=+*#%@"
    hi = max(values) or 1
    if width and len(values) > width:
        step = len(values) / width
        values = [max(values[int(i * step):max(int(i * step) + 1, int((i + 1) * step))] or [0])
                  for i in range(width)]
    return "".join(chars[min(len(chars) - 1, int(round(v / hi * (len(chars) - 1))))] for v in values)


def section_ranges(source: dict) -> list[dict]:
    project_meter = parse_meter(source["project"]["meter"] or "4/4")
    order = source["arrangement"] or [s["name"] for s in source["sections"]]
    by_name = {s["name"]: s for s in source["sections"]}
    pos = Fraction(0)
    out = []
    for name in order:
        sec = by_name.get(name)
        if not sec:
            continue
        meter = parse_meter(sec["meter"] or source["project"]["meter"] or "4/4")
        dur = parse_duration(sec["bars_text"], meter)
        out.append({"name": name, "start": pos, "end": pos + dur, "duration": dur,
                    "meter": sec["meter"], "bars": sec["bars_text"], "clips": sec["clips"]})
        pos += dur
    return out


# ---------------------------------------------------------------------------
# report assembly
# ---------------------------------------------------------------------------

def assemble(program: Path, build: bool, outdir: Path | None) -> dict:
    compiled = compile_program(program)
    if compiled["errors"]:
        return {"program": str(program), "compiled": compiled, "ok": False}
    observed = observe_program(program)
    obs = observed["obs"]
    source = parse_source(program)

    build_result = None
    production = music = None
    wav = None
    if build:
        target = outdir or (REPO / "out" / "_report" / program.stem)
        build_result = build_program(program, target)
        if build_result.get("production"):
            production = json.loads(Path(build_result["production"]).read_text(encoding="utf-8"))
        if build_result.get("music"):
            music = json.loads(Path(build_result["music"]).read_text(encoding="utf-8"))
        wav = Path(build_result["wav"]) if build_result.get("wav") else None

    total = Fraction(0)
    if production:
        total = parse_number(str(production.get("totalDurationWholeNotes", "0")))
    if total <= 0:
        extent = obs.get("content_extent") or obs.get("logical_extent") or "0"
        total = parse_number(str(extent))
    bars = meter_segments(production, source["project"]["meter"] or "4/4", total)
    clips = clip_rows(production)

    track_events = track_events_from_obs(obs)
    track_meta = {}
    if production:
        for t in production.get("tracks", []):
            track_meta[t.get("name", "")] = {
                "instrument": t.get("instrument", ""),
                "role": t.get("role", ""),
                "gainDb": t.get("gainDb", 0),
                "pan": t.get("pan", 0),
                "clips": len(t.get("clips", [])),
            }
    for t in source["tracks"]:
        track_meta.setdefault(t["name"], {"instrument": t["asset"], "role": t["role"],
                                          "gainDb": 0, "pan": 0, "clips": 0})

    track_digest = []
    for name, events in track_events.items():
        midis = [int(e.get("midi", 0)) for e in events]
        ps = pitch_stats(midis)
        vs = velocity_stats(events)
        dc = duration_counts(events)
        meta = track_meta.get(name, {})
        track_digest.append({
            "name": name,
            "role": meta.get("role", ""),
            "instrument": meta.get("instrument", ""),
            "notes": len(events),
            "low": ps["low"],
            "high": ps["high"],
            "range": ps["range"],
            "velocityMean": vs["mean"],
            "velocityRange": vs["range"],
            "distinctDurations": len(dc),
            "durations": dict(dc.most_common(6)),
            "intervals": interval_stats(events),
        })

    fragments = obs.get("fragment_range") or []
    if isinstance(fragments, list):
        pass
    harmony = obs.get("harmonic_timeline") or []
    if not isinstance(harmony, list):
        harmony = []

    graph = object_graph(music)
    density = arrangement_density(clips, bars) if clips else {"counts": [], "activeTracks": []}

    # section note counts from built clips
    sections = section_ranges(source)
    for sec in sections:
        notes = 0
        for c in clips:
            if c["start"] >= sec["start"] and c["start"] < sec["end"]:
                notes += c["noteCount"]
        sec["notes"] = notes
        sec["density"] = round(float(notes) / float(sec["duration"]), 1) if sec["duration"] else 0

    # audio
    audio = analyze_audio(wav) if wav else None
    mastered = None
    if outdir:
        hits = sorted(Path(outdir).glob("*.analysis-after.json"))
        if hits:
            mastered = json.loads(hits[0].read_text(encoding="utf-8"))

    # flags
    flags = []
    total_notes = int(obs.get("event_count") or 0)
    for t in track_digest:
        if t["notes"] == 0:
            flags.append(("warn", f"track '{t['name']}' has no events"))
        if t["role"] == "melodic" and t["notes"] >= 8 and t["velocityRange"] <= 4:
            flags.append(("info", f"melodic track '{t['name']}' has a flat velocity range ({t['velocityRange']})"))
        if t["notes"] >= 8 and t["distinctDurations"] == 1:
            flags.append(("info", f"track '{t['name']}' uses a single note duration"))
        if t["role"] == "melodic" and t["range"] > 36:
            flags.append(("warn", f"melodic track '{t['name']}' spans {t['range']} semitones"))
    has_pitched = any(t["role"] in {"melodic", "harmony", "bass"} and t["notes"] > 0
                      for t in track_digest)
    if total_notes >= 40 and has_pitched and not harmony:
        flags.append(("warn", "no Harmony timeline: chord/bass decisions are not declared as a shared timeline"))
    if total_notes >= 40 and graph["objects"] and graph["derived"] == 0:
        flags.append(("warn", "all material is literal: no derivation from a motif"))
    transform_ops = {"transpose", "diatonic-transpose", "harmonize", "reverse",
                     "stretch", "rotate", "syncopate"}
    if total_notes >= 40 and graph["ops"] and not (transform_ops & set(graph["ops"])):
        flags.append(("info", "no standalone pitch/rhythm transform is used; if this piece has a theme, check whether it is developed"))
    if graph["objects"] and graph["derived"] > 0 and graph["maxDepth"] == 0:
        flags.append(("info", "derived objects exist but no staged derivation depth"))
    for sec in sections:
        inside = [c for c in clips if sec["start"] <= c["start"] < sec["end"]]
        if not inside:
            if sec["duration"] > 0:
                flags.append(("warn", f"section '{sec['name']}' has no clips"))
            continue
        latest = max(c["end"] for c in inside)
        gap = sec["end"] - latest
        if gap > Fraction(1, 4):
            flags.append(("info", f"section '{sec['name']}' leaves {fmt_fraction(gap)} whole notes unfilled"))
    if clips:
        empty_bars = [i + 1 for i, v in enumerate(density["counts"]) if v == 0]
        if empty_bars:
            flags.append(("warn", f"{len(empty_bars)} bar(s) with no notes (first: bar {empty_bars[0]})"))
        if density["counts"]:
            peak = max(range(len(density["counts"])), key=lambda i: density["counts"][i]) + 1
            flags.append(("info", f"peak note density at bar {peak}: {max(density['counts'])} notes"))
    if audio:
        if audio.get("clipped"):
            flags.append(("error", "rendered audio is clipped"))
        if audio.get("nonFinite"):
            flags.append(("error", "rendered audio contains non-finite samples"))
        if audio.get("integratedLoudnessLufs") is not None:
            flags.append(("info", f"raw mix loudness {audio['integratedLoudnessLufs']:.1f} LUFS, true peak {audio.get('truePeakDbtp', 0):.1f} dBTP"))
    if mastered and mastered.get("integratedLoudnessLufs") is not None:
        flags.append(("info", f"mastered loudness {mastered['integratedLoudnessLufs']:.1f} LUFS"))

    return {
        "program": str(program),
        "ok": True,
        "compiled": compiled,
        "source": {
            "project": source["project"],
            "sections": [
                {k: v for k, v in s.items() if k != "clips"} for s in source["sections"]
            ],
            "arrangement": source["arrangement"],
            "assets": source["assets"],
            "tracks": source["tracks"],
        },
        "build": build_result,
        "totalWholeNotes": str(total),
        "seconds": round(float(total) * 4 * 60 / source["project"]["tempo"], 2)
        if source["project"]["tempo"] else None,
        "bars": [
            {"start": str(a), "end": str(b), "meter": m} for a, b, m in bars
        ],
        "barDensity": density["counts"],
        "activeTracks": density["activeTracks"],
        "sections": sections,
        "tracks": track_digest,
        "clips": [
            {"track": c["track"], "name": c["name"], "sourceLabel": c["sourceLabel"],
             "start": str(c["start"]), "duration": str(c["duration"]),
             "noteCount": c["noteCount"],
             "range": note_pitch_stats(c["notes"])["range"]}
            for c in clips
        ],
        "fragments": fragments if isinstance(fragments, list) else [],
        "harmony": harmony,
        "graph": graph,
        "audio": audio,
        "mastered": mastered,
        "flags": flags,
        "eventCount": total_notes,
        "onsetDensity": obs.get("onset_density"),
    }


# ---------------------------------------------------------------------------
# rendering
# ---------------------------------------------------------------------------

def fmt_fraction(value) -> str:
    try:
        f = Fraction(str(value))
        if f.denominator == 1:
            return str(f.numerator)
        return f"{f.numerator}/{f.denominator}"
    except (ValueError, ZeroDivisionError):
        return str(value)


def render_markdown(data: dict) -> str:
    if not data.get("ok"):
        c = data["compiled"]
        lines = [f"# MPL report - {Path(data['program']).name}", "", "**Compile: FAIL**", ""]
        for d in c["errors"][:12]:
            lines.append(f"- `{d.get('code')}` line {d.get('line')}:{d.get('column')} - {d.get('message')}")
            if d.get("expected") or d.get("actual"):
                lines.append(f"  - expected `{d.get('expected')}`, actual `{d.get('actual')}`")
        if len(c["errors"]) > 12:
            lines.append(f"- ... {len(c['errors']) - 12} more errors")
        return "\n".join(lines)

    src = data["source"]
    p = dict(src["project"])
    if isinstance(p.get("tempo"), float) and p["tempo"].is_integer():
        p["tempo"] = int(p["tempo"])
    graph = data["graph"]
    lines = [
        f"# MPL report - {Path(data['program']).name}",
        "",
        f"**Compile:** pass ({len(data['compiled']['errors'])} errors, "
        f"{len(data['compiled']['warnings'])} warnings) | "
        f"**Extent:** {fmt_fraction(data['totalWholeNotes'])} whole notes"
        + (f" ({data['seconds']:.1f} s)" if data.get("seconds") else "")
        + f" | **Events:** {data['eventCount']}",
        "",
        "## Project",
        f"- tempo {p.get('tempo')} BPM, meter {p.get('meter')}, key {p.get('key')}",
        f"- objects {graph['objects']} ({graph['literals']} literal, {graph['derived']} derived, "
        f"max depth {graph['maxDepth']})",
        f"- transformations: " + (", ".join(f"{k} x{v}" for k, v in sorted(graph["ops"].items())) or "none"),
        "",
    ]

    if data["sections"]:
        lines += ["## Form (declared order)", "", "| # | section | bars | meter | notes | density |",
                  "| ---: | --- | ---: | --- | ---: | ---: |"]
        for i, sec in enumerate(data["sections"], 1):
            lines.append(f"| {i} | {sec['name']} | {sec['bars']} | {sec['meter']} | "
                         f"{sec.get('notes', 0)} | {sec.get('density', 0)} |")
        lines.append("")
        if src["arrangement"]:
            lines.append("Arrangement: " + " -> ".join(src["arrangement"]))
            lines.append("")

    lines += ["## Tracks", "", "| track | role | notes | range | vel mean | durations |",
              "| --- | --- | ---: | --- | ---: | ---: |"]
    for t in data["tracks"]:
        rng = f"{t['low']}-{t['high']} ({t['range']})" if t["low"] else "-"
        lines.append(f"| {t['name']} | {t['role'] or '-'} | {t['notes']} | {rng} | "
                     f"{t['velocityMean']} | {t['distinctDurations']} |")
    lines.append("")

    melodic = [t for t in data["tracks"] if t["role"] == "melodic" and t["notes"] >= 2]
    if melodic:
        lines += ["## Melodic signals", "",
                  "| track | steps | leaps | repeated | max leap | mean |",
                  "| --- | ---: | ---: | ---: | ---: | ---: |"]
        for t in melodic:
            iv = t["intervals"]
            lines.append(f"| {t['name']} | {iv['stepwise']} | {iv['leaps']} | {iv['repeated']} | "
                         f"{iv['maxLeap']} | {iv['meanAbs']} |")
        lines.append("")

    if data["clips"]:
        lines += ["## Material reuse (clips)", "",
                  "| track | clip | source | start | duration | notes | range |",
                  "| --- | --- | --- | ---: | ---: | ---: | ---: |"]
        for c in data["clips"]:
            lines.append(f"| {c['track']} | {c['name']} | {c['sourceLabel'] or '-'} | "
                         f"{fmt_fraction(c['start'])} | {fmt_fraction(c['duration'])} | "
                         f"{c['noteCount']} | {c['range']} |")
        lines.append("")

    if graph["edges"]:
        lines += ["## Derivation", ""]
        for e in graph["edges"][:16]:
            label = e["label"] or f"#{e['id']}"
            lines.append(f"- `{label}` = {e['kind']}({', '.join(e['inputs'])})")
        if len(graph["edges"]) > 16:
            lines.append(f"- ... {len(graph['edges']) - 16} more derived objects")
        lines.append("")

    if data["barDensity"]:
        lines += ["## Arrangement / energy", "",
                  f"notes per bar: `{''.join(f'{v:>3}' for v in data['barDensity'][:32])}`",
                  f"density curve: `{sparkline(data['barDensity'])}`",
                  f"active tracks: `{''.join(str(min(9, v)) for v in data['activeTracks'][:32])}`",
                  ""]

    if data["harmony"]:
        lines += ["## Harmony timelines", ""]
        for h in data["harmony"]:
            events = h.get("events", [])
            names = [e.get("chord", "") for e in events]
            lines.append(f"- `{h.get('label', '')}`: {len(events)} chords, length "
                         f"{fmt_fraction(h.get('logicalLength', '0'))} - {' | '.join(names)}")
        lines.append("")
    else:
        lines += ["## Harmony timelines", "", "None declared.", ""]

    if data["audio"]:
        a = data["audio"]
        lines += ["## Audio (raw render)", "",
                  f"- integrated {a.get('integratedLoudnessLufs', 0):.1f} LUFS, "
                  f"true peak {a.get('truePeakDbtp', 0):.1f} dBTP, "
                  f"crest {a.get('crestFactorDb', 0):.1f} dB",
                  f"- clipped: {a.get('clipped')}, non-finite: {a.get('nonFinite')}",
                  ""]
    if data["mastered"]:
        a = data["mastered"]
        lines += ["## Audio (mastered)", "",
                  f"- integrated {a.get('integratedLoudnessLufs', 0):.1f} LUFS, "
                  f"true peak {a.get('truePeakDbtp', 0):.1f} dBTP, "
                  f"crest {a.get('crestFactorDb', 0):.1f} dB",
                  ""]

    lines += ["## Signals", ""]
    if data["flags"]:
        for sev, msg in data["flags"]:
            lines.append(f"- **{sev}**: {msg}")
    else:
        lines.append("- none")
    lines.append("")

    questions = build_questions(data)
    if questions:
        lines += ["## Questions for the critic", ""]
        lines += [f"- {q}" for q in questions]
        lines.append("")

    lines.append("Flags are prompts for listening and judgement, not a quality score.")
    return "\n".join(lines)


def build_questions(data: dict) -> list[str]:
    q = []
    graph = data["graph"]
    if graph["derived"] == 0 and data["eventCount"] > 20:
        q.append("Every fragment is a literal. Which variations should be derived from the motif instead of re-typed?")
    if not data["harmony"] and data["eventCount"] > 20:
        q.append("There is no Harmony timeline. How was each bass root chosen, and does the melody agree at strong beats?")
    if data["barDensity"]:
        counts = data["barDensity"]
        peak = max(range(len(counts)), key=lambda i: counts[i]) + 1
        q.append(f"The density peak is bar {peak}. Is that the intended climax, and what is removed before and after it?")
    melodic = [t for t in data["tracks"] if t["role"] == "melodic"]
    if melodic:
        widest = max(melodic, key=lambda t: t["range"])
        q.append(f"'{widest['name']}' spans {widest['range']} semitones. Is every register used for a reason?")
    if data["sections"]:
        densities = [s.get("density", 0) for s in data["sections"]]
        if densities and max(densities) == min(densities) and len(densities) > 2:
            q.append("All sections have the same note density. Which section should breathe, and which should peak?")
    if data["clips"]:
        sources = Counter(c["sourceLabel"] for c in data["clips"] if c["sourceLabel"])
        if sources:
            top, n = sources.most_common(1)[0]
            q.append(f"'{top}' appears in {n} clips. Is it developed each time, or repeated by default?")
    return q[:6]


# ---------------------------------------------------------------------------
# design validation
# ---------------------------------------------------------------------------

DESIGN_REQUIRED = ["format", "version", "title", "timing", "form", "motif", "harmony", "instrumentation"]


def validate_design(path: Path, program: Path | None) -> tuple[bool, list[str], list[str]]:
    issues, notes = [], []
    try:
        d = json.loads(path.read_text(encoding="utf-8-sig"))
    except (OSError, json.JSONDecodeError) as exc:
        return False, [f"cannot read design JSON: {exc}"], []
    for key in DESIGN_REQUIRED:
        if key not in d:
            issues.append(f"missing field '{key}'")
    if d.get("format") != "mpl.creative-design":
        issues.append("format must be 'mpl.creative-design'")
    timing = d.get("timing") or {}
    for key in ("tempoBpm", "meter", "key", "bars"):
        if key not in timing:
            issues.append(f"timing.{key} is required")
    try:
        bars_total = int(timing.get("bars", 0))
    except (TypeError, ValueError):
        bars_total = 0
        issues.append("timing.bars must be an integer")
    form = d.get("form") or []
    if not isinstance(form, list) or not form:
        issues.append("form must be a non-empty list")
        form = []
    run = 0
    energies = []
    for i, sec in enumerate(form, 1):
        if not isinstance(sec, dict):
            issues.append(f"form[{i}] must be an object")
            continue
        for key in ("name", "bars", "energy", "job"):
            if key not in sec:
                issues.append(f"form[{i}].{key} is required")
        try:
            run += int(sec.get("bars", 0))
        except (TypeError, ValueError):
            issues.append(f"form[{i}].bars must be an integer")
        try:
            e = int(sec.get("energy", 0))
            energies.append(e)
            if not 1 <= e <= 5:
                issues.append(f"form[{i}].energy must be 1..5")
        except (TypeError, ValueError):
            issues.append(f"form[{i}].energy must be an integer")
        if not str(sec.get("job", "")).strip():
            issues.append(f"form[{i}].job is empty")
    if bars_total and run and run != bars_total:
        issues.append(f"form bars sum to {run}, but timing.bars is {bars_total}")
    if len(energies) >= 3:
        if len(set(energies)) < 2:
            issues.append("energy is flat across all sections")
        if max(energies) < 4:
            issues.append("no section reaches energy 4 or 5")
    motif = d.get("motif") or {}
    for key in ("name", "bars", "identity"):
        if key not in motif:
            issues.append(f"motif.{key} is required")
    transformations = motif.get("transformations") or []
    if len(transformations) < 2:
        issues.append("motif.transformations needs at least two entries")
    for i, tr in enumerate(transformations, 1):
        if not isinstance(tr, dict) or not tr.get("operation"):
            issues.append(f"motif.transformations[{i}] needs an 'operation'")
    harmony = d.get("harmony") or {}
    if not harmony.get("plan"):
        issues.append("harmony.plan is empty")
    if not d.get("instrumentation"):
        issues.append("instrumentation is empty")
    if not d.get("constraints"):
        issues.append("constraints is empty; write what must stay true")

    if program and program.is_file():
        source = parse_source(program)
        p = source["project"] or {}
        if timing.get("tempoBpm") and p.get("tempo") and float(timing["tempoBpm"]) != float(p["tempo"]):
            issues.append(f"tempo {timing['tempoBpm']} in design vs {p['tempo']} in program")
        if timing.get("meter") and p.get("meter") and str(timing["meter"]) != p["meter"]:
            issues.append(f"meter {timing['meter']} in design vs {p['meter']} in program")
        if timing.get("key") and p.get("key") and str(timing["key"]).lower() != str(p["key"]).lower():
            issues.append(f"key {timing['key']} in design vs {p['key']} in program")
        sec_map = {s["name"]: s for s in source["sections"]}
        for sec in form:
            name = sec.get("name")
            if name and name not in sec_map:
                issues.append(f"section '{name}' is in the design but not in the program")
            elif name and sec.get("bars") is not None:
                declared = sec_map[name]["bars_text"]
                if str(sec["bars"]) not in declared:
                    issues.append(f"section '{name}' declares {declared} in program, {sec['bars']} in design")
        assets = {a["name"] for a in source["assets"]} | {a["preset"] for a in source["assets"]}
        for item in d.get("instrumentation", []):
            name = item.get("asset") if isinstance(item, dict) else None
            if name and name not in assets:
                issues.append(f"instrumentation asset '{name}' is not declared in the program")
        notes.append(f"program has {len(source['sections'])} sections and {source['clips']} clips")
    return not issues, issues, notes


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def cmd_report(args) -> int:
    program = Path(args.program).resolve()
    if not program.is_file():
        raise SystemExit(f"program not found: {program}")
    outdir = Path(args.out).resolve() if args.out else None
    data = assemble(program, args.build, outdir)
    if args.json:
        print(json.dumps(data, indent=2, ensure_ascii=False, default=str))
    else:
        print(render_markdown(data))
    if not data.get("ok"):
        return 1
    if args.strict:
        for sev, _ in data.get("flags", []):
            if sev == "error":
                return 2
    return 0


def cmd_design(args) -> int:
    ok, issues, notes = validate_design(Path(args.design).resolve(),
                                        Path(args.program).resolve() if args.program else None)
    print(f"design: {'PASS' if ok else 'FAIL'} - {args.design}")
    for n in notes:
        print(f"  note: {n}")
    for issue in issues:
        print(f"  - {issue}")
    return 0 if ok else 1


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    rep = sub.add_parser("report", help="compile and print a symbolic digest")
    rep.add_argument("program")
    rep.add_argument("--build", action="store_true", help="build IR/audio for arrangement and audio data")
    rep.add_argument("--out", help="build output directory (default: out/_report/<name>)")
    rep.add_argument("--json", action="store_true")
    rep.add_argument("--strict", action="store_true", help="exit 2 on error-level flags")
    rep.set_defaults(func=cmd_report)

    des = sub.add_parser("design", help="validate a creative design JSON")
    des.add_argument("design")
    des.add_argument("--program", help="cross-check the design against an MPL program")
    des.set_defaults(func=cmd_design)

    args = parser.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
