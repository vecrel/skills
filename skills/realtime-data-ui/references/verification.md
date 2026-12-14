# Browser verification

Use a controlled fixture with the production renderer where possible. Keep one anchor record alive. Alternate short and long values, cross unit boundaries, reorder ties, add and remove unrelated rows, and simulate a delayed response. Hold viewport and zoom constant during each run. Start after fonts load.

## Geometry probe

The bundled browser function works on a single semantic table with simple headers. Inside an async CommonJS test with a Playwright page, use an absolute path to the installed skill directory as skillDir. Run with a timeout longer than the observation window.

```js
const assert = require("node:assert/strict");
const { join } = require("node:path");
const observeTable = require(join(skillDir, "scripts/observe-table.cjs"));
await page.evaluate(async () => { await document.fonts.ready; });
await page.locator("#live thead button").first().focus();
const result = await page.evaluate(observeTable, {
  selector: "#live", durationMs: 60000
});
console.log(result);
assert.equal(result.geometry, "stable");
assert.equal(result.tableReplaced, false);
assert.equal(result.focusLost, false);
```

Use the bundled local script only. Adjust the selectors to match a real focusable control. For a native browser console, paste the function definition and call `await observeTable({selector: "#live"})`. For role-based grids or multi-row headers adapt the measured tracks first.

The probe compares header positions relative to the table and widths against the first sample. The default tolerance is 0.5 CSS px. It samples visible text changes, not network arrivals. Confirm that multiple updates happened and vary their lengths. The probe returns no page text. A detached first row can be legitimate when records expire or the list is virtualized. Focus is untested when reported as null. Sampling can miss brief shifts. Use a performance trace when necessary.

## Separate interaction runs

- Hold text selection on a surviving record while other cells change. Check the same selected string and logical row. Tab to a header and verify sorting remains operable after a refresh.
- Scroll away from the live edge. Measure the anchor record's offset in the scroll region and the height of a surviving row before and after changes. Check horizontal scroll separately.
- Keep a menu open across updates. Confirm that its action still targets the original ID. Remove that record and verify stale actions are unavailable.
- Simulate an outage and out-of-order responses. Confirm last-good time, visible stale state and a clean recovery without a rate spike.
- Repeat at a narrow viewport and under reduced motion. Record the interaction or report actual measurements. State any untested combinations.
