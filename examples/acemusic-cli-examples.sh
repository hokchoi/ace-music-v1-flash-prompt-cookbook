#!/usr/bin/env bash
# ==============================================================================
# ACE Music v1 Flash — Local CLI Examples (`acemusic run`)
#
# Prerequisites:
#   - ACE Music v1 Flash local runner installed and `acemusic` available in PATH.
#   - Check your installed runner's exact flags with: `acemusic run --help`
#
# Usage:
#   chmod +x examples/acemusic-cli-examples.sh
#   ./examples/acemusic-cli-examples.sh synthwave
#   ./examples/acemusic-cli-examples.sh gothic-jrock
#   ./examples/acemusic-cli-examples.sh lofi
#   ./examples/acemusic-cli-examples.sh all
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${OUT_DIR:-./outputs}"
mkdir -p "${OUT_DIR}"

run_synthwave() {
  local style="1980s synthwave, nocturnal outrun, driving cinematic mood, 118 bpm, A minor, pulsing Moog analog bassline, gated-reverb LinnDrum snare, warm Juno-106 synth pads, shimmering 16th-note arpeggio, soaring sawtooth lead synth, warm analog tape saturation, wide stereo mix, punchy low-end, instrumental"
  echo "[1/3] Generating Late-Night Synthwave (118 BPM, A minor)..."
  acemusic run "${style}" -o "${OUT_DIR}/synthwave-118bpm-amin.wav"
}

run_gothic_jrock() {
  local style="symphonic gothic J-rock, dramatic dark anime rock, urgent theatrical mood, 146 bpm, E minor, distorted twin lead guitars, rapid double-kick rock drums, ornate baroque harpsichord arpeggios, sweeping minor string ostinato, expressive female mezzo-soprano vocal, crisp emotional belting, stacked choir chorus harmonies, modern tight rock mix, clear vocal presence"
  local lyrics_tmp
  lyrics_tmp="$(mktemp)"
  trap 'rm -f "${lyrics_tmp}"' RETURN

  # Extract only the Channel 2 structure script + lyrics starting at [Intro
  awk '/^\[Intro/{flag=1} flag' "${SCRIPT_DIR}/gothic-jrock-vocal.txt" > "${lyrics_tmp}"

  echo "[2/3] Generating Symphonic Gothic J-Rock Vocal (146 BPM, E minor)..."
  acemusic run "${style}" --lyrics-file "${lyrics_tmp}" -o "${OUT_DIR}/gothic-jrock-146bpm-emin.wav"
}

run_lofi() {
  local style="lo-fi hip-hop, chillhop study beat, warm nostalgic mellow mood, 84 bpm, F major, dusty Fender Rhodes electric piano jazzy seventh chords, swung boom-bap drums, soft crisp rimshot snare, deep rounded sub bass, subtle vinyl crackle, gentle muted jazz guitar licks, warm cassette tape wobble, intimate cozy bedroom mix, instrumental"
  echo "[3/3] Generating Dusty Lo-Fi Rhodes Study Beat (84 BPM, F major)..."
  acemusic run "${style}" -o "${OUT_DIR}/lofi-rhodes-84bpm-fmaj.wav"
}

TARGET="${1:-help}"

case "${TARGET}" in
  synthwave)
    run_synthwave
    ;;
  gothic-jrock)
    run_gothic_jrock
    ;;
  lofi)
    run_lofi
    ;;
  all)
    run_synthwave
    run_gothic_jrock
    run_lofi
    ;;
  *)
    echo "Usage: $0 {synthwave|gothic-jrock|lofi|all}"
    echo ""
    echo "Optional environment variables:"
    echo "  OUT_DIR=./outputs   Directory for rendered WAV files"
    echo ""
    echo "Tip: Run 'acemusic run --help' to inspect optional flags (--seed, --steps, --duration) supported by your local runner."
    exit 0
    ;;
esac
