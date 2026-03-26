$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$target = Join-Path $root ".github/agents/feature-implementer.agent.md"

if (Test-Path $target) {
  Remove-Item -Path $target -Force
  Write-Host "Disabled custom agent"
} else {
  Write-Host "Custom agent already disabled"
}
