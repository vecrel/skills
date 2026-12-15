# Operations workspace

Choose this layout for a management console with repeated navigation across monitoring, resources and configuration. Use the operations preset for a new project. For a small dashboard with one search scope, the [sidebar layout](app-shell.md) usually saves space.

## Organize by scope

- Give the desktop a shared outer surface. Put a compact identity and sidebar toggle on the left, global search in the center, and system state or theme tools on the right. Start at 48px tall. Center search against the viewport with symmetric flexible tracks. Test both a long workspace name and a changing status. Shorten secondary text before tools collide.
- Keep page actions inside a bordered workspace with a modest 12px radius. For dense views, combine the page heading, count and local filters into one row. Keep a single visible page title. Verify visible row count before and after changing the shell.
- Let the sidebar fold independently of search. On mobile, move search into the drawer and keep essential actions by the title. Share routes and selection state. Verify Escape, keyboard focus return and resize while search is open. Hide or disable background actions during a modal or fullscreen view.

## Make live data legible

- Try a cool neutral outer background, a slightly raised work area and soft separators. Reserve indigo for primary actions, use status colors with text and protect contrast in both themes. Keep optional brand art static, original, outside the data and behind opaque controls.
- Use recognizable solid silhouettes for destinations and consistent strokes for tools. Pair brand marks with text when a device or provider is known. Leave ambiguous devices generic. Use tabular numerals for changing quantities and monospace for addresses, times and codes. Test local-script fallbacks and the longest units.
- Give compact rows a starting height of 36–40px and reveal secondary details on demand. Scope numeric column widths to direct cells. Nested icon and label wrappers need the remaining width. Try long aliases, narrow screens and a full-width number. Allow wrapping in rankings or rearrange panels before hiding meaningful labels.
- In route diagrams, derive a stable color from the source identity and keep it along every segment and moving mark. Separate shared exits into lanes. Retain labels and direction cues for color collisions and reduced motion. Animate traffic only while samples are fresh.

## Reference and checks

The [ServerOS workspace](https://github.com/serveroshq/panel/blob/main/resources/js/layouts/WorkspaceLayout.vue) illustrates global navigation over a separate content panel. Use original implementation and artwork. [Operations CSS](../assets/starter/operations.css.tpl) and [typography](../assets/starter/typography.css.tpl) provide adjustable starting values. The fonts are local Latin subsets. Verify fallbacks for other scripts and retain applicable font licenses when redistributing.

Check both themes, the drawer threshold, folded navigation, search cancellation, long labels, empty samples and live updates. Keep [control states](surfaces.md) consistent and measure [motion](motion.md) separately from data refresh.
