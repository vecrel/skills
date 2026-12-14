# Controls and states

Trace one affected control from its trigger through its open surface to dismissal. Compare a sibling that already works. Check shared CSS, portal placement, app-level overrides and browser defaults before changing call sites.

## Visible controls

Reuse the project's accessible components first. For a new dependency, check framework compatibility, installed versions, bundle cost and maintenance. Keep labels, semantics, validation and form submission intact.

| Surface | Required behavior |
| --- | --- |
| Select, dropdown, datalist and autocomplete | Theme the trigger, list, search, selection and empty state. Replace default suggestion popups in the app. |
| Date, month, week, time, datetime-local and color | Use a product picker including its open panel. Changing a mode must never expose a raw control. Check boundaries, timezone, keyboard entry and cancel. |
| Application messages and confirmations | Replace alert, confirm and prompt with accessible in-app feedback or dialogs. A styled HTML dialog is suitable. Preserve cancellation and await explicit confirmation before any side effect. Keep browser-controlled navigation protection when required. |
| Checkbox, radio, switch | Theme checked, mixed, disabled, focus and error states. Use short interruptible transitions and respect reduced motion. |
| Tooltip | Use a shared, dismissible tooltip for app hints. Avoid relying on the browser's title bubble. |
| File upload | Design the trigger, chosen file, progress, error and retry states. Retain the trusted OS file chooser. |
| Text fields, number inputs, textarea | Match the theme while preserving editing, autofill, validation, IME and mobile keyboard behavior. |
| Scrollbars | Use supported styling while respecting contrast settings, hit area, keyboard and platform scrolling. |

Hidden native controls may own the form value. Verify that the visible replacement is labeled and operable, with one keyboard stop and one accessible control. Check submitted values after a change and after cancellation. Do not hide a focusable field from assistive technology to silence a scan.

Respect explicit user or platform constraints. Record the specific exception and the tested fallback. A styled border, a single screenshot or the presence of a component library cannot establish that the popup matches.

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
