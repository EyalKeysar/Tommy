<#
.SYNOPSIS
    Keeps .agents/skills/ (Google Antigravity, Gemini CLI, Codex) and .claude/skills/ (Claude Code) identical.
.EXAMPLE
    .\scripts\sync-skills.ps1              # Mirror .agents/skills -> .claude/skills (default)
    .\scripts\sync-skills.ps1 -FromClaude  # Mirror .claude/skills -> .agents/skills
#>
param(
    [switch]$FromClaude
)

$repoRoot = Split-Path -Parent $PSScriptRoot
$agentsSkills = Join-Path $repoRoot ".agents\skills"
$claudeSkills = Join-Path $repoRoot ".claude\skills"

if ($FromClaude) {
    $src = $claudeSkills; $dst = $agentsSkills
    Write-Host "Syncing .claude/skills -> .agents/skills ..." -ForegroundColor Cyan
} else {
    $src = $agentsSkills; $dst = $claudeSkills
    Write-Host "Syncing .agents/skills -> .claude/skills ..." -ForegroundColor Cyan
}

New-Item -ItemType Directory -Force -Path $dst | Out-Null
robocopy $src $dst /MIR /NFL /NDL /NJH /NJS | Out-Null
Write-Host "Done! Both skill directories are now in sync." -ForegroundColor Green
