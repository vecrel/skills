# Start from the working component

For each affected pattern, find the closest approved example in the product. Trace its entry point, component, variant, theme tokens and behavior before changing CSS. Include separately rendered templates and portals. Keep this inventory in working notes unless the project maintains a component catalog.

| Situation | Action |
| --- | --- |
| Same behavior, different page | Render the shared component. Connect page state with a small adapter. |
| Existing variant lacks a count or icon | Add a slot or variant at the shared boundary. Keep selection, focus and motion in the component. |
| Same appearance, different semantics | Share surface tokens while preserving the correct roles, e.g. a radio group chooses a value and tabs reveal panels. |
| Legacy host replaces its DOM | Dispose of mounted components, observers and event listeners first. Preserve the host across data ticks. |
| A local override wins | Identify the winning rule and narrow the generic selector. Check the working sibling after the fix. |

For a shared change, compare at least two real consumers if available. Check track, selected surface, focus outline and moving indicator separately. Include pseudo-elements, disabled variants, density, keyboard interaction and reduced motion. Recheck after leaving and returning to the page. Use [computed style comparisons](visual-regression.md) to explain a mismatch. Matching styles cannot establish shared implementation.

Keep project-specific visual choices local. Add a design token only when it expresses an identifiable shared role. A one-off spacing adjustment seldom warrants a new primitive.
