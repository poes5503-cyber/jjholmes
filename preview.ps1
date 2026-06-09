# JJ Holmes site — local preview
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
  Write-Host "Node.js not found. Install from https://nodejs.org/ then run this script again." -ForegroundColor Red
  exit 1
}

if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
  Write-Host "Enabling pnpm via Corepack..." -ForegroundColor Cyan
  corepack enable 2>$null
  corepack prepare pnpm@latest --activate 2>$null
}

if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
  Write-Host "pnpm not found. Run: npm install -g pnpm" -ForegroundColor Red
  exit 1
}

if (-not (Test-Path "node_modules")) {
  Write-Host "Installing dependencies (first run only)..." -ForegroundColor Cyan
  pnpm install
}

$env:PORT = "5173"
$env:BASE_PATH = "/"

Write-Host ""
Write-Host "  JJ Holmes Borehole Pumps — preview" -ForegroundColor Green
Write-Host "  Open http://localhost:5173 in your browser" -ForegroundColor Yellow
Write-Host "  Press Ctrl+C to stop" -ForegroundColor DarkGray
Write-Host ""

pnpm --filter @workspace/jj-borehole run dev
