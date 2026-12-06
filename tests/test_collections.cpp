#include "TestSupport.hpp"

#include "mpl/backend/MidiBackend.hpp"
#include "mpl/observe/Observations.hpp"

#include <string>

using namespace mpl;

namespace {

std::string programWith(const std::string& play, const std::string& lets = "") {
    return mpltest::header() +
           "let A = note(C4, 1/4, 96);\n"
           "let B = note(E4, 1/4, 96);\n"
           "let L = [A, B];\n" +
           lets +
           "track Piano { asset = PianoAsset; role = melodic; }\n"
           "section S(1 bars) { clip Piano \"C\" { play " + play + "; } }\n"
           "arrangement { play S; }\n"
           "export midi(\"collections.mid\");\n";
}

std::string eventCount(const std::string& play, const std::string& lets = "") {
    const Compilation compilation = mpltest::compileText(programWith(play, lets));
    const ObservationSet observations = observeCompilation(compilation);
    const ObservationValue* value = observations.find("event_count");
    return value == nullptr ? "" : value->jsonValue;
}

}  // namespace

MPL_TEST(CollectionIndexSelectsElement) {
    MPL_CHECK_EQ(eventCount("L[0]"), std::string("1"));
    MPL_CHECK_EQ(eventCount("L[1]"), std::string("1"));
}

MPL_TEST(CollectionSliceIsHalfOpenAndClamped) {
    MPL_CHECK_EQ(eventCount("sequenceAll(L[0:2])"), std::string("2"));
    MPL_CHECK_EQ(eventCount("sequenceAll(L[0:1])"), std::string("1"));
    MPL_CHECK_EQ(eventCount("sequenceAll(L[1:9])"), std::string("1"));
    MPL_CHECK(mpltest::frontend(programWith("note(C4, 1/4, 96)",
                                             "let Empty = L[1:1];\n"))
                  .ok());
}

MPL_TEST(CollectionSliceOpenBounds) {
    MPL_CHECK_EQ(eventCount("sequenceAll(L[:1])"), std::string("1"));
    MPL_CHECK_EQ(eventCount("sequenceAll(L[1:])"), std::string("1"));
    MPL_CHECK_EQ(eventCount("sequenceAll(L[:])"), std::string("2"));
}

MPL_TEST(CollectionIndexDiagnostics) {
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("L[-1]")), "index-negative"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("L[9]")), "index-out-of-range"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("sequenceAll(L[2:1])")),
                               "index-slice-bounds"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("L[\"x\"]")), "type-index"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("A[0]")), "type-index-not-list"));
}

MPL_TEST(CollectionEmptyListIndexFails) {
    const std::string source = programWith("note(C4, 1/4, 96)",
                                           "let E = [];\nlet X = E[0];\n");
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(source), "index-out-of-range"));
}

MPL_TEST(CollectionSliceValueSemantics) {
    // Indexing returns an independent value; mutating operations do not exist,
    // so repeated reads must remain stable and compile independently.
    const std::string source = programWith(
        "sequenceAll([L[0], L[1]][1:])");
    const Compilation compilation = mpltest::compileText(source);
    const ObservationSet observations = observeCompilation(compilation);
    const ObservationValue* value = observations.find("event_count");
    MPL_CHECK(value != nullptr);
    MPL_CHECK_EQ(value == nullptr ? "" : value->jsonValue, std::string("1"));
}

MPL_TEST(CollectionCompositionPreservesOrderMultiplicityAndInputs) {
    const Compilation compiled = mpltest::compileText(programWith(
        "sequenceAll(concat(L, append([], A)))",
        "let Check = length(L);\n"));
    const auto& notes = compiled.production.tracks.at(0).clips.at(0).content.notes();
    MPL_CHECK_EQ(notes.size(), std::size_t{3});
    MPL_CHECK_EQ(notes[0].pitch.midi(), 60);
    MPL_CHECK_EQ(notes[1].pitch.midi(), 64);
    MPL_CHECK_EQ(notes[2].pitch.midi(), 60);
    MPL_CHECK_EQ(eventCount("if length(append(L, A)) == 3 && length(L) == 2 "
                           "{ A } else { sequence(A, B) }"), std::string("1"));
}

MPL_TEST(CollectionConcatLawsHoldUnderMusicalObservation) {
    const MidiBackend backend;
    const auto midi = [&](const std::string& expression, const std::string& declarations = "") {
        const Compilation compiled = mpltest::compileText(
            programWith("sequenceAll(" + expression + ")", declarations));
        return backend.serialize(compiled.production, compiled.temporal);
    };
    MPL_CHECK(midi("concat([], L)") == midi("L"));
    MPL_CHECK(midi("concat(L, [])") == midi("L"));
    MPL_CHECK(midi("concat(concat([A], [B]), [A])") == midi("concat([A], concat([B], [A]))"));
    MPL_CHECK(midi("extend(L, A)",
                   "fn extend(xs: [Fragment], x: Fragment) -> [Fragment] { return append(xs, x); }\n")
              == midi("concat(L, [A])"));
}

MPL_TEST(CollectionCompositionChecksTypesAndCapacity) {
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("append(A, B)[0]")), "type-mismatch"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("append(L, 1)[0]")), "type-mismatch"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith("concat(L, range(0, 2))[0]")),
                               "type-mismatch"));
    MPL_CHECK(mpltest::hasCode(
        mpltest::frontend(programWith("A", "let R = append(range(0, 1024), 0);\n")),
        "limit-collection-size"));
    MPL_CHECK(mpltest::hasCode(
        mpltest::frontend(programWith("A", "let R = concat(range(0, 600), range(0, 425));\n")),
        "limit-collection-size"));
    MPL_CHECK_EQ(eventCount("if length(concat(range(0, 600), range(0, 424))) == 1024 "
                           "{ A } else { sequence(A, B) }"), std::string("1"));
}

MPL_TEST(FilteredComprehensionPreservesOrderDuplicatesAndMusicalOutput) {
    const std::string definitions =
        "fn input(a: Pitch, b: Pitch, c: Pitch, d: Pitch, e: Pitch) -> [Pitch] {\n"
        "  return [a, b, c, d, e];\n"
        "}\n"
        "let P = input(C4, D4, E4, C4, G4);\n";
    const std::string play = "sequenceAll(F)";
    const MidiBackend backend;
    const auto midi = [&](const std::string& body) {
        const auto c = mpltest::compileText(programWith(play, definitions + body));
        return backend.serialize(c.production, c.temporal);
    };
    const auto selected = midi(
        "let F = for p in P where chordContains(chord(\"C\"), p) && pitchClass(p) < 7 {\n"
        "  note(p, 1/4, 96)\n"
        "};\n");
    const auto successive = midi(
        "let Q = for p in P where chordContains(chord(\"C\"), p) { p };\n"
        "let F = for p in Q where pitchClass(p) < 7 { note(p, 1/4, 96) };\n");
    const auto expected = midi("let F = [A, B, A];\n");
    MPL_CHECK(selected == expected);
    MPL_CHECK(successive == expected);
}

MPL_TEST(FilteredComprehensionSkipsBodyButChecksItsType) {
    MPL_CHECK_EQ(eventCount("if length(R) == 0 { A } else { sequence(A, B) }",
                           "let R = for i in range(0, 2) where false { L[9] };\n"),
                 std::string("1"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", "let R = for i in range(0, 2) where 1 { i };\n")), "type-mismatch"));
    MPL_CHECK(!mpltest::frontend(programWith(
        "A", "let R = for i in range(0, 2) where false { unknownLocal };\n")).ok());
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", "let R = for outer in range(0, 9) {\n"
             "  length(for i in range(0, 1024) where false { i })\n"
             "};\n")), "limit-loop-iterations"));
}

MPL_TEST(FoldReconstructsPitchSequenceAndKeepsEmptyIdentity) {
    const std::string declarations =
        "fn step(ps: [Pitch], semitones: Int) -> [Pitch] {\n"
        "  return append(ps, transposePitch(ps[length(ps) - 1], semitones));\n"
        "}\n"
        "fn rebuild(seed: Pitch, intervals: [Int]) -> [Pitch] {\n"
        "  return fold(intervals, [seed], step);\n"
        "}\n";
    const auto render = [&](const std::string& list) {
        const auto compiled = mpltest::compileText(programWith(
            "sequenceAll(for p in " + list + " { note(p, 1/4, 96) })", declarations));
        return MidiBackend{}.serialize(compiled.production, compiled.temporal);
    };
    const auto reconstructed = render("rebuild(C4, [4, 3, -7])");
    const auto expected = mpltest::compileText(programWith(
        "sequence(A, B, note(G4, 1/4, 96), A)"));
    MPL_CHECK(reconstructed == MidiBackend{}.serialize(expected.production, expected.temporal));

    MPL_CHECK(render("rebuild(C4, concat(range(4, 1), range(3, 1)))") ==
              render("fold(range(3, 1), rebuild(C4, range(4, 1)), step)"));

    const auto seed = mpltest::compileText(programWith("A"));
    MPL_CHECK(render("rebuild(C4, range(0, 0))") ==
              MidiBackend{}.serialize(seed.production, seed.temporal));
}

MPL_TEST(FoldRejectsInvalidStepsAndHonorsIterationBudget) {
    const std::string step = "fn add(a: Int, b: Int) -> Int { return a + b; }\n";
    for (const auto* call : {"fold([1], 0, missing)", "fold([1], 0, add(1, 2))",
                             "fold([true], 0, add)", "fold([1.5], 0, add)"}) {
        const auto result = mpltest::frontend(programWith("A", step + "let X = " + call + ";\n"));
        MPL_CHECK(!result.ok());
        MPL_CHECK(mpltest::hasCode(result, "type-fold-step") ||
                  mpltest::hasCode(result, "type-mismatch"));
    }
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", step + "let R = for i in range(0, 9) { fold(range(0, 1024), 0, add) };\n")),
        "limit-loop-iterations"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", "fn recur(a: Int, b: Int) -> Int { return fold([b], a, recur); }\n")),
        "sema-recursion-unsupported"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", "fn step(a: Fragment, b: Fragment) -> Fragment context meter {\n"
             "  return sequence(a, shift(b, 1 bars));\n"
             "}\n"
             "fn build(a: Fragment) -> Fragment { return fold([a], a, step); }\n")),
        "context-not-declared"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "note(transposePitch(C4, 100), 1/4, 96)")), "pitch-range"));
}

MPL_TEST(ScanMatchesEveryPrefixFoldAndReconstructsMelody) {
    const std::string declarations =
        "fn step(p: Pitch, distance: Int) -> Pitch { return transposePitch(p, distance); }\n"
        "fn walk(seed: Pitch, intervals: [Int]) -> [Pitch] { return scan(intervals, seed, step); }\n"
        "let Steps = concat(range(4, 1), concat(range(3, 1), range(-7, 1)));\n"
        "let Walk = walk(C4, Steps);\n";
    const Compilation fromScan = mpltest::compileText(programWith(
        "sequenceAll(for p in Walk { note(p, 1/4, 96) })", declarations));
    const Compilation expected = mpltest::compileText(programWith(
        "sequence(A, B, note(G4, 1/4, 96), A)"));
    const MidiBackend backend;
    MPL_CHECK(backend.serialize(fromScan.production, fromScan.temporal) ==
              backend.serialize(expected.production, expected.temporal));

    const auto actual = mpltest::compileText(programWith(
        "sequenceAll(for i in range(0, length(Walk)) {\n"
        "  if Walk[i] == fold(Steps[:i], Walk[0], step) { A } else { B }\n"
        "})", declarations));
    const auto& notes = actual.production.tracks.at(0).clips.at(0).content.notes();
    MPL_CHECK_EQ(notes.size(), std::size_t{4});
    for (const Note& note : notes) {
        MPL_CHECK_EQ(note.pitch.midi(), 60);
    }
    MPL_CHECK_EQ(eventCount(
        "if length(walk(D4, range(0, 0))) == 1 { A } else { sequence(A, B) }",
        declarations), std::string("1"));
}

MPL_TEST(ScanEnforcesOutputCapacityAndAccumulatorType) {
    const std::string declarations =
        "fn step(a: Int, b: Int) -> Int { return a + b; }\n";
    MPL_CHECK_EQ(eventCount(
        "if length(scan(range(1, 1023), 0, step)) == 1024 { A } else { sequence(A, B) }",
        declarations), std::string("1"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", declarations + "let TooLong = scan(range(1, 1024), 0, step);\n")),
        "limit-collection-size"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", declarations + "let Invalid = scan(range(1, 2), 0.5, step);\n")),
        "type-mismatch"));
    MPL_CHECK(mpltest::hasCode(mpltest::frontend(programWith(
        "A", "fn step(a: [Int], b: Int) -> [Int] { return append(a, b); }\n"
             "let Invalid = scan(range(1, 2), [], step);\n")),
        "type-scan-step"));
}
