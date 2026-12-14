# Streams, charts and log tails

## Establish the data contract

Identify whether each field is a counter, gauge, delta or event. Distinguish source timestamp, arrival time and render time. Use a sequence or request generation to ignore obsolete responses after a filter change. Avoid overlapping polls. Keep one owner for subscriptions, timers and retry state. Cancel them on teardown.

- **Counters** — Divide the change by actual elapsed seconds. A first observation lacks a baseline. A reset, source switch, invalid interval or excessive gap requires a new baseline. Show an unknown rate until the next valid pair. Use the source's wrap semantics only when documented.
- **Events** — Deduplicate by event identity across replay and reconnect. Merge partial updates by key. Do not drop incremental events when coalescing renders. Preserve totals even when chart points are downsampled.
- **Availability** — Distinguish successful emptiness from loading, stale data and offline. Base staleness on the expected cadence and last good sample. Keep the last known values visibly dated. Retry with bounded backoff and jitter. Provide a way to retry now.
- **Overload** — Bound queues and retention. Prefer the newest complete snapshot. For deltas with a broken sequence, fetch a fresh baseline. Surface data loss explicitly.

## Preserve context

For charts, use timestamp-based spacing, consistent units and a stable time window. Expand axes promptly for peaks and contract with hysteresis. Show gaps. Keep hover and zoom pinned to time. Render a spike when downsampling would otherwise erase it. Keep theme and reduced-motion support independent of sampling.

For tailing logs, follow only while the reader is at the live edge. When they scroll away, preserve the first visible event and pixel offset, accumulate a new-event count and offer resume. If retention evicts the anchor, explain the gap and restore the nearest surviving event.

For aggregate dashboards, label estimates and their scope. A sampled set of open connections can miss traffic between polls. Validate totals against the same time window and source.
