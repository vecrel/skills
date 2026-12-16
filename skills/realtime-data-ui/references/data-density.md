# Measure information density

Use a realistic, authorized sample after fonts and layout settle. Include long names, translated labels, mixed scripts, badges, numerals and large units. Settle widths once per layout or schema, independent of ordinary data refresh.

In an existing browser test, with skillDir set to this installed skill, evaluate the [density probe](../scripts/audit-density.cjs).

```js
const density = require(require('node:path').join(skillDir,'scripts/audit-density.cjs'))
const result = await page.evaluate(density, {
  selector: '#records', row: 'tbody tr', cell: ':scope > td',
  labels: {0: '.title', 2: '.rule .payload'}, limit: 500
})
console.log(result)
```

Choose a unique table or list. For cards target the repeated rows and corresponding direct children. Map zero-based column indices to the actual clipping boxes. Inline text may need its nearest block wrapper. Width and length samples use the first 500 rendered rows by default. The visible row count covers the entire rendered list at the current scroll offset. Virtualized rows outside the DOM are absent. Repeat at other scroll positions when needed.

- Compare P50/P90/P95 character counts with measured column widths, overflow and clipped fractions. Characters are Unicode code points, an approximate signal only. Use rendered glyphs for sizing. Look for a mostly empty column beside a frequently truncated important field. Reallocate flexible space and rerun the same sample.
- Inspect measured denominators, skipped irregular rows, hidden columns and intentional ellipses. Check full text by focus, touch or details. No universal truncation threshold fits every column.
- Compare row heights and fully visible rows at the top of the list before and after changes. Visibility is geometric and can overcount rows behind sticky overlays. Verify with a screenshot. At mobile widths, consolidate repeated captions and move secondary details behind an accessible action before shrinking type.
- Pair with [refresh verification](verification.md) to confirm the improved layout stays stable.
