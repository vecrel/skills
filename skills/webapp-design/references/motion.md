# Motion and state transitions

For each changed interaction identify the cause, persistent anchor, destination and interruption behavior. Use an immediate state change where motion would delay reading or imply a false relationship. Preserve the project's motion tokens when available.

| Interaction | Starting point | Interruption check |
| --- | --- | --- |
| Tab or segmented control | Move one indicator to the active label over 180–280 ms. Update the selected state immediately | Click A → B → C → A rapidly. The indicator lands on A and content from a slower B request cannot replace it |
| Menu or popover | Enter from the trigger edge over 160–240 ms. Reverse on exit. Account for flipped placement | Reopen during close. Cancel pending teardown and avoid duplicate layers |
| Panel or drawer | Translate from its attached edge with a quiet backdrop over 220–320 ms | Escape halfway through opening. Remove inertness and return focus exactly once |
| Navigation | Move the active indicator and reveal the destination with consistent direction | Reverse twice. Check the highlight, visible heading and URL agree |
| Date picker | Move the grid in the direction of travel when changing month. Give switching precision a different cue | Test rapid next/previous, Escape and reopening. Avoid moving the whole grid for focus changes within one month |
| Async result | Keep layout space and show a local pending state. Briefly acknowledge success or explain failure | Retry before the previous response arrives. Only the current request may commit |
| Data tick | Patch changed values in place. Reserve motion for meaningful changes | Steady traffic cannot keep an entrance animation restarting |

Prefer interruptible opacity and transform transitions. Measure an indicator after layout and font changes. Do not repeatedly read layout between writes. Clean up timers, listeners and stale completions when an element leaves. A zero-duration path must finish even when no transition event fires.

With reduced motion, skip spatial travel and preserve the selection cue, focus order and completion state. Verify with rapid keyboard and pointer input, theme changes and resize during a transition. If you cannot execute the interaction, document the specific check still needed.

## Observe the transition

Record normal speed playback or sample actual rendered frames. Verify entry and exit separately. A CSS declaration, animation count, color hover or two static screenshots are insufficient. Check the content transition as well as any indicator. Recheck after loading completes and during regular background refreshes.

The optional [motion probe](../scripts/observe-motion.cjs) samples opacity and transforms. Example for a CommonJS browser test using an existing, safe fixture:

```js
const observe = require(require('node:path').join(process.env.SKILL_DIR, 'scripts/observe-motion.cjs'))
await page.locator("#second-tab").waitFor()
const trace = page.evaluate(observe, { selector: '#tabs', pseudo: '::before', durationMs: 800 })
await page.locator('#second-tab').click()
const result = await trace
```

Start from a settled screen. Wait for the trigger to be actionable before sampling. Use a duration long enough to include completion and a foreground tab. Compare the final position with the selected item. Repeat with fast reversal, Escape and reduced motion. Report observed states and any untested paths.

Three or more distinct rendered values are evidence of intermediate motion. Verify direction, visual clarity and the final state separately. Fewer values can mean a discrete jump, missing target, reduced motion, sampling gap or an unmeasured property. Inspect a recording for clipping, masking, SVG, canvas, color and layout changes. Never count a missing element as a successful exit without observing the transition.
