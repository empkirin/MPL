# Genre profile — narrative artcore

This is a **creative hypothesis**, not a statistical description of any artist. It
distils the working model in `docs/fery-an-artcore/` and the project notes in
`docs/asterism.md`, `docs/refract.md`, `docs/vesperline.md` and `docs/aetherglass.md`
into decisions that change an MPL program. Read the full skill for evidence grading and
reference analysis; do not copy a reference melody or arrangement.

## 1. What the genre is doing

Artcore at its best is a **collision of two stable worlds**:

- piano/strings: clear, singable, acoustic, continuous;
- electronic: sharp, repetitive, distorted, cut-up.

The interest comes from the contrast and from a narrative that changes which world is
in front. A constant wall of both is not the genre; it is mud.

Typical markers (not requirements):

| Parameter | Common range | Why |
| --- | --- | --- |
| tempo | 160-200 BPM | enough energy for 16th arps and half-time drops |
| meter | 4/4, with 7/8 or 5/8 breaks | rhythmic dislocation without losing the pulse |
| key | minor, often with a major-lift final | narrative colour |
| length | 2:00-3:30 | game/artcore convention; long enough for a form |
| harmonic rhythm | 1-2 bars per chord | lets the melody breathe |
| texture | piano + strings + synth lead + drums + sub | two worlds, not twenty layers |

## 2. Form blueprints

### 2-minute sketch (about 60 bars at 190 BPM)

```text
Intro   4   pulse + motif fragment, pad, no drums
A       8   motif statement, half-time drums, piano
A'      8   answer, full drums, bass, strings
Pre     4   build: remove kick, riser, snare roll
Drop    8   motif in octaves, full band, wide lead
Break   4   7/8 or 5/8, drums out, piano + pad
Build   4   rhythmic compression, filter opening
Drop 2  8   motif varied, counterline, ride
Outro   4   recall, thin out, tonic
```

### 3-minute form

Add a second contrasting section (relative major, or a half-time bridge) and a final
key lift. The lift must be a real transposition of the harmonic plan and the motif, not
the same chords with a pitch-shifted lead.

## 3. Harmony

A useful minor-key vocabulary:

- `i9`, `iv9`, `VImaj9`, `VII`, `V7b9`, `iv7`, `III`, `bIImaj7` (Neapolitan);
- slash chords for a moving bass (`B/G#`, `C#/G#`);
- a 4-chord cycle is fine for a section, but the form must recontextualize it;
- the break can use a different cycle (e.g. `Amaj9 | F#m9 | Dmaj7 | G#7b9` in C# minor).

Do not write a chord chart that the melody ignores. Mark the melody's strong-beat notes
and choose chords that support them.

## 4. Melody

Common traits in the reference model:

- a short rhythmic cell (often 3-5 notes) with a distinctive long-short shape;
- wide interval leaps followed by stepwise filling;
- semitone neighbours as colour (b6, major 7, b9);
- question/answer phrases: the question ends on the 5th or 9th, the answer on the
  tonic or 3rd;
- the drop moves the cell up an octave and widens the intervals rather than writing a
  new theme;
- the final section transposes the motif with the harmony, not over it.

In MPL, build the cell once and derive the variants (`transpose`, `stretch`,
`reverse`, `diatonicTranspose`). Do not write four separate melodies for four sections.

## 5. Rhythm

- 4/4 with a 3+3+2 internal grouping is a colour, not a meter change.
- Half-time drums in the verse, full-time in the drop.
- 16th-note arpeggios in the piano often carry the motion while the lead holds.
- 7/8 break: `3+2+2` or `2+2+3`; write the grouping into the kick and accents.
- A fill belongs at a phrase boundary; do not fill every bar.
- A break that removes the drums is stronger than a break that adds more.

## 6. Texture and sound design

A practical MPL palette:

| Role | Assets | Notes |
| --- | --- | --- |
| lead piano | `ConcertPiano`, `FeltPiano` | keep the transient; do not over-reverb |
| lead synth | `VitalSeraph`, `VitalCrystal`, `HyperSynth` | bright, cutting, short release |
| pad/strings | `StringPadSlow`, `StringEnsemble`, `VitalAurora` | high-pass; wide but not loud |
| bass | `VitalRift`, `SubBass` | sub + mid-bass split if possible |
| kick | `KickBody`, `DubstepKick` | short, controlled |
| snare | `SnareDesign`, `ClapDesign` | backbeat or half-time |
| hats | `HatDesign`, `OpenHat` | motion, not a wall |
| colour | `GlassBell`, `VitalHalo`, `Celesta` | transitions and answers |

Two worlds means two processing philosophies: keep the piano/strings natural and
dynamic; make the electronic elements controlled and bright. Do not put the same reverb
on everything.

## 7. Reference analysis, not copying

When given a reference, extract:

- form proportions and section durations;
- tempo, meter and harmonic rhythm;
- melodic interval profile, range, phrase lengths;
- drum feel and subdivision;
- texture roles and energy curve;
- production palette and loudness.

Write one decision per feature: borrow, change, avoid. Never transcribe a recognizable
melody, bass line or hook. If you cannot hear the reference, use only user-provided
facts and say so.

## 8. Two MPL starting points

### A 16-bar piano-led sketch

Use `playbook/examples/01-motif.mpl` as the motif shape, `02-harmony.mpl` for the
harmony timeline, and `03-rhythm.mpl` for the drum roles. Combine them at 150-170 BPM
with 2+6+6+2 bars. Keep the first pass to piano, pad, bass and kick/snare/hat.

### A 2-minute form

Start from the blueprint in section 2, but write the first 8 bars only. Do not write the
drop until the verse motif and the harmonic plan are fixed. The drop is a transformation
of the verse, not a new piece.

## 9. Failure modes specific to artcore

| Symptom | Cause | Fix |
| --- | --- | --- |
| "epic" but weightless | everything is loud and wide; no contrast | remove drums/pad in one section; keep the piano dry |
| piano is buried | pad and arp fill the same register | high-pass the pad; move the arp down or up |
| drop feels like a loop | the motif is repeated, not developed | change register, harmony and drum feel |
| break loses energy | no pulse or motif to hold | keep a piano fragment and a pad; remove only the drums |
| final lift sounds fake | same chords, transposed lead | transpose the harmonic plan and the motif together |
| drums sound like a DAW loop | one bar repeated for 32 bars | write fills, half-time sections and 1-bar changes |
| mix is harsh | too many bright layers | cut 2-4 kHz on hats/leads; use a darker pad |
