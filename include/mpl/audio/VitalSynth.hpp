#pragma once

#include <cstdint>
#include <string>
#include <string_view>
#include <vector>

namespace mpl {

/// Filter responses offered by the independent wavetable instrument.
enum class VitalFilterMode {
    Lowpass,
    Highpass,
    Bandpass,
    Notch,
};

enum class VitalLfoShape {
    Sine,
    Triangle,
    Saw,
    Square,
    SampleHold,
};

struct VitalEnvelope {
    double attack = 0.01;
    double decay = 0.1;
    double sustain = 1.0;
    double release = 0.3;
};

/// A complete patch for the Vital-style wavetable voice.
///
/// The design follows the public architecture of Vital: a multi-frame
/// wavetable oscillator with spectral warping, per-unison table spread,
/// detune and stereo placement, a second oscillator for phase modulation and
/// ring modulation, a state-variable filter with an envelope, two LFOs and a
/// small modulation matrix. The implementation is independent and does not
/// vendor Vital code or its GPL wavetables.
struct VitalPatch {
    std::string name;
    float gain = 0.25f;
    VitalEnvelope amp;

    int unison = 6;
    double detuneCents = 12.0;
    double stereoWidth = 0.8;
    double tablePosition = 0.5;
    double tableSpread = 0.15;
    double warp = 0.2;
    double fmAmount = 0.0;
    double fmRatio = 2.0;
    double ringAmount = 0.0;
    double subGain = 0.1;
    double noiseGain = 0.02;

    VitalFilterMode filterMode = VitalFilterMode::Lowpass;
    double cutoff = 5000.0;
    double resonance = 0.2;
    double filterEnvAmount = 1.0;
    VitalEnvelope filterEnvelope;
    double filterDrive = 1.0;

    double lfo1Rate = 0.2;
    double lfo1Amount = 0.3;
    VitalLfoShape lfo1Shape = VitalLfoShape::Sine;

    double lfo2Rate = 5.0;
    double lfo2Amount = 0.0;
    VitalLfoShape lfo2Shape = VitalLfoShape::Sine;
    double lfo2ToTable = 0.0;
    double lfo2ToAmp = 0.0;
    double lfo2ToPan = 0.0;

    double velocityToCutoff = 0.5;
    double pitchDriftCents = 0.0;
    double releaseSeconds = 0.4;
};

const VitalPatch* findVitalPatch(std::string_view name);
std::vector<std::string> vitalPatchNames();

/// A single note of the wavetable instrument. The voice is stereo because
/// unison placement is part of the patch, and it owns all of its DSP state.
class VitalSynthVoice {
public:
    VitalSynthVoice(const VitalPatch& patch, int midi, int sampleRate, std::uint32_t seed,
                    float velocity = 1.0f);

    void nextSample(double& left, double& right);
    double nextSample();

private:
    struct UnisonVoice {
        double phase = 0.0;
        double ratio = 1.0;
        double leftGain = 0.5;
        double rightGain = 0.5;
        double tableOffset = 0.0;
    };

    struct FilterState {
        double ic1 = 0.0;
        double ic2 = 0.0;
    };

    double oscillatorAt(double phase, double tablePosition) const;
    double envelopeAt(const VitalEnvelope& envelope, double time) const;
    double lfoValue(VitalLfoShape shape, double phase) const;
    void processFilter(double input, double cutoff, double resonance, FilterState& state,
                       double& lowpass, double& bandpass, double& highpass) const;

    VitalPatch patch_;
    double sampleRate_ = 48000.0;
    double frequency_ = 261.6255653005986;
    double velocity_ = 1.0;
    int mip_ = 0;
    std::uint32_t noiseState_ = 0x12345678u;

    std::vector<UnisonVoice> unison_;
    std::vector<FilterState> filterL_;
    std::vector<FilterState> filterR_;

    double secondPhase_ = 0.0;
    double subPhase_ = 0.0;
    double lfo1Phase_ = 0.0;
    double lfo2Phase_ = 0.0;
    double age_ = 0.0;
    double noiseLow_ = 0.0;
    std::uint32_t holdState_ = 0;
};

}  // namespace mpl
