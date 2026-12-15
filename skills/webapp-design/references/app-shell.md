# Inset app shell

Use this pattern for a multi-page dashboard or operations console where people switch tools while keeping their place. A single-purpose form, full-bleed editor or site with established navigation may need a different structure. Respect product-specific requests.

## Start with the task

- Identify the working context, such as a project or selected environment. Show it once. Keep navigation and page search together in the sidebar for a simple dashboard. For an [operations console](operations.md), place global search above the workspace. Reserve the bottom for persistent workspace details or account actions when they exist.
- Use a quiet outer surface and one inset workspace with a thin border and modest radius. Place the page heading, current context and frequent actions on a compact line. Avoid repeating the same title in a breadcrumb, hero and card.
- Group related measures into a single strip with stable tracks. Give the main task most of the remaining width. Keep filters by the view they affect. Display freshness or failures as text as well as color. Only show actions that work.
- [Roster](https://roster-hr.reui.io/) illustrates the inset workspace, compact selection treatment and grouped metrics. [Flux](https://flux-agentops.reui.io/) illustrates operational context, search and hierarchy. Adapt public patterns using original code and the product’s own data.

## Keep three navigation states usable

1. **Expanded desktop.** Use the same route model for navigation, search and active state. Keep the sidebar scrollable on short screens. Separate authorization from whether labels are visible.
2. **Compact desktop.** Keep navigable icons, an obvious expand button and an accessible name for each action. Provide visible labels on hover and keyboard focus. Keep the current page and any access restrictions clear. Persist only the desktop preference when useful. Handle unavailable storage.
3. **Small screens.** Reclaim the outer gutter. Use an independent modal drawer with a visible close action, scroll, focus containment and return. Escape dismisses the top layer first. Selecting a page closes the drawer. Switching back to desktop releases modal state and restores the previous desktop layout.

Share a single grid track or layout variable for the sidebar and workspace. Use minmax(0,1fr) or min-width:0 on flexible content and local overflow for wide tables. Animate an explicit fold with the same timing on both edges. Keep routine data updates quiet. Avoid animating initial layout or leaving transitions active during viewport changes. Preserve focus and completion when motion is reduced.

## Acceptance check

- Expand, collapse, reverse mid-motion, refresh and switch pages by keyboard in compact mode. Sample both edges during motion. Keep the intended gap constant.
- Open search inside the mobile drawer, cancel one layer at a time, then repeat and choose a result. Verify focus, heading, URL and active link agree. Resize across the breakpoint with a modal open.
- Try a short laptop screen, narrow phone, long label, high counts, both themes and reduced motion. Check that the entire document stays within the viewport and the last action is reachable. Recheck overlays, fullscreen exit and read-only navigation where supported.
- If data updates continuously, change a filter and hold focus through several updates. Check chart bounds, table widths, scroll and the selected record. Report any untested states.
