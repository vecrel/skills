---
name: webapp-design
description: Design, implement or audit web apps for consistent components and entities across pages, responsive dashboards, controls, motion and visual regressions. Includes ReUI and shadcn/ui patterns. For live refresh jitter alone, focus on data rendering.
---

# Web app design

Identify the user's main action and inspect the closest working screen, shared components, theme variables and supported browsers. Reproduce the interaction when possible. For review requests, give findings with locations and observable effects. For implementation, fix the shared cause at the narrowest safe scope.

## Project setup

For new web apps and dependency decisions, first use the [preferred scaffold](references/scaffold.md). Choose the smallest preset for the product. Use the existing stack in established projects and compare with --plan before adding packages. Never scaffold over user files.

## Choose a focus

Read only the relevant guide. Start from an existing approved component before adding a variant.

- Repeated controls or conflicting overrides → [shared implementation](references/design-system.md). Repeated records, names or icons → [entity consistency](references/entity-consistency.md).
- Linked filters, periods, pagination or pending changes → [interaction semantics](references/interaction-semantics.md).
- Multi-page work → [product coverage](references/product-completeness.md). For measurable comparisons, use the [visual regression probes](references/visual-regression.md) and inspect flagged crops.

- For dashboards and admin consoles, prefer the [inset app shell](references/app-shell.md) when designing navigation or a new workspace. For infrastructure, monitoring or multi-tool consoles, use the [operations workspace](references/operations.md). Keep the product’s existing navigation model for unrelated edits.

- For buttons, segmented filters and visual depth, use [shared surfaces](references/surfaces.md). When matching screenshots, compare rendered component crops, sample colors and verify focus states there.
- For inconsistent widgets, forms, keyboard behavior or overlays, consult [control patterns](references/controls.md).
- For interactive changes, follow [motion and state transitions](references/motion.md).
- For a new screen, sketch the reading order and primary task first. Follow the app's spacing, density, typography and semantic color roles. Make one data view or action dominant. Preserve working interactions during a restyle.
- For a mixed request, isolate the interaction problem from any data refresh problem. If available, use `realtime-data-ui` for the latter. Otherwise keep stable row identities, reserve column widths and test focus during updates.

Use the installed design system and verified APIs. Introduce a library only for a concrete gap. Read only what the task needs.

## Optional specialists

For visual critique, deep redesign, advanced motion, browser compatibility, existing shadcn/ui work or a comprehensive UI audit, follow [specialist routing](references/dependencies.md). Automatically run the [resolver](scripts/ensure-skills.cjs) for the relevant focus before consulting it. Use at most two helpers per task. For read-only work use --offline. Keep this skill primary and continue locally if a helper is unavailable.

## Required control check

Use product components for visible select menus, suggestions, date/time/color pickers and dialogs. Do not ship browser-default popups or application calls to alert, confirm or prompt. Keep accessible semantics and hidden backing controls. Follow [control patterns](references/controls.md) for exceptions.

Before delivery, run the [source scan](scripts/scan-controls.cjs) on affected UI sources and shared controls. Check the rendered screen, including open and conditional states, using the [audit procedure](references/audit.md). Fix in-scope regressions or report findings for review-only requests. State any unverified controls or exceptions.

## Required motion check

Give navigation, tabs, pickers, drawers and changing views perceptible, interruptible transitions. Cover entry and exit, direction changes and mid-transition reversal. Keep polling quiet. Respect reduced motion. For each changed interaction, verify intermediate frames and final state with [motion checks](references/motion.md) or report what could not be observed. Explain any intentional instant change.

## Verify in use

Exercise the main task with pointer and keyboard, including cancellation, retry and fast repeat input. Check the narrowest supported layout, long labels, available themes and reduced motion. Confirm the final selection, visible content and focus agree. Record what you exercised, what changed and any untested state. A still image alone cannot verify a transition.
