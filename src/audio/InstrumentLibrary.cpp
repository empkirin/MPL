#include "mpl/audio/InstrumentLibrary.hpp"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <string>
#include <vector>

namespace mpl {
namespace {

constexpr double kPi = 3.14159265358979323846;

std::string normalize(std::string text) {
    std::transform(text.begin(), text.end(), text.begin(),
                   [](unsigned char character) { return static_cast<char>(std::tolower(character)); });
    text.erase(std::remove_if(text.begin(), text.end(),
                              [](unsigned char character) {
                                  return character == ' ' || character == '-' || character == '_';
                              }),
               text.end());
    return text;
}

const InstrumentPreset kPresets[] = {
    {"ConcertPiano",
     InstrumentModel::ModalPiano,
     AdsrEnvelope{0.001, 0.05, 0.84, 0.42},
     0.62f,
     0.0,
     0.62,
     0.0,
     0.000045,
     0.55,
     1.0,
     24,
     2},
    {"StringEnsemble",
     InstrumentModel::BowedString,
     AdsrEnvelope{0.055, 0.2, 0.85, 0.55},
     0.3f,
     0.9992,
     0.42,
     0.002,
     0.0,
     0.016,
     1.0,
     24,
     2},
    {"NylonGuitar",
     InstrumentModel::KarplusStrong,
     AdsrEnvelope{0.001, 0.2, 0.72, 0.18},
     0.65f,
     0.9987,
     0.48,
     0.0,
     0.00008,
     0.52,
     1.05,
     0,
     0},
    {"SteelGuitar",
     InstrumentModel::KarplusStrong,
     AdsrEnvelope{0.001, 0.15, 0.78, 0.16},
     0.78f,
     0.9991,
     0.58,
     0.0,
     0.00004,
     0.64,
     1.55,
     0,
     0},
    {"HyperSynth",
     InstrumentModel::Supersaw,
     AdsrEnvelope{0.004, 0.14, 0.8, 0.3},
     0.34f,
     0.0,
     0.5,
     0.022,
     0.0,
     0.0,
     1.0,
     0,
     7},
    {"FeltPiano", InstrumentModel::ModalPiano, AdsrEnvelope{0.002, 0.08, 0.8, 0.45}, 0.55f, 0.0, 0.46, 0.0, 0.00002, 0.4, 1.0, 16, 2},
    {"GlassBell", InstrumentModel::ModalPiano, AdsrEnvelope{0.001, 0.05, 0.55, 0.5}, 0.42f, 0.0, 0.86, 0.0, 0.0008, 0.25, 1.0, 12, 1},
    {"MusicBox", InstrumentModel::ModalPiano, AdsrEnvelope{0.001, 0.08, 0.6, 0.4}, 0.4f, 0.0, 0.78, 0.0, 0.00045, 0.3, 1.0, 10, 2},
    {"Marimba", InstrumentModel::ModalPiano, AdsrEnvelope{0.001, 0.06, 0.35, 0.2}, 0.5f, 0.0, 0.58, 0.0, 0.0012, 0.35, 1.0, 8, 1},
    {"Kalimba", InstrumentModel::ModalPiano, AdsrEnvelope{0.001, 0.05, 0.4, 0.25}, 0.45f, 0.0, 0.64, 0.0, 0.0007, 0.3, 1.0, 10, 1},
    {"Celesta", InstrumentModel::ModalPiano, AdsrEnvelope{0.001, 0.06, 0.45, 0.35}, 0.4f, 0.0, 0.76, 0.0, 0.0005, 0.28, 1.0, 14, 2},
    {"ToyPiano", InstrumentModel::ModalPiano, AdsrEnvelope{0.001, 0.04, 0.35, 0.2}, 0.42f, 0.0, 0.68, 0.0, 0.0009, 0.4, 1.0, 12, 1},
    {"BellPad", InstrumentModel::ModalPiano, AdsrEnvelope{0.02, 0.15, 0.7, 0.6}, 0.38f, 0.0, 0.82, 0.0, 0.00035, 0.18, 1.0, 20, 2},
    {"Koto", InstrumentModel::KarplusStrong, AdsrEnvelope{0.001, 0.16, 0.62, 0.18}, 0.62f, 0.9988, 0.56, 0.0, 0.00012, 0.62, 1.1, 0, 0},
    {"Harp", InstrumentModel::KarplusStrong, AdsrEnvelope{0.001, 0.2, 0.6, 0.3}, 0.55f, 0.9993, 0.5, 0.0, 0.00005, 0.45, 1.0, 0, 0},
    {"Banjo", InstrumentModel::KarplusStrong, AdsrEnvelope{0.001, 0.08, 0.5, 0.12}, 0.48f, 0.9978, 0.82, 0.0, 0.0002, 0.7, 1.2, 0, 0},
    {"Ukulele", InstrumentModel::KarplusStrong, AdsrEnvelope{0.001, 0.12, 0.55, 0.15}, 0.5f, 0.9982, 0.6, 0.0, 0.00015, 0.55, 1.05, 0, 0},
    {"MutedGuitar", InstrumentModel::KarplusStrong, AdsrEnvelope{0.001, 0.06, 0.35, 0.08}, 0.55f, 0.9945, 0.38, 0.0, 0.00003, 0.4, 1.0, 0, 0},
    {"Dulcimer", InstrumentModel::KarplusStrong, AdsrEnvelope{0.001, 0.14, 0.55, 0.2}, 0.45f, 0.9990, 0.7, 0.0, 0.00025, 0.5, 1.15, 0, 0},
    {"Violin", InstrumentModel::BowedString, AdsrEnvelope{0.04, 0.2, 0.85, 0.5}, 0.34f, 0.9992, 0.4, 0.0015, 0.0, 0.012, 1.0, 20, 2},
    {"Viola", InstrumentModel::BowedString, AdsrEnvelope{0.05, 0.2, 0.85, 0.55}, 0.32f, 0.9992, 0.36, 0.002, 0.0, 0.012, 1.0, 20, 2},
    {"Cello", InstrumentModel::BowedString, AdsrEnvelope{0.07, 0.25, 0.86, 0.65}, 0.34f, 0.9994, 0.3, 0.0018, 0.0, 0.01, 1.0, 18, 2},
    {"StringPadSlow", InstrumentModel::BowedString, AdsrEnvelope{0.18, 0.3, 0.9, 0.8}, 0.24f, 0.9995, 0.32, 0.002, 0.0, 0.007, 1.0, 24, 3},
    {"OctaveStrings", InstrumentModel::BowedString, AdsrEnvelope{0.08, 0.2, 0.88, 0.6}, 0.26f, 0.9994, 0.36, 0.003, 0.0, 0.009, 1.0, 24, 3},
    {"NeonLead", InstrumentModel::Supersaw, AdsrEnvelope{0.003, 0.12, 0.72, 0.22}, 0.3f, 0.0, 0.62, 0.018, 0.0, 0.0, 1.2, 0, 7},
    {"WideSaw", InstrumentModel::Supersaw, AdsrEnvelope{0.01, 0.2, 0.8, 0.4}, 0.26f, 0.0, 0.55, 0.034, 0.0, 0.0, 1.0, 0, 9},
    {"SoftSaw", InstrumentModel::Supersaw, AdsrEnvelope{0.05, 0.25, 0.8, 0.5}, 0.25f, 0.0, 0.4, 0.012, 0.0, 0.0, 1.0, 0, 5},
    {"GlassSaw", InstrumentModel::Supersaw, AdsrEnvelope{0.005, 0.1, 0.65, 0.25}, 0.24f, 0.0, 0.78, 0.022, 0.0, 0.0, 1.0, 0, 6},
    {"FifthSaw", InstrumentModel::Supersaw, AdsrEnvelope{0.005, 0.15, 0.72, 0.3}, 0.26f, 0.0, 0.58, 0.014, 0.0, 0.0, 1.0, 0, 6},
    {"TranceGate", InstrumentModel::Supersaw, AdsrEnvelope{0.002, 0.06, 0.6, 0.12}, 0.3f, 0.0, 0.66, 0.026, 0.0, 0.0, 1.3, 0, 7},
    {"ReeseBass", InstrumentModel::Supersaw, AdsrEnvelope{0.01, 0.2, 0.85, 0.2}, 0.34f, 0.0, 0.32, 0.038, 0.0, 0.0, 1.0, 0, 5},
    {"DetunedStack", InstrumentModel::Supersaw, AdsrEnvelope{0.008, 0.18, 0.75, 0.35}, 0.25f, 0.0, 0.5, 0.045, 0.0, 0.0, 1.0, 0, 10},};

bool matches(const std::string& name, const std::string& alias) {
    return name.find(alias) != std::string::npos;
}

}  // namespace

const InstrumentPreset* findInstrumentPreset(std::string_view requested) {
    const std::string name = normalize(std::string(requested));
    for (const InstrumentPreset& preset : kPresets) {
        const std::string presetName = normalize(preset.name);
        if (name == presetName || name.find(presetName) != std::string::npos) {
            return &preset;
        }
    }
    if (matches(name, "concertpiano") || matches(name, "piano/concert") ||
        matches(name, "feltpiano")) {
        return &kPresets[0];
    }
    if (matches(name, "stringensemble") || matches(name, "strings/ensemble") ||
        matches(name, "violin") || matches(name, "cello")) {
        return &kPresets[1];
    }
    if (matches(name, "nylonguitar") || matches(name, "guitar/nylon") ||
        matches(name, "nylonstring")) {
        return &kPresets[2];
    }
    if (matches(name, "steelguitar") || matches(name, "guitar/steel") ||
        matches(name, "steelstring")) {
        return &kPresets[3];
    }
    if (matches(name, "hypersynth") || matches(name, "synth/supersaw") ||
        matches(name, "supersaw")) {
        return &kPresets[4];
    }
    return nullptr;
}

std::optional<InstrumentAsset> makeInstrumentAsset(std::string_view name) {
    const InstrumentPreset* preset = findInstrumentPreset(name);
    if (preset == nullptr) {
        std::string lowered(name);
        std::transform(lowered.begin(), lowered.end(), lowered.begin(),
                       [](unsigned char character) {
                           return static_cast<char>(std::tolower(character));
                       });
        if (lowered.find("vital") == std::string::npos) {
            return std::nullopt;
        }
        const VitalPatch* vital = findVitalPatch(name);
        if (vital == nullptr) {
            return std::nullopt;
        }
        InstrumentAsset asset;
        asset.id = vital->name;
        asset.version = "vital-1";
        asset.modelPreset = vital->name;
        asset.model = InstrumentModel::Vital;
        asset.envelope = AdsrEnvelope{0.001, 0.0, 1.0, vital->releaseSeconds};
        asset.gain = vital->gain;
        return asset;
    }

    InstrumentAsset asset;
    asset.id = preset->name;
    asset.version = "library-1";
    asset.modelPreset = preset->name;
    asset.model = preset->model;
    asset.envelope = preset->envelope;
    asset.gain = preset->model == InstrumentModel::BowedString ? 1.0f : preset->gain;
    asset.modelDamping = preset->damping;
    asset.modelBrightness = preset->brightness;
    asset.modelDetune = preset->detune;
    asset.modelInharmonicity = preset->inharmonicity;
    asset.modelExcitation = preset->excitation;
    asset.modelDrive = preset->drive;
    asset.modelPartials = preset->partials;
    asset.modelVoices = preset->voices;
    return asset;
}

std::vector<std::string> instrumentLibraryNames() {
    std::vector<std::string> names;
    for (const InstrumentPreset& preset : kPresets) names.push_back(preset.name);
    for (const std::string& name : vitalPatchNames()) names.push_back(name);
    return names;
}

InstrumentVoice::InstrumentVoice(const InstrumentAsset& instrument, int midi, int sampleRate,
                                 std::uint32_t seed, float velocity)
    : model_(instrument.model),
      sampleRate_(static_cast<double>(std::max(1, sampleRate))),
      frequency_(440.0 * std::pow(2.0, (midi - 69.0) / 12.0)),
      damping_(std::clamp(instrument.modelDamping, 0.0, 0.99999)),
      brightness_(std::clamp(instrument.modelBrightness, 0.0, 1.0)),
      detune_(std::clamp(instrument.modelDetune, 0.0, 0.08)),
      inharmonicity_(std::max(0.0, instrument.modelInharmonicity)),
      excitation_(std::clamp(instrument.modelExcitation, 0.0, 2.0)),
      drive_(std::clamp(instrument.modelDrive, 0.5, 4.0)),
      partials_(std::clamp(instrument.modelPartials, 1, 32)),
      voices_(std::clamp(instrument.modelVoices, 1, 16)),
      noiseState_(seed | 1u) {
    switch (model_) {
        case InstrumentModel::ModalPiano:
            resetModal();
            break;
        case InstrumentModel::KarplusStrong:
            resetKarplus();
            break;
        case InstrumentModel::BowedString: {
            const std::string presetName = instrument.modelPreset.empty()
                                               ? instrument.id
                                               : instrument.modelPreset;
            const BowedStringPatch* patch = findBowedStringPatch(presetName);
            if (patch == nullptr) {
                patch = findBowedStringPatch("Violin");
            }
            if (patch != nullptr) {
                bowed_ = std::make_unique<BowedStringVoice>(*patch, midi, sampleRate,
                                                            seed, velocity);
            }
            break;
        }
        case InstrumentModel::Supersaw:
            resetSupersaw();
            break;
        case InstrumentModel::Vital: {
            const std::string presetName = instrument.modelPreset.empty()
                                               ? instrument.id
                                               : instrument.modelPreset;
            const VitalPatch* patch = findVitalPatch(presetName);
            if (patch == nullptr) {
                patch = findVitalPatch("VitalAurora");
            }
            if (patch != nullptr) {
                vital_ = std::make_unique<VitalSynthVoice>(*patch, midi, sampleRate, seed,
                                                           velocity);
            }
            break;
        }
        case InstrumentModel::Oscillator:
        case InstrumentModel::Sample:
            break;
    }
}

InstrumentVoice::~InstrumentVoice() = default;

double InstrumentVoice::nextSample() {
    if (vital_ != nullptr) {
        double left = 0.0;
        double right = 0.0;
        vital_->nextSample(left, right);
        return (left + right) * 0.5;
    }
    if (bowed_ != nullptr) {
        return bowed_->nextSample();
    }
    return nextSampleMono();
}

void InstrumentVoice::nextSample(double& left, double& right) {
    if (vital_ != nullptr) {
        vital_->nextSample(left, right);
        return;
    }
    if (bowed_ != nullptr) {
        bowed_->nextSample(left, right);
        return;
    }
    const double value = nextSampleMono();
    left = value;
    right = value;
}

double InstrumentVoice::nextSampleMono() {
    switch (model_) {
        case InstrumentModel::ModalPiano:
            return nextModal();
        case InstrumentModel::KarplusStrong:
            return nextKarplus();
        case InstrumentModel::BowedString:
            return bowed_ != nullptr ? bowed_->nextSample() : 0.0;
        case InstrumentModel::Supersaw:
            return nextSupersaw();
        case InstrumentModel::Vital:
            return vital_ != nullptr ? vital_->nextSample() : 0.0;
        case InstrumentModel::Oscillator:
        case InstrumentModel::Sample:
            return 0.0;
    }
    return 0.0;
}

void InstrumentVoice::resetModal() {
    const int banks = std::max(1, voices_);
    const std::size_t count = static_cast<std::size_t>(partials_) * static_cast<std::size_t>(banks);
    phases_.assign(count, 0.0);
    amplitudes_.assign(count, 0.0);
    decays_.assign(count, 0.0);
    partialFrequencies_.assign(count, 0.0);
    for (int bank = 0; bank < banks; ++bank) {
        const double detune = 1.0 + (static_cast<double>(bank) - (banks - 1) * 0.5) * 0.0008;
        for (int partial = 1; partial <= partials_; ++partial) {
            const std::size_t index = static_cast<std::size_t>(bank * partials_ + partial - 1);
            const double frequency = frequency_ * detune * partial *
                                     (1.0 + inharmonicity_ * partial * partial);
            partialFrequencies_[index] = frequency;
            phases_[index] = std::fmod(0.17 * partial + 0.11 * bank +
                                           static_cast<double>(noiseState_ % 97) / 97.0,
                                       1.0);
            if (frequency >= sampleRate_ * 0.46) {
                continue;
            }
            amplitudes_[index] = std::pow(static_cast<double>(partial), -1.36) *
                                 (partial == 1 ? 1.0 : 0.72) /
                                 static_cast<double>(banks);
            decays_[index] = std::exp(-(0.62 + 0.175 * partial) / sampleRate_);
        }
    }
    bodyLow_ = 0.0;
    bodyHigh_ = 0.0;
    pickGain_ = 0.035;
    age_ = 0.0;
}

void InstrumentVoice::resetKarplus() {
    const int length = std::clamp(static_cast<int>(std::lround(sampleRate_ / frequency_)), 2,
                                  static_cast<int>(sampleRate_));
    delayA_.assign(static_cast<std::size_t>(length), 0.0);
    double previous = 0.0;
    for (int index = 0; index < length; ++index) {
        noiseState_ = noiseState_ * 1664525u + 1013904223u;
        const double raw = static_cast<double>(noiseState_) / 2147483648.0 - 1.0;
        const double filtered = brightness_ * raw + (1.0 - brightness_) * previous;
        previous = raw;
        delayA_[static_cast<std::size_t>(index)] = filtered * excitation_ * 0.32;
    }
    indexA_ = 0;
    previousA_ = 0.0;
    bodyLow_ = 0.0;
    bodyHigh_ = 0.0;
    pickGain_ = excitation_ * 0.12;
}

void InstrumentVoice::resetSupersaw() {
    oscillatorPhases_.assign(static_cast<std::size_t>(voices_), 0.0);
    for (int voice = 0; voice < voices_; ++voice) {
        oscillatorPhases_[static_cast<std::size_t>(voice)] =
            std::fmod(0.13 * (voice + 1) + static_cast<double>(noiseState_ % 89) / 89.0, 1.0);
    }
    subPhase_ = 0.0;
}

double InstrumentVoice::nextModal() {
    double value = 0.0;
    const int banks = std::max(1, voices_);
    for (int bank = 0; bank < banks; ++bank) {
        for (int partial = 1; partial <= partials_; ++partial) {
            const std::size_t index = static_cast<std::size_t>(bank * partials_ + partial - 1);
            if (amplitudes_[index] <= 1e-8) continue;
            value += std::sin(2.0 * kPi * phases_[index]) * amplitudes_[index];
            phases_[index] += partialFrequencies_[index] / sampleRate_;
            phases_[index] -= std::floor(phases_[index]);
            amplitudes_[index] *= decays_[index];
        }
    }

    // The soundboard/body removes the brittle, organ-like top end of a pure
    // partial bank and gives the piano a physical wooden resonance.
    bodyLow_ += 0.02 * (value - bodyLow_);
    bodyHigh_ += 0.006 * (value - bodyHigh_);
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    const double hammer = (static_cast<double>(noiseState_) / 2147483648.0 - 1.0) * pickGain_;
    pickGain_ *= 0.999;
    age_ += 1.0 / sampleRate_;
    const double attack = 1.0 - std::exp(-age_ * 180.0);
    return (value * 0.76 + bodyLow_ * 0.18 + bodyHigh_ * 0.16 + hammer) * attack * 0.9;
}

double InstrumentVoice::nextKarplus() {
    if (delayA_.empty()) return 0.0;
    const double current = delayA_[indexA_];
    const double filtered = 0.5 * (current + previousA_);
    previousA_ = current;
    const double voiced = brightness_ * current + (1.0 - brightness_) * filtered;
    delayA_[indexA_] = damping_ * voiced;
    indexA_ = (indexA_ + 1) % delayA_.size();

    // A little fixed body resonance and pick noise keeps the plucked model
    // from collapsing into a dry, bell-like periodic tone.
    bodyLow_ += 0.08 * (current - bodyLow_);
    bodyHigh_ += 0.018 * (current - bodyHigh_);
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    const double pick = (static_cast<double>(noiseState_) / 2147483648.0 - 1.0) * pickGain_;
    pickGain_ *= 0.995;
    const double body = current * 0.72 + bodyLow_ * 0.2 + bodyHigh_ * 0.12 + pick;
    if (drive_ > 1.0) {
        return std::tanh(body * drive_) / std::tanh(drive_);
    }
    return body;
}

double InstrumentVoice::nextSupersaw() {
    if (oscillatorPhases_.empty()) return 0.0;
    double value = 0.0;
    for (int voice = 0; voice < voices_; ++voice) {
        const double spread = (voices_ > 1)
                                  ? (static_cast<double>(voice) / (voices_ - 1) - 0.5) * 2.0
                                  : 0.0;
        const double detune = 1.0 + detune_ * spread;
        oscillatorPhases_[static_cast<std::size_t>(voice)] += frequency_ * detune / sampleRate_;
        oscillatorPhases_[static_cast<std::size_t>(voice)] -=
            std::floor(oscillatorPhases_[static_cast<std::size_t>(voice)]);
        value += (2.0 * oscillatorPhases_[static_cast<std::size_t>(voice)] - 1.0) *
                 (0.12 / static_cast<double>(std::max(1, voices_ / 2)));
    }
    subPhase_ += frequency_ * 0.5 / sampleRate_;
    subPhase_ -= std::floor(subPhase_);
    value += std::sin(2.0 * kPi * subPhase_) * 0.24;
    return value * 1.1;
}

}  // namespace mpl
