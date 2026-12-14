# Live tables

## Pin column geometry

For a semantic table, give the table a definite width, fixed layout, and a colgroup with one flexible text column. For a grid, share one track definition between header and body. Reserve space for the scrollbar when overflow changes. Size from realistic worst cases, including localized numbers, signs, units, status icons and sort indicators.

An example for a seven-column connection list with 16 px cell padding follows. Adapt it to the actual type scale and user zoom.

| Column | Width | Overflow |
| --- | --- | --- |
| Destination | Remaining, at least 200 px | Ellipsis with keyboard-accessible full value |
| Source | 156 px | One line plus a reserved secondary line |
| Rule | 180 px | Same two-line allocation even when metadata is missing |
| Route | 148 px | Full value in details |
| Down, up, total | 124 px each | Align right, tabular figures, consistent unit precision |

These tracks total 1056 px minimum. Put horizontal overflow on the table region, or switch to a documented compact layout at a breakpoint. Reserve a consistent line count in dense rows. Allow content expansion for accessibility. Keep header alignment when sorting and resizing. Persist user overrides per table and schema, clamp them when the viewport changes and provide reset.

## Reconcile each tick

1. Index existing rows by immutable ID. Treat deletion from an authoritative snapshot differently from omission in a delta or a paginated response.
2. Preserve nodes for surviving rows. Change text only when needed, including within secondary labels. During text selection or editing, buffer writes to the affected field. Keep numeric sort values independent of formatting.
3. Keep the current order during hover, keyboard navigation, text selection, editing, an open menu or reading away from the top. Continue updating values. Queue only the latest desired order. When an item disappears, visibly mark it ended and disable stale actions. Restore focus to a predictable neighbor when removal is safe.
4. Offer stable order and live ranking where appropriate. Use a deterministic tie break. Apply pending changes when the interaction ends or the reader explicitly resumes. Restore the anchor row and its offset. Keep the same record under the pointer across pointer-down and click.
5. For deliberate sorting, update the header state and announce the result once. Animate only visible moves when helpful. Stop earlier animations before replay. Honor reduced motion.

Profile before virtualizing. If needed, keep overscan, stable keys, measured heights, keyboard traversal and a strategy for focused rows outside the viewport. Test recycled cells for stale labels, selection and event handlers.
