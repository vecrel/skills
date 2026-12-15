# Preferred web app scaffold

Use this for new React applications and stack decisions. Inspect an existing project's manifest, lockfile, tokens, components.json, framework and router before proposing changes. Keep working equivalents. For a mixed or existing repository, use --plan and integrate only missing features in its own package manager. Avoid adding a second router, icon family, primitive layer or data cache.

## Select the smallest suitable setup

From the intended parent folder, use the absolute installed skill folder as SKILL_DIR. The [generator](../scripts/scaffold.cjs) reads the [versioned dependency manifest](../assets/starter/stack.json). It works offline and writes only to a new or empty target. Use Node 24 LTS for development. Direct versions are pinned. Install in the generated app, commit its lockfile and keep framework security patches current.

```sh
node "$SKILL_DIR/scripts/scaffold.cjs" --plan --preset dashboard --with query
node "$SKILL_DIR/scripts/scaffold.cjs" example --preset dashboard --with query
cd example
npm install
npm run typecheck
npm run build
npm run dev
```

- Use Vite 8 by default for static delivery, an existing API or an internal SPA. Select --framework next for Next.js 16 App Router when the app needs server rendering or server routes. Respect existing TanStack Start, Laravel/Inertia, Radix or other host choices. Those require their native tooling.
- Start with React 19, TypeScript, Tailwind CSS 4, Base UI, Lucide and the shadcn/ui base-nova registry convention. Share the cn utility and semantic theme variables. Use one icon set and one primitive system. The starter includes a small interactive sample with keyboard tabs, system-independent color themes and a fixed table. Replace the sample domain and English labels with the user's product.
- Pick one preset. minimal has the base only. dashboard adds TanStack Table and Recharts. operations adds server data, forms and tests to dashboard. workflow adds React Flow, forms, Motion and drag interactions to minimal. Presets declare packages. Wire only the selected features to actual product needs, remove unused dependencies and test the user task.
- --with accepts comma-separated additions. Use table for interactive grids, virtual for measured list bottlenecks, charts for charting, query for shared server state, forms for React Hook Form with Zod and resolvers, validation for Zod alone, motion for complex choreography, drag for dnd-kit, flow for node editors, router for React Router on Vite, code for Shiki, pdf for PDF.js and test for Vitest. Use project APIs for realtime streams. Consult realtime-data-ui if available.
- Keep specialized dependencies contextual. Add map rendering and tiled archives only when needed. Keep Laravel, Inertia, SQLite and Pest in compatible server projects. Review editor requirements before adopting Tiptap or Excalidraw. See the [complete source inventory](reui-inventory.md) for frequencies and individual templates.

## Reusable controls

Every preset includes [surface tokens and controls](surfaces.md) in src/surfaces.css and src/components/surface-controls.tsx. Use these for actions and single-choice filters. Preserve tab semantics when navigating panels.

## Workspace layout

Dashboard and operations generate the [inset app shell](app-shell.md). Minimal and workflow keep a simple canvas. Check the layout field in the plan. The shell is an original example with hash navigation, a persistent desktop rail, page search, a mobile drawer and a shared metric strip. Replace the sample services and integrate the host router and permissions before use. The [operations workspace](operations.md) adds a desktop command bar and bundled Geist and Geist Mono variable fonts via the typography feature. Other presets can opt into the fonts with --with typography.

## Registry components

Use the generated components.json, which maps @reui to the [official registry](https://reui.io/docs/registry). ReUI is a shadcn registry. Never install @reui/* through npm. Confirm the component's access tier and review generated dependencies, file collisions and CSS before adding it. Use existing registry credentials only through the product's authorized workflow. Do not assume access to Ultimate templates. A free item can be inspected from the generated app with:

```sh
npx shadcn@4.24.1 add @reui/c-alert-1 --dry-run
```

Registry content can change independently of the pinned CLI. Review the diff and verify generated code against installed versions. For example, check the TanStack Table major before adapting grid snippets. Do not copy paid files, sample brands or screens. Reuse the interaction structure.

## Apply full-page patterns

| Public example | Pattern to adapt |
| --- | --- |
| [Strata](https://reui.io/template/strata-observability) | Put workspace and scope above compact measures. Keep search, views and filters close to the stable grid. |
| [Signal](https://reui.io/template/signal-analytics) | Pair the main trend with a short list of exceptions. Link each exception to its filtered records. |
| [Lucent](https://reui.io/template/lucent-devops) | Pair a time window with a ranked breakdown. Put the active service in the shell. |
| [Flowly](https://reui.io/template/flowly-app) | Share the current scope across workflow totals, run history and the item needing attention. |

Choose one relevant composition. Verify sample replacement, loading, failure, empty state, keyboard operation, compact layout and reduced motion. For generated projects run typecheck and build, plus npm test when test is present. Report which packages were declared, installed and actually used.
