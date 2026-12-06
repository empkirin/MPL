#include "TestHarness.hpp"

#include "mpl/audio/BowedString.hpp"
#include "mpl/audio/InstrumentLibrary.hpp"

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <optional>
#include <string>
#include <vector>

namespace {

struct StereoSample {
    double left = 0.0;
    double right = 0.0;
    double energy = 0.0;
    double peak = 0.0;
    bool finite = true;
};

StereoSample render(const mpl::BowedStringPatch& patch, int midi, int frames,
                    std::uint32_t seed = 0x8BADF00Du, int sampleRate = 48000) {
    mpl::BowedStringVoice voice(patch, midi, sampleRate, seed);
    StereoSample result;
    for (int frame = 0; frame < frames; ++frame) {
        double left = 0.0;
        double right = 0.0;
        voice.nextSample(left, right);
        result.finite = result.finite && std::isfinite(left) && std::isfinite(right);
        result.energy += left * left + right * right;
        result.peak = std::max(result.peak, std::max(std::fabs(left), std::fabs(right)));
        result.left += left;
        result.right += right;
    }
    return result;
}

double fundamentalCorrelation(const mpl::BowedStringPatch& patch, int midi,
                              double frequency) {
    const int sampleRate = 48000;
    const int frames = sampleRate;
    mpl::BowedStringVoice voice(patch, midi, sampleRate, 0x12345678u);
    std::vector<double> samples(static_cast<std::size_t>(frames), 0.0);
    for (int frame = 0; frame < frames; ++frame) {
        double left = 0.0;
        double right = 0.0;
        voice.nextSample(left, right);
        samples[static_cast<std::size_t>(frame)] = (left + right) * 0.5;
    }
    double mean = 0.0;
    for (double value : samples) {
        mean += value;
    }
    mean /= frames;
    for (double& value : samples) {
        value -= mean;
    }
    const int lag = static_cast<int>(std::lround(sampleRate / frequency));
    double numerator = 0.0;
    double denominator = 0.0;
    for (int index = 0; index + lag < frames; ++index) {
        numerator += samples[static_cast<std::size_t>(index)] *
                     samples[static_cast<std::size_t>(index + lag)];
        denominator += samples[static_cast<std::size_t>(index)] *
                       samples[static_cast<std::size_t>(index)];
    }
    return denominator > 1e-12 ? numerator / denominator : 0.0;
}

}  // namespace

MPL_TEST(BowedStringPatchesExistAndSound) {
    const std::vector<std::string> names = mpl::bowedStringPatchNames();
    MPL_CHECK(names.size() >= 6);
    for (const std::string& name : names) {
        const mpl::BowedStringPatch* patch = mpl::findBowedStringPatch(name);
        MPL_CHECK(patch != nullptr);
        const StereoSample sample = render(*patch, 60, 4800);
        MPL_CHECK(sample.finite);
        MPL_CHECK(sample.energy > 1e-6);
        MPL_CHECK(sample.peak < 8.0);
        if (patch->ensemble > 1) {
            MPL_CHECK(std::fabs(sample.left - sample.right) > 1e-9);
        }
    }
}

MPL_TEST(BowedStringTracksPitchAcrossTheRange) {
    const mpl::BowedStringPatch* violin = mpl::findBowedStringPatch("Violin");
    const mpl::BowedStringPatch* cello = mpl::findBowedStringPatch("Cello");
    MPL_CHECK(violin != nullptr);
    MPL_CHECK(cello != nullptr);
    const auto frequency = [](int midi) {
        return 440.0 * std::pow(2.0, (midi - 69.0) / 12.0);
    };
    for (int midi : {45, 57, 69, 81, 93}) {
        const double correlation = fundamentalCorrelation(*violin, midi, frequency(midi));
        MPL_CHECK(correlation > 0.25);
    }
    for (int midi : {36, 48, 60, 72}) {
        const double correlation = fundamentalCorrelation(*cello, midi, frequency(midi));
        MPL_CHECK(correlation > 0.25);
    }
}

MPL_TEST(BowedStringIsDeterministicAndStable) {
    const mpl::BowedStringPatch* ensemble = mpl::findBowedStringPatch("StringEnsemble");
    MPL_CHECK(ensemble != nullptr);
    const StereoSample first = render(*ensemble, 60, 4096, 0xABCDEF01u);
    const StereoSample second = render(*ensemble, 60, 4096, 0xABCDEF01u);
    MPL_CHECK_NEAR(first.left, second.left, 1e-8);
    MPL_CHECK_NEAR(first.right, second.right, 1e-8);
    MPL_CHECK(first.finite);
    MPL_CHECK(first.peak < 8.0);
}

MPL_TEST(BowedStringResolvesAsALibraryInstrument) {
    const std::optional<mpl::InstrumentAsset> asset =
        mpl::makeInstrumentAsset("StringEnsemble");
    MPL_CHECK(asset.has_value());
    if (!asset.has_value()) {
        return;
    }
    MPL_CHECK(asset->model == mpl::InstrumentModel::BowedString);
    MPL_CHECK(asset->modelPreset == "StringEnsemble");
    MPL_CHECK_NEAR(asset->gain, 1.0, 1e-9);

    mpl::InstrumentVoice voice(*asset, 60, 48000, 0x12345678u, 0.8f);
    double energy = 0.0;
    for (int frame = 0; frame < 4096; ++frame) {
        double left = 0.0;
        double right = 0.0;
        voice.nextSample(left, right);
        MPL_CHECK(std::isfinite(left));
        MPL_CHECK(std::isfinite(right));
        energy += left * left + right * right;
    }
    MPL_CHECK(energy > 1e-6);
}
