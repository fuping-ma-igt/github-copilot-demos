# Comparison Matrix

Use this during the demo to capture concrete differences.

## Module 1: One-off vs Prompt File

| Signal                            | One-off Prompt | Prompt File | Notes |
| --------------------------------- | -------------- | ----------- | ----- |
| Output consistency across repeats |                |             |       |
| Validation completeness           |                |             |       |
| Input requirement clarity         |                |             |       |
| Output self-check behavior        |                |             |       |
| Reuse speed                       |                |             |       |
| Team portability                  |                |             |       |

Use a 0 to 2 score for each signal during the demo:

- `0` = missing
- `1` = partial
- `2` = complete and repeatable

Recommended evidence checkpoints for Module 1:

1. Phone is digits-only and exactly 10 digits in output.
2. Error messages are specific (missing vs invalid).
3. `valid` strictly matches `errors.length === 0`.
4. Behavior is stable across two reruns with same prompt.
5. Output shape remains unchanged.

## Module 2: Instructions Disabled vs Enabled

| Signal                         | Disabled | Enabled | Notes |
| ------------------------------ | -------- | ------- | ----- |
| Error object structure         |          |         |       |
| Function naming consistency    |          |         |       |
| Test generation tendency       |          |         |       |
| Logging quality                |          |         |       |
| Convention adherence stability |          |         |       |
| Instruction layering impact    |          |         |       |

## Module 3: No Agent vs Named Agent

| Signal                     | No Named Agent | Named Agent | Notes |
| -------------------------- | -------------- | ----------- | ----- |
| Scope discipline           |                |             |       |
| Task decomposition quality |                |             |       |
| Test inclusion             |                |             |       |
| PR summary quality         |                |             |       |
| Explicit plan before edits |                |             |       |
| Verification quality       |                |             |       |
