# Readable event streams

Use a stable record ID or ordered sequence and a deterministic tie break for equal timestamps. Separate source, severity, reason and target. Preserve the original timestamp and message available to the viewer. Copy only authorized, already redacted fields.

## Grouping and navigation

- For a timeline, collapse consecutive records with the same relevant attributes, including severity and target. Define whether filtering happens before grouping. A global frequency ranking is a separate view.
- Keep first and last times, event count and group count distinct. Provide keyboard expansion, original sequence and a bounded way to load large groups. Check that expanded counts sum to the original filtered count.
- Page by stable cursor with a fixed upper boundary when browsing history. Group before paging or mark runs split across pages. Explain retention, partial results and per-page summaries. Never infer a complete count from the current page.
- Reset both the page and inner scroller on deliberate page changes. Verify the next first row clears the sticky header. Keep filter controls and page actions reachable.

## Following new records

Pause following during selection, expansion, copy, focus inside the list or scrolling away from the live edge. Offer an explicit resume action with an accurate pending count if known. Keep historical browsing stable when new events arrive. Cancel timers and ignore late responses when leaving.

Test identical timestamps, a run longer than one page, alternating messages, a new arrival during pagination, deletion by retention, a failed refresh and reconnection. Check [stream semantics](streams.md) for gaps and replay.
