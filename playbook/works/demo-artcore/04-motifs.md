# Motif lab — Demo: Chrysalis

## Candidates

| Candidate | Centre | Shape | What it leaves for later | Risk |
| --- | --- | --- | --- | --- |
| A | rhythm | 3+3+2 cell on F#, A, G# | a long-note lift and a semitone neighbour | can sound like a loop |
| B | interval | F#-C# leap, then stepwise descent | sequences in the high register | can sound like an exercise |
| C | contour | wide arch from F#4 to A5 and back | a registral lift for B | can lose the tonal centre |

## Selected: A (the 3+3+2 cell)

The 3+3+2 rhythm is the identity; the F#-A-G# head is the contour; the second bar
descends C#-B-A-F# and closes on the tonic. The cell is short enough to transpose into
the high register in B and still be recognizable. Candidate B was rejected because its
leap was the whole idea; candidate C was rejected because its range left no room for a
lift without changing the motif.

## Transformations

| Variant | Operation | Invariant | Changed axis | Use |
| --- | --- | --- | --- | --- |
| `M_rev` | `reverse(M)` | pitch set, total length | time direction | A-section answer (bars 5-6) |
| `M_lift` | `transpose(M, 5 st)` | rhythm, contour | pitch/register | B-section lift (bars 9-10) |
| `M_high` | `transpose(M, 7 st)` | rhythm, contour | pitch/register | B-section peak (bars 11-12) |

## What the report should show

`04-motifs.mpl` has four sections and three derived variants of `M`;
`playbook/examples/01-motif.mpl` is the minimal version. In the final piece, `PianoA` and `PianoB`
show `M` used twice and the variants used once each.

## Open question

`M_rev` is a retrograde: it keeps the pitch set but reverses the rhythm. It may read as
a mirror rather than an answer. The evaluation records this as finding 2; the next
revision should test a rhythm-preserving answer before keeping the retrograde.
