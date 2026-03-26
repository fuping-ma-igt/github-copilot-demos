# Module 3 Live Demo

## Enable Named Agent

```powershell
.\tools\enable-agent.ps1
```

Then reload VS Code window if the agent is not listed yet.

## Suggested Agent Prompt

```text
Implement debounce in src/utils.js with tests in tests/utils.test.js, update notes in this module only, and create a PR when done.
```

## Run Tests

```powershell
cd .\03-custom-agents\test-repo
npm test
cd ..\..
```

## PR Creation (by Agent)

```powershell
# Optional manual fallback if PR was not created by the agent:
git checkout -b demo/module3-debounce
git add .
git commit -m "feat: module 3 debounce with tests"
.\tools\create-pr.ps1 -Title "feat: module 3 debounce with tests"
```
