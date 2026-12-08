# Worklog — Demo: Chrysalis

## Setup

- Work directory: `playbook/works/demo-artcore/`
- Compiler: `build/Release/mplc.exe` 0.5.0-beta
- Language / stdlib: 0.4.0 / 0.4.0
- Started: 2026-12-06 22:55
- Scale: 16 bars, so composition, arrangement and production share `piece.mpl`
  (the workflow's <= 32-bar merge rule). The motif lab is kept separately in
  `04-motifs.mpl`. No stage was skipped: brief, design, motif, arrangement and
  evaluation all exist as artifacts.

## Passes

| # | Role | Input | Output | Gate | Notes |
| ---: | --- | --- | --- | --- | --- |
| 1 | producer | playbook brief template | `00-brief.md` | G0 | 16 bars, 150 BPM, F# minor |
| 2 | producer | brief | `02-design.json` | G2 | 2+6+6+2 form; validated |
| 3 | composer | design | motif in `piece.mpl` | G3 | 2-bar M, 3+3+2 head |
| 4 | engineer | motif | `piece.mpl` | G4 | first compile pass; added `std/harmony.mpl` |
| 5 | arranger | composition | A/B/outro | G5 | B drums split into half/full |
| 6 | engineer | arrangement | mix + master | G6 | master strictly satisfied |
| 7 | critic | final | `08-evaluation.md` | G7 | L4 not assessed |
| 8 | librarian | all | this log + report | G8 | commands below |

## Design revisions

| Date | Revision | Reason | Evidence |
| --- | --- | --- | --- |
| 2026-12-06 | lead ceiling C#6 -> E6 | the +7 st lift in B reaches E6; the original ceiling was a planning error | report track range F#4-E6 (22 semitones) |
| 2026-12-06 | B drum split: half-time bars 9-10, full bars 11-14 | the B section was flat at maximum density; the E6 lift needed a prepared peak | density 18/18 -> 24/23; peak moved to bar 11 |

These are recorded rather than hidden. The first changes a brief constraint; the second
is a normal arrangement patch. Neither changes the motif or the harmony.

## Commands that produced the final artifacts

```powershell
build\Release\mplc.exe check playbook\works\demo-artcore\piece.mpl --json
python playbook\tools\mpl_report.py design playbook\works\demo-artcore\02-design.json --program playbook\works\demo-artcore\piece.mpl
build\Release\mplc.exe build playbook\works\demo-artcore\piece.mpl -o out\demo-artcore
build\Release\mplc.exe master playbook\works\demo-artcore\piece.mpl --target-lufs -14 --peak-ceiling -1 -o out\demo-artcore
python playbook\tools\mpl_report.py report playbook\works\demo-artcore\piece.mpl --build --out out\demo-artcore
```

## Results

- `mplc check`: 0 errors, 0 warnings.
- Raw render: -20.2 LUFS, -5.4 dBTP, crest 17.1 dB, no clipping.
- Master: -14.20 LUFS, -1.18 dBTP, status `strictly-satisfied`, one iteration.
- Report: 16 bars, 261 events, 8 tracks, 114 objects (103 derived), peak density bar 11.
- Listening: not assessed (no human or audio-perception listener in this pass).

## Open issues

- [ ] The A-section answer is `M_rev` (retrograde). It preserves the pitch set but may
      read as a mirror rather than a response. Test a rhythm-preserving answer.
- [ ] The cello line is static (five notes over six bars). Test contrary motion against
      the bass in bars 13-14.
- [ ] L4 has not been assessed. A human listen is required before calling this finished.
