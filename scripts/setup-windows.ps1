<#
.SYNOPSIS
    Checks and optionally installs all free commercial-safe tools for the Tommy Shorts Studio on Windows
    (supports Google Antigravity, Google Gemini CLI, Gemini API SDK, and Claude Code).
.EXAMPLE
    .\scripts\setup-windows.ps1                      # Check only
    .\scripts\setup-windows.ps1 -Install             # Install core tools + Gemini CLI + Python venv (Kokoro, faster-whisper, google-genai)
    .\scripts\setup-windows.ps1 -Install -WithClaude # Also install Claude Code CLI
#>
param(
    [switch]$Install,
    [switch]$WithClaude
)

$ErrorActionPreference = 'Continue'

function Test-Tool($name, $cmd, $fallbackPath) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) {
        Write-Host "[OK]      $name -> $($found.Source)" -ForegroundColor Green
        return $true
    }
    if ($fallbackPath -and (Test-Path $fallbackPath)) {
        Write-Host "[OK*]     $name -> $fallbackPath (not in PATH)" -ForegroundColor Yellow
        return $true
    }
    Write-Host "[MISSING] $name" -ForegroundColor Red
    return $false
}

Write-Host "`n=== Tommy Shorts Studio: Windows Environment Check ===`n" -ForegroundColor Cyan

$hasGit     = Test-Tool "Git"         "git"     "C:\Program Files\Git\cmd\git.exe"
$hasPython  = Test-Tool "Python 3"    "python"  $null
$hasNode    = Test-Tool "Node.js"     "node"    $null
$hasFfmpeg  = Test-Tool "FFmpeg"      "ffmpeg"  $null
$hasBlender = Test-Tool "Blender"     "blender" "C:\Program Files\Blender Foundation\Blender 4.3\blender.exe"
$hasGemini  = Test-Tool "Gemini CLI"  "gemini"  "$env:APPDATA\npm\gemini.cmd"
$hasClaude  = Test-Tool "Claude Code" "claude"  "$env:USERPROFILE\.local\bin\claude.exe"

if (-not $Install) {
    Write-Host "`nRun '.\scripts\setup-windows.ps1 -Install' to install missing tools + Gemini CLI + Python TTS/Whisper venv." -ForegroundColor Cyan
    Write-Host "Add '-WithClaude' if you also want Claude Code installed." -ForegroundColor Cyan
    exit 0
}

Write-Host "`n=== Installing missing tools ===`n" -ForegroundColor Cyan
if (-not $hasGit)     { winget install --id Git.Git -e }
if (-not $hasPython)  { winget install --id Python.Python.3.12 -e }
if (-not $hasNode)    { winget install --id OpenJS.NodeJS.LTS -e }
if (-not $hasFfmpeg)  { winget install --id Gyan.FFmpeg -e }
if (-not $hasBlender) { winget install --id BlenderFoundation.Blender -e }

if (-not $hasGemini) {
    Write-Host "Installing Google Gemini CLI (@google/gemini-cli)..." -ForegroundColor Yellow
    npm install -g @google/gemini-cli
}

if ($WithClaude -and -not $hasClaude) {
    Write-Host "Installing Claude Code..." -ForegroundColor Yellow
    irm https://claude.ai/install.ps1 | iex
}

Write-Host "`n=== Setting up Python virtual environment (.venv) with Kokoro TTS, faster-whisper & google-genai ===`n" -ForegroundColor Cyan
$repoRoot = Split-Path -Parent $PSScriptRoot
$venvDir  = Join-Path $repoRoot ".venv"

if (-not (Test-Path $venvDir)) {
    python -m venv $venvDir
}

$pip = Join-Path $venvDir "Scripts\pip.exe"
& $pip install --upgrade pip
& $pip install kokoro soundfile numpy faster-whisper google-genai

Write-Host "`nDone! Restart PowerShell if new tools were installed, then open this folder in Google Antigravity, Gemini CLI ('gemini'), or Claude Code ('claude')." -ForegroundColor Green
