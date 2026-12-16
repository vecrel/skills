# Verify a decision end to end

Trace the visible choice through dependent controls, committed state, request or local computation, returned data, displayed result and focus. Assert the values at both ends. Capture requests with a test double for writes, expensive jobs or irreversible actions. Keep real user settings intact.

## Period vs grouping

A control named for the selected period should describe the range the user chooses. Label grouping separately when it can vary independently.

| Range | Picker precision | Example query | Example buckets |
| --- | --- | --- | --- |
| Day | Date | day, 2024-02-29 | Hours |
| Month | Year and month | month, 2024-02 | 29 days |
| Year | Year | year, 2024 | 12 months |

Use the data source's calendar and time zone. Test leap days, month-end clamping, midnight, partial periods and daylight saving where applicable. Validate both boundaries, missing buckets and totals. Keep a gap distinct from a measured zero.

## Transitions worth testing

- Change A → B quickly. Resolve B first and A last. Only B may update choices, totals, error state and loading flags.
- Change a filter from page 2. Reset the cursor and show the first result. After opening and closing detail restore the original anchor. Passive refresh should preserve reading position.
- Toggle a setting off and on. Verify hidden field values, disabled validation and the submitted representation. Save one section while another is dirty. Preserve unsaved edits on failure or partial success.
- Check confirmation, keyboard cancellation, double activation and retry. Count resulting writes. A successful status requires acknowledged state. Report indeterminate progress when no backend stages are available.
