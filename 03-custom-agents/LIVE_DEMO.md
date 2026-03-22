# Module 3 Live Demo

## Enable Named Agent

```powershell
.\tools\enable-agent.ps1
```

Then reload VS Code window if the agent is not listed yet.

## Suggested Agent Prompt

```text
Implement debounce in src/utils.js with tests in tests/utils.test.js and update notes in this module only.
```

## Run Tests

```powershell
cd .\03-custom-agents\test-repo
npm test
cd ..\..
```

## Simulate PR Draft

```powershell
.\tools\simulate-pr.ps1
```
