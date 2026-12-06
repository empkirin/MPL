#include "TestSupport.hpp"

#include "mpl/analysis/SemanticDelta.hpp"

#include <filesystem>
#include <fstream>
#include <string>

using namespace mpl;

namespace {

std::string basicProgram(const std::string& pitch) {
    return "project T { tempo = 120 bpm; meter = 4/4; key = C major; }\n"
           "asset Piano = instrument(\"GrandPiano\");\n"
           "let M = notes span 1 whole {\n"
           "  C4 @ 0 for 1/4 vel 96,\n"
           "  D4 @ 1/4 for 1/4 vel 96,\n"
           "  E4 @ 1/2 for 1/4 vel 96,\n" +
           pitch +
           " @ 3/4 for 1/4 vel 96\n"
           "};\n"
           "track Keys { asset = Piano; role = melodic; }\n"
           "section S(1 bars) { clip Keys { play M; } }\n"
           "arrangement { play S; }\n"
           "export midi(\"x.mid\");\n";
}

}  // namespace

MPL_TEST(SemanticDeltaDetectsSymbolicAndObservationChanges) {
    const Compilation before = mpltest::compileText(basicProgram("F4"));
    const Compilation after = mpltest::compileText(basicProgram("G4"));
    const SemanticDelta delta = computeSemanticDelta(before, after);
    MPL_CHECK(!delta.changes.empty());
    bool sawNotes = false;
    bool sawPitchObservation = false;
    for (const SemanticChange& change : delta.changes) {
        sawNotes = sawNotes || (change.objectType == "clip" &&
                                change.property == "symbolicEvents");
    }
    for (const ChangedObservation& observation : delta.changedObservations) {
        sawPitchObservation =
            sawPitchObservation || observation.name == "pitch_sequence";
    }
    MPL_CHECK(sawNotes);
    MPL_CHECK(sawPitchObservation);
    MPL_CHECK(!delta.unobserved.empty());
    MPL_CHECK(delta.toJson().find("\"unobserved\"") != std::string::npos);
}

MPL_TEST(SemanticDeltaIgnoresIdenticalCompilations) {
    const Compilation first = mpltest::compileText(basicProgram("F4"));
    const Compilation second = mpltest::compileText(basicProgram("F4"));
    const SemanticDelta delta = computeSemanticDelta(first, second);
    MPL_CHECK(delta.changes.empty());
    MPL_CHECK(delta.changedObservations.empty());
}

MPL_TEST(SemanticDeltaClassifiesTransitiveDependencyChange) {
    const std::filesystem::path directory = MPL_TEST_OUTPUT_DIR;
    std::filesystem::create_directories(directory);
    const std::filesystem::path bPath = directory / "delta_b.mpl";
    const std::filesystem::path aPath = directory / "delta_a.mpl";
    const std::filesystem::path rootPath = directory / "delta_root.mpl";
    std::ofstream(bPath, std::ios::binary)
        << "module DeltaB;\nexport fn b() -> Fragment { return note(C4, 1/4, 90); }\n";
    std::ofstream(aPath, std::ios::binary)
        << "module DeltaA;\nimport \"delta_b.mpl\";\n"
           "export fn a() -> Fragment { return b(); }\n";
    const std::string root =
        "import \"delta_a.mpl\";\n"
        "project T { tempo = 120 bpm; meter = 4/4; key = C major; }\n"
        "asset Piano = instrument(\"GrandPiano\");\n"
        "let M = a();\n"
        "track Keys { asset = Piano; role = melodic; }\n"
        "section S(1 bars) { clip Keys { play M; } }\n"
        "arrangement { play S; }\n"
        "export midi(\"x.mid\");\n";
    std::ofstream(rootPath, std::ios::binary) << root;
    const Compilation before =
        mpltest::compileText(mpltest::readText(rootPath), rootPath.generic_string());
    std::ofstream(bPath, std::ios::binary | std::ios::trunc)
        << "module DeltaB;\nexport fn b() -> Fragment { return note(D4, 1/4, 90); }\n";
    const Compilation after =
        mpltest::compileText(mpltest::readText(rootPath), rootPath.generic_string());
    const SemanticDelta delta = computeSemanticDelta(before, after);
    MPL_CHECK_EQ(delta.causeSummary, std::string("dependency"));
    MPL_CHECK(!delta.changes.empty());
    for (const SemanticChange& change : delta.changes) {
        MPL_CHECK(change.cause == DeltaCause::Dependency);
    }
}

MPL_TEST(SemanticDeltaReportsSectionsAndProductionExtent) {
    const Compilation before = mpltest::compileText(basicProgram("F4"));
    std::string text = basicProgram("F4");
    const std::string token = "project T { tempo = 120 bpm; meter = 4/4; key = C major; }";
    text.replace(text.find(token), token.size(),
                 "project T { tempo = 100 bpm; meter = 3/4; key = C major; }");
    // Keep the note positions; this deliberately changes meter/tempo only.
    const Compilation after = mpltest::compileText(text);
    const SemanticDelta delta = computeSemanticDelta(before, after);
    bool sawTempo = false;
    bool sawMeter = false;
    for (const SemanticChange& change : delta.changes) {
        sawTempo = sawTempo || (change.objectType == "production" &&
                                change.property == "tempo");
        sawMeter = sawMeter || (change.objectType == "production" &&
                                change.property == "meter");
    }
    MPL_CHECK(sawTempo);
    MPL_CHECK(sawMeter);
    MPL_CHECK_EQ(before.sections.size(), std::size_t{1});
    MPL_CHECK_EQ(before.sections.front().name, std::string("S"));
}

MPL_TEST(SemanticDeltaDetectsMixRoutingAndProcessorChanges) {
    Compilation before = mpltest::compileText(basicProgram("F4"));
    MixSpec& mix = before.production.mix;
    mix.buses.push_back({ChannelStripSpec{"Room"}});
    mix.tracks.front().sends.push_back({"Room", 0.5});
    mix.tracks.front().sidechains.push_back({"Comp", "Keys"});
    mix.processors.push_back({"Filter", ProcessorKind::Biquad, "lowpass"});
    mix.processorAutomation.push_back({"Keys", "Filter", "frequency"});
    const auto expectMixChange = [&](auto edit) {
        Compilation after = before;
        edit(after.production.mix);
        const SemanticDelta delta = computeSemanticDelta(before, after);
        MPL_CHECK_EQ(delta.changes.size(), std::size_t{1});
        MPL_CHECK_EQ(delta.changes.front().objectType, std::string("production"));
        MPL_CHECK_EQ(delta.changes.front().property, std::string("mix"));
    };

    expectMixChange([](MixSpec& value) { value.buses.front().strip.gainDb = -6.0; });
    expectMixChange([](MixSpec& value) { value.tracks.front().sends.front().gain = 0.25; });
    expectMixChange([](MixSpec& value) { value.tracks.front().sidechains.front().source = "Room"; });
    expectMixChange([](MixSpec& value) { value.processors.front().mode = "highpass"; });
    expectMixChange([](MixSpec& value) { value.processorAutomation.front().curve = 0; });
    expectMixChange([](MixSpec& value) { value.processorAutomation.front().mode = AutomationMode::Add; });
    expectMixChange([](MixSpec& value) { value.processorAutomation.front().minimum = 0.125; });
    expectMixChange([](MixSpec& value) { value.processorAutomation.front().maximum = 0.75; });
}

MPL_TEST(SemanticDeltaDetectsAutomationRebindingWithUnchangedCurves) {
    const std::string source = basicProgram("F4") +
        "curve Quiet on musical for 1 bars = constant(0.25);\n"
        "curve Loud on musical for 1 bars = constant(0.75);\n"
        "automation Keys.volume = Quiet;\n";
    std::string edited = source;
    edited.replace(edited.rfind("Quiet"), 5, "Loud");
    const Compilation before = mpltest::compileText(source);
    const Compilation after = mpltest::compileText(edited);

    MPL_CHECK_EQ(before.temporal.toJson(), after.temporal.toJson());
    const SemanticDelta delta = computeSemanticDelta(before, after);
    MPL_CHECK_EQ(delta.changes.size(), std::size_t{1});
    MPL_CHECK_EQ(delta.changes.front().property, std::string("automation"));
}

MPL_TEST(SharedThemeAndExpandedEventsHaveDifferentEditResponses) {
    const std::string header = "project T { tempo = 120 bpm; meter = 4/4; key = C major; }\n";
    const std::string project =
        "asset Piano = instrument(\"GrandPiano\");\n"
        "track Keys { asset = Piano; role = melodic; }\n"
        "section S(1 bars) { clip Keys { play M; } }\n"
        "arrangement { play S; }\n"
        "export midi(\"x.mid\");\n";
    const auto compile = [&](const std::string& pitch, bool shared) {
        const std::string theme = "let Theme = note(" + pitch + ", 1/4, 96);\n";
        const std::string second = shared ? "Theme" : "note(C4, 1/4, 96)";
        return mpltest::compileText(
            header + theme + "let M = sequence(Theme, " + second + ");\n" + project);
    };
    const auto notes = [](const Compilation& result) {
        std::vector<int> pitches;
        for (const Note& note : result.production.tracks.at(0).clips.at(0).content.notes()) {
            pitches.push_back(note.pitch.midi());
        }
        return pitches;
    };
    const Compilation shared = compile("C4", true);
    const Compilation expanded = compile("C4", false);
    const Fragment& sharedClip = shared.production.tracks.at(0).clips.at(0).content;
    const Fragment& expandedClip = expanded.production.tracks.at(0).clips.at(0).content;
    MPL_CHECK_EQ(sharedClip.duration(), expandedClip.duration());
    MPL_CHECK_EQ(sharedClip.noteCount(), std::size_t{2});
    MPL_CHECK_EQ(expandedClip.noteCount(), sharedClip.noteCount());
    for (std::size_t i = 0; i < sharedClip.noteCount(); ++i) {
        MPL_CHECK_EQ(sharedClip.notes()[i].offset, expandedClip.notes()[i].offset);
        MPL_CHECK_EQ(sharedClip.notes()[i].duration, expandedClip.notes()[i].duration);
        MPL_CHECK_EQ(sharedClip.notes()[i].pitch.midi(), expandedClip.notes()[i].pitch.midi());
        MPL_CHECK_EQ(sharedClip.notes()[i].velocity, expandedClip.notes()[i].velocity);
    }
    MPL_CHECK((notes(compile("D4", true)) == std::vector<int>{62, 62}));
    MPL_CHECK((notes(compile("D4", false)) == std::vector<int>{62, 60}));
}
