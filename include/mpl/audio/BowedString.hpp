#pragma once

#include <cstdint>
#include <string>
#include <string_view>
#include <vector>

namespace mpl {

/// One body resonance of a bowed instrument.
struct BowedBodyMode {
    double frequency = 1000.0;
    double gainDb = 3.0;
    double q = 2.0;
};

/// A complete bowed-string patch.
///
/// The instrument is a hybrid digital-waveguide model: a delay-line string loop
/// is excited by a bow-pressure pulse and rosin noise, a bow-position comb
/// shapes the excitation spectrum, and the bridge output feeds a bank of body
/// resonances. Bow position, pressure, speed, vibrato, ensemble detune and
/// stereo placement are exposed as patch controls, following the expressive
/// control model popularised by Audio Modeling's SWAM strings. The waveguide
/// and body construction follows the McIntyre-Schumacher-Woodhouse / Julius
/// Smith lineage of bowed-string models.
///
/// This is an independent implementation; no STK, SWAM or GPL code is vendored.
struct BowedStringPatch {
    std::string name;
    float gain = 0.5f;

    double bowPosition = 0.12;
    double bowPressure = 0.5;
    double bowSpeed = 0.55;
    double bowNoise = 0.015;
    double rosin = 0.2;
    double bowPressureVariation = 0.06;

    double loopPole = 0.66;
    double loopGain = 0.95;
    double dispersion = 0.06;
    double brightness = 0.55;

    double vibratoRate = 5.4;
    double vibratoDepthCents = 7.0;
    double vibratoDelay = 0.22;
    double pitchDriftCents = 1.5;

    double attack = 0.02;
    double releaseSeconds = 0.28;

    double bodySize = 1.0;
    double bodyQ = 1.0;
    int bodyModeCount = 6;
    std::vector<BowedBodyMode> bodyModes;

    int ensemble = 1;
    double detuneCents = 0.0;
    double stereoWidth = 0.2;
    double humanize = 0.15;
};

const BowedStringPatch* findBowedStringPatch(std::string_view name);
std::vector<std::string> bowedStringPatchNames();

/// A single played note. The voice can contain a small ensemble of detuned
/// strings; the body filter is applied after the string sum so the cost does
/// not multiply by the section size.
class BowedStringVoice {
public:
    BowedStringVoice(const BowedStringPatch& patch, int midi, int sampleRate,
                     std::uint32_t seed, float velocity = 1.0f);

    void nextSample(double& left, double& right);
    double nextSample();

private:
    struct DelayLine {
        std::vector<double> samples;
        std::size_t writeIndex = 0;

        void resize(std::size_t size);
        void clear();
        double read(double delay) const;
        void push(double value);
    };

public:
    struct Biquad {
        double b0 = 1.0;
        double b1 = 0.0;
        double b2 = 0.0;
        double a1 = 0.0;
        double a2 = 0.0;
        double z1 = 0.0;
        double z2 = 0.0;

        double process(double input);
        void clear();
    };

private:
    struct StringState {
        DelayLine line;
        DelayLine bowComb;
        double loopState = 0.0;
        double lastIn = 0.0;
        double lastOut = 0.0;
        double leftGain = 0.7071;
        double rightGain = 0.7071;
        double baseDelay = 100.0;
        double beta = 0.12;
        double detuneRatio = 1.0;
        double phase = 0.0;
    };

    void buildBody();
    double nextString(StringState& string, double bowVelocity, double pressure,
                      double vibratoRatio, double noise);

    BowedStringPatch patch_;
    double sampleRate_ = 48000.0;
    double frequency_ = 261.6255653005986;
    double velocity_ = 0.8;
    double age_ = 0.0;
    std::uint32_t noiseState_ = 0x12345678u;

    std::vector<StringState> strings_;
    std::vector<Biquad> bodyLeft_;
    std::vector<Biquad> bodyRight_;
    Biquad outputLeft_;
    Biquad outputRight_;

    double vibratoPhase_ = 0.0;
    double pressurePhase_ = 0.0;
    double driftPhase_ = 0.0;
    double bowEnvelope_ = 0.0;
    double rosinBurst_ = 0.0;
    double noiseLow_ = 0.0;
};

}  // namespace mpl
