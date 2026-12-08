# Composition — motif, phrase, development, harmony

This skill is about the notes, not the syntax. Write the musical decision first, then
find the MPL expression. If the decision is weak, a better `transpose` will not save it.

## 1. A motif is an identity, not a melody

A motif is the smallest material that can be recognized when it returns. It usually has
four things:

1. a **rhythmic fingerprint** (short-short-long, a dotted figure, a silence);
2. a **contour** (arch, descent, leap-and-fill);
3. one or two **anchor pitches** (the note the ear waits for);
4. **space** (at least one rest or long note, so it breathes).

A 1-2 bar motif with 3-8 events is enough. More notes usually means the identity is
weaker, not richer.

Tests before you keep a motif:

- Tap the rhythm without pitch. Is it still recognizable?
- Sing the contour on one vowel. Does it have a direction?
- Transpose it a step. Does it still sound like the same idea?
- Stop it after the first two events. Is there a question left in the air?
- Play it twice. Does the second time want an answer, or is it already closed?

If the motif only works with its full arrangement, it is not a motif.

## 2. Generate candidates deliberately

Write three candidates with different centres of gravity, not three versions of the
same idea:

| Candidate | Centre | Typical shape | Risk |
| --- | --- | --- | --- |
| A | interval | a leap and a stepwise recovery | can sound like an exercise |
| B | rhythm | a distinctive cell on two or three pitches | can sound like a loop |
| C | register/contour | a wide arch or a registral drop | can lose tonal centre |

For each candidate write one line: what it is, what it leaves for later, which
transformation it invites. Then choose by **development potential**, not by which one
sounds prettiest in isolation.

A useful selection question: *which candidate can survive being reversed, augmented,
sequenced and re-harmonized without becoming generic?*

## 3. Development operations and what they do

| Operation | MPL | Musical effect | Keep in mind |
| --- | --- | --- | --- |
| exact repeat | `repeat(M, n)` | confirmation, hook | repetition without change becomes a loop |
| chromatic sequence | `transpose(M, k st)` | lift or pressure | can leave the key; resolve it |
| diatonic sequence | `diatonicTranspose(M, k)` | stays in key | needs `context key` in a function |
| retrograde | `reverse(M)` | contour reversal | rhythm reverses too; often sounds like a different idea |
| augmentation | `stretch(M, 2)` | broadens, slows | good before a climax or in a breakdown |
| diminution | `stretch(M, 1/2)` | compresses, drives | risks note soup; reduce the harmony |
| displacement | `shift(M, d)` | syncopation, instability | check the downbeat is still felt |
| layering | `parallel(M, counter)` | thickness, dialogue | only if the counter has its own identity |
| concatenation | `sequence(M, M2, ...)` | phrase building | the joins must be intentional |

There is no built-in pitch inversion. If you need one, write it as a new literal and
say so; do not pretend `reverse` inverts pitch. `reverse` reverses time.

A development plan for a 16-bar sketch might be:

```text
bar 1-2   M            statement, tonic
bar 3-4   M_rev        answer, ends on a different chord tone
bar 5-6   M_up         lift, subdominant
bar 7-8   M_aug        break, dominant
```

The exact plan is less important than the rule: **each return changes one axis and
keeps the identity.** If everything changes, it is a new theme. If nothing changes, it
is a loop.

## 3b. The hook: memorability before development

A long piece can be well formed and still unmemorable. The usual cause is not a lack of
ideas; it is a lack of **repetition at the smallest level**. A hook is the 1-2 bar cell
the listener can hum after one hearing:

- 4-8 notes, one rhythmic fingerprint, one contour;
- one distinctive interval (a fifth/sixth leap, a semitone neighbour) and one target
  note;
- a clear relationship to the beat (on-beat, syncopated, or with a deliberate rest);
- a small pitch set, so the ear can hold it.

A hook must be **stated more than once** before it is developed. In the first 16 bars,
state it 3-4 times, with at most one axis changed per return:

| Return | Keep | Change |
| --- | --- | --- |
| 1 | rhythm, contour | ending note (answer) |
| 2 | rhythm, contour | register or harmony |
| 3 | contour | rhythm (compression/extension) |
| 4 | identity | cadence/target |

This is not a loop. The cell repeats; the **phrase function** changes. Exact 8-bar blocks
must still not repeat unchanged.

A useful budget for a 64-bar melodic section:

- the hook appears 4-8 times;
- it has at least 3 variants (ending, register, rhythm, harmony);
- the 8-bar blocks remain distinct, but they may share the hook;
- a through-composed lead with 30/32 unique 2-bar cells and no cell recurring 3 times is
  probably hookless, even if every 8-bar block is unique.

The first 64-bar lead written for this project passed the "no loop" test (8/8 unique
8-bar blocks) but had no 2-bar cell recurring 3 times. It was through-composed and
unmemorable. The fix is not to remove uniqueness; it is to add a hook and repeat it at
the cell level while keeping the phrase level varied.

Use `melody_report.py` to read the hook line: "most common 2-bar cell: Nx, with V
variant(s)". A zero or one repeat is a warning sign, not a virtue.

## 4. Phrase and period

A common local frame:

```text
2-bar motif -> 4-bar phrase (statement + answer) -> 8-bar period (question + answer)
```

- The **statement** ends open (on the 5th, 9th, 7th, or a suspended tone).
- The **answer** ends closed (tonic, or the chord's root/third).
- The answer normally keeps the rhythm and changes the ending, the register, or the
  harmonic target.
- A phrase that ends exactly where it started is a loop, not a period.

This is a **local** unit. It is enough for a 16-32 bar sketch. It is not enough for a
3:30 piece. A 3:30 piece at 202 BPM is about 176 bars; if the lead is built from 8-bar
periods, the listener hears 22 restatements of the same unit, even if each one is
transposed.

For a 4-bar phrase, do not write four different 1-bar ideas. Write one idea and let it
respond to itself.

## 4b. Long-form: phrases, not loops

For anything longer than 32 bars, the unit of composition becomes a **phrase group** of
8-20 bars, and the form becomes a chain of groups with different functions. Write a
**phrase table** before writing notes:

| Phrase | Bars | Function | Cadence / breath | Register | Development |
| --- | --- | --- | --- | --- | --- |
| P1 | 1-8 | statement | half at 4, authentic at 8 | middle | basic idea + sequence |
| P2 | 9-20 | variation/extension | open at 16, tonic at 20 | middle-high | compression, 16ths |
| P3 | 21-32 | contrast | open at 28, dominant at 32 | low | new theme |
| P4 | 33-44 | development | dominant at 44 | rising | fragmentation, sequence |
| P5 | 45-56 | climax | open at 56 | high | registral transformation |
| P6 | 57-64 | return/coda | tonic at 63 | middle | recall, cadence |

### Phrase functions

- **Statement** — presents the basic idea and its repetition/sequence. It should end
  open, not closed.
- **Continuation** — fragments the idea, accelerates the rhythm, raises harmonic
  tension, or moves to a new register. It may avoid a cadence.
- **Cadence** — closes a phrase on a stable or deliberately unstable degree. A half
  cadence on the dominant is open; an authentic cadence on the tonic is closed.
- **Contrast** — a new theme with a different rhythm, register and harmonic area. It is
  not the first theme transposed.
- **Development** — takes the identity apart: fragmentation, sequence, intervallic
  change, rhythmic compression, harmonic recontextualization.
- **Climax** — the same identity at maximum register/interval/density, with a clear
  peak and a release.
- **Return** — the opening material, changed by what happened. It should feel like a
  memory, not a copy.

### Development operations at phrase level

| Operation | What changes | What stays |
| --- | --- | --- |
| sequence up/down | pitch level | rhythm/contour |
| phrase extension | adds a cadential tail | head identity |
| phrase compression | halves the note values | contour |
| fragmentation | uses only the head or tail | cell identity |
| interpolation | inserts a new 1-2 bar idea | surrounding phrases |
| elision | next phrase starts before the cadence resolves | harmonic pressure |
| registral transfer | same line, new octave | intervals/rhythm |
| rhythmic augmentation | doubles values | contour |
| harmonic recontextualization | same notes, new chords | melody |
| cadence avoidance | ends on a tension instead of tonic | phrase direction |

Use at least four of these across a 64-bar lead. Transposition alone is not development.

### Rest and cadence rules

- At least one rest of a quarter note or more every 4-8 bars.
- A phrase-level rest (half note or more) at least every 12-16 bars.
- A cadence every 8-16 bars; do not chain 32 bars without a harmonic/registral goal.
- The lead must breathe even when the drums do not.

### Loop ceiling

For a lead longer than 32 bars:

- no 8-bar block repeated unchanged;
- a hook may recur 4-8 times, with at least 3 variants; this is desirable, not a loop;
- do not repeat an 8-bar phrase with `repeat(Phrase, 4)`; if you need 32 bars, write
  four different 8-bar phrases, or extend one phrase with new material;
- at least four distinct phrase shapes and at least two thematic identities.

### Check it with the melody report

```powershell
python playbook\tools\melody_report.py playbook\works\<slug>\05-lead-sheet.mpl --track PianoLead
```

The report gives 2/4/8-bar block uniqueness, the longest run of identical blocks, rest
gaps, phrase spans, range and interval profile. A long lead should show unique 8-bar
blocks, several real rests, and a range that is used deliberately. Treat the numbers as
facts, not as a quality score; the phrase table and your ear decide.

### Long-form blueprint (64 bars)

```text
P1  1-8    statement: basic idea + sequence + half cadence
P2  9-20   variation: compression, fragmentation, rising approach, tonic cadence
P3  21-32  contrast: new theme in a related key, lower register
P4  33-44  development: fragmentation, sequence, climax approach, dominant
P5  45-56  climax: high register, broad line, peak, release
P6  57-64  return: opening material lower, tonic cadence, final note
```

For 176 bars, extend each group to 16-32 bars, add an intro and a coda, and keep the
same rule: every 8-bar block must earn its place by changing function, register,
harmony, rhythm or orchestration.

## 5. Harmony: melody first, then support

For a melodic piece, the melody decides the strong-beat chord tones. A practical
procedure:

1. Mark the melody's long notes and strong-beat notes (beats 1 and 3 in 4/4, the
   grouping accents in 7/8).
2. For each, list the chord tones that contain it. Prefer chords that also connect the
   bass by step or common tone.
3. Choose a harmonic rhythm (usually 1-2 bars per chord in artcore; faster only when the
   form needs pressure).
4. Write the bass as roots with occasional fifth/octave, not as a second melody.
5. Check that the melody's non-chord tones on strong beats have a function: suspension,
   appoggiatura, passing tone, or a declared colour (9th, 11th, 13th).

A chord progression is not a form. `i-VI-III-VII` repeating for three minutes is a
loop; the form has to change what the loop means.

Useful minor-key palette (not a rule): `i`, `iv`, `v`, `VI`, `VII`, `V`, `V7b9`,
`iv7`, `VImaj7`, `III`, `bII` (Neapolitan), borrowed `IV`. In F# minor, a useful
starting cycle is `F#m9 | Dmaj9 | Bm9 | C#7b9`, with `Dmaj7` or `Gmaj7` as colour.

## 6. Bass and inner voices

- The bass defines the harmonic function; the melody defines the colour.
- Keep the bass in a consistent register (usually one octave plus a fifth).
- Do not double the melody in the bass; it collapses the texture.
- In a pad, keep common tones and move the inner voices by step. Use `voiceLead` and
  check `voicingStatus`.
- If the style uses parallel fifths/octaves deliberately (rock, power chords), say so;
  otherwise avoid them in outer voices.

## 7. Counterpoint and dialogue

A counterline is a second identity, not a filling:

- it should have its own rhythmic shape (often complementary to the lead);
- it should enter when the lead rests or holds;
- contrary motion against the bass is stronger than parallel motion;
- keep at least a third between the lead and the counter in the same register;
- if it doubles the lead, it is orchestration, not counterpoint.

The simplest useful counter is a **call-and-response**: the lead leaves a gap, the
counter answers with a fragment of the motif.

## 8. Register and playability

- Declare the lead's register in the design. A 19-semitone range is fine; a
  30-semitone range in four bars is usually an accident.
- Keep the melody in a register where it is intelligible against the arrangement.
- Avoid more than an octave between adjacent melody notes unless the leap is the point.
- Check that the piano voicing is playable: no more than a tenth in one hand, no
  crossing, no impossible stretch.
- For samples and synth leads, a very low melody will be masked; a very high one will
  be piercing.

## 9. Self-critique before arrangement

Answer these in `04-motifs.md` / the composition notes:

- Can I hum the motif after one hearing?
- What is the one note the phrase is built around?
- Does the answer phrase answer, or just repeat?
- Where does the melody breathe?
- Which bar is the highest point, and is it earned?
- Does the melody agree with the bass at every strong beat?
- Is there any bar with no musical reason for its notes?

If you cannot answer, the composition is not ready for drums.

## 10. Failure modes seen in weak MPL sketches

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| the line is through-composed but unmemorable | no 2-bar cell recurs; every bar is new | state a 1-2 bar hook 4-8 times with 3+ variants |
| every bar has 8 eighth notes | rhythm written as a grid, not a phrase | remove notes; write a rest; use longer values |
| the melody wanders over 2 octaves | no register plan | choose a centre and a peak; constrain the range |
| chords change every beat | harmonic rhythm confused with energy | hold chords for 1-2 bars; let the rhythm carry motion |
| the second phrase is a new theme | no answer concept | derive the answer from the question |
| the drop adds a lead but nothing else changes | energy confused with volume | change orchestration, register and density |
| the loop is pleasant but goes nowhere | motif has no open ending | end the statement on a tension, answer on a resolution |
| everything is a sequence | development by transposition only | add augmentation, fragmentation or a rhythmic change |
