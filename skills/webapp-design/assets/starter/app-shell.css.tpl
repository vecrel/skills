
/* The workspace and rail share a single track. */
.shell { display: grid; grid-template-columns: 232px minmax(0,1fr); min-height: 100dvh; padding: 8px 8px 8px 0; background: color-mix(in srgb,var(--muted) 62%,var(--background)); }
.shell.rail { grid-template-columns: 64px minmax(0,1fr); }
.shell-side { position: sticky; top: 8px; min-width: 0; max-height: calc(100dvh - 16px); overflow: auto; padding: 8px 12px; }
.shell-brand, .shell-search, :is(.shell,.shell-drawer) nav a, .shell-commands a {
  display: flex; gap: 10px; align-items: center; min-height: 36px; padding: 0 10px; border-radius: 8px; white-space: nowrap;
}
.shell-brand { padding-inline: 6px; }
.shell-brand button { display: grid; margin-left: auto; place-items: center; width: 32px; height: 32px; border-radius: 6px; }
.shell-search { width: 100%; margin: 16px 0; color: var(--muted-foreground); }
.shell.rail .shell-brand { flex-direction: column; padding: 4px; }
.shell.rail :is(.shell-search,nav a) { justify-content: center; }
.shell-search { background: var(--surface-inset); box-shadow: var(--surface-inset-shadow); }
:is(.shell,.shell-drawer) nav [aria-current] {
  background: var(--surface-raised); box-shadow: var(--surface-edge); font-weight: 500;
}
.shell-side svg,.shell-drawer svg { flex: none; }
:is(.shell,.shell-drawer) nav a { margin-bottom: 4px; }
:is(.shell,.shell-drawer) nav a:not([aria-current]):hover, .shell-brand button:hover, .shell-commands a:hover { background: var(--muted); }
.shell-menu { display: none; }
.shell-shade { position: fixed; inset: 0; z-index: 10; background: #10101455; }
.shell-commands, .shell-drawer {
  position: fixed; z-index: 11; font-size: 14px; padding: 12px; color: var(--foreground); background: var(--card); box-shadow: var(--surface-float);
}
.shell-commands { z-index: 13; top: 15vh; left: 50%; translate: -50% 0; width: min(92vw,460px); border-radius: 14px; max-height: 75dvh; overflow: auto; }
.shell-drawer { inset: 0 auto 0 0; width: min(84vw,300px); overflow-y: auto; background: var(--muted); }
.shell-shade:is([data-starting-style],[data-ending-style]), .shell-commands:is([data-starting-style],[data-ending-style]) { opacity: 0; }
.shell-drawer:is([data-starting-style],[data-ending-style]) { transform: translateX(-100%); }
@media (width < 800px) {
  .shell, .shell.rail { display: block; padding: 0; }
  .shell-side { display: none; }
  .shell-menu { display: grid; place-items: center; width: 32px; height: 36px; }
  .shell main { min-height: 100dvh; border: 0; border-radius: 0; }
}
@media (prefers-reduced-motion:no-preference) {
  .shell { transition: grid-template-columns 240ms cubic-bezier(.22,.75,.2,1); }
  .shell-shade,.shell-commands,.shell-drawer { transition: opacity 180ms ease,transform 240ms ease; }
  .shell-view { animation: enter-view 200ms ease-out; }
}

.rail-hint {
  position: fixed; left: 60px; z-index: 5; pointer-events: none;
  background: var(--foreground); color: var(--background); padding: 6px 9px; border-radius: 6px; font-size: 12px;
}
@media (width < 800px) { .rail-hint { display: none; } }
