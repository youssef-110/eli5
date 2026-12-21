# Install the eli5 skill for Claude Code and/or Codex on Windows.
#   .\install.ps1            both
#   .\install.ps1 claude     Claude Code only  (~\.claude\skills\eli5)
#   .\install.ps1 codex      Codex only        (~\.agents\skills\eli5)
param([ValidateSet('claude', 'codex', 'both')][string]$Target = 'both')
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot 'skills\eli5'

function Install-Eli5([string]$dest) {
    $parent = Split-Path $dest -Parent
    New-Item -ItemType Directory -Force -Path $parent | Out-Null
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $src $dest
    Write-Host "Installed eli5 -> $dest"
}

if ($Target -in 'claude', 'both') { Install-Eli5 (Join-Path $HOME '.claude\skills\eli5') }
if ($Target -in 'codex', 'both')  { Install-Eli5 (Join-Path $HOME '.agents\skills\eli5') }
Write-Host 'Restart Claude Code / Codex so they pick up the skill.'
