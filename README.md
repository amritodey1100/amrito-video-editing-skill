# Amrito AI Video Editing Studio & Skill (`amrito-video-editing`)

Structured for **Traditional NLE + HyperFrames AI Code-Editing** targeting **16:9 Master + 9:16 Vertical Cutdowns**, complete with a **Crisp & Editorial** dark brand system, curated light-theme recipes, **18 B-roll clips**, **35 SFX**, **74 visual references**, **12 60fps motion references**, and **26 agent skills**.

---

## Use From Anywhere (Any Computer)

### Option 1: Clone the Full Studio (Recommended — includes all assets, B-roll, SFX & skills)
```bash
git clone https://github.com/amritodey1100/amrito-video-editing-skill.git
cd amrito-video-editing-skill
# Windows:
.\setup.ps1
# macOS / Linux:
chmod +x setup.sh && ./setup.sh
```

### Option 2: Install as an AI Agent Skill (`npx skills`)
```bash
npx skills add amritodey1100/amrito-video-editing-skill
```

---

## Folder Map

| Folder | Purpose |
| :--- | :--- |
| `00_Brand_System/` | Source of truth for your visual, motion, and audio identity |
| `00_Brand_System/01_Guidelines/` | `BRAND_DESIGN_SYSTEM.md`, `brand-tokens.json`, and `brand-sheet.html` |
| `00_Brand_System/02_Colors_and_LUTs/` | Rec.709 conversion/trim LUTs and `.cube` presets |
| `00_Brand_System/03_Fonts/` | Installable font files (`Inter`, `Plus Jakarta Sans`, `JetBrains Mono`) |
| `00_Brand_System/04_Logos_and_Icons/` | Vector marks, wordmarks, and UI icons (SVG/PNG) |
| `00_Brand_System/05_Motion_Templates/` | `.drfx`, `.mogrt`, or Motion templates for cards, lower thirds, callouts |
| `00_Brand_System/06_Thumbnail_Templates/` | PSD/Figma/Affinity thumbnail templates and face-cutout assets |
| `01_Project_Files/` | Active NLE project files (`NLE_Projects/`) and autosaves |
| `02_Footage/` | `A_Roll_Talking_Head/`, `B_Roll/` (**18 curated 16:9 clips**), `Screen_Recordings/`, `Proxies/` |
| `03_Audio/` | `Voiceover_and_Mic/`, `Music/`, and `SFX/` |
| `04_Graphics_and_Overlays/` | `Stills_and_Screenshots/`, `Captions_and_Subtitles/`, `motion_examples_mp4/` (**12 60fps motion refs**) |
| `05_Exports/` | `16x9_Master/`, `9x16_Vertical/`, `Review_Drafts/`, and `Thumbnails/` |
| `06_Scripts_and_Notes/` | Scripts, shot lists, timestamps, and upload metadata |
| `references/` | `16x9_widescreen/` (**37 stills**) and `9x16_vertical/` (**37 stills**) |
| `styles/` | `README_FOR_AI_EDITOR.md` & `_design_recipes.json` (curated light-theme recipes & anti-bloat rules) |
| `sfx/` | **35 categorized SFX** (`c01_transitions`–`c06_subtle_impacts` WAVs + MP3s) |

---

## File Naming Convention

Use sortable, zero-space names for projects and exports:

```text
YYYY-MM-DD_EpisodeSlug_16x9_Master_v01.mp4
YYYY-MM-DD_EpisodeSlug_9x16_Clip01_v01.mp4
YYYY-MM-DD_EpisodeSlug_Thumb_v01.png
```

## Quick Pre-Export Checklist

- [ ] **Audio Loudness:** Dialogue at `-14 LUFS`, true peak `<= -1.0 dBTP`, music bed `-28` to `-32 LUFS`.
- [ ] **Color:** A-roll balanced to Clean Natural Rec.709; skin tones checked on vectorscope.
- [ ] **Safe Zones:** `16:9` graphics inside 10% title-safe; `9:16` captions clear of top/bottom/right platform UI.
- [ ] **Motion:** Expo ease-out (`0.25s–0.40s`), zero bounce, paired with subtle tactile SFX.
- [ ] **Thumbnail:** Readable at `168x94px` mobile feed size; max 3–4 words; cobalt highlight used once.
