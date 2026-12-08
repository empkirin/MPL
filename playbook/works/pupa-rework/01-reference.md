# Reference analysis — supplied PUPA melody events

Source: `C:\Users\ASUS\Downloads\PUPA_melody_events.json`
Kind: note-event export (not audio), 216,399 bytes, 4 tracks, 202 BPM, whole-note time.
This file records **features and decisions**, not a transcription. No note sequence or
melody is copied into the MPL program.

## Facts

| Property | Value |
| --- | --- |
| Tempo | 201.9998 BPM (202) |
| Time unit | whole note; 4/4 assumed by the extraction |
| Extent | 104 bars (about 2:03 at 202 BPM) |
| Tracks | `Piano` 499 events, `Piano 2` 336, `Lead` 468, `Lead #2` 262 |
| Piano range | D#3-F#7 (MIDI 51-102); Piano 2 A3-G#7 |
| Lead range | G3-E7 (MIDI 55-100) |
| Lead density | about 4.5 notes/bar |
| Dominant durations | 1/8, 1/16, 1/12 (triplets), 1/4 |
| Lead intervals | mostly +/-1-2 semitones, with -5, +12 and occasional wide leaps |

## Key areas (16-bar blocks, by pitch-class weight)

| Bars | Pitch-class set | Reading | Decision |
| --- | --- | --- | --- |
| 1-16 | G# A# B C# D# E F# | G# natural minor | home key; use G# minor |
| 17-32 | F G A# D (+C, D#) | F major / G minor area | contrast; use F minor with Dorian D |
| 33-48 | F G A# C D D# | F Dorian / F minor | keep the raised 6th as colour |
| 49-64 | C# D# E F# G# B | C# minor | subdominant area; use C# minor |
| 65-80 | C# D# E F# G# A# B | C# minor / G# minor | return to G# minor energy |
| 81-96 | C E G A B D | C major / A minor | final lift; use A minor |
| 97-104 | A C E G B D | A minor | coda |

## Density and register

The extraction is not a complete arrangement; it is a melody/lead export. Its density
rises sharply in the second half (about 41 notes per 8 bars in the intro to 200+ at
bars 81-96), and the lead sits mostly in the fifth and sixth octaves. The piano uses
1/8 and 1/16 figures; triplets appear as colour, not as the main grid.

## Decisions

| Feature | Decision |
| --- | --- |
| Tempo 202 | borrow exactly |
| Key plan G# -> F -> C# -> A | borrow the *plan*, write new material |
| Lead register G#4-G#6 | borrow as a constraint |
| Piano density 1/8 and 1/16 | borrow the density, write new figures |
| Half-time/full-time contrast | borrow the principle |
| Exact melody, bass or chords | **do not borrow**; write original material |
| 104-bar extent | extend to 176 bars for 3:30 |

## What the original motif must not be

The supplied lead has a distinctive 8th/16th hook in bars 9-16. The new piece must not
use that hook. The motif in `04-motifs.mpl` is a new two-bar line in G# minor with a
different rhythm and contour; it is transposed to F minor, C# minor and A minor for the
key plan. Similarity of *character* is intended; similarity of *notes* is not.

## Copyright note

This is a PUPA-inspired rework using abstract features. It is not an official remix,
does not sample the reference, and does not reproduce its melody. If the user has
clearance and wants a literal quotation, that is a separate decision.
