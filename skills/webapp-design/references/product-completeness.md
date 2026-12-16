# Product review by task and surface

Scope the matrix to the request. For a product-wide review, discover routes from actual navigation, route definitions and deep links. Count distinct pages and note inaccessible states. For a local fix, cover the changed surface and its consumers.

| Surface | Exercise | Look for |
| --- | --- | --- |
| Shell | Expand, fold, open the mobile drawer, resize while open | Last link, status footer, safe area, focus return, reachable controls at short heights |
| Page | Enter directly and from navigation, switch themes | One title, local actions within reach, consistent controls on secondary pages |
| List | Search, clear, sort, change page, return from detail | First row, last row, sticky header and footer, visible selection, preserved reading position |
| Data | Load, empty, error, retry, stale, partial, read-only | Honest states and a next action where appropriate |
| Overlay | Open menu inside dialog, cancel, retry rapidly | Portal theme, clipping, focus, scroll lock, obscured results |
| Chart | Toggle series, inspect a missing point, resize | Legible labels, units, sample gaps, accessible detail |

Check wide, near-breakpoint, narrow and short-height views as relevant. Include keyboard zoom and reduced motion for changed interactions. Compare sparse and crowded states. Treat repeated captions, actions that displace data and oversized mobile rows as signals to rework hierarchy. A long valid list alone is not a defect.

Retain a short matrix of observed, simulated and untested states. Report issues by task impact, with reproduction, evidence and one testable acceptance condition. For an implementation, verify those conditions again after the change. Avoid reporting a universal percentage from sampled routes.
