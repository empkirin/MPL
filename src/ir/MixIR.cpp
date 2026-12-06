#include "mpl/ir/MixIR.hpp"

#include <algorithm>

namespace mpl {
namespace {

const std::vector<ProcessorParameterDescriptor> kGainParameters{
    {"gain", ParameterUnit::Decibel, -96.0, 24.0, 0.0, false}};
const std::vector<ProcessorParameterDescriptor> kPanParameters{
    {"pan", ParameterUnit::Pan, -1.0, 1.0, 0.0, false}};
const std::vector<ProcessorParameterDescriptor> kBiquadParameters{
    {"frequency", ParameterUnit::Hertz, 20.0, 20000.0, 1000.0, false},
    {"q", ParameterUnit::Generic, 0.1, 20.0, 0.707, false},
    {"gain", ParameterUnit::Decibel, -24.0, 24.0, 0.0, false}};
const std::vector<ProcessorParameterDescriptor> kCompressorParameters{
    {"threshold", ParameterUnit::Decibel, -80.0, 0.0, -18.0, false},
    {"ratio", ParameterUnit::Ratio, 1.0, 20.0, 4.0, false},
    {"attack", ParameterUnit::Seconds, 0.0, 1.0, 0.01, false},
    {"release", ParameterUnit::Seconds, 0.0, 2.0, 0.12, false},
    {"makeup", ParameterUnit::Decibel, 0.0, 24.0, 0.0, false}};
const std::vector<ProcessorParameterDescriptor> kDelayParameters{
    {"time", ParameterUnit::Seconds, 0.0, 2.0, 0.25, false},
    {"feedback", ParameterUnit::Ratio, 0.0, 0.95, 0.25, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.2, false}};
const std::vector<ProcessorParameterDescriptor> kReverbParameters{
    {"room", ParameterUnit::Ratio, 0.0, 1.0, 0.6, false},
    {"damping", ParameterUnit::Ratio, 0.0, 1.0, 0.4, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.3, false}};
const std::vector<ProcessorParameterDescriptor> kLimiterParameters{
    {"ceiling", ParameterUnit::Decibel, -24.0, 0.0, -1.0, false},
    {"attack", ParameterUnit::Seconds, 0.001, 0.05, 0.005, false},
    {"release", ParameterUnit::Seconds, 0.01, 2.0, 0.1, false}};
const std::vector<ProcessorParameterDescriptor> kChorusParameters{
    {"rate", ParameterUnit::Hertz, 0.05, 8.0, 0.6, false},
    {"depth", ParameterUnit::Ratio, 0.0, 1.0, 0.45, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.35, false}};
const std::vector<ProcessorParameterDescriptor> kDriveParameters{
    {"drive", ParameterUnit::Decibel, 0.0, 36.0, 8.0, false},
    {"tone", ParameterUnit::Ratio, 0.0, 1.0, 0.55, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 1.0, false}};
const std::vector<ProcessorParameterDescriptor> kTremoloParameters{
    {"rate", ParameterUnit::Hertz, 0.1, 20.0, 5.0, false},
    {"depth", ParameterUnit::Ratio, 0.0, 1.0, 0.5, false}};
const std::vector<ProcessorParameterDescriptor> kPhaserParameters{
    {"rate", ParameterUnit::Hertz, 0.05, 8.0, 0.25, false},
    {"depth", ParameterUnit::Ratio, 0.0, 1.0, 0.7, false},
    {"feedback", ParameterUnit::Ratio, 0.0, 0.92, 0.35, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.4, false}};
const std::vector<ProcessorParameterDescriptor> kFlangerParameters{
    {"rate", ParameterUnit::Hertz, 0.02, 4.0, 0.18, false},
    {"depth", ParameterUnit::Ratio, 0.0, 1.0, 0.65, false},
    {"feedback", ParameterUnit::Ratio, 0.0, 0.92, 0.4, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.35, false}};
const std::vector<ProcessorParameterDescriptor> kBitcrusherParameters{
    {"bits", ParameterUnit::Generic, 1.0, 16.0, 8.0, false},
    {"downsample", ParameterUnit::Generic, 1.0, 64.0, 4.0, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.5, false}};
const std::vector<ProcessorParameterDescriptor> kPingPongParameters{
    {"time", ParameterUnit::Seconds, 0.02, 1.5, 0.375, false},
    {"feedback", ParameterUnit::Ratio, 0.0, 0.92, 0.38, false},
    {"mix", ParameterUnit::Ratio, 0.0, 1.0, 0.28, false}};
const std::vector<ProcessorParameterDescriptor> kStereoWidthParameters{
    {"width", ParameterUnit::Ratio, 0.0, 2.0, 1.2, false},
    {"mono", ParameterUnit::Ratio, 0.0, 1.0, 0.0, false}};

}  // namespace

std::string_view processorKindName(ProcessorKind kind) {
    switch (kind) {
        case ProcessorKind::Gain: return "gain";
        case ProcessorKind::Pan: return "pan";
        case ProcessorKind::Biquad: return "biquad";
        case ProcessorKind::Compressor: return "compressor";
        case ProcessorKind::Delay: return "delay";
        case ProcessorKind::Reverb: return "reverb";
        case ProcessorKind::Limiter: return "limiter";
        case ProcessorKind::Chorus: return "chorus";
        case ProcessorKind::Drive: return "drive";
        case ProcessorKind::Tremolo: return "tremolo";
        case ProcessorKind::Phaser: return "phaser";
        case ProcessorKind::Flanger: return "flanger";
        case ProcessorKind::Bitcrusher: return "bitcrusher";
        case ProcessorKind::PingPongDelay: return "pingpong";
        case ProcessorKind::StereoWidth: return "stereowidth";
    }
    return "unknown";
}

bool processorKindFromName(std::string_view name, ProcessorKind& kind) {
    if (name == "gain") {
        kind = ProcessorKind::Gain;
    } else if (name == "pan") {
        kind = ProcessorKind::Pan;
    } else if (name == "biquad" || name == "eq") {
        kind = ProcessorKind::Biquad;
    } else if (name == "compressor") {
        kind = ProcessorKind::Compressor;
    } else if (name == "delay") {
        kind = ProcessorKind::Delay;
    } else if (name == "reverb") {
        kind = ProcessorKind::Reverb;
    } else if (name == "limiter") {
        kind = ProcessorKind::Limiter;
    } else if (name == "chorus") {
        kind = ProcessorKind::Chorus;
    } else if (name == "drive" || name == "distortion" || name == "saturation") {
        kind = ProcessorKind::Drive;
    } else if (name == "tremolo") {
        kind = ProcessorKind::Tremolo;
    } else if (name == "phaser") {
        kind = ProcessorKind::Phaser;
    } else if (name == "flanger") {
        kind = ProcessorKind::Flanger;
    } else if (name == "bitcrusher" || name == "bitcrush" || name == "lofi") {
        kind = ProcessorKind::Bitcrusher;
    } else if (name == "pingpong" || name == "pingpongdelay" || name == "ping-pong") {
        kind = ProcessorKind::PingPongDelay;
    } else if (name == "stereowidth" || name == "width" || name == "imager") {
        kind = ProcessorKind::StereoWidth;
    } else {
        return false;
    }
    return true;
}

const std::vector<ProcessorParameterDescriptor>& processorParameters(ProcessorKind kind) {
    switch (kind) {
        case ProcessorKind::Gain: return kGainParameters;
        case ProcessorKind::Pan: return kPanParameters;
        case ProcessorKind::Biquad: return kBiquadParameters;
        case ProcessorKind::Compressor: return kCompressorParameters;
        case ProcessorKind::Delay: return kDelayParameters;
        case ProcessorKind::Reverb: return kReverbParameters;
        case ProcessorKind::Limiter: return kLimiterParameters;
        case ProcessorKind::Chorus: return kChorusParameters;
        case ProcessorKind::Drive: return kDriveParameters;
        case ProcessorKind::Tremolo: return kTremoloParameters;
        case ProcessorKind::Phaser: return kPhaserParameters;
        case ProcessorKind::Flanger: return kFlangerParameters;
        case ProcessorKind::Bitcrusher: return kBitcrusherParameters;
        case ProcessorKind::PingPongDelay: return kPingPongParameters;
        case ProcessorKind::StereoWidth: return kStereoWidthParameters;
    }
    return kGainParameters;
}

const ProcessorSpec* MixSpec::findProcessor(std::string_view name) const {
    for (const ProcessorSpec& processor : processors) {
        if (processor.name == name) {
            return &processor;
        }
    }
    return nullptr;
}

ProcessorSpec* MixSpec::findProcessor(std::string_view name) {
    for (ProcessorSpec& processor : processors) {
        if (processor.name == name) {
            return &processor;
        }
    }
    return nullptr;
}

const BusSpec* MixSpec::findBus(std::string_view name) const {
    for (const BusSpec& bus : buses) {
        if (bus.strip.name == name) {
            return &bus;
        }
    }
    return nullptr;
}

const ChannelStripSpec* MixSpec::findTrack(std::string_view name) const {
    for (const ChannelStripSpec& track : tracks) {
        if (track.name == name) {
            return &track;
        }
    }
    return nullptr;
}

void applyProcessorDefaults(ProcessorSpec& processor) {
    if (processor.kind == ProcessorKind::Biquad && processor.mode.empty()) {
        processor.mode = "lowpass";
    }
    for (const ProcessorParameterDescriptor& descriptor : processorParameters(processor.kind)) {
        if (processor.parameters.find(std::string(descriptor.name)) ==
            processor.parameters.end()) {
            processor.parameters[std::string(descriptor.name)] = descriptor.defaultValue;
        }
    }
}

}  // namespace mpl
