# Live tables

## Pin column geometry

Use a definite table width, fixed layout and a colgroup, or share a grid track definition between header and body. Reserve scrollbar space when overflow changes. Size numeric and action tracks for localized values, signs, units, icons and sort indicators. Share remaining width between important text fields according to [observed clipping and task priority](data-density.md). For comparable fields start with an even split. A single elastic column works when only one field benefits from extra space.

| Example field | Sizing decision | Verify |
| --- | --- | --- |
| Destination and rule | Share the flexible budget. Include protocol and type tags. | Measure the inner text of each, including the tightest desktop layout. |
| Source and route | Reserve icon and label space separately. | Try known and ambiguous identities with long aliases. |
| Rates and totals | Right-align tabular figures, size for the widest formatted sample. | Cross unit boundaries while a row is focused. |

Start with one line for frequent comparisons. Allow a stable second line when it materially improves the task. Keep full values accessible by keyboard and touch. At narrow widths, show primary fields with on-demand detail or confine horizontal scroll to the table region. Check sort state, focus and the last action at zoom. Respect user column adjustments across refreshes and clamp them when the viewport changes.

## Reconcile each tick

1. Index existing rows by immutable ID. Treat deletion from an authoritative snapshot differently from omission in a delta or a paginated response.
2. Preserve nodes for surviving rows. Change text only when needed, including within secondary labels. During text selection or editing, buffer writes to the affected field. Keep numeric sort values independent of formatting.
3. Keep the current order during hover, keyboard navigation, text selection, editing, an open menu or reading away from the top. Continue updating values. Queue only the latest desired order. When an item disappears, visibly mark it ended and disable stale actions. Restore focus to a predictable neighbor when removal is safe.
4. Offer stable order and live ranking where appropriate. Use a deterministic tie break. Apply pending changes when the interaction ends or the reader explicitly resumes. Restore the anchor row and its offset. Keep the same record under the pointer across pointer-down and click.
5. For deliberate sorting, update the header state and announce the result once. Animate only visible moves when helpful. Stop earlier animations before replay. Honor reduced motion.

Profile before virtualizing. If needed, keep overscan, stable keys, measured heights, keyboard traversal and a strategy for focused rows outside the viewport. Test recycled cells for stale labels, selection and event handlers.
