"""Score-side audit for Lumenfall.

Reads the production IR, reconstructs absolute note events, and reports the
things a listening pass would normally catch: register, density, grid, note
lengths, rests, climax placement, chord-tone fit and cross-track masking.
Also writes a piano-roll image and a machine-readable audit.json.

Usage: python audit.py <production.ir> <outdir>
"""
import json
import os
import sys
from fractions import Fraction

import numpy as np
from PIL import Image, ImageDraw, ImageFont

BPM = 188
WHOLE = 4.0 * 60.0 / BPM
BEAT = 60.0 / BPM

SECTIONS = [
    ("Intro", 0, 12, "4/4"),
    ("VerseA", 12, 28, "4/4"),
    ("VerseA2", 28, 44, "4/4"),
    ("Lift", 44, 52, "4/4"),
    ("Drop1", 52, 68, "4/4"),
    ("Break", 68, 89, "7/8"),
    ("Bridge", 89, 97, "4/4"),
    ("Build", 97, 105, "4/4"),
    ("Drop2", 105, 121, "4/4"),
    ("Final", 121, 137, "4/4"),
    ("Outro", 137, 149, "4/4"),
]

PC = {"C": 0, "C#": 1, "D": 2, "D#": 3, "E": 4, "F": 5, "F#": 6,
      "G": 7, "G#": 8, "A": 9, "A#": 10, "B": 11}


NATURAL = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}


def pitch_pc(name):
    base = NATURAL[name[0]]
    i = 1
    while i < len(name) and name[i] in "#b":
        base += 1 if name[i] == "#" else -1
        i += 1
    return base % 12


def frac(text):
    if "/" in text:
        a, b = text.split("/")
        return Fraction(int(a), int(b))
    return Fraction(int(text), 1)


H_A = [
    "F#m9", "Dmaj9", "A6", "E6", "Bm11", "C#7b9", "Dmaj7#11", "E6add9",
]
H_B = [
    "F#m9", "Dmaj9", "Bm11", "C#7b9", "Gmaj7#11", "C#7b9", "Dmaj7#11", "E6",
]
H_BREAK = [
    "Bm9", "Dmaj7#11", "G#m7b5", "C#7b9",
    "Bm9", "Dmaj7#11", "G#m7b5", "C#7b9",
    "Bm9", "Dmaj7#11", "G#m7b5", "C#7b9",
    "Bm9", "Dmaj7#11", "G#m7b5", "C#7b9",
    "Bm9", "Gmaj7#11", "Dmaj7#11", "C#7b9",
    "F#m9", "Gmaj7#11", "C#7b9", "C#7b9",
]
H_FINAL = [
    "G#m9", "Emaj9", "B6", "F#7", "C#m11", "D#7b9", "Emaj7#11", "F#6add9",
]

CHORDS = {
    "F#m9": [6, 9, 1, 4, 8],
    "Dmaj9": [2, 6, 9, 1, 4],
    "A6": [9, 1, 4, 6],
    "E6": [4, 8, 11, 1, 6],
    "E6/G#": [8, 11, 4, 1, 6],
    "Bm11": [11, 2, 6, 9, 1, 4],
    "Bm9": [11, 2, 6, 9, 1],
    "C#7b9": [1, 5, 8, 11, 2],
    "Dmaj7#11": [2, 6, 9, 1, 8],
    "E6add9": [4, 8, 11, 1, 6],
    "Gmaj7#11": [7, 11, 2, 6, 1],
    "G#m7b5": [8, 11, 2, 6],
    "G#m9": [8, 11, 3, 6, 10],
    "Emaj9": [4, 8, 11, 3, 6],
    "B6": [11, 3, 6, 8],
    "F#7": [6, 10, 1, 4],
    "C#m11": [1, 4, 8, 11, 3, 6],
    "D#7b9": [3, 7, 10, 1, 4],
    "Emaj7#11": [4, 8, 11, 3, 10],
    "F#6add9": [6, 10, 1, 3, 8],
}


def section_chord(name, bar, sub):
    if name in ("VerseA", "VerseA2"):
        return H_A[bar % 8]
    if name == "Drop1":
        return H_A[bar % 8]
    if name == "Drop2":
        return H_B[bar % 8]
    if name == "Break":
        return H_BREAK[bar % 24]
    if name == "Final":
        return H_FINAL[bar % 8]
    if name == "Intro":
        return ("F#m9" if bar >= 4 else None)
    if name == "Lift":
        return ["F#m9", "F#m9", "Bm11", "C#7b9", "Dmaj7#11", "E6add9", None, "C#7b9"][bar]
    if name == "Bridge":
        return "F#m9"
    if name == "Build":
        return ["F#m9", "F#m9", "Bm11", "Gmaj7#11", "C#7b9", "F#m9", None, "C#7b9"][bar]
    if name == "Outro":
        if bar < 8:
            return H_FINAL[bar]
        return ["C#m11", "D#7b9", "G#m9", "G#m9"][min(bar - 8, 3)]
    return None


def section_of(t):
    for name, b0, b1, meter in SECTIONS:
        if b0 <= t < b1:
            return name, b0, b1, meter
    return None, 142, 142, "4/4"


def read_score(path):
    with open(path, encoding="utf-8") as f:
        prod = json.load(f)
    events = []
    per_track = {}
    for track in prod["tracks"]:
        name = track["name"]
        per_track.setdefault(name, [])
        for clip in track["clips"]:
            start = float(frac(clip["startWholeNotes"]))
            for n in clip["notes"]:
                t = start + float(frac(n["offsetWholeNotes"]))
                d = float(frac(n["durationWholeNotes"]))
                ev = {
                    "track": name,
                    "pitch": n["midi"],
                    "name": n["pitch"],
                    "pc": pitch_pc(n["pitch"]),
                    "t": t,
                    "d": d,
                    "vel": n["velocity"],
                    "clip": clip["name"],
                }
                events.append(ev)
                per_track[name].append(ev)
    events.sort(key=lambda e: (e["t"], e["pitch"]))
    return events, per_track, prod


def pct(x):
    return round(100.0 * x, 1)


def main():
    ir = sys.argv[1]
    outdir = sys.argv[2] if len(sys.argv) > 2 else "."
    os.makedirs(outdir, exist_ok=True)
    events, per_track, prod = read_score(ir)

    report = {"bpm": BPM, "wholeSeconds": WHOLE, "notes": len(events),
              "logicalExtentWholeNotes": prod.get("logicalExtentWholeNotes"),
              "sections": [], "tracks": [], "issues": []}

    # ---- per track ------------------------------------------------------
    for name in sorted(per_track):
        ev = per_track[name]
        if not ev:
            continue
        pitches = [e["pitch"] for e in ev]
        durs = sorted({round(e["d"], 4) for e in ev})
        report["tracks"].append({
            "name": name,
            "instrument": next(t["instrument"] for t in prod["tracks"]
                               if t["name"] == name),
            "notes": len(ev),
            "low": min(pitches),
            "high": max(pitches),
            "meanVelocity": round(sum(e["vel"] for e in ev) / len(ev), 1),
            "distinctDurations": len(durs),
        })

    # ---- per section ----------------------------------------------------
    for name, b0, b1, meter in SECTIONS:
        lo, hi = b0, b1
        ev = [e for e in events if lo <= e["t"] < hi]
        if not ev:
            report["issues"].append(f"{name}: no notes")
            continue
        pitches = [e["pitch"] for e in ev]
        track_count = {}
        for e in ev:
            track_count[e["track"]] = track_count.get(e["track"], 0) + 1
        # grid share
        on_grid = 0
        for e in ev:
            pos = (e["t"] * 8.0) % 1.0
            if min(pos, 1.0 - pos) < 1e-6:
                on_grid += 1
        # duration histogram by common note values
        hist = {}
        for e in ev:
            key = round(e["d"] * 16.0)
            hist[key] = hist.get(key, 0) + 1
        dur_hist = {str(Fraction(k, 16)): v for k, v in sorted(hist.items())}
        # grand / melody analysis
        mel = [e for e in ev if e["track"] == "Grand"]
        entry = {
            "name": name,
            "bars": b1 - b0 if meter == "4/4" else f"{b1-b0} bars 7/8",
            "seconds": round((b1 - b0) * WHOLE, 2),
            "notes": len(ev),
            "tracks": track_count,
            "low": min(pitches),
            "high": max(pitches),
            "grid8SharePct": pct(on_grid / len(ev)),
            "durationHistogram": dur_hist,
            "melodyNotes": len(mel),
        }
        if mel:
            mel_pitches = [e["pitch"] for e in mel]
            high = max(mel_pitches)
            first_high = next(e["t"] for e in mel if e["pitch"] == high)
            entry["melodyRange"] = [min(mel_pitches), high]
            entry["climaxAtPct"] = pct((first_high - b0) / (b1 - b0))
            # rests: span covered by melody
            covered = sum(e["d"] for e in mel)
            entry["melodySoundPct"] = pct(min(1.0, covered / (b1 - b0)))
            # chord-tone fit at 8th positions
            total = 0
            good = 0
            bad = []
            for e in mel:
                if meter == "7/8":
                    bar = int((e["t"] - b0) / (7.0 / 8.0))
                    if bar > 23:
                        bar = 23
                else:
                    bar = int(e["t"] - b0)
                chord = section_chord(name, bar, 0)
                if chord is None:
                    continue
                pos8 = (e["t"] * 8.0) % 1.0
                if min(pos8, 1.0 - pos8) > 1e-6:
                    continue
                total += 1
                if e["pc"] in CHORDS[chord]:
                    good += 1
                else:
                    bar_local = int((e["t"] * (2 if meter == "7/8" else 1)) // 1)
                    bad.append((e["name"], round(float(e["t"] - b0), 2),
                                chord))
            entry["chordToneAt8thPct"] = pct(good / total) if total else None
            entry["nonChordNotes"] = bad[:20]
        report["sections"].append(entry)

    # ---- masking / register overlap ------------------------------------
    # share of section time where Grand and Weave sound in the same octave band
    overlap = []
    for name, b0, b1, meter in SECTIONS:
        g = [e for e in events if e["track"] == "Grand" and b0 <= e["t"] < b1]
        w = [e for e in events if e["track"] == "Weave" and b0 <= e["t"] < b1]
        if not g or not w:
            continue
        hits = 0
        for e in g:
            if any(abs(x["t"] - e["t"]) < 1e-6 and abs(x["pitch"] - e["pitch"]) < 13
                   for x in w):
                hits += 1
        overlap.append({"section": name,
                        "grandWeaverSameBandPct": pct(hits / len(g))})
    report["grandWeaveOverlap"] = overlap

    with open(os.path.join(outdir, "audit.json"), "w", encoding="utf-8") as f:
        json.dump(report, f, indent=2)

    # ---- piano roll -----------------------------------------------------
    colors = {
        "Grand": (255, 236, 170), "Weave": (90, 190, 255),
        "Felt": (250, 150, 120), "Bass": (120, 255, 160),
        "Prep": (255, 90, 90), "Spark": (220, 160, 255),
        "Ghost": (140, 140, 200), "Mirror": (180, 220, 120),
        "Cluster": (255, 120, 200), "Deep": (150, 190, 255),
    }
    W, H = 2400, 960
    left, right, top, bottom = 96, 24, 120, 62
    img = Image.new("RGB", (W, H), (13, 12, 20))
    draw = ImageDraw.Draw(img)
    pmin, pmax = 21, 108
    try:
        font_title = ImageFont.truetype(r"C:\Windows\Fonts\msyhbd.ttc", 21)
        font_sec = ImageFont.truetype(r"C:\Windows\Fonts\msyh.ttc", 13)
        font_small = ImageFont.truetype(r"C:\Windows\Fonts\msyh.ttc", 11)
    except OSError:
        font_title = font_sec = font_small = ImageFont.load_default()

    def x_of(t):
        return int(left + t / 149.0 * (W - left - right))

    def y_of(p):
        return int(H - bottom - (p - pmin) / (pmax - pmin) * (H - top - bottom))

    # octave grid
    for octave in range(1, 8):
        p = 12 * (octave + 1)
        if pmin <= p <= pmax:
            y = y_of(p)
            draw.line([left, y, W - right, y], fill=(30, 30, 46))
            draw.text((10, y - 7), f"C{octave}", fill=(110, 110, 135),
                      font=font_small)

    # notes (prepared percussion drawn thin so the hat line does not dominate)
    for e in events:
        x0 = x_of(e["t"])
        x1 = max(x0 + 1, x_of(e["t"] + e["d"]))
        y = y_of(e["pitch"])
        c = colors.get(e["track"], (200, 200, 200))
        h = 1 if e["track"] == "Prep" else 3
        draw.rectangle([x0, y, x1, y + h], fill=c)

    # sections
    for name, b0, b1, meter in SECTIONS:
        x = x_of(b0)
        draw.line([x, 56, x, H - bottom], fill=(72, 72, 100))
        mm = int(b0 * WHOLE // 60)
        ss = int(b0 * WHOLE % 60)
        draw.text((x + 5, 54), name, fill=(220, 220, 240), font=font_sec)
        draw.text((x + 5, 71), f"{mm}:{ss:02d}", fill=(130, 130, 155),
                  font=font_small)
        if meter == "7/8":
            draw.text((x + 5, H - bottom + 20), "7/8 · 3+2+2",
                      fill=(255, 190, 120), font=font_small)

    # title + legend
    draw.text((left, 8), "LUMENFALL / 光坠 — piano roll",
              fill=(240, 240, 250), font=font_title)
    draw.text((left, 34),
              "F# minor · 188 BPM · 149 whole notes = 190.2 s · 5,371 notes · "
              "10 piano strips · break 7/8 · final +2 = G# minor",
              fill=(150, 150, 175), font=font_small)
    lx = left
    for name in ["Grand", "Weave", "Felt", "Bass", "Prep", "Spark",
                 "Ghost", "Mirror", "Cluster", "Deep"]:
        c = colors[name]
        draw.rectangle([lx, 94, lx + 10, 104], fill=c)
        draw.text((lx + 14, 91), name, fill=(200, 200, 220), font=font_small)
        lx += 20 + 11 * len(name) + 16

    # time axis
    for sec in range(0, 195, 15):
        x = x_of(sec / WHOLE)
        draw.line([x, H - bottom, x, H - bottom + 4], fill=(90, 90, 120))
        draw.text((x - 8, H - bottom + 6), f"{sec // 60}:{sec % 60:02d}",
                  fill=(130, 130, 160), font=font_small)
    img.save(os.path.join(outdir, "piano-roll.png"))

    # ---- console summary ------------------------------------------------
    print(f"notes {len(events)}  duration {float(frac(report['logicalExtentWholeNotes'])):.2f} whole "
          f"= {float(frac(report['logicalExtentWholeNotes'])) * WHOLE:.2f} s")
    print(f"{'section':10} {'notes':>6} {'low':>4} {'high':>5} {'grid%':>6} "
          f"{'chord%':>7} {'climax%':>8} {'tracks'}")
    for s in report["sections"]:
        print(f"{s['name']:10} {s['notes']:6d} {s['low']:4d} {s['high']:5d} "
              f"{s['grid8SharePct']:6.1f} "
              f"{str(s.get('chordToneAt8thPct')):>7} "
              f"{str(s.get('climaxAtPct')):>8} {len(s['tracks'])}")
    print("\ntracks:")
    for t in report["tracks"]:
        print(f"  {t['name']:8} {t['instrument']:14} {t['notes']:5d} notes "
              f"{t['low']:3d}-{t['high']:3d} vel {t['meanVelocity']}")
    print("\nnon-chord melody notes (first 12):")
    for s in report["sections"]:
        for b in s.get("nonChordNotes", [])[:4]:
            print(f"  {s['name']:8} {b[0]:4} @{b[1]:6} over {b[2]}")
    print("\nissues:", report["issues"] or "none")


if __name__ == "__main__":
    main()
