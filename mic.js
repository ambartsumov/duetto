// The microphone for the computer: 16 000 samples a second, in pieces of an eighth of a second. Runs beside the page.
class Mic extends AudioWorkletProcessor {
  constructor() { super(); this.out = new Int16Array(2000); this.n = 0; this.at = 0; this.sum = 0; this.count = 0 }
  process([input]) {
    // Each new sample is the mean of the old ones it covers: enough of a filter for speech.
    for (const s of input[0] ?? []) {
      this.sum += s; this.count++; this.at += 16000
      if (this.at < sampleRate) continue
      this.at -= sampleRate
      this.out[this.n++] = Math.max(-1, Math.min(1, this.sum / this.count)) * 32767; this.sum = this.count = 0
      if (this.n === 2000) { this.port.postMessage(this.out.buffer, [this.out.buffer]); this.out = new Int16Array(2000); this.n = 0 }
    }
    return true
  }
}
registerProcessor('mic', Mic)
