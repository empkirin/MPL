interface PeaksRequest {
  buffer: ArrayBuffer;
  bars: number;
}

function readAscii(view: DataView, offset: number, length: number) {
  let out = '';
  for (let index = 0; index < length; index += 1) {
    out += String.fromCharCode(view.getUint8(offset + index));
  }
  return out;
}

function peaksFromWav(buffer: ArrayBuffer, bars: number): number[] {
  const view = new DataView(buffer);
  if (buffer.byteLength < 44 || readAscii(view, 0, 4) !== 'RIFF' || readAscii(view, 8, 4) !== 'WAVE') {
    throw new Error('not a wav file');
  }

  let format = 0;
  let channels = 0;
  let sampleRate = 0;
  let bits = 0;
  let dataOffset = 0;
  let dataSize = 0;
  let offset = 12;

  while (offset + 8 <= buffer.byteLength) {
    const id = readAscii(view, offset, 4);
    const size = view.getUint32(offset + 4, true);
    if (id === 'fmt ') {
      format = view.getUint16(offset + 8, true);
      channels = view.getUint16(offset + 10, true);
      sampleRate = view.getUint32(offset + 12, true);
      bits = view.getUint16(offset + 22, true);
    } else if (id === 'data') {
      dataOffset = offset + 8;
      dataSize = Math.min(size, buffer.byteLength - dataOffset);
      break;
    }
    offset += 8 + size + (size % 2);
  }

  if (!channels || !sampleRate || !dataOffset || !dataSize) throw new Error('invalid wav');
  const bytesPerSample = Math.max(1, Math.floor(bits / 8));
  const frameBytes = bytesPerSample * channels;
  const frames = Math.floor(dataSize / frameBytes);
  if (frames <= 0) throw new Error('empty wav');

  const step = Math.max(1, Math.floor(frames / bars));
  const values: number[] = [];
  for (let bar = 0; bar < bars; bar += 1) {
    const start = bar * step;
    const end = Math.min(frames, start + step);
    let peak = 0;
    for (let frame = start; frame < end; frame += 4) {
      const position = dataOffset + frame * frameBytes;
      let value = 0;
      if (format === 3 && bits === 32) value = view.getFloat32(position, true);
      else if (format === 1 && bits === 16) value = view.getInt16(position, true) / 32768;
      else if (format === 1 && bits === 8) value = (view.getUint8(position) - 128) / 128;
      else if (format === 1 && bits === 32) value = view.getInt32(position, true) / 2147483648;
      peak = Math.max(peak, Math.abs(value));
    }
    values.push(peak);
  }

  const maximum = Math.max(0.001, ...values);
  return values.map((value) => Math.pow(value / maximum, 0.72));
}

self.onmessage = (event: MessageEvent<PeaksRequest>) => {
  try {
    const peaks = peaksFromWav(event.data.buffer, event.data.bars);
    self.postMessage({ peaks });
  } catch (error) {
    self.postMessage({ error: error instanceof Error ? error.message : 'wav read failed' });
  }
};
