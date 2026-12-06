# Narrative Grammar V0.5.0

## Evidence and scope
Author comments are direct evidence of intent, not DAW order, measured musical trajectories or general rules for all works. Prior transcriptions remain secondary. No reference audio/score was newly acquired or measured in this revision. Maintain separate Feryquitous and An attribution.

- Fervidex: https://p.eagate.573.jp/game/2dx/25/p/newsong/69_fervidex.html — initial impetus and a journey whose apparent destination becomes another waypoint.
- Visterhv: https://p.eagate.573.jp/game/2dx/26/newsong/61_visterhv.html — regeneration, multiple scenes, different emotional fluctuations and a metaphor of searching memories within overwhelming information.
- Friction[!]Function: https://p.eagate.573.jp/game/2dx/27/newsong/song61.html — friction concept, changing meter as primary device; disclosed meter prefix 3/4,4/4,3/4,5/4,3/4,4/4,5/4. Not a complete meter map.
- Chaotoxin: https://p.eagate.573.jp/game/2dx/30/newsong/song47.html — commissioned Acid Bass, quartal harmony, strings and electric piano in ambiguous color, sharp rhythms. This supports these techniques for this work only.
- Irui: https://irui.diverse.jp/ — official label story and ordered 12-track sequence; supports album-level narrative, not exact in-track structure.

## N1. Narrative contract
Before creating a long form, write a premise, a contradiction, an irreversible change and a final state. Decide whether the arc is linear, cyclic, branching, fragmented or unresolved. Do not automatically equate climax with louder/faster. No universal fixed number of sections. Offer an alternative macro plan and choose based on user intent.

## N2. State vector and observations
Specify S(t)=(I,H,D,R,G,W), in [0,1]: theme identity, harmonic/emotional tension, event density, desired timbral roughness, groove stability, spatial breadth. These are intended ordinal-like design coordinates, not trained predictions or measured perceptual scores. They can move independently. Never use density to infer actual loudness, nor MIDI overlap to infer masking. Record observed event counts per quarter/bar, role activity, lead coverage, kernel match positions, actual tempo/meter map and source hash separately. With audio, measure RMS/loudness/peak in equal windows and document method; roughness/space/identity/tension still need perceptual validation. Missing observations = null, not guessed.

## N3. Scene graph
A scene has ID, time range, dramatic function, state vector at entry/exit or keyframes, motif parent/transform, focal role, harmonic region/voicing, groove, timbral operation, and transition contract. Transitions carry an invariant (rhythm, pitch anchor, texture or timbral source), a change and an audible cue. Explicitly specify what will be removed as well as added. Design a silence or contrast when musically appropriate, not as compulsory template. A climax can be a revelation with lower density. Keep one dominant perceptual focus.

## N4. Theme lineage
Build a motif DAG: root kernel, transposition/reanchoring, diminution/augmentation, fragments, reharmonization, response. Distinguish exact interval+IOI, scaled IOI and contour matches. A symbolic exact match is only a candidate for audible thematic return. Maintain note-event provenance when available. Before changing key, decide which feature remains recognizable and what establishes the new center. A transposed cell alone is not proof of perceived modulation.

## N5. Concept to musical operations
Examples are invented creative mappings: fracture -> interrupted rhythm or shortened motif; gravity loss -> withdrawal and suspended low pedal; reconstitution -> thematic re-entry with new context; friction -> competing accent periods or true meter changes; uncertainty -> quartal voicings or unresolved inner voice. Use the least complex technique that conveys the premise. True meter changes must occur on bar boundaries; rebuild bar-to-beat mapping and exact rational extent. V5 fixture and texture tooling support constant 4/4 only; do not feed mixed meter into them or silently flatten meter.

## N6. Quartal options
Example C4–F4–Bb4–Eb5 is a stack of perfect fourths. Compare with C4–Eb4–G4–Bb4; keep an independent bass and consider melodic anchor. A quartal stack may have tonal interpretations; it does not imply atonality. Over F pedal, compare F3–Bb3–Eb4–Ab4 vs G3–C4–F4–Bb4. Choose by actual voice leading and listening. Do not label all minor-seventh chords quartal just because they can be revoiced.

## N7. Structure and iteration
First review an outline with scene contracts, then a dry motif map, then piano/bass/drum skeleton, then timbral automation and mix. Verify transition by transition at ±2 bars, listen through complete form, compare alternative transitions with loudness matched, log decision and preserve prior version. If no listening is possible, mark subjective results pending. Avoid replacing the entire composition for local revisions. Keep full-structure symbolic gates distinct from creative acceptance.

## N8. Acceptance and evidence gates
Check contiguous section extents or explicitly authored overlaps; no unintended note overlap/unpaired events; full role coverage; motif lineage and promised return; clear contrast; explicit ending/tail; source provenance. Check tempo/meter compatibility with renderer. Planned vs observed quantities must be separate. An authored fixture is not a reference-artist corpus and passing regression is not a style match. Use at least two independent reference works per hypothesis and control composers when acquiring lawful note/score data; separate album, full and game edits. For real mixed meters, use a meter-aware parser; current fixture analyzer rejects them. Validate true audio, sound design, transitions and user feedback before artistic acceptance.
