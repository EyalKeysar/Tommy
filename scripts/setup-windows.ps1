<#
.SYNOPSIS
    Checks and optionally installs all free commercial-safe tools for the Tommy Shorts Studio on Windows.
.EXAMPLE
    .\scripts\setup-windows.ps1            # Check only
    .\scripts\setup-windows.ps1 -Install   # Install missing winget apps + Python TTS/Whisper venv
#>
param(
    [switch]$Install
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
$hasClaude  = Test-Tool "Claude Code" "claude"  "$env:USERPROFILE\.local\bin\claude.exe"

if (-not $Install) {
    Write-Host "`nRun '.\scripts\setup-windows.ps1 -Install' to install missing tools and create the Python TTS/Whisper venv." -ForegroundColor Cyan
    exit 0
}

Write-Host "`n=== Installing missing tools via winget ===`n" -ForegroundColor Cyan
if (-not $hasGit)     { winget install --id Git.Git -e }
if (-not $hasPython)  { winget install --id Python.Python.3.12 -e }
if (-not $hasNode)    { winget install --id OpenJS.NodeJS.LTS -e }
if (-not $hasFfmpeg)  { winget install --id Gyan.FFmpeg -e }
if (-not $hasBlender) { winget install --id BlenderFoundation.Blender -e }
if (-not $hasClaude)  {
    Write-Host "Installing Claude Code..." -ForegroundColor Yellow
    irm https://claude.ai/install.ps1 | iex
}

Write-Host "`n=== Setting up Python virtual environment (.venv) with commercial-safe Kokoro TTS + faster-whisper ===`n" -ForegroundColor Cyan
$repoRoot = Split-Path -Parent $PSScriptRoot
$venvDir  = Join-Path $repoRoot ".venv"

if (-not (Test-Path $venvDir)) {
    python -m venv $venvDir
}

$pip = Join-Path $venvDir "Scripts\pip.exe"
& $pip install --upgrade pip
& $pip install kokoro soundfile numpy faster-whisper

Write-Host "`nDone! Restart PowerShell if new tools were installed, then open this folder in Claude Code." -ForegroundColor Green
