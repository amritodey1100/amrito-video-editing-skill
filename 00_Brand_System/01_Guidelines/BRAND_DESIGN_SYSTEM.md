# Brand Design System — Crisp & Editorial Creator Kit

> **Entity:** Personal Creator Brand (`[CREATOR_NAME]` / `@[HANDLE]`)  
> **Archetype:** Crisp & Editorial (high-trust, minimal, structured)  
> **Workflow:** Traditional NLE (DaVinci Resolve / Premiere Pro / Final Cut Pro)  
> **Formats:** `16:9` Landscape Master (`3840×2160` or `1920×1080`) + `9:16` Vertical Cutdowns (`1080×1920`)

---

## 1. Color System & Camera Grading

### 1.1 Digital Surface & Accent Palette

Use a dark obsidian foundation with high-contrast off-white ink and **one disciplined accent** (Editorial Cobalt Blue). Never stack multiple bright accent colors in the same frame.

| Role | Token | Hex | Usage |
| :--- | :--- | :--- | :--- |
| **Primary Canvas** | `canvas.obsidian` | `#0B0D10` | Full-screen chapter cards, end cards, screen-recording backdrop |
| **Elevated Surface** | `canvas.charcoal` | `#13161C` | Lower-third backplates, callout windows, card containers |
| **Subtle Panel** | `canvas.elevated` | `#1A1F28` | Code/data panels, secondary badges |
| **Hairline Border** | `canvas.border` | `#262D3B` | `1px–2px` structural dividers and window strokes (`1080p` / `2px–3px` at `4K`) |
| **Primary Ink** | `ink.primary` | `#F4F6F8` | Headlines, primary captions, speaker name |
| **Secondary Ink** | `ink.secondary` | `#9AA4B2` | Subtitles, metadata, supporting copy |
| **Cobalt Primary** | `accent.cobalt` | `#2563EB` | Primary highlight bars, progress indicators, key badges |
| **Cobalt Highlight** | `accent.bright` | `#3B82F6` | Active-word `9:16` captions, thumbnail text highlights, glow borders |
| **Cobalt Deep** | `accent.deep` | `#1D4ED8` | Button/pill hover or gradient anchor |
| **Positive / Alert** | `semantic.*` | `#10B981` / `#EF4444` | **Data/comparison callouts only** (never decorative) |

### 1.2 Camera & A-Roll Grading (`Clean Natural Rec.709`)

Your A-roll talking head must sit seamlessly beside dark-mode graphics without looking overly stylized or muddy.

- **Skin Tones:** Keep skin centered cleanly on the vectorscope skin-tone line; avoid orange-teal splits.
- **Contrast & Black Floor:** Lift crushed blacks slightly so shadows sit naturally around `5–7 IRE` (matching `#0B0D10` cards rather than clipping at `0 IRE`).
- **Highlights:** Smooth roll-off below `95 IRE`; keep practical lights neutral-white.
- **White Balance:** Match key light to camera Kelvin (`5600K` daylight or `4500K` studio neutral) so `#F4F6F8` graphics don't look blue against warm footage.

---

## 2. Typography System

Install all three weights in `00_Brand_System/03_Fonts/` and keep fallback discipline strict:

- **Display / Titles / Captions:** `Plus Jakarta Sans` (or `Inter` Bold/SemiBold) — tight tracking (`-0.02em` to `-0.025em`), sentence case or crisp title case.
- **Body / 16:9 Subtitles:** `Inter` Regular/Medium — clean geometric legibility, `0em` tracking.
- **Mono Labels / Numbers / Timestamps:** `JetBrains Mono` Medium — always use **tabular numerals** for counters, chapter numbers (`01 //`), and `@handles`.

### Type Scale Reference (`1920×1080` — multiply ×2 for `4K`)

| Element | Font | Weight | Size (`1080p`) | Tracking | Color |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Chapter Title | `Plus Jakarta Sans` | Bold (`700`) | `84 px` | `-0.025em` | `#F4F6F8` |
| Chapter Index Tag | `JetBrains Mono` | Medium (`500`) | `20 px` | `+0.08em` | `#3B82F6` |
| Lower-Third Name | `Plus Jakarta Sans` | SemiBold (`600`) | `38 px` | `-0.015em` | `#F4F6F8` |
| Lower-Third Role / Handle | `JetBrains Mono` | Medium (`500`) | `22 px` | `+0.06em` | `#9AA4B2` |
| Screen Callout Heading | `Inter` | SemiBold (`600`) | `34 px` | `-0.01em` | `#F4F6F8` |
| `16:9` Subtitle | `Inter` | Medium (`500`) | `32 px` | `0em` | `#F4F6F8` |
| `9:16` Dynamic Caption | `Plus Jakarta Sans` | Bold (`700`) | `58 px` | `-0.015em` | `#F4F6F8` + `#3B82F6` active |

---

## 3. Motion Language (`Snappy Expo Deceleration`)

Every graphic enters with authority and settles cleanly—**zero bounce, zero elastic overshoot, zero linear slides**.

- **Easing Curve:** `cubic-bezier(0.16, 1, 0.3, 1)` (fast 20% entry, smooth 80% settle).
- **In DaVinci Resolve / Premiere:** Pull the outgoing keyframe handle flat horizontally to ~`80–85%` influence on the target value so motion glides cleanly to a stop.

| Graphic Type | Enter Duration | Hold | Exit Duration | Motion Pattern |
| :--- | :--- | :--- | :--- | :--- |
| **Chapter Card** | `0.40s` (`10–12f` @ 24/30fps) | `1.5s–2.2s` | `0.30s` | Subtle `24px` upward wipe + opacity `0 → 100%` |
| **Lower Third** | `0.32s` (`8–10f`) | `3.5s–4.5s` | `0.22s` | Cobalt bar draws down/across (`0.18s`), text masks out from edge |
| **Callout Box / Zoom** | `0.30s` | As needed | `0.20s` | Scale `96% → 100%` + border stroke highlight |
| **9:16 Word Highlight** | Instant (`1–2f`) | Word duration | Instant | Instant color snap `#F4F6F8 → #3B82F6` (no scale bounce) |

---

## 4. Multi-Platform Safe Zones & Caption Strategy

### 4.1 Split Caption Architecture

- **`16:9` Master (YouTube / Desktop):**
  - Do **not** burn giant kinetic TikTok captions into the `16:9` master.
  - Export clean `.srt` captions into `04_Graphics_and_Overlays/Captions_and_Subtitles/`, or use minimal bottom-center `32px` subtitles (`#0B0D10` at `75%` opacity pill, `8px` radius) only when translating or clarifying dense terms.
- **`9:16` Vertical (Shorts / Reels / TikTok):**
  - Burned-in **2-line max** `Plus Jakarta Sans Bold` (`58px` on `1080×1920`) captions.
  - Active spoken word snaps to `#3B82F6` (or sits inside a `#2563EB` pill with `#F4F6F8` text).
  - Never place captions at the bottom `420px` (covered by TikTok/Reels descriptions) or right `150px` (covered by Like/Comment/Share icons).

### 4.2 Safe-Zone Specs

- **`16:9` (`1920×1080`):** Keep all text/UI inside `10%` title-safe (`x: 192–1728px`, `y: 108–972px`).
- **`9:16` (`1080×1920`):** Keep all text/captions inside:
  - Top clearance: `260px`
  - Bottom clearance: `420px`
  - Left clearance: `72px`
  - Right clearance: `150px`
  - **Sweet spot for captions:** `y = 1280px – 1420px` (just below speaker chin/chest).

---

## 5. Audio Signature (`Minimalist Tactile`)

| Stem | Target Level | Processing Rules |
| :--- | :--- | :--- |
| **Dialogue / Voice** | **`-14 LUFS`** integrated, **`-1.0 dBTP`** peak | High-pass at `80 Hz`, gentle de-ess, `3:1` compression, clean room tone |
| **Music Bed (under voice)** | **`-28` to `-32 LUFS`** | Duck `-6 dB` during speech; minimal ambient/lo-fi/electronic without busy vocals |
| **Music (Intro / Chapter / Outro)** | **`-18 LUFS`** | Swell smoothly into breaks; duck cleanly `0.3s` before speech resumes |
| **Tactile UI SFX** | **`-19 dBFS`** peak | Subtle dry mechanical clicks, soft air whooshes, crisp ticks locked frame-accurately to graphic entrances |

---

## 6. Core Graphic Module Specifications

### Module A: Chapter / Section Title Card
- **Background:** Solid `#0B0D10` (or A-roll blurred `24px` + `#0B0D10` at `88%` opacity).
- **Layout:** Left-aligned inside safe zone (or centered on `9:16`).
- **Structure:**
  1. Mono index pill: `02 // SYSTEM ARCHITECTURE` (`JetBrains Mono`, `#3B82F6`, `20px`)
  2. Title: 2–5 words max (`Plus Jakarta Sans Bold`, `#F4F6F8`, `84px`)
  3. `3px` horizontal Cobalt rule (`#2563EB`, `64px` wide) under the title.

### Module B: Lower Third (Name, Role, Handle)
- **Anchor:** Bottom-left (`192px` from left, `120px` from bottom on `1080p`).
- **Container:** `#13161C` (`92%` opacity), `1px` `#262D3B` border, `8px` radius, `3px` solid `#2563EB` vertical accent bar on the left edge.
- **Content:** Line 1: `[CREATOR NAME]` (`38px` SemiBold `#F4F6F8`); Line 2: `@[HANDLE] • [TOPIC/ROLE]` (`22px` Mono `#9AA4B2`).

### Module C: Screen Recording & B-Roll Callout Frame
- **Backdrop:** `#0B0D10` with subtle `#2563EB` radial glow (`12%` opacity) behind the screen window.
- **Window:** Screen recording scaled to `82–88%` width, `12px` rounded corners, `2px` `#262D3B` border, soft drop shadow (`0 24px 60px rgba(0,0,0,0.65)`).
- **Focus Callout:** Dim surrounding UI (`#0B0D10` at `55%` opacity) and draw a `#3B82F6` `3px` highlight frame + top-left mono tag (`STEP 01`) around the target region.

### Module D: YouTube Thumbnail System (`1280×720` / `1920×1080`)
- **3-Layer Rule:**
  1. **Subject:** Cleanly lit A-roll cutout or sharp focal object on one third (right or left), slight rim highlight.
  2. **Copy:** **3–4 words max** in `Plus Jakarta Sans ExtraBold/Bold`, `#F4F6F8`, with **1 keyword** accented in `#3B82F6` or `#2563EB` pill.
  3. **Context Visual:** One clean UI card, graph, or arrow on dark `#0B0D10`/`#13161C` background—never cram 5 elements.
- **Squint Test:** Verify readability at `168×94px` before exporting to `05_Exports/Thumbnails/`.

### Module E: End Screen / CTA Card (`16:9` & `9:16`)
- **16:9:** Last `10–15 seconds`. Left side: `#13161C` minimal panel with `NEXT WATCH` mono label and crisp arrow pointing to YouTube's right-side native end-screen video element slots (`#262D3B` dashed or subtle `#2563EB` frame).
- **9:16:** Quick `1.5s` final card or lower-third CTA pill (`FOLLOW @[HANDLE]` in `#2563EB` pill) while final sentence lands—avoid dead silence at the end of vertical clips.
