# 折射的记忆 V3 — original 16-bar composition fixture
191 BPM, F minor center, 4/4. 3 pitched piano roles. All notes original, no reference note data. 16 bars ≈20.1 s, before tails. Not auditioned; symbolic test only. This is a new theme, not an edit of V2.

Kernel A (bar 1; zero-based quarter-note onsets):
| onset | note | duration | role |
|---|---|---|---|
| 1/2 | F4 | 1/2 | departure/weak pickup |
| 1 | C5 | 1/4 | leap / upper accent |
| 5/4 | B♭4 | 3/4 | descent / eleventh over Fm7 |
| 2 | A♭4 | 1 | sustained target |

Signed intervals +7,-2,-2; IOIs 1/2,1/4,3/4 quarters. This is an original design, not a measured Feryquitous motif. Intent: opening leap, then two descending steps; final held anchor and one-beat silence. Candidate alternative for future audition: smaller rising third with repeated target and delayed accent; not generated in this fixture.

| bars | function | harmony |
|---|---|---|
| 1–4 | A, answer, T+3, open response | Fm7, D♭maj7, A♭m7 (chromatic color), B♭m7 |
| 5–8 | D1/2, new answer, T+7, cadence | Fm7, D♭maj7, E♭maj7, C7 |
| 9–12 | reduced density, silence, A return, held response | Fm7 ×3, D♭maj7 |
| 13–16 | A octave + rhythmic reanchoring, descent, leading-tone cadence, resolution | B♭m7, A♭maj7, C7, Fm |

Bar 3 has a chromatic A♭ minor region: C♭5 (B4 in MIDI) is the target, not an accidental major/minor clash. Bar 7's C and F serve as upper color over E♭maj7, followed by the E natural–F motion in bar 8 over C7; F over C7 is a deliberate suspended tension, not a completed tonic cadence until later. Bar 15 E–F over C7 leads into the final Fm. Bar 13 places the kernel one octave higher and starts on beat 0 instead of 1/2, preserving interval and IOI identity. Bar 5 compresses all relative IOIs and durations by 1/2. Bar 9–10 reduces attack density. The fixture demonstrates one kernel and its family, not a complete two-candidate creative session; no subjective quality pass.

`original-191-v3.mid` imports in a DAW. `original-191-v3-analysis.json` reports machine-detected candidates, plus exact declared transform checks. Script `make_theme_v3.py` reproducibly creates both. The analysis phrase boundaries are gap-based, not these annotated 4-bar musical sections.
