# Control audit before delivery

## 1. Inspect the source

Run the bundled [scanner](../scripts/scan-controls.cjs) from the application root. Substitute the absolute path of this skill and the relevant source directories or files. Include shared components and templates.

```sh
node "$SKILL_DIR/scripts/scan-controls.cjs" src
```

The scanner uses Node.js 18+ and reads files locally. Default output lists locations, categories and control types. Use `--json` for tooling. Exit 0 means the scan ran. With `--strict`, likely browser dialog calls return 1. Invalid paths, unsupported-only inputs and read failures return 2.

- **dialog** — Trace the call. Replace browser-owned app prompts. Check user confirmation, rejection, Escape and repeated activation without performing an actual destructive action.
- **picker** — Open the menu or picker. Check every mode including date granularity, filters and deferred forms.
- **style** — Check themed appearance, including styled HTML dialogs and semantic form controls.
- **hidden-candidate** and **dynamic** — Confirm what gets rendered. A hidden attribute or JavaScript assignment alone cannot verify the replacement.

This is a text scan for common web sources. It skips dependency and build directories, symlinks and minified JS. Strings, comments, shadowed functions and dynamic markup can produce false matches or misses. Inspect wrappers, programmatic controls, title tooltips and scrolling by hand. If Node or sources are unavailable, use equivalent search where possible and report the missing coverage.

## 2. Observe actual states

Use an existing browser harness or inspect the rendered DOM manually. In an existing CommonJS Playwright test, pass the [read-only probe](../scripts/rendered-controls.cjs) to the page. Set SKILL_DIR to the absolute skill path.

```js
const inspect = require(require('node:path').join(process.env.SKILL_DIR, 'scripts/rendered-controls.cjs'))
const controls = await page.evaluate(inspect)
```

Run after hydration, then repeat with menus, tabs, drawers and forms open. The probe checks the current document and open shadow roots. Inspect frames separately. It reports element IDs and visibility hints, omitting field values and labels. Clipping, offscreen elements, native popups, accessibility and interaction still require observation.

Follow [control patterns](controls.md). Check keyboard navigation, Escape, focus return, pointer input, reduced motion, narrow layouts and supported themes. In a safe fixture verify that committing submits the correct value once and cancellation changes nothing.

## 3. Decide and report

Resolve in-scope default surfaces for implementation tasks. For review only, give file locations and user-visible consequences without editing. Report scan scope, states tested, remaining findings and exceptions. Never infer a pass from a clean scan or an unavailable browser.
