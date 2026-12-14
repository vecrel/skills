# Motion and state transitions

For each changed interaction identify the cause, persistent anchor, destination and interruption behavior. Use an immediate state change where motion would delay reading or imply a false relationship. Preserve the project's motion tokens when available.

| Interaction | Starting point | Interruption check |
| --- | --- | --- |
| Tab or segmented control | Move one indicator to the active label over 140–180 ms. Update the selected state immediately | Click A → B → C → A rapidly. The indicator lands on A and content from a slower B request cannot replace it |
| Menu or popover | Fade and move 2–4 px from the actual trigger edge over 120–180 ms. Account for flipped placement | Reopen during close. Cancel pending teardown and avoid duplicate layers |
| Panel or drawer | Translate from its attached edge with a quiet backdrop over 180–260 ms | Escape halfway through opening. Remove inertness and return focus exactly once |
| Async result | Keep layout space and show a local pending state. Briefly acknowledge success or explain failure | Retry before the previous response arrives. Only the current request may commit |
| Data tick | Patch changed values in place. Reserve motion for meaningful changes | Steady traffic cannot keep an entrance animation restarting |

Prefer interruptible opacity and transform transitions. Measure an indicator after layout and font changes. Do not repeatedly read layout between writes. Clean up timers, listeners and stale completions when an element leaves. A zero-duration path must finish even when no transition event fires.

With reduced motion, skip spatial travel and preserve the selection cue, focus order and completion state. Verify with rapid keyboard and pointer input, theme changes and resize during a transition. If you cannot execute the interaction, document the specific check still needed.
