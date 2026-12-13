#!/usr/bin/env bash
set -e

echo "=== Amrito AI Video Editing Studio Setup (macOS/Linux) ==="

if command -v python3 >/dev/null 2>&1; then
  echo "[1/4] Installing Python dependencies..."
  python3 -m pip install -r requirements.txt
elif command -v python >/dev/null 2>&1; then
  python -m pip install -r requirements.txt
else
  echo "WARNING: Python 3.10+ not found."
fi

if command -v ffmpeg >/dev/null 2>&1; then
  echo "[2/4] FFmpeg detected: $(command -v ffmpeg)"
else
  echo "WARNING: FFmpeg not found. Install via brew install ffmpeg (macOS) or apt install ffmpeg (Linux)."
fi

if command -v npx >/dev/null 2>&1; then
  echo "[3/4] Checking HyperFrames CLI..."
  npx --yes hyperframes --version
else
  echo "WARNING: Node.js / npx not found. Install Node.js 22+."
fi

if [ ! -f tools/.env ] && [ -f tools/.env.example ]; then
  cp tools/.env.example tools/.env
  echo "[4/4] Created tools/.env from template (add YOUTUBE_API_KEY if using channel stats)."
else
  echo "[4/4] Setup check complete."
fi
