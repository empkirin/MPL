#pragma once

#include "mpl/audio/AudioExecution.hpp"
#include "mpl/audio/BowedString.hpp"
#include "mpl/audio/VitalSynth.hpp"

#include <cstdint>
#include <memory>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace mpl {

/// Reusable instrument presets and physical-model voices.
///
/// The DSP follows the published Karplus-Strong / extended Karplus-Strong,
/// digital-waveguide, modal piano and supersaw constructions. Keeping the
/// algorithms here means a program selects a library instrument by name instead
/// of the audio backend growing a new hard-coded branch for every example.
struct InstrumentPreset {
    std::string name;
    InstrumentModel model = InstrumentModel::Oscillator;
    AdsrEnvelope envelope;
    float gain = 0.5f;
    double damping = 0.996;
    double brightness = 0.5;
    double detune = 0.0;
    double inharmonicity = 0.0;
    double excitation = 0.5;
    double drive = 1.0;
    int partials = 16;
    int voices = 0;
};

const InstrumentPreset* findInstrumentPreset(std::string_view name);
std::optional<InstrumentAsset> makeInstrumentAsset(std::string_view name);
std::vector<std::string> instrumentLibraryNames();

/// Stateful per-note physical model used by the reference renderer.
class InstrumentVoice {
public:
    InstrumentVoice(const InstrumentAsset& instrument, int midi, int sampleRate,
                    std::uint32_t seed, float velocity = 1.0f);
    ~InstrumentVoice();

    double nextSample();
    void nextSample(double& left, double& right);

private:
    double nextSampleMono();
    void resetModal();
    void resetKarplus();
    void resetSupersaw();
    double nextModal();
    double nextKarplus();
    double nextSupersaw();

    InstrumentModel model_ = InstrumentModel::Oscillator;
    double sampleRate_ = 48000.0;
    double frequency_ = 261.6255653005986;
    double damping_ = 0.996;
    double brightness_ = 0.5;
    double detune_ = 0.0;
    double inharmonicity_ = 0.00004;
    double excitation_ = 0.5;
    double drive_ = 1.0;
    int partials_ = 16;
    int voices_ = 7;
    std::uint32_t noiseState_ = 0x12345678u;

    std::vector<double> delayA_;
    std::vector<double> delayB_;
    std::size_t indexA_ = 0;
    std::size_t indexB_ = 0;
    double previousA_ = 0.0;
    double previousB_ = 0.0;
    double bodyLow_ = 0.0;
    double bodyHigh_ = 0.0;
    double pickGain_ = 0.0;
    double age_ = 0.0;

    std::vector<double> phases_;
    std::vector<double> amplitudes_;
    std::vector<double> decays_;
    std::vector<double> partialFrequencies_;

    std::vector<double> oscillatorPhases_;
    double subPhase_ = 0.0;

    std::unique_ptr<BowedStringVoice> bowed_;
    std::unique_ptr<VitalSynthVoice> vital_;
};

}  // namespace mpl
