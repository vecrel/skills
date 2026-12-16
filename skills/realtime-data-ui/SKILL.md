---
name: realtime-data-ui
description: Fix or verify data-dense dashboards, live tables, charts and log viewers with truncation, repeated events, unstable refresh, lost focus or stale samples.
---

# Real-time data UI

Trace one update from its source to visible pixels. Reproduce with a stable viewport, a long label, changing number lengths and at least one insertion or removal. Separate changes caused by the user from background updates. Respect whether the request is for review or implementation.

## Preserve the reader's place

- **Identity.** Use an immutable record key, including a generation if IDs can be reused. Patch changed fields. Preserve active inputs, selections, focus, scroll containers and open details across ticks.
- **Geometry.** Reserve space for units and extreme values. Align numbers with tabular figures. Use explicit track sizes and a defined overflow policy. See [live tables](references/tables.md) for sorting, interaction locks, resize and large lists.
- **Freshness.** Keep timestamps and sample provenance. For rates, late responses, gaps, reconnection, time series or log tails, use [stream semantics](references/streams.md). Do not invent missing samples.
- **Feedback.** Keep background ticks quiet. Give user-triggered changes a visible, interruptible response. Do not replay entry effects on every sample.

## Choose by symptom

For competing text fields, clipping or poor mobile density, [measure representative data](references/data-density.md) before allocating space. For repeated events, history paging or follow mode, use [log viewer guidance](references/log-viewer.md). Keep intentional navigation distinct from passive refresh.

## Verify

For a static layout change compare the same records and viewports before and after. For live changes exercise updates during actual use. Compare geometry, row identity and user state over multiple refreshes. For a continuous table, target a 60-second run with active updates. See [browser checks](references/verification.md) for a repeatable procedure and the optional [geometry probe](scripts/observe-table.cjs).

Report duration, observed updates, measured drift, interaction checks and remaining limits. A run with no changed data is inconclusive. Do not infer browser stability from a passing build.
