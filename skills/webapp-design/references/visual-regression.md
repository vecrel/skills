# Visual regression checks

Use a known-good sibling or an approved earlier version for comparison. Hold data, theme, viewport, zoom, fonts, selected state and hover constant. Wait for hydration, fonts and transitions to settle. For motion itself use [intermediate frames](motion.md). Repeat in each applicable theme and around affected breakpoints, including a short viewport. An open menu or compact row may need its own selectors.

The four read-only functions below run inside an existing browser harness. Set skillDir to this installed skill directory. They do not navigate, change settings, write screenshots or install packages.

```js
const {join} = require('node:path')
const probe = name => require(join(skillDir,'scripts','audit-'+name+'.cjs'))
const style = probe('consistency')
async function capture(page, selector) {
  await page.evaluate(async()=>{ await document.fonts.ready })
  return {
    surface: await page.evaluate(style, {selector}),
    thumb: await page.evaluate(style, {selector,pseudo:'::before'}),
    selected: await page.evaluate(style, {selector:selector+' [aria-checked=true]'}),
    labels: await page.evaluate(probe('overflow'), {selector:'.label, .value'}),
    layout: await page.evaluate(probe('responsive'), {selector:'main, aside, [role=dialog]'}),
    contrast: await page.evaluate(probe('theme'), {selector:'main span, main p'})
  }
}
const a = await capture(referencePage,'#range')
const b = await capture(candidatePage,'#period')
console.log({surface:style.compare(a.surface,b.surface),thumb:style.compare(a.thumb,b.thumb),
  selected:style.compare(a.selected,b.selected),labels:b.labels,layout:b.layout,contrast:b.contrast})
```

Replace the example selectors with those that match the actual product. Record a short route alias, state and viewport with each result. Keep artifacts local if they contain private data. For pixel comparisons use the project's existing screenshot assertions with fixed fixtures, mask only irrelevant dynamic content and inspect changed crops before updating baselines.

| Helper | Interpretation |
| --- | --- |
| [Consistency](../scripts/audit-consistency.cjs) | Select one rendered element per state. Compare selected, unselected, focus and pseudo-elements independently. Differences name CSS properties. Width, position, image assets and optical alignment need visual inspection. |
| [Overflow](../scripts/audit-overflow.cjs) | Review clipped boxes and hidden ancestors. Scrollable content is counted separately. Check inline text, transformed ancestors, portals and floating overlays by sight and focus. |
| [Responsive](../scripts/audit-responsive.cjs) | Compare page overflow, viewport bounds and local scroll ranges. A tall document is expected on many pages. Inspect essential controls at the top and bottom and check fixed elements at short heights. |
| [Theme](../scripts/audit-theme.cjs) | Screen direct HTML text with opaque sRGB foreground and a resolvable solid background for WCAG AA contrast. Complex paint, SVG, disabled controls, pseudo-elements and image layers require human review. Review exceptions and overlays before concluding accessibility. |

Indices refer to document query order. Use narrow selectors in long lists and inspect frames or shadow roots separately. Missing or ambiguous samples are inconclusive. Treat partial coverage and unsupported cases explicitly. A measurement or style match alone cannot establish task success. For a regression test assert a specific invariant, e.g. no more hidden primary labels for the same fixture, and verify that deliberately breaking the layout fails the assertion.
