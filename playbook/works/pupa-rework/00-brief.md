# Creative brief — "Pupa Rework" (PUPA-inspired artcore, 3:30)

## 1. Purpose

- Purpose: a substantial test of the playbook on a real-length artcore piece.
- Listener: someone who knows the reference and wants a piano-forward artcore rework.
- Goal: by the end, the listener should remember one motif, hear it in three key areas,
  and notice the piano as the lead instrument rather than a decoration.

## 2. Identity

- Genre: narrative artcore / piano-led electronic, 202 BPM.
- Reference: the supplied `PUPA_melody_events.json` (202 BPM, 104 extracted bars,
  4 tracks: two pianos and two leads).
- What is borrowed: tempo, key areas, register split, piano density, half-time/full-time
  contrast, the arc from G# minor through F minor to C# minor and A minor.
- What is **not** borrowed: the reference melody, bass line, chord progression or
  recognizable rhythmic hook. The motif in this piece is original. This is a
  **PUPA-inspired rework**, not a note-for-note remix or an official remix.
- One sentence: a two-bar piano motif is pushed through three keys and a full artcore
  form, with the piano always in front.
- Must not sound like: a four-chord loop with drums; a piano exercise; a reference
  transcription.

## 3. Musical parameters

- Duration: about 3:30 (176 bars at 202 BPM = 209.1 s plus tail).
- Tempo: 202 BPM.
- Meter: 4/4.
- Key plan: G# minor (home), F minor / F Dorian colour (B section), C# minor (break),
  A minor (final lift).
- Instrumentation roles:
  - piano lead (ConcertPiano),
  - piano arpeggio (FeltPiano),
  - piano chord/counter (ConcertPiano),
  - piano low octaves (ConcertPiano),
  - string pad (StringPadSlow),
  - sub bass (VitalRift),
  - kick, snare, hat, clap, ride, crash.
- Register limits: lead C#4-G#6 (the F-minor episode goes a minor third lower); arp G#2-G#5; bass G#1-G#2.
- Deliverable: MIDI + WAV, 48 kHz stereo.

## 4. Form and energy

| Section | Bars | Energy | Job |
| --- | ---: | ---: | --- |
| Intro | 8 | 1 | piano arpeggio, motif fragments, no drums |
| A1 | 16 | 3 | full motif, half-time drums, bass enters |
| A2 | 16 | 4 | motif developed, full drums, counterline |
| B1 | 16 | 3 | F minor episode, piano solo colour, half-time |
| Break1 | 8 | 1 | piano alone, motif augmented; no drums |
| Build1 | 8 | 4 | 16th arps, snare roll, dominant pressure |
| Drop1 | 32 | 5 | motif in octaves, full band, piano 16ths |
| Break2 | 8 | 2 | C# minor piano break, no drums |
| Build2 | 8 | 4 | C# minor build, pivot to A minor |
| Drop2 | 32 | 5 | final lift in A minor, piano lead + counter |
| Outro | 24 | 2 | recall, breakdown, A minor coda |

- Peak: Drop2, bars 121-152; the highest lead register is in the last 8 bars of Drop2.
- Breathe: Break1 and Break2; the first four bars of the outro.
- Ending: recall the motif in A minor, then a long A major/minor sonority; no fade-out.

## 5. Material

- Must keep: the original motif's rhythm and its G#-D#-C#-B-A#-G# contour.
- Must not use: the supplied reference melody, bass line or chord progression; no
  sampled audio from the reference.
- Reference transcription: not allowed. The JSON is used for abstract statistics and
  key/register planning only.

## 6. Constraints

1. The lead stays between C#4 and G#6.
2. The motif appears in G# minor, F minor, C# minor and A minor.
3. At least four piano tracks are audible in the drops; piano is the lead.
4. No section longer than 8 bars without a change in piano texture or register.
5. The final WAV is -14 LUFS +/- 0.5 and at most -1 dBTP.
6. Every section's bars sum to 176.

## 7. Non-goals

- Not an official PUPA remix; no clearance is implied.
- No vocal, no sampled reference audio, no third-party loops.
- Not a club master; the dynamic arc matters more than constant loudness.

## 8. Acceptance

- A listener can point to the motif in A1 and hear its return in Drop2.
- The piano is the most prominent instrument in every section.
- The three key areas are audible, not just written.
- The report has no L1 errors and no unexplained warnings.

## 9. Open questions

- The F minor episode may be too distant; if it loses the listener, it can be shortened
  or re-harmonized toward G# minor.
- The 32-bar drops need internal variation; the plan uses four 8-bar phrases.


