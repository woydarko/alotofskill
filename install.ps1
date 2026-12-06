# Usage: .\install.ps1 [-Dest <skills_dir>] [-SkipPlugins]
# default Dest: ~/.claude/skills
param(
  [string]$Dest = (Join-Path $HOME ".claude\skills"),
  [switch]$SkipPlugins
)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

New-Item -ItemType Directory -Force $Dest | Out-Null
# overwrites same-name skills with repo version
Copy-Item -Recurse -Force (Join-Path $PSScriptRoot "skills\*") $Dest
Write-Host "skills: $((Get-ChildItem skills -Directory).Count) -> $Dest"

if ($SkipPlugins) { return }
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "claude CLI not found: plugins skipped (see plugins.txt)"; return
}
$ErrorActionPreference = "Continue"
foreach ($line in Get-Content plugins.txt) {
  $line = $line.Trim()
  if (-not $line -or $line.StartsWith("#")) { continue }
  $kind, $arg = $line -split '\s+', 2
  switch ($kind) {
    "marketplace" { claude plugin marketplace add $arg; if (-not $?) { Write-Host "warn: marketplace $arg" } }
    "plugin"      { claude plugin install $arg; if (-not $?) { Write-Host "warn: plugin $arg" } }
  }
}
