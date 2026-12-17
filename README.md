# ACE Music v1 Flash & AI Music Prompt Cookbook

A practical, open-source reference guide and template library for structuring repeatable, high-signal prompts across **ACE Music v1 Flash**, **Suno**, **Udio**, and other open-source AI music models.

> **Why this cookbook exists:** Most AI music models do not fail because they lack audio fidelity—they drift because prompts mix vague adjectives (`epic, cool, awesome`) with missing musical anchors (BPM, key, instrumentation, vocal delivery, and section-by-section arrangement). This repository documents clean, testable prompt architectures and copy-paste examples you can adapt and version-control.

---

## Table of Contents

1. [Core Prompt Anatomy (Model-Agnostic)](#1-core-prompt-anatomy-model-agnostic)
2. [ACE Music v1 Flash Prompt & Script Architecture](#2-ace-music-v1-flash-prompt--script-architecture)
3. [Suno Prompt Architecture](#3-suno-prompt-architecture)
4. [Udio Prompt Architecture](#4-udio-prompt-architecture)
5. [Adapting Prompts for Other Open-Source AI Music Models](#5-adapting-prompts-for-other-open-source-ai-music-models)
6. [Reverse-Engineering Prompts from Reference Tracks](#6-reverse-engineering-prompts-from-reference-tracks)
7. [Genre Starter Recipes & Ready-to-Run Examples](#7-genre-starter-recipes--ready-to-run-examples)
8. [Contributing](#8-contributing)

---

## 1. Core Prompt Anatomy (Model-Agnostic)

Regardless of whether you generate in a cloud studio or run weights locally, strong music prompts separate **sonic identity** from **structural progression**:

| Layer | What to Specify | Weak Example | Strong Example |
| :--- | :--- | :--- | :--- |
| **Genre & Era** | Primary genre + subgenre + production era | `electronic` | `1980s outrun synthwave, dark analog electro` |
| **Tempo & Key** | Exact BPM + major/minor key (+ Camelot if DJ-oriented) | `fast` | `118 BPM, A minor` |
| **Lead & Rhythm Instruments** | Concrete timbres, synth types, drum kit character | `cool synths and drums` | `pulsing Moog bassline, gated-reverb LinnDrum snare, warm Juno-106 pads, arpeggiated lead` |
| **Vocal Profile** | Gender, register, delivery, processing (or `instrumental`) | `nice singing` | `breathy female alto, intimate close-mic delivery, subtle plate reverb, stacked chorus harmonies` |
| **Mix & Space** | Stereo width, dynamic feel, analog/clean texture | `high quality` | `punchy sidechained low-end, warm tape saturation, wide stereo chorus` |
| **Structure** | Explicit section cues (`[Intro]`, `[Verse]`, `[Chorus]`, `[Bridge]`, `[Outro]`) | *(omitted)* | `[Intro - filtered arp, 8 bars] -> [Verse 1 - sparse bass & vocal] -> [Chorus - full drums & brassy lead]` |

---

## 2. ACE Music v1 Flash Prompt & Script Architecture

**ACE Music v1 Flash** (runnable locally on consumer GPUs such as 8 GB VRAM or Apple Silicon MLX for 48 kHz stereo generation) performs best with a **two-channel input**:

1. **Channel 1 — Ordered English Style Prompt (Tags):** Clean, ordered descriptors covering genre, tempo, key, instrumentation, vocal delivery, and mix character.
2. **Channel 2 — Inline `[Section - Arrangement]` Structure Script:** Explicit section headers with brief arrangement instructions and lyrics (or instrumental cues).

### Template

**Channel 1 — Style Prompt:**
```text
<genre>, <subgenre>, <mood>, <BPM> bpm, <key>, <lead & rhythm instruments>, <vocal character or instrumental>, <mix & production texture>
```

**Channel 2 — Inline Structure Script:**
```text
[Intro - sparse analog pad and filtered pulse]

[Verse 1 - steady kick, muted bassline, close-mic vocal]
(Insert verse lines or instrumental lead cue)

[Chorus - wide stereo synth hook, punchy snare, layered harmonies]
(Insert chorus lines or main melodic motif)

[Bridge - stripped drums, atmospheric arpeggio swell]

[Outro - warm pad tail and clean decay]
```

**Local CLI Pattern (`acemusic run`):**
```bash
# Vocal track (with structure script / lyrics in a text file)
acemusic run "<Channel 1 ordered style prompt>" --lyrics-file examples/gothic-jrock-vocal.txt -o output.wav

# Instrumental track
acemusic run "<Channel 1 ordered style prompt>" -o output.wav
```

See [`examples/acemusic-cli-examples.sh`](examples/acemusic-cli-examples.sh) for copy-paste bash commands covering instrumental, vocal, and batch-seed runs.

*(Optional arguments such as `--seed`, `--steps`, or `--duration` vary by runner wrapper/version; check `acemusic run --help` in your local environment.)*

> **Want to extract this automatically from a reference song?**
> If you already have an MP3/WAV/FLAC reference track and want to reverse-engineer its exact BPM, key, ordered style tags, `[Section - Arrangement]` script, and `acemusic run` CLI command automatically, try the [ACE Music v1 Flash Prompt Generator](https://musicaianalyzer.com/ace-music-v1-flash-prompt-generator) on Music AI Analyzer (free local browser BPM/Key Quick Scan with no sign-up, plus Premium Style Breakdown).

---

## 3. Suno Prompt Architecture

**Suno** responds best to **dense, comma-separated style tags** kept concise (ideally **<= 500 characters** in the Style field), paired with bracketed arrangement cues inside the **Lyrics / Structure** box.

### Template

**Style Field (`<= 500 chars`):**
```text
<Primary Genre>, <Subgenre/Era>, <BPM> BPM, <Key>, <Mood/Atmosphere>, <Core Instruments>, <Vocal Tone & Delivery>, <Mix/Production Texture>
```

**Lyrics / Structure Blueprint:**
```text
[Intro - <instrumentation & energy>]
(instrumental or vocal ad-lib)

[Verse 1 - <stripped-back groove, vocal delivery>]
<4-8 lines of lyrics>

[Pre-Chorus - <tension builder, risers, harmonic lift>]
<2-4 lines>

[Chorus - <full arrangement, hook energy, harmonies>]
<4-6 lines>

[Bridge - <contrast, half-time or key/texture shift>]
<2-4 lines>

[Outro - <fade or stripped motif>]
```

### Practical Tips for Suno
- **Front-load your non-negotiables:** Put primary genre, BPM, and vocal type in the first 120 characters.
- **Keep lyrics and production cues separated:** Use `[square brackets]` for arrangement instructions so the model treats them as direction rather than sung text.
- **Avoid conflicting eras:** Pairing `lo-fi cassette dust` with `pristine modern EDM mastering` often produces muddy compromises.

---

## 4. Udio Prompt Architecture

**Udio** rewards **descriptive natural-language style briefs** combined with concise genre/production tags and clean section extensions.

### Template

**Style Brief:**
```text
<Genre & substyle> track at <BPM> BPM in <Key>, driven by <core rhythm & bass>. Features <lead instruments> and <vocal style / instrumental focus>. <Mood & atmosphere>, mixed with <production texture & spatial feel>.
```

### Practical Tips for Udio
- **Build in sections when needed:** Establish the core groove and timbre first, then extend with explicit transitional cues (`[Build]`, `[Drop]`, `[Guitar Solo]`, `[Stripped Outro]`).
- **Name specific acoustic or electronic textures:** Terms like `Rhodes electric piano`, `brushed snare`, `acid 303 squelch`, or `cello ostinato` steer Udio far better than abstract mood words.

---

## 5. Adapting Prompts for Other Open-Source AI Music Models

The same structured tag + arrangement vocabulary translates cleanly to other open-source AI music models (such as **YuE**, **DiffRhythm**, **HeartMuLa**, **MusicGen**, **Stable Audio Open**, and ComfyUI audio workflows):

| Model Family | Best Input Format | What to Keep / Trim |
| :--- | :--- | :--- |
| **Lyrics-conditioned song models** (e.g., YuE, DiffRhythm, HeartMuLa) | Comma-separated style tags + `[Verse]` / `[Chorus]` lyrical blocks | Keep genre, BPM, mood, vocal gender/delivery, and clear section markers; trim overly long prose sentences. |
| **Diffusion / Instrumental audio models** (e.g., Stable Audio Open, MusicGen) | Single-sentence sonic caption + tempo/key | Emphasize concrete instruments, rhythmic feel, room acoustics, and BPM/key; remove lyric blocks and vocal delivery tags if generating instrumentals. |
| **ComfyUI Audio Workflows** | Split positive/negative conditioning strings | Move unwanted artifacts (`muddy mix, clipping, off-beat drums, harsh sibilance`) into the negative prompt node while keeping positive tags focused on genre, timbre, BPM, and key. |

---

## 6. Reverse-Engineering Prompts from Reference Tracks

When you have a reference track in mind, guessing its BPM, key, and instrument layers by ear slows down iteration. A reliable 3-step workflow:

1. **Measure tempo & key first:** Run a fast client-side scan (e.g., [Music AI Analyzer](https://musicaianalyzer.com/) — free local Web Audio DSP BPM, musical key, and waveform inspection with no sign-up) so your prompt locks onto the real groove and harmonic center.
2. **Audit instruments & vocal delivery:** Break the track down into rhythm section, harmonic bed, lead motif, vocal register/processing, and mix texture (or run a Premium Style Breakdown via the [ACE Music v1 Flash Prompt Generator](https://musicaianalyzer.com/ace-music-v1-flash-prompt-generator) to export ready-to-edit prompts for ACE Music v1 Flash, Suno, Udio, and other open-source AI music models).
3. **Iterate on one variable at a time:** Keep BPM, key, and core rhythm locked while swapping only vocal delivery, lead instrument, or era texture between generations.

---

## 7. Genre Starter Recipes & Ready-to-Run Examples

Ready-to-use prompt templates and CLI runner scripts live in [`examples/`](examples/):

| File | Genre & Format | Tempo / Key | Highlights |
| :--- | :--- | :--- | :--- |
| [`examples/synthwave-instrumental.txt`](examples/synthwave-instrumental.txt) | 1980s Outrun Synthwave (Instrumental) | `118 BPM, A minor` | Two-channel ACE Music v1 Flash tags + arrangement script, Suno & Udio variants |
| [`examples/gothic-jrock-vocal.txt`](examples/gothic-jrock-vocal.txt) | Symphonic Gothic J-Rock (Vocal) | `146 BPM, E minor` | Expressive female mezzo-soprano vocal cues, twin guitars, harpsichord & string ostinato |
| [`examples/lofi-rhodes-study.txt`](examples/lofi-rhodes-study.txt) | Dusty Lo-Fi Rhodes Chillhop (Instrumental) | `84 BPM, F major` | Swung boom-bap groove, Fender Rhodes voicings, muted jazz guitar variation |
| [`examples/acemusic-cli-examples.sh`](examples/acemusic-cli-examples.sh) | Bash CLI Runner Script | Multi-genre | Runnable `acemusic run` examples for instrumental, vocal (`--lyrics-file`), and controlled iteration |

### Quick Inline Recipes

#### Recipe A: Late-Night Synthwave (Instrumental)
- **BPM / Key:** `118 BPM, A minor`
- **Style Tags:** `1980s synthwave, nocturnal outrun, 118 bpm, A minor, pulsing analog bassline, gated reverb snare, lush Juno synth pads, shimmering arpeggio lead, warm tape saturation, wide stereo mix, instrumental`
- **Structure Cue:** `[Intro - ambient pad & 16th-note arp] -> [Main Theme - driving bass & gated drums] -> [Breakdown - half-time lush chords] -> [Climax - soaring analog synth lead] -> [Outro - filtered fade]`

#### Recipe B: Dusty Lo-Fi Rhodes Beat
- **BPM / Key:** `84 BPM, F major`
- **Style Tags:** `lo-fi hip-hop, chillhop, 84 bpm, F major, warm Fender Rhodes chords, swung boom-bap drums, soft vinyl crackle, deep sub bass, mellow nostalgic mood, intimate bedroom mix, instrumental`
- **Structure Cue:** `[Intro - Rhodes chords & vinyl texture] -> [Beat Drop - swung kick and crisp rimshot] -> [Variation - muted jazz guitar counter-melody] -> [Outro - Rhodes decay]`

#### Recipe C: Driving Tech House
- **BPM / Key:** `128 BPM, D minor`
- **Style Tags:** `tech house, club electronic, 128 bpm, D minor, rolling sub bassline, punchy four-on-the-floor kick, crisp off-beat hi-hats, percussive vocal chops, tight club mix, energetic hypnotic groove`
- **Structure Cue:** `[Intro - stripped kick & hats] -> [Build - snare roll & rising filter] -> [Drop - full rolling bass & vocal chop hook] -> [Breakdown - atmospheric pad] -> [Second Drop - peak percussion] -> [Outro - DJ-friendly drum loop]`

---

## 8. Contributing

Pull requests are welcome! If you have tested prompt recipes for **ACE Music v1 Flash**, **Suno**, **Udio**, or other open-source AI music models:

1. Include the target model and version.
2. Provide the exact style prompt and structure script (no vague placeholders).
3. Note BPM, key, and any negative tags or CLI parameters that improved consistency.

## License

MIT License — see [`LICENSE`](LICENSE) for details.
