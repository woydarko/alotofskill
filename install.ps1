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

# skills without a redistribution license: shallow-clone creator repo, copy folder
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("alotofskill-" + [guid]::NewGuid())
$n = 0
foreach ($line in Get-Content upstream.txt) {
  $line = $line.Trim()
  if (-not $line -or $line.StartsWith("#")) { continue }
  $url, $path = $line -split '\s+', 2
  $dir = Join-Path $tmp ($url -replace '[^A-Za-z0-9]', '_')
  if (-not (Test-Path $dir)) {
    git clone -q --depth 1 $url $dir
    if (-not $?) { Write-Host "warn: clone $url"; continue }
  }
  $target = Join-Path $Dest (Split-Path $path -Leaf)
  New-Item -ItemType Directory -Force $target | Out-Null
  Copy-Item -Recurse -Force (Join-Path $dir "$path\*") $target
  $n++
}
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
Write-Host "upstream skills: $n -> $Dest"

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
