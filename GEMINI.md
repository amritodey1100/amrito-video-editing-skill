# Video Editing & YouTube Creator Workspace

This workspace combines a Traditional NLE folder structure (`00_Brand_System` – `06_Scripts_and_Notes`) with the flagship **`amrito-video-editing`** orchestrator skill (`skills/amrito-video-editing/`) and four installed agent skill packs in `.agents/skills/`:

1. **Grill Me** (`mattpocock/skills`): `grill-me`, `grilling`
2. **YouTube Research** (`Mohcen56/ytb-research-skills`): `about-me`, `analyse`, `breakout-detector`, `bullseye`, `channel-analysis`, `hook-machine`, `outlier-pulse`, `research`, `script`, `study`, `video-breakdown`
3. **YouTube Edit Kit** (`Mohcen56/ytb-edit-kit`): `design-system`, `edit`, `script-and-audio`, `about-me`
4. **HyperFrames** (`heygen-com/hyperframes`): `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `figma`, `media-use`, `remotion-to-hyperframes`, `reverse-any-video`, `slideshow`, `style-sampling`

## Always
- **Brand:** Read `00_Brand_System/01_Guidelines/BRAND_DESIGN_SYSTEM.md` and `brand/design.md` before any visual, thumbnail, or edit. If building light-theme/curated-reference graphics, also check `styles/README_FOR_AI_EDITOR.md` and `styles/_design_recipes.json` against surviving files in `references/` and `04_Graphics_and_Overlays/motion_examples_mp4/`.
- **Assets:** Reuse existing B-roll in `02_Footage/B_Roll/` (18 clips) and SFX in `sfx/` (35 files) before generating or sourcing new ones.
- **About Me:** Read `brand/about_me/` before strategy, scripts, or research reports (run `about-me` first if empty).
- **Creator Voice:** Keep the creator's own words; fix grammar, never paraphrase on-screen text or rewrite lines without asking.
- **Rules:** When the creator locks a new visual or editorial rule, record it with the date in `brand/design.md` and `00_Brand_System/01_Guidelines/BRAND_DESIGN_SYSTEM.md`.
- **Tools (Windows):** Run Python scripts with `python` (not `python3`) using `tools/`. Keep any YouTube API key only in `tools/.env` (never print or commit it).
