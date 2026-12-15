
/* Global navigation stays outside the working surface. */
.operations {
  --ground: var(--surface-ground);
  --foreground: #171621;
  --muted-foreground: #666574;
  --border: #e3e3ec;
  --ring: #4455d9;
  --nav-selection: #e7e7ed;
  background: var(--ground);
}
.operations.dark {
  --foreground: #ededed;
  --nav-selection: #201f25;
  --muted-foreground: #aba9bb;
  --card: var(--surface-card);
  --border: var(--border-card);
  --ring: #a3aeff;
}
.operations-bar { display: none; }
.operations main { background: var(--surface-panel); }
.operations main > header h1 { font-size: 13px; font-weight: 500; }
.operations .shell-side nav [aria-current] { background: var(--nav-selection); box-shadow: none; }
.operations .shell-side nav a:focus-visible { outline: 2px solid var(--ring); outline-offset: 1px; }

@media (width >= 800px) {
  .shell.operations { grid-template-rows: 48px 1fr; padding: 0 12px 10px 0; }
  .shell.operations:not(.rail) { grid-template-columns: 248px minmax(0,1fr); }
  .operations .shell-side { top: 48px; max-height: calc(100dvh - 48px); padding-top: 0; }
  .operations main { border: 0; border-radius: 12px; box-shadow: inset 0 0 0 var(--hairline) var(--border-panel), 0 1px 2px #1212220b, 0 2px 8px #1212220a; }
  .operations main > header { height: 48px; margin: 0 -24px 18px; padding-inline: 24px; box-shadow: inset 0 calc(-1 * var(--hairline)) var(--border-divider); }
  .operations .shell-page-theme { display: none; }
  .operations-bar {
    display: grid; grid-column: 1 / -1; grid-template-columns: 1fr min(38vw,460px) 1fr;
    align-items: center; padding-left: 8px; position: sticky; top: 0; z-index: 3; background: var(--ground);
  }
  .operations .operations-bar .shell-brand { flex-direction: row; padding: 0; align-items: center; }
  .operations .operations-bar .shell-brand button { margin: 0; }
  .operations .operations-bar .shell-search {
    margin: 0; min-height: 32px; justify-content: flex-start; background: var(--card);
    border: 1px solid var(--border-control); box-shadow: 0 1px 2px #1816220c;
  }
  .operations-tools { justify-self: end; }
}
