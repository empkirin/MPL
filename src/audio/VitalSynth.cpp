#include "mpl/audio/VitalSynth.hpp"

#include <algorithm>
#include <array>
#include <cctype>
#include <cmath>
#include <cstddef>
#include <string>
#include <vector>

namespace mpl {
namespace {

constexpr int kFrames = 16;
constexpr int kFrameSize = 1024;
constexpr int kMipCount = 8;
constexpr double kPi = 3.14159265358979323846;
constexpr int kMipHarmonics[kMipCount] = {96, 64, 40, 24, 14, 8, 4, 2};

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

struct WavetableLevel {
    std::vector<float> samples;
};

struct WavetableBank {
    std::array<WavetableLevel, kMipCount> mips;
};

double gaussianWeight(double position, double center, double width) {
    const double distance = (position - center) / width;
    return std::exp(-distance * distance);
}

double vowelAmplitude(int harmonic) {
    const double frequency = 110.0 * static_cast<double>(harmonic);
    const double first = 1.0 / (1.0 + std::pow((frequency - 700.0) / 220.0, 2.0));
    const double second = 0.7 / (1.0 + std::pow((frequency - 1250.0) / 300.0, 2.0));
    const double third = 0.35 / (1.0 + std::pow((frequency - 2700.0) / 650.0, 2.0));
    return (0.12 / static_cast<double>(harmonic) + first + second + third) /
           std::pow(static_cast<double>(harmonic), 0.25);
}

double bellAmplitude(int harmonic) {
    switch (harmonic) {
        case 1: return 1.0;
        case 2: return 0.42;
        case 3: return 0.55;
        case 5: return 0.38;
        case 7: return 0.24;
        case 9: return 0.2;
        case 13: return 0.14;
        case 17: return 0.1;
        default: return 0.0;
    }
}

double harmonicAmplitude(int frame, int harmonic) {
    const double position =
        static_cast<double>(frame) / static_cast<double>(kFrames - 1);
    const double sineWeight = gaussianWeight(position, 0.02, 0.12);
    const double triangleWeight = gaussianWeight(position, 0.22, 0.17);
    const double sawWeight = gaussianWeight(position, 0.48, 0.2);
    const double squareWeight = gaussianWeight(position, 0.7, 0.16);
    const double vowelWeight = gaussianWeight(position, 0.86, 0.12);
    const double bellWeight = gaussianWeight(position, 1.0, 0.1);
    const double total = sineWeight + triangleWeight + sawWeight + squareWeight +
                         vowelWeight + bellWeight;
    if (total <= 1e-12) {
        return harmonic == 1 ? 1.0 : 0.0;
    }

    const double n = static_cast<double>(harmonic);
    double amplitude = 0.0;
    if (harmonic == 1) {
        amplitude += sineWeight;
    }
    if ((harmonic & 1) != 0) {
        const double sign = (harmonic % 4 == 1) ? 1.0 : -1.0;
        amplitude += triangleWeight * sign / (n * n);
        amplitude += squareWeight / n;
    }
    amplitude += sawWeight / n;
    amplitude += vowelWeight * vowelAmplitude(harmonic);
    amplitude += bellWeight * bellAmplitude(harmonic);
    return amplitude / total;
}

const WavetableBank& wavetableBank() {
    static const WavetableBank bank = [] {
        WavetableBank built;
        std::array<double, kFrameSize> sine{};
        for (int index = 0; index < kFrameSize; ++index) {
            sine[static_cast<std::size_t>(index)] =
                std::sin(2.0 * kPi * static_cast<double>(index) /
                         static_cast<double>(kFrameSize));
        }

        for (int mip = 0; mip < kMipCount; ++mip) {
            const int maximumHarmonic = kMipHarmonics[mip];
            built.mips[static_cast<std::size_t>(mip)].samples.assign(
                static_cast<std::size_t>(kFrames * kFrameSize), 0.0f);
            for (int frame = 0; frame < kFrames; ++frame) {
                std::vector<double> accumulator(static_cast<std::size_t>(kFrameSize), 0.0);
                for (int harmonic = 1; harmonic <= maximumHarmonic; ++harmonic) {
                    const double amplitude = harmonicAmplitude(frame, harmonic);
                    if (std::fabs(amplitude) <= 1e-9) {
                        continue;
                    }
                    for (int index = 0; index < kFrameSize; ++index) {
                        const int sineIndex =
                            (harmonic * index) % kFrameSize;
                        accumulator[static_cast<std::size_t>(index)] +=
                            amplitude * sine[static_cast<std::size_t>(sineIndex)];
                    }
                }
                double peak = 0.0;
                for (const double value : accumulator) {
                    peak = std::max(peak, std::fabs(value));
                }
                const double scale = peak > 1e-9 ? 0.94 / peak : 0.0;
                float* destination =
                    built.mips[static_cast<std::size_t>(mip)].samples.data() +
                    static_cast<std::size_t>(frame * kFrameSize);
                for (int index = 0; index < kFrameSize; ++index) {
                    destination[index] = static_cast<float>(
                        accumulator[static_cast<std::size_t>(index)] * scale);
                }
            }
        }
        return built;
    }();
    return bank;
}

int chooseMip(double frequency, double sampleRate) {
    const int allowed = static_cast<int>(
        std::floor(0.45 * sampleRate / std::max(1.0, frequency)));
    for (int mip = 0; mip < kMipCount; ++mip) {
        if (kMipHarmonics[mip] <= allowed) {
            return mip;
        }
    }
    return kMipCount - 1;
}

double clamp01(double value) {
    return std::clamp(value, 0.0, 1.0);
}

VitalPatch makeAurora() {
    VitalPatch patch;
    patch.name = "VitalAurora";
    patch.gain = 0.85f;
    patch.amp = VitalEnvelope{0.8, 1.2, 0.9, 2.6};
    patch.unison = 8;
    patch.detuneCents = 16.0;
    patch.stereoWidth = 0.92;
    patch.tablePosition = 0.16;
    patch.tableSpread = 0.18;
    patch.warp = 0.12;
    patch.subGain = 0.08;
    patch.noiseGain = 0.025;
    patch.cutoff = 3800.0;
    patch.resonance = 0.18;
    patch.filterEnvAmount = 0.9;
    patch.filterEnvelope = VitalEnvelope{1.1, 1.4, 0.7, 2.0};
    patch.lfo1Rate = 0.13;
    patch.lfo1Amount = 0.55;
    patch.lfo1Shape = VitalLfoShape::Sine;
    patch.lfo2Rate = 0.071;
    patch.lfo2Amount = 0.35;
    patch.lfo2ToTable = 0.22;
    patch.lfo2ToAmp = 0.12;
    patch.velocityToCutoff = 0.3;
    patch.releaseSeconds = 2.6;
    return patch;
}

VitalPatch makeSeraph() {
    VitalPatch patch;
    patch.name = "VitalSeraph";
    patch.gain = 0.82f;
    patch.amp = VitalEnvelope{0.004, 0.18, 0.86, 0.34};
    patch.unison = 10;
    patch.detuneCents = 24.0;
    patch.stereoWidth = 0.9;
    patch.tablePosition = 0.54;
    patch.tableSpread = 0.1;
    patch.warp = 0.22;
    patch.fmAmount = 0.035;
    patch.fmRatio = 2.0;
    patch.subGain = 0.07;
    patch.cutoff = 7800.0;
    patch.resonance = 0.22;
    patch.filterEnvAmount = 1.4;
    patch.filterEnvelope = VitalEnvelope{0.005, 0.25, 0.45, 0.3};
    patch.lfo1Rate = 5.1;
    patch.lfo1Amount = 0.08;
    patch.lfo1Shape = VitalLfoShape::Sine;
    patch.lfo2Rate = 0.17;
    patch.lfo2Amount = 0.3;
    patch.lfo2ToTable = 0.2;
    patch.velocityToCutoff = 0.9;
    patch.releaseSeconds = 0.34;
    return patch;
}

VitalPatch makeCrystal() {
    VitalPatch patch;
    patch.name = "VitalCrystal";
    patch.gain = 0.3f;
    patch.amp = VitalEnvelope{0.001, 0.32, 0.0, 0.35};
    patch.unison = 4;
    patch.detuneCents = 9.0;
    patch.stereoWidth = 0.72;
    patch.tablePosition = 0.93;
    patch.tableSpread = 0.2;
    patch.warp = 0.05;
    patch.fmAmount = 0.08;
    patch.fmRatio = 3.0;
    patch.subGain = 0.04;
    patch.cutoff = 10500.0;
    patch.resonance = 0.12;
    patch.filterEnvAmount = 2.2;
    patch.filterEnvelope = VitalEnvelope{0.001, 0.16, 0.0, 0.2};
    patch.lfo2Rate = 0.29;
    patch.lfo2Amount = 0.15;
    patch.lfo2ToTable = 0.12;
    patch.velocityToCutoff = 0.8;
    patch.releaseSeconds = 0.35;
    return patch;
}

VitalPatch makeRift() {
    VitalPatch patch;
    patch.name = "VitalRift";
    patch.gain = 0.95f;
    patch.amp = VitalEnvelope{0.004, 0.12, 0.92, 0.18};
    patch.unison = 3;
    patch.detuneCents = 34.0;
    patch.stereoWidth = 0.34;
    patch.tablePosition = 0.36;
    patch.tableSpread = 0.05;
    patch.warp = 0.34;
    patch.fmAmount = 0.0;
    patch.ringAmount = 0.0;
    patch.subGain = 0.48;
    patch.noiseGain = 0.01;
    patch.cutoff = 480.0;
    patch.resonance = 0.42;
    patch.filterEnvAmount = 1.5;
    patch.filterEnvelope = VitalEnvelope{0.002, 0.22, 0.25, 0.2};
    patch.filterDrive = 1.9;
    patch.velocityToCutoff = 0.5;
    patch.releaseSeconds = 0.2;
    return patch;
}

VitalPatch makeChoir() {
    VitalPatch patch;
    patch.name = "VitalChoir";
    patch.gain = 0.78f;
    patch.amp = VitalEnvelope{0.45, 0.6, 0.94, 1.8};
    patch.unison = 7;
    patch.detuneCents = 13.0;
    patch.stereoWidth = 0.86;
    patch.tablePosition = 0.83;
    patch.tableSpread = 0.14;
    patch.warp = 0.1;
    patch.subGain = 0.05;
    patch.noiseGain = 0.02;
    patch.cutoff = 4600.0;
    patch.resonance = 0.24;
    patch.filterEnvAmount = 0.6;
    patch.filterEnvelope = VitalEnvelope{0.5, 0.7, 0.7, 1.2};
    patch.lfo1Rate = 0.18;
    patch.lfo1Amount = 0.4;
    patch.lfo2Rate = 5.4;
    patch.lfo2Amount = 0.12;
    patch.lfo2ToTable = 0.06;
    patch.lfo2ToAmp = 0.08;
    patch.velocityToCutoff = 0.3;
    patch.releaseSeconds = 1.8;
    return patch;
}

VitalPatch makeNocturne() {
    VitalPatch patch;
    patch.name = "VitalNocturne";
    patch.gain = 0.85f;
    patch.amp = VitalEnvelope{1.4, 1.8, 0.88, 3.6};
    patch.unison = 5;
    patch.detuneCents = 26.0;
    patch.stereoWidth = 0.9;
    patch.tablePosition = 0.06;
    patch.tableSpread = 0.3;
    patch.warp = 0.04;
    patch.fmAmount = 0.025;
    patch.fmRatio = 0.5;
    patch.subGain = 0.12;
    patch.noiseGain = 0.035;
    patch.cutoff = 1350.0;
    patch.resonance = 0.3;
    patch.filterEnvAmount = 1.7;
    patch.filterEnvelope = VitalEnvelope{1.8, 2.0, 0.55, 2.0};
    patch.lfo1Rate = 0.067;
    patch.lfo1Amount = 0.8;
    patch.lfo2Rate = 0.043;
    patch.lfo2Amount = 0.4;
    patch.lfo2ToTable = 0.3;
    patch.velocityToCutoff = 0.2;
    patch.releaseSeconds = 3.6;
    return patch;
}

VitalPatch makeHalo() {
    VitalPatch patch;
    patch.name = "VitalHalo";
    patch.gain = 0.72f;
    patch.amp = VitalEnvelope{0.002, 0.9, 0.08, 1.3};
    patch.unison = 5;
    patch.detuneCents = 11.0;
    patch.stereoWidth = 0.8;
    patch.tablePosition = 0.98;
    patch.tableSpread = 0.24;
    patch.warp = 0.02;
    patch.fmAmount = 0.16;
    patch.fmRatio = 4.01;
    patch.subGain = 0.03;
    patch.cutoff = 9800.0;
    patch.resonance = 0.14;
    patch.filterEnvAmount = 1.7;
    patch.filterEnvelope = VitalEnvelope{0.002, 0.7, 0.1, 0.9};
    patch.lfo2Rate = 0.21;
    patch.lfo2Amount = 0.18;
    patch.lfo2ToTable = 0.08;
    patch.velocityToCutoff = 0.7;
    patch.releaseSeconds = 1.3;
    return patch;
}

VitalPatch makePrism() {
    VitalPatch patch;
    patch.name = "VitalPrism";
    patch.gain = 0.8f;
    patch.amp = VitalEnvelope{0.003, 0.16, 0.82, 0.3};
    patch.unison = 12;
    patch.detuneCents = 17.0;
    patch.stereoWidth = 0.95;
    patch.tablePosition = 0.64;
    patch.tableSpread = 0.14;
    patch.warp = 0.3;
    patch.fmAmount = 0.05;
    patch.fmRatio = 3.0;
    patch.subGain = 0.05;
    patch.cutoff = 11000.0;
    patch.resonance = 0.18;
    patch.filterEnvAmount = 1.1;
    patch.filterEnvelope = VitalEnvelope{0.004, 0.2, 0.5, 0.25};
    patch.lfo1Rate = 5.3;
    patch.lfo1Amount = 0.06;
    patch.lfo2Rate = 0.19;
    patch.lfo2Amount = 0.22;
    patch.lfo2ToTable = 0.18;
    patch.velocityToCutoff = 0.7;
    patch.releaseSeconds = 0.3;
    return patch;
}

VitalPatch makeVeil() {
    VitalPatch patch;
    patch.name = "VitalVeil";
    patch.gain = 0.7f;
    patch.amp = VitalEnvelope{1.8, 2.0, 0.9, 4.0};
    patch.unison = 10;
    patch.detuneCents = 21.0;
    patch.stereoWidth = 0.95;
    patch.tablePosition = 0.08;
    patch.tableSpread = 0.28;
    patch.warp = 0.06;
    patch.fmAmount = 0.012;
    patch.fmRatio = 0.5;
    patch.subGain = 0.1;
    patch.noiseGain = 0.02;
    patch.cutoff = 2200.0;
    patch.resonance = 0.25;
    patch.filterEnvAmount = 1.0;
    patch.filterEnvelope = VitalEnvelope{2.0, 2.4, 0.6, 3.0};
    patch.lfo1Rate = 0.08;
    patch.lfo1Amount = 0.65;
    patch.lfo2Rate = 0.05;
    patch.lfo2Amount = 0.4;
    patch.lfo2ToTable = 0.25;
    patch.lfo2ToAmp = 0.1;
    patch.releaseSeconds = 4.0;
    return patch;
}

VitalPatch makeEmber() {
    VitalPatch patch;
    patch.name = "VitalEmber";
    patch.gain = 0.78f;
    patch.amp = VitalEnvelope{0.008, 0.28, 0.42, 0.5};
    patch.unison = 6;
    patch.detuneCents = 13.0;
    patch.stereoWidth = 0.7;
    patch.tablePosition = 0.42;
    patch.tableSpread = 0.12;
    patch.warp = 0.42;
    patch.fmAmount = 0.02;
    patch.subGain = 0.12;
    patch.cutoff = 5200.0;
    patch.resonance = 0.3;
    patch.filterEnvAmount = 1.6;
    patch.filterEnvelope = VitalEnvelope{0.01, 0.4, 0.35, 0.4};
    patch.lfo1Rate = 0.24;
    patch.lfo1Amount = 0.35;
    patch.lfo2Rate = 5.6;
    patch.lfo2Amount = 0.1;
    patch.velocityToCutoff = 0.8;
    patch.releaseSeconds = 0.5;
    return patch;
}

VitalPatch makeAbyss() {
    VitalPatch patch;
    patch.name = "VitalAbyss";
    patch.gain = 0.9f;
    patch.amp = VitalEnvelope{0.004, 0.1, 0.96, 0.22};
    patch.unison = 1;
    patch.detuneCents = 0.0;
    patch.stereoWidth = 0.0;
    patch.tablePosition = 0.02;
    patch.tableSpread = 0.0;
    patch.warp = 0.0;
    patch.subGain = 0.55;
    patch.noiseGain = 0.0;
    patch.cutoff = 220.0;
    patch.resonance = 0.08;
    patch.filterEnvAmount = 0.2;
    patch.filterEnvelope = VitalEnvelope{0.01, 0.1, 0.9, 0.1};
    patch.velocityToCutoff = 0.1;
    patch.releaseSeconds = 0.22;
    return patch;
}

VitalPatch makeMaw() {
    VitalPatch patch;
    patch.name = "VitalMaw";
    patch.gain = 0.78f;
    patch.amp = VitalEnvelope{0.005, 0.2, 0.82, 0.2};
    patch.unison = 2;
    patch.detuneCents = 9.0;
    patch.stereoWidth = 0.35;
    patch.tablePosition = 0.34;
    patch.tableSpread = 0.04;
    patch.warp = 0.52;
    patch.fmAmount = 0.3;
    patch.fmRatio = 1.5;
    patch.ringAmount = 0.12;
    patch.subGain = 0.18;
    patch.cutoff = 850.0;
    patch.resonance = 0.5;
    patch.filterEnvAmount = 2.2;
    patch.filterEnvelope = VitalEnvelope{0.003, 0.18, 0.3, 0.15};
    patch.filterDrive = 2.4;
    patch.lfo1Rate = 0.3;
    patch.lfo1Amount = 0.3;
    patch.velocityToCutoff = 0.9;
    patch.releaseSeconds = 0.2;
    return patch;
}

const std::vector<VitalPatch>& patches() {
    static const std::vector<VitalPatch> library = {
        makeAurora(), makeSeraph(), makeCrystal(), makeRift(),
        makeChoir(), makeNocturne(), makeHalo(), makePrism(),
        makeVeil(), makeEmber(), makeAbyss(), makeMaw()};
    return library;
}

}  // namespace

const VitalPatch* findVitalPatch(std::string_view requested) {
    const std::string name = normalize(std::string(requested));
    for (const VitalPatch& patch : patches()) {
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
        {"aurora", "VitalAurora"},       {"glasspad", "VitalAurora"},
        {"seraph", "VitalSeraph"},       {"lead", "VitalSeraph"},
        {"crystal", "VitalCrystal"},     {"pluck", "VitalCrystal"},
        {"bell", "VitalHalo"},           {"rift", "VitalRift"},
        {"bass", "VitalRift"},           {"reese", "VitalRift"},
        {"choir", "VitalChoir"},         {"vocal", "VitalChoir"},
        {"vowel", "VitalChoir"},         {"nocturne", "VitalNocturne"},
        {"darkpad", "VitalNocturne"},    {"halo", "VitalHalo"},
        {"prism", "VitalPrism"},         {"glasslead", "VitalPrism"},
        {"veil", "VitalVeil"},           {"warmpad", "VitalVeil"},
        {"ember", "VitalEmber"},         {"warmlead", "VitalEmber"},
        {"abyss", "VitalAbyss"},         {"sub", "VitalAbyss"},
        {"maw", "VitalMaw"},             {"growl", "VitalMaw"},
        {"wavetable/pad", "VitalAurora"}, {"wavetable/lead", "VitalSeraph"},
    };
    for (const Alias& alias : aliases) {
        if (name.find(normalize(alias.text)) != std::string::npos) {
            for (const VitalPatch& patch : patches()) {
                if (patch.name == alias.patch) {
                    return &patch;
                }
            }
        }
    }
    return nullptr;
}

std::vector<std::string> vitalPatchNames() {
    std::vector<std::string> names;
    for (const VitalPatch& patch : patches()) {
        names.push_back(patch.name);
    }
    return names;
}

VitalSynthVoice::VitalSynthVoice(const VitalPatch& patch, int midi, int sampleRate,
                                 std::uint32_t seed, float velocity)
    : patch_(patch),
      sampleRate_(static_cast<double>(std::max(1, sampleRate))),
      frequency_(440.0 * std::pow(2.0, (midi - 69.0) / 12.0)),
      velocity_(static_cast<double>(std::clamp(velocity, 0.0f, 1.0f))),
      noiseState_(seed | 1u) {
    patch_.unison = std::clamp(patch_.unison, 1, 16);
    patch_.detuneCents = std::clamp(patch_.detuneCents, 0.0, 120.0);
    patch_.stereoWidth = clamp01(patch_.stereoWidth);
    patch_.tablePosition = clamp01(patch_.tablePosition);
    patch_.tableSpread = clamp01(patch_.tableSpread);
    patch_.warp = std::clamp(patch_.warp, 0.0, 0.5);
    patch_.fmAmount = std::clamp(patch_.fmAmount, 0.0, 0.5);
    patch_.ringAmount = clamp01(patch_.ringAmount);
    patch_.cutoff = std::clamp(patch_.cutoff, 20.0, sampleRate_ * 0.45);
    patch_.resonance = clamp01(patch_.resonance);
    patch_.filterDrive = std::clamp(patch_.filterDrive, 0.5, 6.0);

    mip_ = chooseMip(frequency_, sampleRate_);
    unison_.resize(static_cast<std::size_t>(patch_.unison));
    const double normalization =
        patch_.unison > 1 ? 1.0 / std::sqrt(static_cast<double>(patch_.unison)) : 1.0;
    const double drift = patch_.pitchDriftCents * 0.01;
    for (int voice = 0; voice < patch_.unison; ++voice) {
        const double spread = patch_.unison > 1
                                  ? 2.0 * static_cast<double>(voice) /
                                            static_cast<double>(patch_.unison - 1) -
                                        1.0
                                  : 0.0;
        UnisonVoice& current = unison_[static_cast<std::size_t>(voice)];
        current.ratio = std::pow(2.0,
                                 (patch_.detuneCents * spread + drift) / 1200.0);
        const double pan = patch_.stereoWidth * spread;
        const double angle = (pan + 1.0) * 0.25 * kPi;
        current.leftGain = std::cos(angle) * normalization;
        current.rightGain = std::sin(angle) * normalization;
        current.tableOffset = patch_.tableSpread * spread * 0.5;
        noiseState_ = noiseState_ * 1664525u + 1013904223u;
        current.phase =
            static_cast<double>(noiseState_ >> 8) / 16777216.0;
    }

    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    secondPhase_ = static_cast<double>(noiseState_ >> 8) / 16777216.0;
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    lfo1Phase_ = static_cast<double>(noiseState_ >> 8) / 16777216.0;
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    lfo2Phase_ = static_cast<double>(noiseState_ >> 8) / 16777216.0;
    noiseState_ = noiseState_ * 1664525u + 1013904223u;
    holdState_ = noiseState_;

    filterL_.assign(2, FilterState{});
    filterR_.assign(2, FilterState{});
}

double VitalSynthVoice::oscillatorAt(double phase, double tablePosition) const {
    const WavetableLevel& level = wavetableBank().mips[static_cast<std::size_t>(mip_)];
    const double framePosition =
        clamp01(tablePosition) * static_cast<double>(kFrames - 1);
    const int frame0 = static_cast<int>(framePosition);
    const int frame1 = std::min(frame0 + 1, kFrames - 1);
    const double frameFraction = framePosition - static_cast<double>(frame0);

    phase -= std::floor(phase);
    const double x = phase * static_cast<double>(kFrameSize);
    const int index0 = static_cast<int>(x) & (kFrameSize - 1);
    const int index1 = (index0 + 1) & (kFrameSize - 1);
    const double indexFraction = x - std::floor(x);

    const float* first = level.samples.data() +
                         static_cast<std::size_t>(frame0 * kFrameSize);
    const float* second = level.samples.data() +
                          static_cast<std::size_t>(frame1 * kFrameSize);
    const double a = static_cast<double>(first[index0]) +
                     (static_cast<double>(first[index1]) -
                      static_cast<double>(first[index0])) *
                         indexFraction;
    const double b = static_cast<double>(second[index0]) +
                     (static_cast<double>(second[index1]) -
                      static_cast<double>(second[index0])) *
                         indexFraction;
    return a + (b - a) * frameFraction;
}

double VitalSynthVoice::envelopeAt(const VitalEnvelope& envelope, double time) const {
    const double attack = std::max(0.0, envelope.attack);
    const double decay = std::max(0.0, envelope.decay);
    const double sustain = clamp01(envelope.sustain);
    if (attack > 0.0 && time < attack) {
        return time / attack;
    }
    const double afterAttack = time - attack;
    if (decay > 0.0 && afterAttack < decay) {
        return 1.0 - (1.0 - sustain) * (afterAttack / decay);
    }
    return sustain;
}

double VitalSynthVoice::lfoValue(VitalLfoShape shape, double phase) const {
    phase -= std::floor(phase);
    switch (shape) {
        case VitalLfoShape::Sine:
            return std::sin(2.0 * kPi * phase);
        case VitalLfoShape::Triangle:
            return 2.0 * std::fabs(2.0 * phase - 1.0) - 1.0;
        case VitalLfoShape::Saw:
            return 2.0 * phase - 1.0;
        case VitalLfoShape::Square:
            return phase < 0.5 ? 1.0 : -1.0;
        case VitalLfoShape::SampleHold:
            return static_cast<double>(holdState_ >> 8) / 8388608.0 - 1.0;
    }
    return 0.0;
}

void VitalSynthVoice::processFilter(double input, double cutoff, double resonance,
                                    FilterState& state, double& lowpass,
                                    double& bandpass, double& highpass) const {
    const double clampedCutoff = std::clamp(cutoff, 20.0, sampleRate_ * 0.45);
    const double g = std::tan(kPi * clampedCutoff / sampleRate_);
    const double q = 0.55 + resonance * resonance * 17.0;
    const double k = 1.0 / q;
    const double a1 = 1.0 / (1.0 + g * (g + k));
    const double a2 = g * a1;
    const double a3 = g * a2;

    const double v3 = input - state.ic2;
    const double v1 = a1 * state.ic1 + a2 * v3;
    const double v2 = state.ic2 + a2 * state.ic1 + a3 * v3;
    state.ic1 = 2.0 * v1 - state.ic1;
    state.ic2 = 2.0 * v2 - state.ic2;
    lowpass = v2;
    bandpass = v1;
    highpass = input - k * v1 - v2;
}

void VitalSynthVoice::nextSample(double& left, double& right) {
    const double filterEnvelope = envelopeAt(patch_.filterEnvelope, age_);
    const double ampEnvelope = envelopeAt(patch_.amp, age_);
    const double lfo1 = lfoValue(patch_.lfo1Shape, lfo1Phase_);
    const double lfo2 = lfoValue(patch_.lfo2Shape, lfo2Phase_);
    const double lfoFade = std::min(1.0, age_ * 1.5 + 0.05);

    if (ampEnvelope <= 1e-6 && patch_.amp.sustain <= 1e-6) {
        left = 0.0;
        right = 0.0;
        age_ += 1.0 / sampleRate_;
        lfo1Phase_ += patch_.lfo1Rate / sampleRate_;
        lfo1Phase_ -= std::floor(lfo1Phase_);
        const double nextLfo2 = lfo2Phase_ + patch_.lfo2Rate / sampleRate_;
        if (nextLfo2 >= 1.0) {
            holdState_ = holdState_ * 1664525u + 1013904223u;
        }
        lfo2Phase_ = nextLfo2 - std::floor(nextLfo2);
        return;
    }

    double tablePosition = clamp01(patch_.tablePosition + lfo2 * patch_.lfo2ToTable);
    const bool needsSecond = patch_.fmAmount > 1e-6 || patch_.ringAmount > 1e-6;
    double secondValue = 0.0;
    if (needsSecond) {
        secondValue = oscillatorAt(secondPhase_, clamp01(tablePosition + 0.08));
    }

    const double modulation = patch_.fmAmount * secondValue;
    const double ring = 1.0 - patch_.ringAmount + patch_.ringAmount * secondValue;
    double leftSum = 0.0;
    double rightSum = 0.0;
    for (UnisonVoice& voice : unison_) {
        double phase = voice.phase + modulation;
        phase -= std::floor(phase);
        const double warped = phase + patch_.warp * 0.5 *
                                          std::sin(2.0 * kPi * phase);
        const double value =
            oscillatorAt(warped, clamp01(tablePosition + voice.tableOffset)) * ring;
        leftSum += value * voice.leftGain;
        rightSum += value * voice.rightGain;
        voice.phase += frequency_ * voice.ratio / sampleRate_;
        voice.phase -= std::floor(voice.phase);
    }

    if (needsSecond) {
        secondPhase_ += frequency_ * std::max(0.01, patch_.fmRatio) / sampleRate_;
        secondPhase_ -= std::floor(secondPhase_);
    }

    if (patch_.subGain > 0.0) {
        const double sub = std::sin(2.0 * kPi * subPhase_) * patch_.subGain;
        leftSum += sub;
        rightSum += sub;
        subPhase_ += frequency_ * 0.5 / sampleRate_;
        subPhase_ -= std::floor(subPhase_);
    }

    if (patch_.noiseGain > 0.0) {
        noiseState_ = noiseState_ * 1664525u + 1013904223u;
        const double noise =
            static_cast<double>(noiseState_ >> 8) / 8388608.0 - 1.0;
        noiseLow_ += 0.08 * (noise - noiseLow_);
        const double air = noiseLow_ * patch_.noiseGain;
        leftSum += air;
        rightSum += air;
    }

    const double drive = patch_.filterDrive;
    const double driveScale = std::tanh(drive);
    leftSum = std::tanh(leftSum * drive) / driveScale;
    rightSum = std::tanh(rightSum * drive) / driveScale;

    const double cutoff = patch_.cutoff *
                          std::pow(2.0, patch_.filterEnvAmount * filterEnvelope +
                                            patch_.lfo1Amount * lfo1 * lfoFade +
                                            patch_.velocityToCutoff *
                                                (velocity_ - 0.7));
    double lowLeft = 0.0;
    double bandLeft = 0.0;
    double highLeft = 0.0;
    double lowRight = 0.0;
    double bandRight = 0.0;
    double highRight = 0.0;
    processFilter(leftSum, cutoff, patch_.resonance, filterL_[0], lowLeft, bandLeft,
                  highLeft);
    processFilter(rightSum, cutoff, patch_.resonance, filterR_[0], lowRight, bandRight,
                  highRight);

    double filteredLeft = 0.0;
    double filteredRight = 0.0;
    switch (patch_.filterMode) {
        case VitalFilterMode::Lowpass:
            filteredLeft = lowLeft;
            filteredRight = lowRight;
            break;
        case VitalFilterMode::Highpass:
            filteredLeft = highLeft;
            filteredRight = highRight;
            break;
        case VitalFilterMode::Bandpass:
            filteredLeft = bandLeft;
            filteredRight = bandRight;
            break;
        case VitalFilterMode::Notch:
            filteredLeft = lowLeft + highLeft;
            filteredRight = lowRight + highRight;
            break;
    }

    const double ampModulation =
        std::clamp(1.0 + patch_.lfo2ToAmp * 0.5 * lfo2 * lfoFade, 0.0, 1.6);
    const double gain = static_cast<double>(patch_.gain) * ampEnvelope * ampModulation;
    const double panModulation = std::clamp(patch_.lfo2ToPan * lfo2 * lfoFade, -1.0, 1.0);
    const double leftTrim = 1.0 - std::max(0.0, panModulation);
    const double rightTrim = 1.0 + std::min(0.0, panModulation);
    left = filteredLeft * gain * leftTrim;
    right = filteredRight * gain * rightTrim;

    age_ += 1.0 / sampleRate_;
    if (age_ < 0.0) {
        age_ = 0.0;
    }
    lfo1Phase_ += patch_.lfo1Rate / sampleRate_;
    lfo1Phase_ -= std::floor(lfo1Phase_);
    const double nextLfo2 = lfo2Phase_ + patch_.lfo2Rate / sampleRate_;
    if (nextLfo2 >= 1.0) {
        holdState_ = holdState_ * 1664525u + 1013904223u;
    }
    lfo2Phase_ = nextLfo2 - std::floor(nextLfo2);
}

double VitalSynthVoice::nextSample() {
    double left = 0.0;
    double right = 0.0;
    nextSample(left, right);
    return (left + right) * 0.5;
}

}  // namespace mpl
