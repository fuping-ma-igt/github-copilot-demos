$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$target = Join-Path $root ".github/chatmodes/feature-implementer.chatmode.md"

if (Test-Path $target) {
  Remove-Item -Path $target -Force
  Write-Host "Disabled named custom agent/chat mode"
} else {
  Write-Host "Named custom agent/chat mode already disabled"
}
