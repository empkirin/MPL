#include "mpl/audio/Processors.hpp"

#include <algorithm>
#include <array>
#include <cmath>
#include <cstddef>
#include <deque>
#include <memory>
#include <string>
#include <utility>
#include <vector>

namespace mpl {
namespace {

constexpr double kPi = 3.14159265358979323846;

double dbToLinear(double db) {
    return std::pow(10.0, db / 20.0);
}

class GainProcessor final : public AudioProcessor {
public:
    void prepare(int, int) override { reset(); }
    void reset() override {}
    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double gain = dbToLinear(parameters.at("gain", fraction, 0.0)) *
                                parameters.at("linear", fraction, 1.0);
            for (int channel = 0; channel < channels; ++channel) {
                buffer[static_cast<std::size_t>(frame) * channels + channel] *=
                    static_cast<float>(gain);
            }
        }
    }
};

class PanProcessor final : public AudioProcessor {
public:
    void prepare(int, int) override { reset(); }
    void reset() override {}
    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (channels < 2) {
            return;
        }
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double pan = std::clamp(parameters.at("pan", fraction, 0.0), -1.0, 1.0);
            const double leftGain = pan <= 0.0 ? 1.0 : 1.0 - pan;
            const double rightGain = pan >= 0.0 ? 1.0 : 1.0 + pan;
            buffer[static_cast<std::size_t>(frame) * channels] *= static_cast<float>(leftGain);
            buffer[static_cast<std::size_t>(frame) * channels + 1] *=
                static_cast<float>(rightGain);
        }
    }
};

struct BiquadState {
    double x1 = 0.0;
    double x2 = 0.0;
    double y1 = 0.0;
    double y2 = 0.0;
};

class BiquadProcessor final : public AudioProcessor {
public:
    explicit BiquadProcessor(std::string mode) : mode_(std::move(mode)) {}

    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = channels;
        states_.assign(static_cast<std::size_t>(channels), BiquadState{});
        smoothedFrequency_ = 1000.0;
        reset();
    }

    void reset() override {
        for (BiquadState& state : states_) {
            state = BiquadState{};
        }
        z1_ = z2_ = 0.0;
        smoothedFrequency_ = 1000.0;
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        const double smoothing = std::exp(-1.0 / (0.005 * sampleRate_));
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double targetFrequency =
                std::clamp(parameters.at("frequency", fraction, 1000.0), 20.0,
                           sampleRate_ * 0.45);
            smoothedFrequency_ =
                smoothing * smoothedFrequency_ + (1.0 - smoothing) * targetFrequency;
            updateCoefficients(smoothedFrequency_, parameters.at("q", fraction, 0.707),
                               parameters.at("gain", fraction, 0.0));

            for (int channel = 0; channel < channels; ++channel) {
                const std::size_t index =
                    static_cast<std::size_t>(frame) * channels + channel;
                const double input = buffer[index];
                const double output = b0_ * input + b1_ * states_[channel].x1 +
                                      b2_ * states_[channel].x2 - a1_ * states_[channel].y1 -
                                      a2_ * states_[channel].y2;
                states_[channel].x2 = states_[channel].x1;
                states_[channel].x1 = input;
                states_[channel].y2 = states_[channel].y1;
                states_[channel].y1 = output;
                buffer[index] = static_cast<float>(output);
            }
        }
    }

    double tailSeconds() const override { return 0.05; }

private:
    void updateCoefficients(double frequency, double q, double gainDb) {
        const double w0 = 2.0 * kPi * frequency / sampleRate_;
        const double cosine = std::cos(w0);
        const double sine = std::sin(w0);
        const double alpha = sine / (2.0 * std::max(0.05, q));
        const double a = std::pow(10.0, gainDb / 40.0);

        double b0 = 1.0;
        double b1 = 0.0;
        double b2 = 0.0;
        double a0 = 1.0;
        double a1 = 0.0;
        double a2 = 0.0;

        if (mode_ == "highpass") {
            b0 = (1.0 + cosine) / 2.0;
            b1 = -(1.0 + cosine);
            b2 = (1.0 + cosine) / 2.0;
            a0 = 1.0 + alpha;
            a1 = -2.0 * cosine;
            a2 = 1.0 - alpha;
        } else if (mode_ == "peaking") {
            b0 = 1.0 + alpha * a;
            b1 = -2.0 * cosine;
            b2 = 1.0 - alpha * a;
            a0 = 1.0 + alpha / a;
            a1 = -2.0 * cosine;
            a2 = 1.0 - alpha / a;
        } else if (mode_ == "lowshelf") {
            const double beta = 2.0 * std::sqrt(a) * alpha;
            b0 = a * ((a + 1.0) - (a - 1.0) * cosine + beta);
            b1 = 2.0 * a * ((a - 1.0) - (a + 1.0) * cosine);
            b2 = a * ((a + 1.0) - (a - 1.0) * cosine - beta);
            a0 = (a + 1.0) + (a - 1.0) * cosine + beta;
            a1 = -2.0 * ((a - 1.0) + (a + 1.0) * cosine);
            a2 = (a + 1.0) + (a - 1.0) * cosine - beta;
        } else if (mode_ == "highshelf") {
            const double beta = 2.0 * std::sqrt(a) * alpha;
            b0 = a * ((a + 1.0) + (a - 1.0) * cosine + beta);
            b1 = -2.0 * a * ((a - 1.0) + (a + 1.0) * cosine);
            b2 = a * ((a + 1.0) + (a - 1.0) * cosine - beta);
            a0 = (a + 1.0) - (a - 1.0) * cosine + beta;
            a1 = 2.0 * ((a - 1.0) - (a + 1.0) * cosine);
            a2 = (a + 1.0) - (a - 1.0) * cosine - beta;
        } else {
            b0 = (1.0 - cosine) / 2.0;
            b1 = 1.0 - cosine;
            b2 = (1.0 - cosine) / 2.0;
            a0 = 1.0 + alpha;
            a1 = -2.0 * cosine;
            a2 = 1.0 - alpha;
        }

        b0_ = b0 / a0;
        b1_ = b1 / a0;
        b2_ = b2 / a0;
        a1_ = a1 / a0;
        a2_ = a2 / a0;
    }

    std::string mode_;
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<BiquadState> states_;
    double b0_ = 1.0;
    double b1_ = 0.0;
    double b2_ = 0.0;
    double a1_ = 0.0;
    double a2_ = 0.0;
    double z1_ = 0.0;
    double z2_ = 0.0;
    double smoothedFrequency_ = 1000.0;
};

class CompressorProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int) override {
        sampleRate_ = sampleRate;
        reset();
    }

    void reset() override { envelope_ = 0.0; }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float* sidechain) override {
        const double attack = std::max(0.0001, parameters.at("attack", 1.0, 0.01));
        const double release = std::max(0.001, parameters.at("release", 1.0, 0.12));
        const double attackCoefficient = std::exp(-1.0 / (attack * sampleRate_));
        const double releaseCoefficient = std::exp(-1.0 / (release * sampleRate_));

        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double thresholdDb = parameters.at("threshold", fraction, -18.0);
            const double ratio = std::max(1.0, parameters.at("ratio", fraction, 4.0));
            const double makeup = parameters.at("makeup", fraction, 0.0);
            double detector = 0.0;
            for (int channel = 0; channel < channels; ++channel) {
                detector = std::max(
                    detector, std::fabs(static_cast<double>(
                                  buffer[static_cast<std::size_t>(frame) * channels + channel])));
            }
            if (sidechain != nullptr) {
                for (int channel = 0; channel < channels; ++channel) {
                    detector = std::max(
                        detector,
                        std::fabs(static_cast<double>(
                            sidechain[static_cast<std::size_t>(frame) * channels + channel])));
                }
            }
            const double coefficient =
                detector > envelope_ ? attackCoefficient : releaseCoefficient;
            envelope_ = coefficient * envelope_ + (1.0 - coefficient) * detector;

            double gain = 1.0;
            if (envelope_ > 0.0000001) {
                const double inputDb = 20.0 * std::log10(envelope_);
                if (inputDb > thresholdDb) {
                    const double outputDb = thresholdDb + (inputDb - thresholdDb) / ratio;
                    gain = dbToLinear(outputDb - inputDb + makeup);
                } else {
                    gain = dbToLinear(makeup);
                }
            }
            for (int channel = 0; channel < channels; ++channel) {
                buffer[static_cast<std::size_t>(frame) * channels + channel] *=
                    static_cast<float>(gain);
            }
        }
    }

    double tailSeconds() const override { return 0.2; }

private:
    int sampleRate_ = 48000;
    double envelope_ = 0.0;
};

class DelayProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = channels;
        const std::size_t size =
            static_cast<std::size_t>(std::ceil(2.5 * sampleRate)) + 2;
        buffers_.assign(static_cast<std::size_t>(channels), std::vector<float>(size, 0.0f));
        writeIndex_ = 0;
        reset();
    }

    void reset() override {
        for (std::vector<float>& channel : buffers_) {
            std::fill(channel.begin(), channel.end(), 0.0f);
        }
        writeIndex_ = 0;
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (buffers_.empty() || channels != channels_) {
            return;
        }

        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double time = std::max(0.0, parameters.at("time", fraction, 0.25));
            const double feedback =
                std::clamp(parameters.at("feedback", fraction, 0.25), 0.0, 0.95);
            const double mix = std::clamp(parameters.at("mix", fraction, 0.2), 0.0, 1.0);
            const double delaySamples =
                std::clamp(time * sampleRate_, 1.0,
                           static_cast<double>(buffers_.front().size() - 2));
            const double readPosition =
                static_cast<double>(writeIndex_) - delaySamples;
            double wrapped = std::fmod(readPosition, static_cast<double>(buffers_.front().size()));
            if (wrapped < 0.0) {
                wrapped += static_cast<double>(buffers_.front().size());
            }
            const std::size_t index0 = static_cast<std::size_t>(wrapped);
            const std::size_t index1 = (index0 + 1) % buffers_.front().size();
            const double readFraction = wrapped - static_cast<double>(index0);

            for (int channel = 0; channel < channels; ++channel) {
                float& slot = buffers_[static_cast<std::size_t>(channel)][writeIndex_];
                const double delayed =
                    buffers_[static_cast<std::size_t>(channel)][index0] * (1.0 - readFraction) +
                    buffers_[static_cast<std::size_t>(channel)][index1] * readFraction;
                const double dry =
                    buffer[static_cast<std::size_t>(frame) * channels + channel];
                slot = static_cast<float>(dry + delayed * feedback);
                buffer[static_cast<std::size_t>(frame) * channels + channel] =
                    static_cast<float>(dry * (1.0 - mix) + delayed * mix);
            }
            writeIndex_ = (writeIndex_ + 1) % buffers_.front().size();
        }
    }

    double tailSeconds() const override { return 2.5; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<std::vector<float>> buffers_;
    std::size_t writeIndex_ = 0;
};

class ReverbProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        combDelays_ = {1116, 1188, 1277, 1356};
        allpassDelays_ = {556, 441};
        const double scale = static_cast<double>(sampleRate) / 44100.0;
        combBuffers_.assign(combDelays_.size(), {});
        combIndices_.assign(combDelays_.size(), 0);
        combDamping_.assign(combDelays_.size(), 0.0);
        for (std::size_t index = 0; index < combDelays_.size(); ++index) {
            const std::size_t size =
                static_cast<std::size_t>(std::max(4.0, combDelays_[index] * scale));
            combBuffers_[index] = std::vector<float>(size, 0.0f);
        }
        allpassBuffers_.assign(allpassDelays_.size(), {});
        allpassIndices_.assign(allpassDelays_.size(), 0);
        for (std::size_t index = 0; index < allpassDelays_.size(); ++index) {
            const std::size_t size =
                static_cast<std::size_t>(std::max(4.0, allpassDelays_[index] * scale));
            allpassBuffers_[index] = std::vector<float>(size, 0.0f);
        }
        reset();
    }

    void reset() override {
        for (std::vector<float>& buffer : combBuffers_) {
            std::fill(buffer.begin(), buffer.end(), 0.0f);
        }
        for (std::vector<float>& buffer : allpassBuffers_) {
            std::fill(buffer.begin(), buffer.end(), 0.0f);
        }
        std::fill(combIndices_.begin(), combIndices_.end(), 0);
        std::fill(allpassIndices_.begin(), allpassIndices_.end(), 0);
        std::fill(combDamping_.begin(), combDamping_.end(), 0.0);
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double room = std::clamp(parameters.at("room", fraction, 0.6), 0.0, 1.0);
            const double damping =
                std::clamp(parameters.at("damping", fraction, 0.4), 0.0, 1.0);
            const double mix = std::clamp(parameters.at("mix", fraction, 0.3), 0.0, 1.0);
            const double feedback = 0.7 + room * 0.28;

            const float inputL = buffer[static_cast<std::size_t>(frame) * channels];
            const float inputR = channels > 1
                                     ? buffer[static_cast<std::size_t>(frame) * channels + 1]
                                     : inputL;
            const float input = (inputL + inputR) * 0.5f;
            double wet = 0.0;
            for (std::size_t index = 0; index < combBuffers_.size(); ++index) {
                std::vector<float>& line = combBuffers_[index];
                const std::size_t position = combIndices_[index];
                const double delayed = line[position];
                combDamping_[index] = delayed * (1.0 - damping) + combDamping_[index] * damping;
                line[position] = static_cast<float>(input + combDamping_[index] * feedback);
                combIndices_[index] = (position + 1) % line.size();
                wet += delayed;
            }
            wet /= static_cast<double>(combBuffers_.size());

            for (std::size_t index = 0; index < allpassBuffers_.size(); ++index) {
                std::vector<float>& line = allpassBuffers_[index];
                const std::size_t position = allpassIndices_[index];
                const double delayed = line[position];
                const double output = -wet + delayed;
                line[position] = static_cast<float>(wet + delayed * 0.5);
                allpassIndices_[index] = (position + 1) % line.size();
                wet = output;
            }

            buffer[static_cast<std::size_t>(frame) * channels] =
                static_cast<float>(inputL * (1.0 - mix) + wet * mix);
            if (channels > 1) {
                buffer[static_cast<std::size_t>(frame) * channels + 1] =
                    static_cast<float>(inputR * (1.0 - mix) + wet * mix);
            }
        }
    }

    double tailSeconds() const override { return 5.0; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<int> combDelays_;
    std::vector<int> allpassDelays_;
    std::vector<std::vector<float>> combBuffers_;
    std::vector<std::size_t> combIndices_;
    std::vector<double> combDamping_;
    std::vector<std::vector<float>> allpassBuffers_;
    std::vector<std::size_t> allpassIndices_;
};

class ChorusProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        const std::size_t frames =
            static_cast<std::size_t>(std::ceil(0.05 * sampleRate_)) + 4;
        buffers_.assign(static_cast<std::size_t>(channels_),
                        std::vector<float>(frames, 0.0f));
        writeIndex_ = 0;
        phase_ = 0.0;
    }

    void reset() override {
        for (std::vector<float>& channel : buffers_) {
            std::fill(channel.begin(), channel.end(), 0.0f);
        }
        writeIndex_ = 0;
        phase_ = 0.0;
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (buffers_.empty()) return;
        const double rate = std::clamp(parameters.at("rate", 0.0, 0.6), 0.05, 8.0);
        const double depth = std::clamp(parameters.at("depth", 0.0, 0.45), 0.0, 1.0);
        const double mix = std::clamp(parameters.at("mix", 0.0, 0.35), 0.0, 1.0);
        const std::size_t size = buffers_.front().size();
        for (int frame = 0; frame < frames; ++frame) {
            phase_ += rate / sampleRate_;
            phase_ -= std::floor(phase_);
            for (int channel = 0; channel < channels; ++channel) {
                const double lfo = std::sin(2.0 * kPi * phase_ + channel * kPi * 0.5);
                const double delayFrames =
                    (0.012 + (lfo * 0.5 + 0.5) * 0.009 * depth) * sampleRate_;
                double read = static_cast<double>(writeIndex_) - delayFrames;
                while (read < 0.0) read += static_cast<double>(size);
                const std::size_t index0 = static_cast<std::size_t>(read) % size;
                const std::size_t index1 = (index0 + 1) % size;
                const double fraction = read - std::floor(read);
                const double wet = buffers_[static_cast<std::size_t>(channel)][index0] *
                                       (1.0 - fraction) +
                                   buffers_[static_cast<std::size_t>(channel)][index1] * fraction;
                const std::size_t position =
                    static_cast<std::size_t>(frame) * channels + channel;
                const double dry = buffer[position];
                buffers_[static_cast<std::size_t>(channel)][writeIndex_] =
                    static_cast<float>(dry);
                buffer[position] = static_cast<float>(dry * (1.0 - mix) + wet * mix);
            }
            writeIndex_ = (writeIndex_ + 1) % size;
        }
    }

    double tailSeconds() const override { return 0.05; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<std::vector<float>> buffers_;
    std::size_t writeIndex_ = 0;
    double phase_ = 0.0;
};

class DriveProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        reset();
    }

    void reset() override {
        toneState_.assign(static_cast<std::size_t>(channels_), 0.0);
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        for (int frame = 0; frame < frames; ++frame) {
            const double driveDb = std::clamp(parameters.at("drive", 0.0, 8.0), 0.0, 36.0);
            const double drive = dbToLinear(driveDb);
            const double mix = std::clamp(parameters.at("mix", 0.0, 1.0), 0.0, 1.0);
            const double tone = std::clamp(parameters.at("tone", 0.0, 0.55), 0.0, 1.0);
            const double cutoff = 700.0 + tone * 9000.0;
            const double coefficient =
                1.0 - std::exp(-2.0 * kPi * cutoff / sampleRate_);
            const double compensation = 1.0 / std::max(1.0, drive * 0.35);
            for (int channel = 0; channel < channels; ++channel) {
                const std::size_t index =
                    static_cast<std::size_t>(frame) * channels + channel;
                const double dry = buffer[index];
                const double shaped = std::tanh(dry * drive) * compensation;
                toneState_[static_cast<std::size_t>(channel)] +=
                    coefficient * (shaped - toneState_[static_cast<std::size_t>(channel)]);
                buffer[index] = static_cast<float>(
                    dry * (1.0 - mix) + toneState_[static_cast<std::size_t>(channel)] * mix);
            }
        }
    }

    double tailSeconds() const override { return 0.02; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<double> toneState_;
};

class TremoloProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int) override {
        sampleRate_ = sampleRate;
        phase_ = 0.0;
    }
    void reset() override { phase_ = 0.0; }
    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        for (int frame = 0; frame < frames; ++frame) {
            const double rate = std::clamp(parameters.at("rate", 0.0, 5.0), 0.1, 20.0);
            const double depth = std::clamp(parameters.at("depth", 0.0, 0.5), 0.0, 1.0);
            phase_ += rate / sampleRate_;
            phase_ -= std::floor(phase_);
            const double modulation =
                1.0 - depth * 0.5 * (1.0 - std::sin(2.0 * kPi * phase_));
            for (int channel = 0; channel < channels; ++channel) {
                buffer[static_cast<std::size_t>(frame) * channels + channel] *=
                    static_cast<float>(modulation);
            }
        }
    }
    double tailSeconds() const override { return 0.0; }

private:
    int sampleRate_ = 48000;
    double phase_ = 0.0;
};

class PhaserProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        states_.assign(static_cast<std::size_t>(channels_),
                       std::array<AllpassState, 4>{});
        lastOutput_.assign(static_cast<std::size_t>(channels_), 0.0);
        phase_ = 0.0;
        reset();
    }

    void reset() override {
        for (auto& stages : states_) {
            stages = std::array<AllpassState, 4>{};
        }
        std::fill(lastOutput_.begin(), lastOutput_.end(), 0.0);
        phase_ = 0.0;
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (states_.empty() || channels != channels_) {
            return;
        }
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double rate = std::clamp(parameters.at("rate", fraction, 0.25), 0.05, 8.0);
            const double depth = std::clamp(parameters.at("depth", fraction, 0.7), 0.0, 1.0);
            const double feedback =
                std::clamp(parameters.at("feedback", fraction, 0.35), 0.0, 0.92);
            const double mix = std::clamp(parameters.at("mix", fraction, 0.4), 0.0, 1.0);
            phase_ += rate / sampleRate_;
            phase_ -= std::floor(phase_);
            for (int channel = 0; channel < channels; ++channel) {
                const double lfo =
                    std::sin(2.0 * kPi * phase_ + static_cast<double>(channel) * kPi * 0.5);
                const double cutoff = 180.0 + (lfo * 0.5 + 0.5) * depth * 3800.0;
                const double g = std::tan(kPi * cutoff / sampleRate_);
                const double coefficient = (g - 1.0) / (g + 1.0);
                const std::size_t position =
                    static_cast<std::size_t>(frame) * channels + channel;
                const double dry = buffer[position];
                double value = std::tanh(dry + lastOutput_[static_cast<std::size_t>(channel)] *
                                                   feedback);
                auto& stages = states_[static_cast<std::size_t>(channel)];
                for (AllpassState& stage : stages) {
                    const double output =
                        -coefficient * value + stage.x1 + coefficient * stage.y1;
                    stage.x1 = value;
                    stage.y1 = output;
                    value = output;
                }
                lastOutput_[static_cast<std::size_t>(channel)] = value;
                buffer[position] = static_cast<float>(dry * (1.0 - mix) + value * mix);
            }
        }
    }

    double tailSeconds() const override { return 0.12; }

private:
    struct AllpassState {
        double x1 = 0.0;
        double y1 = 0.0;
    };

    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<std::array<AllpassState, 4>> states_;
    std::vector<double> lastOutput_;
    double phase_ = 0.0;
};

class FlangerProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        const std::size_t size =
            static_cast<std::size_t>(std::ceil(0.04 * sampleRate_)) + 8;
        buffers_.assign(static_cast<std::size_t>(channels_),
                        std::vector<float>(size, 0.0f));
        writeIndex_ = 0;
        phase_ = 0.0;
        reset();
    }

    void reset() override {
        for (std::vector<float>& channel : buffers_) {
            std::fill(channel.begin(), channel.end(), 0.0f);
        }
        writeIndex_ = 0;
        phase_ = 0.0;
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (buffers_.empty() || channels != channels_) {
            return;
        }
        const std::size_t size = buffers_.front().size();
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double rate = std::clamp(parameters.at("rate", fraction, 0.18), 0.02, 4.0);
            const double depth = std::clamp(parameters.at("depth", fraction, 0.65), 0.0, 1.0);
            const double feedback =
                std::clamp(parameters.at("feedback", fraction, 0.4), 0.0, 0.92);
            const double mix = std::clamp(parameters.at("mix", fraction, 0.35), 0.0, 1.0);
            phase_ += rate / sampleRate_;
            phase_ -= std::floor(phase_);
            for (int channel = 0; channel < channels; ++channel) {
                const double lfo =
                    std::sin(2.0 * kPi * phase_ + static_cast<double>(channel) * kPi * 0.5);
                const double delaySeconds =
                    0.0012 + (lfo * 0.5 + 0.5) * depth * 0.0055;
                double read = static_cast<double>(writeIndex_) -
                              delaySeconds * sampleRate_;
                while (read < 0.0) {
                    read += static_cast<double>(size);
                }
                const std::size_t index0 = static_cast<std::size_t>(read) % size;
                const std::size_t index1 = (index0 + 1) % size;
                const double readFraction = read - std::floor(read);
                std::vector<float>& line = buffers_[static_cast<std::size_t>(channel)];
                const double wet =
                    line[index0] * (1.0 - readFraction) + line[index1] * readFraction;
                const std::size_t position =
                    static_cast<std::size_t>(frame) * channels + channel;
                const double dry = buffer[position];
                line[writeIndex_] = static_cast<float>(dry + wet * feedback);
                buffer[position] =
                    static_cast<float>(dry * (1.0 - mix) + wet * mix);
            }
            writeIndex_ = (writeIndex_ + 1) % size;
        }
    }

    double tailSeconds() const override { return 0.1; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<std::vector<float>> buffers_;
    std::size_t writeIndex_ = 0;
    double phase_ = 0.0;
};

class BitcrusherProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        holds_.assign(static_cast<std::size_t>(channels_), 0.0);
        counters_.assign(static_cast<std::size_t>(channels_), 0);
        reset();
    }

    void reset() override {
        std::fill(holds_.begin(), holds_.end(), 0.0);
        std::fill(counters_.begin(), counters_.end(), 0);
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (holds_.empty() || channels != channels_) {
            return;
        }
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double bits = std::clamp(parameters.at("bits", fraction, 8.0), 1.0, 16.0);
            const double downsample =
                std::clamp(parameters.at("downsample", fraction, 4.0), 1.0, 64.0);
            const double mix = std::clamp(parameters.at("mix", fraction, 0.5), 0.0, 1.0);
            const double levels = std::pow(2.0, bits - 1.0);
            for (int channel = 0; channel < channels; ++channel) {
                const std::size_t position =
                    static_cast<std::size_t>(frame) * channels + channel;
                const double dry = buffer[position];
                if (counters_[static_cast<std::size_t>(channel)] <= 0) {
                    holds_[static_cast<std::size_t>(channel)] = dry;
                    counters_[static_cast<std::size_t>(channel)] =
                        static_cast<int>(std::lround(downsample));
                }
                --counters_[static_cast<std::size_t>(channel)];
                const double held = holds_[static_cast<std::size_t>(channel)];
                const double quantized = std::round(held * levels) / levels;
                buffer[position] =
                    static_cast<float>(dry * (1.0 - mix) + quantized * mix);
            }
        }
    }

    double tailSeconds() const override { return 0.0; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<double> holds_;
    std::vector<int> counters_;
};

class PingPongDelayProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        const std::size_t size =
            static_cast<std::size_t>(std::ceil(2.5 * sampleRate)) + 4;
        left_.assign(size, 0.0f);
        right_.assign(size, 0.0f);
        writeIndex_ = 0;
        reset();
    }

    void reset() override {
        std::fill(left_.begin(), left_.end(), 0.0f);
        std::fill(right_.begin(), right_.end(), 0.0f);
        writeIndex_ = 0;
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (left_.empty() || channels < 1) {
            return;
        }
        const std::size_t size = left_.size();
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double time = std::clamp(parameters.at("time", fraction, 0.375), 0.02, 1.5);
            const double feedback =
                std::clamp(parameters.at("feedback", fraction, 0.38), 0.0, 0.92);
            const double mix = std::clamp(parameters.at("mix", fraction, 0.28), 0.0, 1.0);
            const double delaySamples =
                std::clamp(time * sampleRate_, 1.0, static_cast<double>(size - 2));
            double read = static_cast<double>(writeIndex_) - delaySamples;
            while (read < 0.0) {
                read += static_cast<double>(size);
            }
            const std::size_t index0 = static_cast<std::size_t>(read) % size;
            const std::size_t index1 = (index0 + 1) % size;
            const double readFraction = read - std::floor(read);
            const double delayedLeft =
                left_[index0] * (1.0 - readFraction) + left_[index1] * readFraction;
            const double delayedRight =
                right_[index0] * (1.0 - readFraction) + right_[index1] * readFraction;
            const double dryLeft = buffer[static_cast<std::size_t>(frame) * channels];
            const double dryRight =
                channels > 1 ? buffer[static_cast<std::size_t>(frame) * channels + 1]
                             : dryLeft;
            const double input = (dryLeft + dryRight) * 0.5;
            left_[writeIndex_] = static_cast<float>(input + delayedRight * feedback);
            right_[writeIndex_] = static_cast<float>(delayedLeft);
            buffer[static_cast<std::size_t>(frame) * channels] =
                static_cast<float>(dryLeft * (1.0 - mix) + delayedLeft * mix);
            if (channels > 1) {
                buffer[static_cast<std::size_t>(frame) * channels + 1] =
                    static_cast<float>(dryRight * (1.0 - mix) + delayedRight * mix);
            }
            writeIndex_ = (writeIndex_ + 1) % size;
        }
    }

    double tailSeconds() const override { return 2.5; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<float> left_;
    std::vector<float> right_;
    std::size_t writeIndex_ = 0;
};

class StereoWidthProcessor final : public AudioProcessor {
public:
    void prepare(int, int) override { reset(); }
    void reset() override {}

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (channels < 2) {
            return;
        }
        for (int frame = 0; frame < frames; ++frame) {
            const double fraction = frames > 1 ? static_cast<double>(frame) / frames : 0.0;
            const double width =
                std::clamp(parameters.at("width", fraction, 1.2), 0.0, 2.0);
            const double mono = std::clamp(parameters.at("mono", fraction, 0.0), 0.0, 1.0);
            const std::size_t position = static_cast<std::size_t>(frame) * channels;
            const double left = buffer[position];
            const double right = buffer[position + 1];
            const double mid = (left + right) * 0.5;
            double side = (left - right) * 0.5 * width;
            side *= 1.0 - mono;
            buffer[position] = static_cast<float>(mid + side);
            buffer[position + 1] = static_cast<float>(mid - side);
        }
    }

    double tailSeconds() const override { return 0.0; }
};


class LimiterProcessor final : public AudioProcessor {
public:
    void prepare(int sampleRate, int channels) override {
        sampleRate_ = sampleRate;
        channels_ = std::max(1, channels);
        const std::size_t maximum =
            static_cast<std::size_t>(std::ceil(0.05 * sampleRate)) + 2;
        delay_.assign(static_cast<std::size_t>(channels_), std::vector<float>(maximum, 0.0f));
        reset();
    }

    void reset() override {
        for (std::vector<float>& channel : delay_) {
            std::fill(channel.begin(), channel.end(), 0.0f);
        }
        writeIndex_ = 0;
        delayLength_ = 0;
        gain_ = 1.0;
        minimumQueue_.clear();
    }

    void process(float* buffer, int frames, int channels, const ParameterRamp& parameters,
                 const float*) override {
        if (delay_.empty() || channels != channels_) {
            return;
        }
        const double ceilingDb =
            std::clamp(parameters.at("ceiling", 1.0, -1.0), -24.0, 0.0);
        const double ceiling = dbToLinear(ceilingDb);
        const double attack =
            std::clamp(parameters.at("attack", 0.0, 0.005), 0.001, 0.05);
        const double release = std::max(0.01, parameters.at("release", 1.0, 0.1));
        latencySeconds_ = attack;

        const std::size_t length = static_cast<std::size_t>(
            std::max<long long>(1, std::llround(attack * sampleRate_)));
        if (length != delayLength_) {
            for (std::vector<float>& channel : delay_) {
                std::fill(channel.begin(), channel.end(), 0.0f);
            }
            writeIndex_ = 0;
            delayLength_ = length;
            minimumQueue_.clear();
        }
        if (delay_.front().size() < length) {
            return;
        }

        const double releaseCoefficient = std::exp(-1.0 / (release * sampleRate_));
        const double attackCoefficient =
            1.0 - std::exp(-1.0 / (std::max(0.0001, attack) * sampleRate_));
        for (int frame = 0; frame < frames; ++frame) {
            double peak = 0.0;
            for (int channel = 0; channel < channels; ++channel) {
                peak = std::max(
                    peak,
                    std::fabs(static_cast<double>(
                        buffer[static_cast<std::size_t>(frame) * channels + channel])));
            }
            const double desired = peak > ceiling && peak > 0.0 ? ceiling / peak : 1.0;

            const long long position =
                static_cast<long long>(writeIndex_) + totalFrames_;
            while (!minimumQueue_.empty() && minimumQueue_.back().second >= desired) {
                minimumQueue_.pop_back();
            }
            minimumQueue_.emplace_back(position, desired);
            const long long oldest =
                position - static_cast<long long>(delayLength_);
            while (!minimumQueue_.empty() && minimumQueue_.front().first < oldest) {
                minimumQueue_.pop_front();
            }

            const double target = minimumQueue_.front().second;
            const double coefficient =
                target < gain_ ? attackCoefficient : 1.0 - releaseCoefficient;
            gain_ += (target - gain_) * coefficient;

            for (int channel = 0; channel < channels; ++channel) {
                const std::size_t index =
                    static_cast<std::size_t>(frame) * channels + channel;
                float& slot = delay_[static_cast<std::size_t>(channel)][writeIndex_];
                const float delayed = slot;
                slot = buffer[index];
                const double limited = std::clamp(static_cast<double>(delayed) * gain_,
                                                  -ceiling, ceiling);
                buffer[index] = static_cast<float>(limited);
            }
            writeIndex_ = (writeIndex_ + 1) % delayLength_;
            ++totalFrames_;
        }
    }

    double latencySeconds() const override { return latencySeconds_; }

private:
    int sampleRate_ = 48000;
    int channels_ = 2;
    std::vector<std::vector<float>> delay_;
    std::size_t writeIndex_ = 0;
    std::size_t delayLength_ = 0;
    long long totalFrames_ = 0;
    double gain_ = 1.0;
    double latencySeconds_ = 0.0;
    std::deque<std::pair<long long, double>> minimumQueue_;
};

}  // namespace

std::unique_ptr<AudioProcessor> createProcessor(ProcessorKind kind, const std::string& mode) {
    switch (kind) {
        case ProcessorKind::Gain: return std::make_unique<GainProcessor>();
        case ProcessorKind::Pan: return std::make_unique<PanProcessor>();
        case ProcessorKind::Biquad: return std::make_unique<BiquadProcessor>(mode);
        case ProcessorKind::Compressor: return std::make_unique<CompressorProcessor>();
        case ProcessorKind::Delay: return std::make_unique<DelayProcessor>();
        case ProcessorKind::Reverb: return std::make_unique<ReverbProcessor>();
        case ProcessorKind::Limiter: return std::make_unique<LimiterProcessor>();
        case ProcessorKind::Chorus: return std::make_unique<ChorusProcessor>();
        case ProcessorKind::Drive: return std::make_unique<DriveProcessor>();
        case ProcessorKind::Tremolo: return std::make_unique<TremoloProcessor>();
        case ProcessorKind::Phaser: return std::make_unique<PhaserProcessor>();
        case ProcessorKind::Flanger: return std::make_unique<FlangerProcessor>();
        case ProcessorKind::Bitcrusher: return std::make_unique<BitcrusherProcessor>();
        case ProcessorKind::PingPongDelay:
            return std::make_unique<PingPongDelayProcessor>();
        case ProcessorKind::StereoWidth: return std::make_unique<StereoWidthProcessor>();
    }
    return nullptr;
}

}  // namespace mpl
