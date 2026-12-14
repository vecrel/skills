# Controls and states

Trace one affected control from its trigger through its open surface to dismissal. Compare a sibling that already works. Check shared CSS, portal placement, app-level overrides and browser defaults before changing call sites.

## Decide where the behavior belongs

1. Reuse a maintained component or variant with equivalent semantics. Compare the open state as well as the trigger. Fix a shared primitive when every instance should change.
2. Keep semantic inputs when their complete interaction can match the product. For platform pickers, check the open menu in the actual target engines. A styled border alone cannot theme an OS popup.
3. If a consistent picker is essential, prefer an existing accessible primitive with focus and keyboard support. Test a graceful platform fallback when a feature is unsupported. Keep useful native behaviors such as autofill, text editing and mobile keyboards.
4. For a new dependency, check project framework, package versions, bundle cost and ownership of updates. A single unusual control rarely warrants a framework migration.

Use shared values for control height, typography, padding, border, focus ring, disabled and selected surfaces. Match trigger and popup in both themes. Check portals outside the theme root, scroll containers, transformed ancestors, viewport edges and touch targets.

## Interaction contracts

| Pattern | Expected behavior | Failure to look for |
| --- | --- | --- |
| Select or combobox | Label, current value, arrow navigation, Enter commits, Escape cancels, focus returns appropriately | Filtering commits a choice, selected value vanishes while loading, menu clips on scroll |
| Tabs | One tab stop in the tab list, arrow navigation, linked panels and selected state | Keyboard focus and indicator disagree. Expensive views should support explicit activation |
| Dialog or drawer | Name the surface, choose initial focus, contain focus for modal use, restore the trigger on close | Escape closes several layers, a removed trigger loses focus, an accidental outside click discards edits |
| Checkbox or switch | Label and current value exposed, Space toggles, clear pending and failure states | Optimistic control lies after a failed save |
| Tooltip | Hover and focus, Escape dismissal, collision handling | Essential content available only by hovering, tooltip hides the target |
| Form submission | Preserve input, prevent duplicate commits, show an actionable error next to the relevant field | A loading state shifts controls or resets the form |

Use status text for meaningful asynchronous changes. Announce errors and user-triggered results once. Keep background telemetry quiet. Test a failed submission and retry, including what happens to unsaved input.
