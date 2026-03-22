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
