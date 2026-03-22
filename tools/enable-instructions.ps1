$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root "02-custom-instructions/copilot-instructions.enabled.md"
$githubDir = Join-Path $root ".github"
$target = Join-Path $githubDir "copilot-instructions.md"

if (-not (Test-Path $source)) {
  throw "Source instructions template not found: $source"
}

if (-not (Test-Path $githubDir)) {
  New-Item -ItemType Directory -Path $githubDir | Out-Null
}

Copy-Item -Path $source -Destination $target -Force
Write-Host "Enabled workspace custom instructions at .github/copilot-instructions.md"
