# Controls and depth

Use one light direction and a narrow highlight at the top of raised controls. Keep primary and destructive actions distinct in both themes. Derive depth from the role of a control, independent of its size or position.

| Surface | Use |
| --- | --- |
| raised | Ordinary actions and the selected navigation item or segment |
| primary | The main action for the current task |
| ghost | Low-emphasis actions such as closing a drawer |
| destructive | Explicit confirmation of removal or data loss |
| inset | Search fields, input wells and segmented tracks |
| pressed | Active press or a persistent toggle with a semantic state |
| flat | Rows and ordinary list items |
| floating | Popovers, menus and dialogs |

## Integration

The generator installs the [CSS template](../assets/starter/surfaces.css.tpl) and [React controls](../assets/starter/surface-controls.tsx.tpl) in every preset. In an existing app, first map the variables onto the installed design system. Reuse the existing component's focus, keyboard and portal behavior. If needed, copy both templates without the .tpl suffix and import the CSS once. Keep licensing and existing file names intact.

Use `data-surface="raised"` on an existing trigger, `data-surface="inset"` on an input wrapper or `data-surface="floating"` on a popup. For a sliding highlight, apply `--surface-raised` and `--surface-edge` to the indicator alone. Themes inherit from .dark or .light. Set data-surface-theme="dark" or "light" on a detached portal root when required.

```tsx
import { Button, IconButton, SegmentedControl } from '@/components/surface-controls'

<Button variant="primary" loading={saving} onClick={save}>Save</Button>
<IconButton aria-label="Close" variant="ghost" onClick={close}><X size={16}/></IconButton>
<SegmentedControl aria-label="Period" value={period} onValueChange={setPeriod}
  options={[{value:'day',label:'Day'},{value:'week',label:'Week'}]}/>
```

Buttons default to type="button". Opt into submit for forms. Loading keeps the accessible label and disables activation. Give every icon-only action an accessible name and a visible hint where needed. Reserve aria-pressed for a toggle. Keep a visible focus ring independent of the shadow.

Use SegmentedControl for one choice among a few options. Pass unique string values and an enabled selection, keep labels short and switch to a menu when space runs out. Use tabs for panels and a radio form field for native form submission. Keep sample sorting, labels and colors specific to the product.

## Check the result

Check both themes while pressing, releasing, disabling and focusing with the keyboard. Verify a single action per activation. Use arrow keys and Home/End on the segments. Reverse while moving, resize and reopen a hidden panel. Check the final indicator against the selected button and the displayed data. Repeat with reduced motion. Check high contrast independently of shadows. Keep controls usable when narrow or zoomed and confirm that rows stay aligned.
