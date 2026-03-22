$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$target = Join-Path $root ".github/copilot-instructions.md"

if (Test-Path $target) {
  Remove-Item -Path $target -Force
  Write-Host "Disabled workspace custom instructions"
} else {
  Write-Host "Instructions file already disabled"
}
