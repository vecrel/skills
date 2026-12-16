# Start from the working component

For each affected pattern, find the closest approved example in the product. Trace its entry point, component, variant, theme tokens and behavior before changing CSS. Include separately rendered templates and portals. Keep this inventory in working notes unless the project maintains a component catalog.

| Situation | Action |
| --- | --- |
| Same behavior, different page | Render the shared component. Connect page state with a small adapter. |
| Existing variant lacks a count or icon | Add a slot or variant at the shared boundary. Keep selection, focus and motion in the component. |
| Same appearance, different semantics | Share surface tokens while preserving the correct roles, e.g. a radio group chooses a value and tabs reveal panels. |
| Legacy host replaces its DOM | Dispose of mounted components, observers and event listeners first. Preserve the host across data ticks. |
| A local override wins | Identify the winning rule and narrow the generic selector. Check the working sibling after the fix. |

For a shared change, compare at least two real consumers if available. Check track, selected surface, focus outline and moving indicator separately. Include pseudo-elements, disabled variants, density, keyboard interaction and reduced motion. Recheck after leaving and returning to the page. Use [computed style comparisons](visual-regression.md) to explain a mismatch. Matching styles cannot establish shared implementation.

Keep project-specific visual choices local. Add a design token only when it expresses an identifiable shared role. A one-off spacing adjustment seldom warrants a new primitive.

## Vecrel UI preview and source export

When the host has no equivalent, the [source exporter](../scripts/ui.cjs) provides the same React 19 controls, identity labels and CSS used in the starters. In a React project with an existing src directory, run the following once. The target must be new.

```sh
node "$SKILL_DIR/scripts/ui.cjs" export src/vecrel
```

Import the stylesheet once in the client entry or root layout. Map the colors to the host theme. Avoid importing the stylesheet twice if the app was scaffolded with this skill. Keep product-specific formatting and API calls in the host.

```tsx
import './vecrel/surfaces.css'
import { EntityLabel, StatusBadge } from './vecrel/components/identity'

<EntityLabel compact entity={{name:'Search', detail:'us-west', tone:'info'}}/>
<StatusBadge tone="warning">Delayed</StatusBadge>
```

See [button and segment usage](surfaces.md). Choose neutral, info, success, warning or danger for the status. Use a stable identity color independent of status. Provide a decorative icon via entity.icon and keep its meaning in the label. Keep badge text short. Provide an accessible detail view for truncated identities.

To exercise the components in isolation, run `node "$SKILL_DIR/scripts/ui.cjs" preview ui-preview`, then install dependencies and run the generated Vite app. The preview uses synthetic services and resets on reload. Source exports do not auto-update. To upgrade, export to a new folder and review the diff against any local adaptations.

The v0.2 [field controls](../assets/starter/fields.tsx.tpl) and [date picker](../assets/starter/date-picker.tsx.tpl) use React 19, @base-ui/react 1.9.0 and lucide-react 1.91.0. Match SurfaceTheme context to the local data-surface-theme for portals. Give each controlled field a label. Use YYYY-MM-DD for day, YYYY-MM for month and YYYY for year. Keep values per precision and check the submitted FormData after selecting and cancelling. See the [interactive example](../assets/starter/catalog.tsx.tpl).

The [app shell](../assets/starter/shell.tsx.tpl) and [overlays](../assets/starter/overlays.tsx.tpl) include modal focus handling. [DataTable and Pagination](../assets/starter/data-table.tsx.tpl) take caller-owned order and pages. [Charts](../assets/starter/charts.tsx.tpl) take sorted timestamps in milliseconds. Use [the monitoring template](../assets/starter/console.tsx.tpl) to exercise boundaries with synthetic data. The [index](../assets/starter/registry.ts.tpl) lists source imports. For preview tests open #library for controls and #docs for usage. The export commands in the docs target the standalone UI repository. For a skill-only installation use ui.cjs export as above.
