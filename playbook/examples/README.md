# Verified examples

These are small, complete programs used by the playbook. They are compiled by
`playbook/tools/check_playbook.py`; add `--build` to render them too. Do not edit them
without re-running the check.

| File | Demonstrates | Use it for |
| --- | --- | --- |
| `01-motif.mpl` | one motif, four derivations, two phrases | the motif lab and development |
| `02-harmony.mpl` | shared harmony timeline, arp, pad, bass | harmony-first or melody-first accompaniment |
| `03-rhythm.mpl` | independent drum roles, sample tracks, fill, limiter | drum/bass arrangement and production |

```powershell
foreach ($f in Get-ChildItem playbook\examples\*.mpl) {
  build\Release\mplc.exe check $f.FullName
}
python playbook\tools\mpl_report.py report playbook\examples\01-motif.mpl --build
```

These are studies, not templates. Copy the *shape*, not the notes or the identifiers.
