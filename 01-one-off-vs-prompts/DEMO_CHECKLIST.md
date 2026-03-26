# Module 1 Checklist

## Disabled State (One-off)

1. Work in `scenario-without`.
2. Use ad hoc prompt text directly in chat.
3. Run the exact same prompt twice in fresh chats.
4. Capture output quality and structure.
5. Score results in `COMPARISON_MATRIX.md` (0 to 2 per signal).

## Enabled State (Prompt File)

1. Work in `scenario-with`.
2. Attach `scenario-with/.prompts/contact-validation.prompt.md` as context.
3. Use same task intent as disabled run.
4. Run once, then re-run in a fresh chat with the same prompt.
5. Capture consistency improvements.
6. Score results in `COMPARISON_MATRIX.md` (0 to 2 per signal).

## Fast Evidence To Call Out Live

1. Are phones normalized to digits-only output?
2. Are errors specific (`Missing ...` vs `Invalid ...`)?
3. Is `valid` exactly aligned with `errors.length === 0`?
