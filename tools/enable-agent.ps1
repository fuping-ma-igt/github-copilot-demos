$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root "03-custom-agents/feature-implementer.agent.template.md"
$targetDir = Join-Path $root ".github/agents"
$target = Join-Path $targetDir "feature-implementer.agent.md"

if (-not (Test-Path $source)) {
  throw "Agent template not found: $source"
}

if (-not (Test-Path $targetDir)) {
  New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

Copy-Item -Path $source -Destination $target -Force
Write-Host "Enabled custom agent at .github/agents/feature-implementer.agent.md"
