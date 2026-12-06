#include "mpl/audio/BowedString.hpp"

#include <algorithm>
#include <array>
#include <cmath>
#include <cstddef>
#include <string>
#include <vector>

namespace mpl {
namespace {

constexpr double kPi = 3.14159265358979323846;

std::string normalize(std::string text) {
    std::transform(text.begin(), text.end(), text.begin(),
                   [](unsigned char character) {
                       return static_cast<char>(std::tolower(character));
                   });
    text.erase(std::remove_if(text.begin(), text.end(),
                              [](unsigned char character) {
                                  return character == ' ' || character == '-' ||
                                         character == '_' || character == '/';
                              }),
               text.end());
    return text;
}

BowedStringPatch makeViolin() {
    BowedStringPatch patch;
    patch.name = "Violin";
    patch.gain = 0.23f;
    patch.bowPosition = 0.127;
    patch.bowPressure = 0.5;
    patch.bowSpeed = 0.6;
    patch.bowNoise = 0.014;
    patch.rosin = 0.22;
    patch.bowPressureVariation = 0.06;
    patch.loopPole = 0.658;
    patch.loopGain = 0.95;
    patch.dispersion = 0.04;
    patch.brightness = 0.62;
    patch.vibratoRate = 5.6;
    patch.vibratoDepthCents = 8.5;
    patch.vibratoDelay = 0.22;
    patch.pitchDriftCents = 1.2;
    patch.attack = 0.025;
    patch.releaseSeconds = 0.3;
    patch.bodySize = 1.0;
    patch.bodyQ = 1.0;
    patch.bodyModeCount = 6;
    patch.bodyModes = {
        {280.0, 4.8, 3.2}, {460.0, 4.2, 3.0}, {700.0, 3.4, 2.6},
        {1100.0, 2.6, 2.2}, {2500.0, 1.8, 1.8}, {3500.0, 1.4, 1.5}};
    patch.ensemble = 1;
    patch.stereoWidth = 0.12;
    patch.humanize = 0.12;
    return patch;
}

BowedStringPatch makeViola() {
    BowedStringPatch patch = makeViolin();
    patch.name = "Viola";
    patch.gain = 0.21f;
    patch.bowPosition = 0.12;
    patch.bowPressure = 0.52;
    patch.brightness = 0.5;
    patch.loopPole = 0.67;
    patch.vibratoRate = 5.1;
    patch.vibratoDepthCents = 7.5;
    patch.bodyModes = {
        {220.0, 5.2, 3.0}, {360.0, 4.6, 2.8}, {560.0, 3.8, 2.5},
        {900.0, 2.8, 2.1}, {2000.0, 1.8, 1.7}, {3000.0, 1.2, 1.4}};
    patch.ensemble = 1;
    patch.stereoWidth = 0.14;
    return patch;
}

BowedStringPatch makeCello() {
    BowedStringPatch patch = makeViolin();
    patch.name = "Cello";
    patch.gain = 0.24f;
    patch.bowPosition = 0.1;
    patch.bowPressure = 0.56;
    patch.brightness = 0.45;
    patch.bowSpeed = 0.55;
    patch.bowNoise = 0.018;
    patch.loopPole = 0.72;
    patch.loopGain = 0.957;
    patch.vibratoRate = 5.0;
    patch.vibratoDepthCents = 7.0;
    patch.vibratoDelay = 0.28;
    patch.bodyModes = {
        {100.0, 6.0, 2.6}, {170.0, 5.0, 2.5}, {280.0, 4.2, 2.3},
        {450.0, 3.2, 2.0}, {900.0, 2.2, 1.8}, {1800.0, 1.4, 1.5}};
    patch.bodySize = 1.0;
    patch.bodyQ = 1.0;
    patch.ensemble = 1;
    patch.stereoWidth = 0.12;
    return patch;
}

BowedStringPatch makeEnsemble() {
    BowedStringPatch patch = makeViolin();
    patch.name = "StringEnsemble";
    patch.gain = 0.145f;
    patch.bowPosition = 0.12;
    patch.bowPressure = 0.5;
    patch.bowSpeed = 0.55;
    patch.bowNoise = 0.022;
    patch.brightness = 0.55;
    patch.loopPole = 0.67;
    patch.loopGain = 0.95;
    patch.vibratoDepthCents = 6.0;
    patch.attack = 0.06;
    patch.releaseSeconds = 0.5;
    patch.bodyModes = {
        {260.0, 4.6, 2.8}, {430.0, 4.0, 2.6}, {680.0, 3.4, 2.3},
        {1100.0, 2.6, 2.0}, {2400.0, 1.8, 1.6}, {3200.0, 1.2, 1.4}};
    patch.ensemble = 3;
    patch.detuneCents = 7.0;
    patch.stereoWidth = 0.75;
    patch.humanize = 0.25;
    return patch;
}

BowedStringPatch makeSlowPad() {
    BowedStringPatch patch = makeEnsemble();
    patch.name = "StringPadSlow";
    patch.gain = 0.12f;
    patch.bowPressure = 0.58;
    patch.bowSpeed = 0.38;
    patch.bowNoise = 0.018;
    patch.brightness = 0.4;
    patch.loopPole = 0.75;
    patch.loopGain = 0.962;
    patch.vibratoDepthCents = 4.5;
    patch.attack = 0.22;
    patch.releaseSeconds = 0.8;
    patch.bodyModes = {
        {200.0, 5.0, 2.4}, {330.0, 4.4, 2.2}, {520.0, 3.6, 2.0},
        {850.0, 2.6, 1.8}, {1700.0, 1.6, 1.5}, {2600.0, 1.0, 1.3}};
    patch.ensemble = 3;
    patch.detuneCents = 10.0;
    patch.stereoWidth = 0.85;
    patch.humanize = 0.3;
    return patch;
}

BowedStringPatch makeOctaveStrings() {
    BowedStringPatch patch = makeEnsemble();
    patch.name = "OctaveStrings";
    patch.gain = 0.155f;
    patch.bowPosition = 0.13;
    patch.bowPressure = 0.46;
    patch.loopPole = 0.64;
    patch.loopGain = 0.95;
    patch.attack = 0.045;
    patch.releaseSeconds = 0.4;
    patch.ensemble = 2;
    patch.detuneCents = 5.0;
    patch.stereoWidth = 0.6;
    return patch;
}

const std::vector<BowedStringPatch>& patches() {
    static const std::vector<BowedStringPatch> library = {
        makeViolin(), makeViola(), makeCello(), makeEnsemble(),
        makeSlowPad(), makeOctaveStrings()};
    return library;
}

void setPeaking(BowedStringVoice::Biquad& filter, double frequency, double q,
                double gainDb, double sampleRate) {
    const double safeFrequency = std::clamp(frequency, 20.0, sampleRate * 0.45);
    const double a = std::pow(10.0, gainDb / 40.0);
    const double w0 = 2.0 * kPi * safeFrequency / sampleRate;
    const double cosine = std::cos(w0);
    const double alpha = std::sin(w0) / (2.0 * std::max(0.1, q));
    const double a0 = 1.0 + alpha / a;
    filter.b0 = (1.0 + alpha * a) / a0;
    filter.b1 = (-2.0 * cosine) / a0;
    filter.b2 = (1.0 - alpha * a) / a0;
    filter.a1 = (-2.0 * cosine) / a0;
    filter.a2 = (1.0 - alpha / a) / a0;
    filter.z1 = 0.0;
    filter.z2 = 0.0;
}

void setLowpass(BowedStringVoice::Biquad& filter, double frequency, double q,
                double sampleRate) {
    const double safeFrequency = std::clamp(frequency, 20.0, sampleRate * 0.45);
    const double w0 = 2.0 * kPi * safeFrequency / sampleRate;
    const double cosine = std::cos(w0);
    const double alpha = std::sin(w0) / (2.0 * std::max(0.1, q));
    const double a0 = 1.0 + alpha;
    filter.b0 = (1.0 - cosine) * 0.5 / a0;
    filter.b1 = (1.0 - cosine) / a0;
    filter.b2 = (1.0 - cosine) * 0.5 / a0;
    filter.a1 = -2.0 * cosine / a0;
    filter.a2 = (1.0 - alpha) / a0;
    filter.z1 = 0.0;
    filter.z2 = 0.0;
}

}  // namespace

const BowedStringPatch* findBowedStringPatch(std::string_view requested) {
    const std::string name = normalize(std::string(requested));
    for (const BowedStringPatch& patch : patches()) {
        const std::string patchName = normalize(patch.name);
        if (name == patchName || name.find(patchName) != std::string::npos) {
            return &patch;
        }
    }

    struct Alias {
        const char* text;
        const char* patch;
    };
    static const Alias aliases[] = {
        {"violin", "Violin"},       {"fiddle", "Violin"},
        {"viola", "Viola"},         {"cello", "Cello"},
        {"strings", "StringEnsemble"}, {"ensemble", "StringEnsemble"},
        {"section", "StringEnsemble"}, {"slowstrings", "StringPadSlow"},
        {"slowpad", "StringPadSlow"}, {"octave", "OctaveStrings"},
    };
    for (const Alias& alias : aliases) {
        if (name.find(normalize(alias.text)) != std::string::npos) {
            for (const BowedStringPatch& patch : patches()) {
                if (patch.name == alias.patch) {
                    return &patch;
                }
            }
        }
    }
    return nullptr;
}

std::vector<std::string> bowedStringPatchNames() {
    std::vector<std::string> names;
    for (const BowedStringPatch& patch : patches()) {
        names.push_back(patch.name);
    }
    return names;
}

void BowedStringVoice::DelayLine::resize(std::size_t size) {
    samples.assign(std::max<std::size_t>(8, size), 0.0);
    writeIndex = 0;
}

void BowedStringVoice::DelayLine::clear() {
    std::fill(samples.begin(), samples.end(), 0.0);
    writeIndex = 0;
}

double BowedStringVoice::DelayLine::read(double delay) const {
    if (samples.empty()) {
        return 0.0;
    }
    const double size = static_cast<double>(samples.size());
    double position = static_cast<double>(writeIndex) - std::max(1.0, delay);
    while (position < 0.0) {
        position += size;
    }
    const std::size_t index0 = static_cast<std::size_t>(position) % samples.size();
    const std::size_t index1 = (index0 + 1) % samples.size();
    const double fraction = position - std::floor(position);
    return samples[index0] * (1.0 - fraction) + samples[index1] * fraction;
}

void BowedStringVoice::DelayLine::push(double value) {
    if (samples.empty()) {
        return;
    }
    samples[writeIndex] = value;
    writeIndex = (writeIndex + 1) % samples.size();
}

double BowedStringVoice::Biquad::process(double input) {
    const double output = b0 * input + b1 * z1 + b2 * z2 - a1 * z1 -
                          a2 * z2;
    z2 = z1;
    z1 = output;
    return output;
}

void BowedStringVoice::Biquad::clear() {
    z1 = 0.0;
    z2 = 0.0;
}

BowedStringVoice::BowedStringVoice(const BowedStringPatch& patch, int midi,
                                   int sampleRate, std::uint32_t seed, float velocity)
    : patch_(patch),
      sampleRate_(static_cast<double>(std::max(1, sampleRate))),
      frequency_(440.0 * std::pow(2.0, (midi - 69.0) / 12.0)),
      velocity_(static_cast<double>(std::clamp(velocity, 0.0f, 1.0f))),
      noiseState_(seed | 1u) {
    patch_.ensemble = std::clamp(patch_.ensemble, 1, 4);
    patch_.bowPosition = std::clamp(patch_.bowPosition, 0.03, 0.35);
    patch_.bowPressure = std::clamp(patch_.bowPressure, 0.0, 1.0);
    patch_.bowSpeed = std::clamp(patch_.bowSpeed, 0.05, 1.0);
    patch_.bowNoise = std::max(0.0, patch_.bowNoise);
    patch_.rosin = std::max(0.0, patch_.rosin);
    patch_.loopPole = std::clamp(patch_.loopPole, 0.0, 0.985);
    patch_.loopGain = std::clamp(patch_.loopGain, 0.8, 0.995);
    patch_.dispersion = std::clamp(patch_.dispersion, -0.4, 0.4);
    patch_.vibratoDepthCents = std::clamp(patch_.vibratoDepthCents, 0.0, 60.0);
    patch_.attack = std::max(0.001, patch_.attack);
    patch_.stereoWidth = std::clamp(patch_.stereoWidth, 0.0, 1.0);
    patch_.humanize = std::clamp(patch_.humanize, 0.0, 0.6);
    patch_.bodyModeCount = std::clamp(patch_.bodyModeCount, 1, 8);

    const std::size_t maxDelay = static_cast<std::size_t>(
        std::ceil(sampleRate_ / std::max(20.0, frequency_)) + 32);
    strings_.resize(static_cast<std::size_t>(patch_.ensemble));
    for (int index = 0; index < patch_.ensemble; ++index) {
        StringState& string = strings_[static_cast<std::size_t>(index)];
        const double spread = patch_.ensemble > 1
                                  ? 2.0 * static_cast<double>(index) /
                                            static_cast<double>(patch_.ensemble - 1) -
                                        1.0
                                  : 0.0;
        string.detuneRatio =
            std::pow(2.0, patch_.detuneCents * spread / 1200.0);
        const double base = std::max(
            4.0, sampleRate_ / (frequency_ * string.detuneRatio) - 4.0);
        string.baseDelay = base;
        string.beta = std::clamp(
            patch_.bowPosition + patch_.humanize * 0.025 * spread, 0.03, 0.35);
        noiseState_ = noiseState_ * 1664525u + 1013904223u;
        string.phase =
            static_cast<double>(noiseState_ >> 8) / 16777216.0;
        string.line.resize(maxDelay + 8);
        string.bowComb.resize(maxDelay + 8);
        string.line.clear();
        string.bowComb.clear();
        string.loopState = 0.0;
        string.lastIn = 0.0;
        string.lastOut = 0.0;
        const double pan = patch_.stereoWidth * spread;
        const double angle = (pan + 1.0) * 0.25 * kPi;
        const double normalization =
            1.0 / std::sqrt(static_cast<double>(patch_.ensemble));
        string.leftGain = std::cos(angle) * normalization;
        string.rightGain = std::sin(angle) * normalization;
    }

    buildBody();
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    vibratoPhase_ = static_cast<double>(noiseState_ >> 8) / 16777216.0;
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    pressurePhase_ = static_cast<double>(noiseState_ >> 8) / 16777216.0;
    driftPhase_ = static_cast<double>(noiseState_ >> 8) / 16777216.0;
    rosinBurst_ = 1.0;
}

void BowedStringVoice::buildBody() {
    bodyLeft_.clear();
    bodyRight_.clear();
    const int count = std::min<int>(
        patch_.bodyModeCount, static_cast<int>(patch_.bodyModes.size()));
    for (int index = 0; index < count; ++index) {
        const BowedBodyMode& mode = patch_.bodyModes[static_cast<std::size_t>(index)];
        Biquad left;
        Biquad right;
        setPeaking(left, mode.frequency * patch_.bodySize,
                   mode.q * patch_.bodyQ, mode.gainDb, sampleRate_);
        setPeaking(right, mode.frequency * patch_.bodySize,
                   mode.q * patch_.bodyQ, mode.gainDb, sampleRate_);
        bodyLeft_.push_back(left);
        bodyRight_.push_back(right);
    }
    const double bandwidth =
        6000.0 + 8000.0 * std::clamp(patch_.brightness, 0.0, 1.0);
    setLowpass(outputLeft_, bandwidth, 0.7, sampleRate_);
    setLowpass(outputRight_, bandwidth, 0.7, sampleRate_);
}

double BowedStringVoice::nextString(StringState& string, double bowVelocity,
                                    double pressure, double vibratoRatio,
                                    double noise) {
    const double base = std::max(4.0, string.baseDelay * vibratoRatio);
    const double delay = std::clamp(base, 1.0,
                                    static_cast<double>(string.line.samples.size() - 2));
    const double stringOut = string.line.read(delay);

    string.loopState = patch_.loopPole * string.loopState +
                       (1.0 - patch_.loopPole) * stringOut;
    double feedback = patch_.loopGain * string.loopState;
    if (patch_.dispersion > 0.0) {
        const double dispersive = -patch_.dispersion * feedback + string.lastIn +
                                  patch_.dispersion * string.lastOut;
        string.lastIn = feedback;
        string.lastOut = dispersive;
        feedback = dispersive;
    }

    string.phase += frequency_ * string.detuneRatio / sampleRate_;
    string.phase -= std::floor(string.phase);
    const double width = std::clamp(0.055 + 0.3 * (1.0 - pressure), 0.04, 0.42);
    double pulse = 0.0;
    if (string.phase < width) {
        const double position = string.phase / width;
        pulse = std::pow(std::sin(kPi * position), 0.75);
    }

    string.bowComb.push(pulse);
    const double combDelay = std::clamp(string.beta * base, 1.0,
                                       static_cast<double>(string.bowComb.samples.size() - 2));
    const double delayedPulse = string.bowComb.read(combDelay);
    const double excitation =
        (pulse - 0.62 * delayedPulse) * bowVelocity * 1.6 + noise;
    string.line.push(feedback + excitation);
    return stringOut;
}

void BowedStringVoice::nextSample(double& left, double& right) {
    const double envelope = std::min(1.0, age_ / patch_.attack);
    bowEnvelope_ = envelope;
    const double pressure =
        std::clamp(patch_.bowPressure +
                       patch_.bowPressureVariation *
                           std::sin(2.0 * kPi * pressurePhase_) +
                       patch_.bowPressureVariation * 0.5 *
                           std::sin(2.0 * kPi * pressurePhase_ * 2.13),
                   0.0, 1.0);
    const double bowVelocity =
        (0.03 + 0.2 * patch_.bowSpeed) * envelope *
        (0.65 + 0.5 * velocity_);
    const double vibratoRamp = std::clamp(
        (age_ - patch_.vibratoDelay) / 0.35, 0.0, 1.0);
    const double vibratoCents =
        patch_.vibratoDepthCents * vibratoRamp *
        std::sin(2.0 * kPi * vibratoPhase_);
    const double driftCents =
        patch_.pitchDriftCents * std::sin(2.0 * kPi * driftPhase_);
    const double vibratoRatio =
        std::pow(2.0, (vibratoCents + driftCents) / 1200.0);

    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    const double white =
        static_cast<double>(noiseState_ >> 8) / 8388608.0 - 1.0;
    noiseLow_ += 0.35 * (white - noiseLow_);
    const double bowNoise =
        (white - noiseLow_) * patch_.bowNoise *
        (0.35 + 0.65 * envelope) * (0.5 + patch_.bowSpeed);
    const double rosin = white * rosinBurst_ * patch_.rosin;
    rosinBurst_ *= 0.9994;

    double leftSum = 0.0;
    double rightSum = 0.0;
    for (StringState& string : strings_) {
        const double stringOut =
            nextString(string, bowVelocity, pressure, vibratoRatio, bowNoise);
        leftSum += stringOut * string.leftGain;
        rightSum += stringOut * string.rightGain;
    }

    double bodyLeft = leftSum;
    double bodyRight = rightSum;
    for (Biquad& filter : bodyLeft_) {
        bodyLeft = filter.process(bodyLeft);
    }
    for (Biquad& filter : bodyRight_) {
        bodyRight = filter.process(bodyRight);
    }
    bodyLeft = outputLeft_.process(bodyLeft);
    bodyRight = outputRight_.process(bodyRight);

    const double gain = static_cast<double>(patch_.gain) *
                        (0.72 + 0.28 * velocity_);
    left = (bodyLeft + rosin * 0.5) * gain;
    right = (bodyRight + rosin * 0.5) * gain;
    if (!std::isfinite(left)) {
        left = 0.0;
    }
    if (!std::isfinite(right)) {
        right = 0.0;
    }
    left = std::clamp(left, -8.0, 8.0);
    right = std::clamp(right, -8.0, 8.0);

    age_ += 1.0 / sampleRate_;
    vibratoPhase_ += patch_.vibratoRate / sampleRate_;
    vibratoPhase_ -= std::floor(vibratoPhase_);
    pressurePhase_ += 0.37 / sampleRate_;
    pressurePhase_ -= std::floor(pressurePhase_);
    driftPhase_ += 0.23 / sampleRate_;
    driftPhase_ -= std::floor(driftPhase_);
}

double BowedStringVoice::nextSample() {
    double left = 0.0;
    double right = 0.0;
    nextSample(left, right);
    return (left + right) * 0.5;
}

}  // namespace mpl
