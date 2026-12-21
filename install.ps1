# Install the eli5 skill for Claude Code and/or Codex on Windows.
#   .\install.ps1                 both
#   .\install.ps1 claude          Claude Code only  (~\.claude\skills\eli5)
#   .\install.ps1 codex           Codex only        (~\.agents\skills\eli5)
#   .\install.ps1 codex -Lean     Codex, explicit-only: the skill stays out of
#                                 Codex's context and one line in AGENTS.md
#                                 loads it when you say "ELI5" or similar.
param(
    [ValidateSet('claude', 'codex', 'both')][string]$Target = 'both',
    [switch]$Lean
)
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot 'skills\eli5'
$codexDir = Join-Path $HOME '.agents\skills\eli5'
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$agentsMd = Join-Path $codexHome 'AGENTS.md'
$skillPath = (Join-Path $codexDir 'SKILL.md') -replace '\\', '/'
$trigger = "When the user says ELI5, ""explain like I'm <age>"", asks for an ELI5 or simpler version of something, or asks to explain something to a specific person or audience, read and follow ``$skillPath`` (open its references only when needed)."

function Install-Eli5([string]$dest) {
    $parent = Split-Path $dest -Parent
    New-Item -ItemType Directory -Force -Path $parent | Out-Null
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $src $dest
    Write-Host "Installed eli5 -> $dest"
}

function Set-Eli5Lean {
    $yaml = Join-Path $codexDir 'agents\openai.yaml'
    Add-Content -Path $yaml -Value "policy:`n  allow_implicit_invocation: false" -Encoding utf8
    New-Item -ItemType Directory -Force -Path $codexHome | Out-Null
    $existing = if (Test-Path $agentsMd) { Get-Content -Raw $agentsMd } else { '' }
    if ($existing -notmatch 'skills/eli5/SKILL\.md') {
        $prefix = if ($existing -and -not $existing.EndsWith("`n")) { "`n" } else { '' }
        [IO.File]::AppendAllText($agentsMd, "$prefix$trigger`n", (New-Object Text.UTF8Encoding $false))
        Write-Host "Added eli5 trigger line to $agentsMd"
    }
    Write-Host 'Codex: eli5 is explicit-only ($eli5) and loads from AGENTS.md on trigger words.'
}

if ($Target -in 'claude', 'both') { Install-Eli5 (Join-Path $HOME '.claude\skills\eli5') }
if ($Target -in 'codex', 'both')  { Install-Eli5 $codexDir }
if ($Lean -and $Target -ne 'claude') { Set-Eli5Lean }
Write-Host 'Restart Claude Code / Codex so they pick up the skill.'
