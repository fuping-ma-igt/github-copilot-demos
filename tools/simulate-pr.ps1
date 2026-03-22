$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$repo = $root
$prFile = Join-Path $root "03-custom-agents/PR_DRAFT.md"

if (-not (Test-Path (Join-Path $repo ".git"))) {
  throw "Not a git repository yet. Run: git init ; git add . ; git commit -m 'initial demo scaffold'"
}

Push-Location $repo
try {
  $branch = (git rev-parse --abbrev-ref HEAD) 2>$null
  if (-not $branch) {
    throw "Not a git repository yet. Run git init first."
  }

  $base = "main"
  git show-ref --verify --quiet refs/heads/main
  if (-not $?) {
    $base = "master"
  }

  $mergeBase = ""
  $mergeBase = (git merge-base $base HEAD) 2>$null

  if (-not $mergeBase) {
    $log = git log --oneline -n 5
    $files = git diff --name-only
  } else {
    $log = git log --oneline "$mergeBase..HEAD"
    $files = git diff --name-only "$mergeBase..HEAD"
  }

  $body = @(
    "# PR Draft",
    "",
    "## Title",
    "feat: scoped updates from named custom agent",
    "",
    "## Branch",
    "$branch",
    "",
    "## Summary",
    "- Implemented requested feature updates in scoped module",
    "- Added or updated tests",
    "- Kept changes focused to the demo target",
    "",
    "## Validation",
    "- Run: cd ./03-custom-agents/test-repo ; npm test"
  )

  $body += ""
  $body += "## Commits"
  if ($log) {
    $body += $log
  } else {
    $body += "- No commits found"
  }

  $body += ""
  $body += "## Changed Files"
  if ($files) {
    $body += ($files | ForEach-Object { "- $_" })
  } else {
    $body += "- No changed files"
  }

  Set-Content -Path $prFile -Value ($body -join [Environment]::NewLine) -Encoding UTF8
  Write-Host "Wrote local PR draft to 03-custom-agents/PR_DRAFT.md"
}
finally {
  Pop-Location
}
