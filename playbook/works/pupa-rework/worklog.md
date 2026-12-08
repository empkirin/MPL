# Worklog — Pupa Rework

## 2026-12-06 — first 3:30 attempt (rejected)

- 176 bars, 202 BPM, 13 tracks, 7,700 notes; mastered to -14.04 LUFS / -1.09 dBTP.
- Rejected: the lead was 8-bar blocks repeated; timbres were layering, not voices.
- Lead evidence: 22 eight-bar blocks / 11 distinct; 85 two-bar cells / 6 distinct; one
  rest > 1/4 in 172 bars. Kept as a failure sample in `piece.mpl`.

## 2026-12-06 — 64-bar through-composed lead (rejected)

- `rejected/05-lead-sheet.mpl`: 64 bars, six phrases, 8/8 distinct 8-bar blocks,
  17 quarter rests. It fixed the loop problem but was unmemorable.
- Cause: no 2-bar cell recurs three times; it is through-composed but hookless.
- Kept in `rejected/` with a note.

## 2026-12-06 — 16-bar hook study (current candidate)

- `05-hook-study.mpl`: one 2-bar hook, four exact statements, three variants, no
  transposition, one tag.
- Hook: G#-G#-A#-D#-C#-B-A# | G#-F#-G#-A#; answer changes the last note to D#.
- Evidence: 4 hook statements at bars 1/5/9/13, 4 variants; 81 notes; 7 quarter rests;
  range F#4-G#5.
- Audition: `out/pupa-hook-study/05-hook-study.mastered.wav` (-14.00 LUFS,
  -2.32 dBTP, no clipping).
- Not assessed: whether it is memorable. That is the user's ear.

## Commands

```powershell
build\Release\mplc.exe check playbook\works\pupa-rework\05-hook-study.mpl --json
python playbook\tools\melody_report.py playbook\works\pupa-rework\05-hook-study.mpl --track PianoLead
build\Release\mplc.exe build playbook\works\pupa-rework\05-hook-study.mpl -o out\pupa-hook-study --tail 1
build\Release\mplc.exe master playbook\works\pupa-rework\05-hook-study.mpl --target-lufs -14 --peak-ceiling -1 -o out\pupa-hook-study --tail 1
```

## Next

- Listen to the hook study. If the hook is memorable, extend it to 64 bars by changing
  phrase function, not by adding unrelated 8-bar blocks.
- If the hook is not memorable, rewrite the cell (rhythm/interval) before adding any
  development. Do not add harmony or production to compensate.
