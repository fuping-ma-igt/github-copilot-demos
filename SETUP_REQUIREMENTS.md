# Setup Requirements

## Prerequisites

1. VS Code with GitHub Copilot and GitHub Copilot Chat extensions
2. Active Copilot entitlement
3. Git installed and authenticated
4. Node.js 20+ for tests in Module 3
5. GitHub CLI (`gh`) installed and authenticated for real PR creation in Module 3

## Recommended VS Code Settings

Use workspace settings that keep the demo predictable.

```json
{
  "github.copilot.chat.codeGeneration.instructions": [],
  "github.copilot.enable": {
    "*": true,
    "plaintext": true,
    "markdown": true,
    "scminput": false
  }
}
```

## Reset Between Scenarios

1. Start a new chat session before each enabled vs disabled comparison.
2. Keep prompts identical between runs.
3. If output appears unchanged after toggling files, reload VS Code window.

## Git Setup For Module 3

Run in PowerShell at repository root:

```powershell
git init
git add .
git commit -m "chore: initial copilot demo scaffold"
gh auth login
```

Before creating a PR, work from a feature branch (not `main`/`master`) and commit your changes.
