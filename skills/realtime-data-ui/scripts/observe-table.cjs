// Evaluate this function in a browser page. It reads the DOM without changing it.
async function observeTable({selector, durationMs = 60000, intervalMs = 100, tolerance = 0.5}) {
  if (!selector || !Number.isFinite(durationMs) || !Number.isFinite(intervalMs) ||
      durationMs < intervalMs || intervalMs < 16 || !Number.isFinite(tolerance) || tolerance < 0)
    throw new Error("Supply a selector and valid sampling parameters");
  const target = () => document.querySelector(selector);
  const first = target();
  const headers = table => [...table.querySelectorAll("thead tr:last-child > th")];
  if (!first || !headers(first).length) throw new Error("Expected a visible table with column headers");
  function geometry(table) {
    const origin = table.getBoundingClientRect();
    if (!origin.width) throw new Error("Table became hidden");
    return headers(table).flatMap(cell => {
      const r = cell.getBoundingClientRect();
      return [r.left - origin.left, r.width];
    });
  }
  const base = geometry(first);
  const start = performance.now();
  const focus = first.contains(document.activeElement) ? document.activeElement : null;
  const row = first.querySelector("tbody tr");
  let previous = first.querySelector("tbody")?.textContent;
  let maxDriftPx = 0, samples = 0, changedSamples = 0, tableReplaced = false;
  let focusLost = false, firstRowDetached = false, columnCountChanged = false;
  const viewport = [innerWidth, innerHeight].join();
  while (true) {
    const table = target();
    if (!table) throw new Error("Table disappeared during refresh");
    if ([innerWidth, innerHeight].join() !== viewport) throw new Error("Repeat at a fixed viewport");
    const values = geometry(table);
    samples++;
    tableReplaced ||= table !== first;
    firstRowDetached ||= !!row && !row.isConnected;
    focusLost ||= !!focus && document.activeElement !== focus;
    if (values.length !== base.length) columnCountChanged = true;
    else values.forEach((v, i) => {maxDriftPx = Math.max(maxDriftPx, Math.abs(v - base[i]));});
    const body = table.querySelector("tbody")?.textContent;
    if (body !== previous) changedSamples++;
    previous = body;
    const remaining = durationMs - (performance.now() - start);
    if (remaining <= 0) break;
    await new Promise(resolve => setTimeout(resolve, Math.min(intervalMs, remaining)));
  }
  return {
    durationMs: Math.round(performance.now() - start), samples, changedSamples, maxDriftPx,
    tableReplaced, firstRowDetached, focusLost: focus ? focusLost : null, columnCountChanged,
    geometry: columnCountChanged || maxDriftPx > tolerance ? "shifted" :
      changedSamples ? "stable" : "inconclusive"
  };
}

if (typeof module !== "undefined") module.exports = observeTable;
