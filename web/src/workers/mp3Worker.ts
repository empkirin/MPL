import { Mp3Encoder } from '@breezystack/lamejs';

type Mp3Request = {
  buffer: ArrayBuffer;
  kbps?: number;
};

type WavData = {
  channels: number;
  sampleRate: number;
  frames: number;
  samples: Int16Array[];
};

const BLOCK = 1152;

function ascii(view: DataView, offset: number, length: number) {
  let text = '';
  for (let i = 0; i < length; i += 1) text += String.fromCharCode(view.getUint8(offset + i));
  return text;
}

function parseWav(buffer: ArrayBuffer): WavData {
  const view = new DataView(buffer);
  if (buffer.byteLength < 44 || ascii(view, 0, 4) !== 'RIFF' || ascii(view, 8, 4) !== 'WAVE') {
    throw new Error('not a RIFF/WAVE file');
  }

  let audioFormat = 0;
  let channels = 0;
  let sampleRate = 0;
  let bitsPerSample = 0;
  let dataOffset = 0;
  let dataSize = 0;

  let offset = 12;
  while (offset + 8 <= buffer.byteLength) {
    const id = ascii(view, offset, 4);
    const size = view.getUint32(offset + 4, true);
    const body = offset + 8;
    if (id === 'fmt ' && size >= 16) {
      audioFormat = view.getUint16(body, true);
      channels = view.getUint16(body + 2, true);
      sampleRate = view.getUint32(body + 4, true);
      bitsPerSample = view.getUint16(body + 14, true);
      if (audioFormat === 0xfffe && size >= 26) {
        audioFormat = view.getUint16(body + 24, true);
      }
    } else if (id === 'data') {
      dataOffset = body;
      dataSize = Math.min(size, buffer.byteLength - body);
      break;
    }
    offset = body + size + (size & 1);
  }

  if (!channels || !sampleRate || !bitsPerSample || !dataOffset || !dataSize) {
    throw new Error('WAV is missing format or data');
  }

  const bytesPerSample = bitsPerSample / 8;
  const frameBytes = bytesPerSample * channels;
  const frames = Math.floor(dataSize / frameBytes);
  if (!frames) throw new Error('WAV contains no frames');

  const samples = Array.from({ length: channels }, () => new Int16Array(frames));
  for (let frame = 0; frame < frames; frame += 1) {
    for (let channel = 0; channel < channels; channel += 1) {
      const at = dataOffset + frame * frameBytes + channel * bytesPerSample;
      let value = 0;
      if (audioFormat === 3 && bitsPerSample === 32) {
        value = view.getFloat32(at, true);
      } else if (audioFormat === 1 && bitsPerSample === 16) {
        value = view.getInt16(at, true) / 32768;
      } else if (audioFormat === 1 && bitsPerSample === 24) {
        const raw = view.getUint8(at) | (view.getUint8(at + 1) << 8) | (view.getUint8(at + 2) << 16);
        const signed = raw & 0x800000 ? raw - 0x1000000 : raw;
        value = signed / 8388608;
      } else if (audioFormat === 1 && bitsPerSample === 32) {
        value = view.getInt32(at, true) / 2147483648;
      } else if (audioFormat === 1 && bitsPerSample === 8) {
        value = (view.getUint8(at) - 128) / 128;
      } else {
        throw new Error(`unsupported WAV format ${audioFormat}/${bitsPerSample}-bit`);
      }
      samples[channel][frame] = Math.max(-1, Math.min(1, value)) * 32767;
    }
  }

  return { channels, sampleRate, frames, samples };
}

function encode(request: Mp3Request) {
  const wav = parseWav(request.buffer);
  const kbps = request.kbps ?? 192;
  const encoder = new Mp3Encoder(wav.channels, wav.sampleRate, kbps);
  const chunks: Uint8Array[] = [];
  const left = wav.samples[0];
  const right = wav.channels > 1 ? wav.samples[1] : undefined;
  const blocks = Math.ceil(wav.frames / BLOCK);

  for (let block = 0; block < blocks; block += 1) {
    const start = block * BLOCK;
    const end = Math.min(wav.frames, start + BLOCK);
    const encoded = right
      ? encoder.encodeBuffer(left.subarray(start, end), right.subarray(start, end))
      : encoder.encodeBuffer(left.subarray(start, end), undefined);
    if (encoded.length) chunks.push(new Uint8Array(encoded));
    if (block % 40 === 0 || block === blocks - 1) {
      self.postMessage({ type: 'progress', progress: (block + 1) / blocks });
    }
  }

  const tail = encoder.flush();
  if (tail.length) chunks.push(new Uint8Array(tail));

  const total = chunks.reduce((sum, chunk) => sum + chunk.length, 0);
  const output = new Uint8Array(total);
  let at = 0;
  for (const chunk of chunks) {
    output.set(chunk, at);
    at += chunk.length;
  }
  return output;
}

self.onmessage = (event: MessageEvent<Mp3Request>) => {
  try {
    const output = encode(event.data);
    self.postMessage({ type: 'done', buffer: output.buffer }, { transfer: [output.buffer] });
  } catch (error) {
    self.postMessage({
      type: 'error',
      error: error instanceof Error ? error.message : String(error),
    });
  }
};
