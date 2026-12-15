
/* Global navigation stays outside the working surface. */
.operations {
  --ground: #f4f4f8;
  --foreground: #171621;
  --muted-foreground: #666574;
  --border: #e3e3ec;
  --ring: #4455d9;
  --surface-primary: linear-gradient(#5869ea,#4353d4);
  background: var(--ground);
}
.operations.dark {
  --ground: #0e0d14;
  --foreground: #f2f1fa;
  --muted-foreground: #aba9bb;
  --card: #19181f;
  --border: #34333f;
  --ring: #a3aeff;
}
.operations-bar { display: none; }
@media (width >= 800px) {
  .shell.operations { grid-template-rows: 48px 1fr; padding: 0 12px 10px 0; }
  .shell.operations:not(.rail) { grid-template-columns: 248px minmax(0,1fr); }
  .operations .shell-side { top: 48px; max-height: calc(100dvh - 48px); padding-top: 0; }
  .operations main { border-radius: 12px; box-shadow: 0 1px 2px #1212220b, 0 2px 8px #1212220a; }
  .operations main > header { height: 48px; margin: 0 -24px 18px; padding-inline: 24px; border-bottom: 1px solid var(--border); }
  .operations .shell-page-theme { display: none; }
  .operations-bar {
    display: grid; grid-column: 1 / -1; grid-template-columns: 1fr min(38vw,460px) 1fr;
    align-items: center; padding-left: 8px; position: sticky; top: 0; z-index: 3; background: var(--ground);
  }
  .operations .operations-bar .shell-brand { flex-direction: row; padding: 0; align-items: center; }
  .operations .operations-bar .shell-brand button { margin: 0; }
  .operations .operations-bar .shell-search {
    margin: 0; min-height: 32px; justify-content: flex-start; background: var(--card);
    border: 1px solid var(--border); box-shadow: 0 1px 2px #1816220c;
  }
  .operations-tools { justify-self: end; }
}
