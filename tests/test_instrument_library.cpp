#include "TestHarness.hpp"

#include "mpl/audio/InstrumentLibrary.hpp"

#include <cmath>
#include <string>

MPL_TEST(InstrumentLibraryProvidesReusablePhysicalModels) {
    const std::vector<std::string> names = mpl::instrumentLibraryNames();
    MPL_CHECK(names.size() >= 5);

    for (const char* name : {"ConcertPiano", "StringEnsemble", "NylonGuitar", "SteelGuitar",
                             "HyperSynth"}) {
        const std::optional<mpl::InstrumentAsset> asset = mpl::makeInstrumentAsset(name);
        MPL_CHECK(asset.has_value());
        MPL_CHECK(asset->model != mpl::InstrumentModel::Oscillator);
        MPL_CHECK(asset->sample == nullptr);
    }

    const auto piano = mpl::makeInstrumentAsset("ConcertPiano");
    const auto strings = mpl::makeInstrumentAsset("StringEnsemble");
    const auto guitar = mpl::makeInstrumentAsset("NylonGuitar");
    MPL_CHECK(piano.has_value());
    MPL_CHECK(strings.has_value());
    MPL_CHECK(guitar.has_value());
    MPL_CHECK(piano->model == mpl::InstrumentModel::ModalPiano);
    MPL_CHECK(strings->model == mpl::InstrumentModel::BowedString);
    MPL_CHECK(guitar->model == mpl::InstrumentModel::KarplusStrong);

    for (const auto& asset : {*piano, *strings, *guitar}) {
        mpl::InstrumentVoice voice(asset, 60, 48000, 0x12345678u);
        double energy = 0.0;
        for (int sample = 0; sample < 8000; ++sample) {
            const double value = voice.nextSample();
            MPL_CHECK(std::isfinite(value));
            energy += value * value;
        }
        MPL_CHECK(energy > 1e-6);
    }
}

MPL_TEST(InstrumentLibraryAliasesResolveToSameModels) {
    const auto modern = mpl::findInstrumentPreset("library:piano/concert");
    const auto alias = mpl::findInstrumentPreset("ConcertPiano");
    MPL_CHECK(modern != nullptr);
    MPL_CHECK(alias != nullptr);
    MPL_CHECK(modern == alias);
}
