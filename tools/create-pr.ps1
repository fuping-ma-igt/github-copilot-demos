param(
  [string]$Title = "feat: module 3 scoped agent updates",
  [string]$BodyFile = "",
  [string]$Base = ""
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$repo = $root

if (-not (Test-Path (Join-Path $repo ".git"))) {
  throw "Not a git repository. Initialize and commit first."
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw "git is required but was not found in PATH."
}

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  throw "GitHub CLI is required. Install from https://cli.github.com/ then run: gh auth login"
}

Push-Location $repo
try {
  $status = (git status --porcelain) -join "`n"
  if ($status) {
    throw "Working tree is not clean. Commit or stash changes before creating a PR."
  }

  $branch = (git rev-parse --abbrev-ref HEAD).Trim()
  if (-not $branch) {
    throw "Unable to determine current branch."
  }

  if ($branch -eq "main" -or $branch -eq "master") {
    throw "Current branch is '$branch'. Create and switch to a feature branch before opening a PR."
  }

  git remote get-url origin *> $null
  if (-not $?) {
    throw "Remote 'origin' is not configured. Add a GitHub remote before creating a PR."
  }

  gh auth status *> $null
  if (-not $?) {
    throw "GitHub CLI is not authenticated. Run: gh auth login"
  }

  if (-not $Base) {
    $Base = (gh repo view --json defaultBranchRef --jq ".defaultBranchRef.name").Trim()
    if (-not $Base) {
      $Base = "main"
    }
  }

  $existingPrUrl = (gh pr list --head $branch --state open --json url --jq ".[0].url").Trim()
  if ($existingPrUrl -and $existingPrUrl -ne "null") {
    Write-Host "Open PR already exists for branch '$branch': $existingPrUrl"
    return
  }

  git push -u origin $branch

  if ($BodyFile) {
    if (-not (Test-Path $BodyFile)) {
      throw "Body file not found: $BodyFile"
    }

    $prUrl = (gh pr create --base $Base --head $branch --title $Title --body-file $BodyFile).Trim()
  }
  else {
    $body = @(
      "## Summary",
      "- Scoped Module 3 updates by custom agent",
      "",
      "## Validation",
      "- cd ./03-custom-agents/test-repo",
      "- npm test"
    ) -join "`n"

    $prUrl = (gh pr create --base $Base --head $branch --title $Title --body $body).Trim()
  }

  if ($prUrl) {
    Write-Host "Created PR: $prUrl"
  }
  else {
    Write-Host "PR created successfully."
  }
}
finally {
  Pop-Location
}