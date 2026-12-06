#include "TestHarness.hpp"

#include "mpl/Compiler.hpp"
#include "mpl/audio/InstrumentLibrary.hpp"
#include "mpl/audio/VitalSynth.hpp"
#include "mpl/frontend/Frontend.hpp"

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iterator>
#include <optional>
#include <string>
#include <utility>
#include <vector>

namespace {

struct StereoEnergy {
    double left = 0.0;
    double right = 0.0;
    double energy = 0.0;
    double peak = 0.0;
    bool finite = true;
};

StereoEnergy render(const mpl::VitalPatch& patch, int midi, int frames,
                    std::uint32_t seed = 0x12345678u, int sampleRate = 48000) {
    mpl::VitalSynthVoice voice(patch, midi, sampleRate, seed);
    StereoEnergy result;
    for (int frame = 0; frame < frames; ++frame) {
        double left = 0.0;
        double right = 0.0;
        voice.nextSample(left, right);
        result.finite = result.finite && std::isfinite(left) && std::isfinite(right);
        result.left += left * left;
        result.right += right * right;
        result.energy += left * left + right * right;
        result.peak = std::max(result.peak, std::max(std::fabs(left), std::fabs(right)));
    }
    return result;
}

}  // namespace

MPL_TEST(VitalSynthFactoryPatchesExistAndSound) {
    const std::vector<std::string> names = mpl::vitalPatchNames();
    MPL_CHECK(names.size() >= 7);
    for (const std::string& name : names) {
        const mpl::VitalPatch* patch = mpl::findVitalPatch(name);
        MPL_CHECK(patch != nullptr);
        MPL_CHECK(patch->unison >= 1 && patch->unison <= 16);
        const StereoEnergy energy = render(*patch, 60, 4096);
        MPL_CHECK(energy.finite);
        MPL_CHECK(energy.energy > 1e-6);
        MPL_CHECK(energy.peak < 8.0);
        MPL_CHECK(energy.left > 1e-6);
        MPL_CHECK(energy.right > 1e-6);
    }
}

MPL_TEST(VitalSynthUnisonProducesStereoAndIsDeterministic) {
    const mpl::VitalPatch* patch = mpl::findVitalPatch("VitalAurora");
    MPL_CHECK(patch != nullptr);
    const StereoEnergy first = render(*patch, 57, 2048, 0xABCDEF01u);
    const StereoEnergy second = render(*patch, 57, 2048, 0xABCDEF01u);
    MPL_CHECK_NEAR(first.left, second.left, 1e-9);
    MPL_CHECK_NEAR(first.right, second.right, 1e-9);
    MPL_CHECK(std::fabs(first.left - first.right) > 1e-7);

    const StereoEnergy otherSeed = render(*patch, 57, 2048, 0x0F1E2D3Cu);
    MPL_CHECK(std::fabs(first.energy - otherSeed.energy) > 1e-6);
}

MPL_TEST(VitalSynthSurvivesHighNotesAndFilterModes) {
    const mpl::VitalPatch* patch = mpl::findVitalPatch("VitalSeraph");
    MPL_CHECK(patch != nullptr);
    for (int midi : {24, 60, 84, 108}) {
        const StereoEnergy energy = render(*patch, midi, 2048);
        MPL_CHECK(energy.finite);
        MPL_CHECK(energy.peak < 8.0);
    }

    for (mpl::VitalFilterMode mode : {mpl::VitalFilterMode::Lowpass,
                                      mpl::VitalFilterMode::Highpass,
                                      mpl::VitalFilterMode::Bandpass,
                                      mpl::VitalFilterMode::Notch}) {
        mpl::VitalPatch filtered = *patch;
        filtered.filterMode = mode;
        const StereoEnergy energy = render(filtered, 60, 2048);
        MPL_CHECK(energy.finite);
        MPL_CHECK(energy.energy > 1e-6);
    }
}

MPL_TEST(VitalSynthIsResolvedAsALibraryInstrument) {
    const std::optional<mpl::InstrumentAsset> asset = mpl::makeInstrumentAsset("VitalSeraph");
    MPL_CHECK(asset.has_value());
    if (!asset.has_value()) {
        return;
    }
    MPL_CHECK(asset->model == mpl::InstrumentModel::Vital);
    MPL_CHECK(asset->modelPreset == "VitalSeraph");
    MPL_CHECK(asset->envelope.release > 0.0);

    mpl::InstrumentVoice voice(*asset, 60, 48000, 0x12345678u, 0.8f);
    double energy = 0.0;
    bool stereo = false;
    for (int frame = 0; frame < 4096; ++frame) {
        double left = 0.0;
        double right = 0.0;
        voice.nextSample(left, right);
        MPL_CHECK(std::isfinite(left));
        MPL_CHECK(std::isfinite(right));
        energy += left * left + right * right;
        stereo = stereo || std::fabs(left - right) > 1e-9;
    }
    MPL_CHECK(energy > 1e-6);
    MPL_CHECK(stereo);
}

MPL_TEST(AetherglassExampleCompilesWithVitalAndFx) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "aetherglass-5min.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{24});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(230, 1));
    MPL_CHECK(compilation.temporal.nodes().size() >= 6);
}

MPL_TEST(PrismaticaExampleCompilesAt191Bpm) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "prismatica-3min.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{28});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(143, 1));
    MPL_CHECK(compilation.temporal.nodes().size() >= 5);
}

MPL_TEST(AsterismExampleCompilesAt191Bpm) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "asterism-191.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{28});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(143, 1));
    MPL_CHECK(compilation.temporal.nodes().size() >= 5);
}

MPL_TEST(DropABExampleCompiles) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "drop-ab-191.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{24});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(48, 1));
}

MPL_TEST(SunderExampleCompilesAt191BpmWith16BarBreak) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "sunder-191.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{25});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(146, 1));
}

MPL_TEST(AftershockExampleCompilesAt191Bpm) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "aftershock-191.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{27});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(146, 1));
}

MPL_TEST(RefractExampleCompilesAt191Bpm) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "refract-191.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{28});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(146, 1));
}

MPL_TEST(IntroOutroStudyCompiles) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "intro-outro-study.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{16});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(64, 1));
}

MPL_TEST(ShatterlightThemeCompiles) {
    const std::filesystem::path path =
        std::filesystem::path(MPL_EXAMPLES_DIR) / "shatterlight-theme.mpl";
    std::ifstream stream(path, std::ios::binary);
    MPL_CHECK(stream.good());
    const std::string source{std::istreambuf_iterator<char>(stream),
                             std::istreambuf_iterator<char>()};
    mpl::FrontendResult result = mpl::compileSource(source, path.string());
    MPL_CHECK(result.ok());
    if (!result.ok()) {
        return;
    }
    const mpl::Compiler compiler;
    const mpl::Compilation compilation =
        compiler.compile(std::move(result.program->project));
    MPL_CHECK(!compilation.hasErrors());
    MPL_CHECK_EQ(compilation.production.tracks.size(), std::size_t{21});
    MPL_CHECK(compilation.production.logicalExtent.inWholeNotes() ==
              mpl::Rational(96, 1));
}
