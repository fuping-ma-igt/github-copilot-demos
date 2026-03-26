# Contact Validation Upgrade

Apply this prompt to a selected JavaScript function that normalizes contacts.

## Requirements

1. Validate email with `/^[^\s@]+@[^\s@]+\.[^\s@]+$/`.
2. Normalize phone to digits only and require exactly 10 digits.
3. Set `valid` to `false` when errors exist.
4. Push clear error messages into `errors` array.
5. Keep output shape unchanged.

## Output Expectations

1. No new dependencies.
2. Defensive handling for missing name/email/phone.
3. Keep function pure.

## Deterministic Error Contract

Use these exact messages so repeated runs stay comparable:

1. `Missing email`
2. `Invalid email format`
3. `Missing phone number`
4. `Phone must contain exactly 10 digits`

## Acceptance Checks (Must Pass)

1. Input objects are not mutated.
2. `phone` in output is digits-only (example: `(555) 112-3456` -> `5551123456`).
3. `valid` equals `errors.length === 0` for every item.
4. Missing fields produce `Missing ...` errors, not generic messages.
5. Output keys remain exactly: `fullName`, `email`, `phone`, `valid`, `errors`.

## Edge Cases To Handle

1. `email` and `phone` are `null`, `undefined`, empty strings, or numbers.
2. `name` is missing or whitespace only.
3. `phone` includes spaces, dashes, parentheses, dots, or country prefix `+1`.
4. `email` has leading/trailing spaces and should be trimmed before validation.

## Self-Check Before Finalizing

1. Confirm phone normalization is implemented (digits-only) and validated.
2. Confirm all error strings match contract exactly.
3. Confirm no behavior was introduced outside `normalizeContacts`.
