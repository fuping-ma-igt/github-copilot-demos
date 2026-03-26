# Live Demo Runbook

This script is optimized for a 45 to 60 minute technical session.

## Training-Safe Mode

- Run the core steps first (beginner-safe).
- Add optional advanced overlays only if the audience is ready.
- Keep enterprise integrations out of the default path.

## Agenda

1. Module 1 (15 to 20 min): One-off prompt vs reusable prompt files
2. Module 2 (15 to 20 min): Custom instructions disabled vs enabled
3. Module 3 (15 to 20 min): Custom agent scoped work + real GitHub PR
4. Optional advanced overlays (up to 15 min): trimmed production patterns

## Ground Rules During Demo

1. Use the exact same prompt in disabled and enabled passes.
2. Start a fresh chat for each pass.
3. Record differences in `COMPARISON_MATRIX.md`.

## Module 1 Script

- Open `01-one-off-vs-prompts/scenario-without/app.js`.
- Ask Copilot (one-off):

```text
Improve normalizeContacts so it validates email and phone, and returns useful error messages.
```

- Show generated output quality and consistency.
- Re-run the same prompt once in a fresh chat and note differences.
- Open `01-one-off-vs-prompts/scenario-with/.prompts/contact-validation.prompt.md`.
- In `01-one-off-vs-prompts/scenario-with/task.js`, run the same task using prompt file context.
- Re-run once more in a fresh chat with the same prompt.
- Compare consistency, structure, and reusability.
- Score both passes in `COMPARISON_MATRIX.md` using 0 to 2 per signal.

Optional advanced overlay:

- Ask Copilot to tighten the prompt file by adding explicit input requirements and output validation checks.
- Re-run once and compare changes in consistency and completeness.

## Module 2 Script

- Open `02-custom-instructions/WITHOUT-INSTRUCTIONS/app.js`.
- Prompt:

```text
Create a function that fetches customer profile data and handles failures.
```

- Capture output style.
- Enable workspace custom instructions with:

```powershell
.\tools\enable-instructions.ps1
```

- Start a fresh chat.
- Open `02-custom-instructions/WITH-INSTRUCTIONS/app.js` and run the exact same prompt.
- Compare output shape, naming, and test expectations.
- Disable with:

```powershell
.\tools\disable-instructions.ps1
```

Optional advanced overlay:

- Briefly explain instruction layering (repo-wide intent + path-specific rules) and ask for one refactor suggestion that follows those rules.

## Module 3 Script

- Enable custom agent artifact with:

```powershell
.\tools\enable-agent.ps1
```

- Open `03-custom-agents/test-repo/src/utils.js`.
- Invoke named agent from chat and prompt:

```text
Implement debounce with tests and update documentation in this module only, then create a PR.
```

- Run tests:

```powershell
cd .\03-custom-agents\test-repo
npm test
cd ..\..
```

- Confirm PR creation:

```powershell
# Manual fallback if agent did not create PR:
git checkout -b demo/module3-debounce
git add .
git commit -m "feat: module 3 debounce with tests"
.\tools\create-pr.ps1 -Title "feat: module 3 debounce with tests"
```

- Open the created GitHub PR URL for review.
- Disable agent artifact:

```powershell
.\tools\disable-agent.ps1
```

Optional advanced overlay:

- Ask the agent to provide a concise three-step approach (research, plan, implement) before making additional changes.
- Compare the decomposition quality with a non-agent free-form prompt.

## Debrief Prompts (Use After Each Module)

1. Which control mechanism improved reliability most in this module?
2. What changed in output quality without changing the business task?
3. How would this pattern scale in a production repository?
