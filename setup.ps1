Write-Host "=== Amrito AI Video Editing Studio Setup (Windows) ===" -ForegroundColor Cyan

# 1. Python dependencies
if (Get-Command python -ErrorAction SilentlyContinue) {
    Write-Host "[1/4] Installing Python dependencies..." -ForegroundColor Green
    python -m pip install -r requirements.txt
} else {
    Write-Warning "Python not found. Install Python 3.10+ first."
}

# 2. FFmpeg check
if (Get-Command ffmpeg -ErrorAction SilentlyContinue) {
    Write-Host "[2/4] FFmpeg detected: $((Get-Command ffmpeg).Source)" -ForegroundColor Green
} else {
    Write-Warning "FFmpeg not found. Install via: winget install Gyan.FFmpeg"
}

# 3. Node & HyperFrames check
if (Get-Command npx -ErrorAction SilentlyContinue) {
    Write-Host "[3/4] Checking HyperFrames CLI..." -ForegroundColor Green
    npx --yes hyperframes --version
} else {
    Write-Warning "Node.js / npx not found. Install Node.js 22+ from nodejs.org."
}

# 4. Optional YouTube API key env template
if (-not (Test-Path "tools\.env") -and (Test-Path "tools\.env.example")) {
    Copy-Item "tools\.env.example" "tools\.env"
    Write-Host "[4/4] Created tools\.env from template (add YOUTUBE_API_KEY if using channel stats)." -ForegroundColor Yellow
} else {
    Write-Host "[4/4] Setup check complete." -ForegroundColor Green
}
