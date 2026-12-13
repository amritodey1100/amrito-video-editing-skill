---
name: amrito-video-editing
description: >-
  Full-stack AI video editing studio skill for long-form YouTube videos (16:9) and vertical cutdowns (9:16).
  Combines a pre-built Crisp & Editorial dark brand system, curated light-theme motion recipes, 18 B-roll clips,
  35 categorized SFX, 74 visual reference frames, 12 60fps motion references, Whisper voiceover tightening,
  storyboard previews, and HyperFrames HTML-to-MP4 rendering. Use whenever asked to edit a video, prepare
  a script/voiceover, design motion graphics, or set up a video project from this repository.
---

# Amrito AI Video Editing Studio Skill

End-to-end production workflow for editing long-form YouTube videos (`16:9`), vertical Reels/Shorts (`9:16`), explainers, and motion graphics using **HyperFrames**, **Python audio/video tools**, and **curated local assets**.

---

## 1. Pre-Flight Check (First Run on Any Machine)

1. **Verify dependencies:**
   - Python 3.10+ (`pip install -r requirements.txt` — `faster-whisper`, `yt-dlp`, `Pillow`, `google-api-python-client`, `numpy`)
   - `ffmpeg` on `PATH` (`winget install Gyan.FFmpeg` on Windows, `brew install ffmpeg` on macOS)
   - Node.js 22+ and `npx hyperframes --version`
2. **Load brand & context before any visual or script decision:**
   - Read `brand/about_me/` if present (if empty, offer to run the `about-me` skill once).
   - Read `00_Brand_System/01_Guidelines/BRAND_DESIGN_SYSTEM.md` and `brand/design.json` for the **Crisp & Editorial** dark system (`#0B0D10` Obsidian + `#2563EB` Editorial Cobalt + `Plus Jakarta Sans` / `Inter` / `JetBrains Mono` + Snappy Expo Deceleration + `-14 LUFS`).
   - If building **light-theme / curated reference graphics**, read `styles/README_FOR_AI_EDITOR.md` and `styles/_design_recipes.json` first and enforce the anti-bloat prohibitions (no top pill badges, no HUD/branding bars, no `//` separators, 60–70% open grid negative space).

---

## 2. Asset-First Rule (Reuse Before Generating)

Always inspect [ASSET_CATALOG.md](./references/ASSET_CATALOG.md) and reuse existing local assets before generating or downloading new ones:
- **B-Roll (`02_Footage/B_Roll/`):** 18 `16:9` clips (coding, datacenters, fiber optics, microchips, AI robotics, trading charts, smartphones, teams).
- **SFX (`sfx/`):** 35 sound effects across 6 structured categories (`c01_transitions` through `c06_subtle_impacts`) plus quick cues (`click`, `whoosh`, `pop`, `ding`, `typing`, `hit`, `error`).
- **Visual References (`references/`):** 37 `16:9` stills + 37 `9:16` stills across directions `d01`–`d10`.
- **Motion References (`04_Graphics_and_Overlays/motion_examples_mp4/`):** 12 `60fps` MP4 easing & layout demos (`m01`–`m06` in `16x9` and `9x16`).

---

## 3. Production Pipeline

### Phase A: Research & Script (Optional)
- Use `research`, `analyse`, `channel-analysis`, `outlier-pulse`, `breakout-detector`, `hook-machine`, or `video-breakdown` with `tools/yt.py`, `tools/reel_fetch.py`, and `tools/thumbs.py`.
- Structure and tighten the script with `script` or `script-and-audio` and validate with `python tools/script_check.py <script.md>`.
- **Voice Rule:** Keep the creator's own words; fix grammar only, never paraphrase on-screen text without permission.

### Phase B: Voiceover Prep & Word Timings
1. Initialize an episode workspace:
   ```bash
   python tools/edit_kit/new_video.py videos/<episode_slug>
   ```
2. Place voiceover audio in `videos/<episode_slug>/audio/voice.mp3` (or `.wav`) and run:
   ```bash
   cd videos/<episode_slug>/audio
   python ../../../tools/transcribe.py voice.mp3 ../script.txt
   python ../../../tools/tighten.py
   ```
3. Verify Whisper skipped spans against the script before building shots.

### Phase C: Storyboard First (Never Render Blind)
1. Author `videos/<episode_slug>/shots.py` using `tools/edit_kit/KINDS.md` and `brand/design.json` tokens (every visual reveal snaps to spoken word onsets; pair graphic hits with dry SFX from `sfx/`).
2. Build and inspect the storyboard:
   ```bash
   python tools/edit_kit/build.py videos/<episode_slug>
   python tools/edit_kit/storyboard.py videos/<episode_slug>
   ```
3. Present `videos/<episode_slug>/storyboard/storyboard.jpg` to the creator for approval before rendering.

### Phase D: Render & Automated QA
1. Render with HyperFrames:
   ```bash
   cd videos/<episode_slug>/project
   npx hyperframes check
   npx hyperframes render . -o ../renders/<episode_slug>_v01.mp4
   ```
2. Run frame & audio QA:
   - Check scene cuts via FFmpeg (`select='gt(scene,0.25)'`) and inspect boundary frames (`±0.06s`) for clipped text, overlaps, browser chrome, or white flashes.
   - Run `python tools/edit_kit/final_check.py videos/<episode_slug> videos/<episode_slug>/renders/<episode_slug>_v01.mp4` to verify loudness (`-14 LUFS` dialogue target) and confirm no SFX masks spoken words.
3. For `9:16` cutdowns, respect vertical safe zones (`top: 260px`, `bottom: 420px`, `left: 72px`, `right: 150px` on `1080x1920`) and use `tools/captions.py` for `.srt`/`.ass` or burned-in cobalt-highlight captions.
