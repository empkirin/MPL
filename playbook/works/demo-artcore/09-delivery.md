# Delivery — Demo: Chrysalis

## Source and artifacts

| Item | Path |
| --- | --- |
| Final source | `playbook/works/demo-artcore/piece.mpl` |
| Design | `playbook/works/demo-artcore/02-design.json` |
| Report | `playbook/works/demo-artcore/report.md` |
| Evaluation | `playbook/works/demo-artcore/08-evaluation.md` |
| MIDI | `out/demo-artcore/chrysalis.mid` |
| Raw WAV (build) | `out/demo-artcore/chrysalis.wav` |
| Raw WAV (mastering) | `out/demo-artcore/piece.raw.wav` |
| Mastered WAV | `out/demo-artcore/piece.mastered.wav` |
| Mastering trace | `out/demo-artcore/piece.mastering-trace.json` |

The `out/` artifacts are generated and gitignored. Rebuild with:

```powershell
build\Release\mplc.exe check playbook\works\demo-artcore\piece.mpl --json
build\Release\mplc.exe build playbook\works\demo-artcore\piece.mpl -o out\demo-artcore
build\Release\mplc.exe master playbook\works\demo-artcore\piece.mpl --target-lufs -14 --peak-ceiling -1 -o out\demo-artcore
```

## What this demonstrates

- A brief and a validated design precede the code.
- The motif is stated, reversed, transposed and fragmented into a cadence; the report
  shows the derivation edges.
- The harmony is one timeline; piano, pad and bass read it.
- The arrangement prepares the B-section peak: half-time bars 9-10, full bars 11-14.
- The production pass has one hall send, a high-passed pad, a sidechained bass, a
  master limiter and a satisfied loudness target.
- The evaluation records an open L2 issue and two open L3 issues, and marks L4
  `not assessed`.

## Known limitations

- 16 bars; this is a sketch, not a finished production.
- No human listening was performed. Do not treat it as a mix reference.
- The A-section answer is a retrograde; it may not read as a question/answer.
- The cello line is static.
- The bar-6 G# over Dmaj9 is an open L2 finding.
