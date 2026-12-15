@import "tailwindcss";
@import "tw-animate-css";
@import "./surfaces.css";

@custom-variant dark (&:is(.dark *));
:root {
  color-scheme: light;
  --background: #fff; --foreground: #18181b;
  --muted: #f5f5f6; --muted-foreground: #626269;
  --border: #e5e5e8; --ring: #3572d2; --destructive: #bd3030;
  --radius: .625rem;
}
.dark {
  color-scheme: dark;
  --background: #161618; --foreground: #fafafa;
  --muted: #232326; --muted-foreground: #b0b0b8;
  --border: #363639; --ring: #78a7ff; --destructive: #ff8686;
}
:root, .dark {
  --card: var(--background); --card-foreground: var(--foreground);
  --popover: var(--background); --popover-foreground: var(--foreground);
  --primary: var(--foreground); --primary-foreground: var(--background);
  --accent: var(--muted); --accent-foreground: var(--foreground);
  --secondary: var(--muted); --secondary-foreground: var(--foreground);
  --input: var(--border);
}
@theme inline {
  --color-background: var(--background); --color-foreground: var(--foreground);
  --color-card: var(--card); --color-card-foreground: var(--card-foreground);
  --color-primary: var(--primary); --color-primary-foreground: var(--primary-foreground);
  --color-muted: var(--muted); --color-muted-foreground: var(--muted-foreground);
  --color-accent: var(--accent); --color-accent-foreground: var(--accent-foreground);
  --color-secondary: var(--secondary); --color-secondary-foreground: var(--secondary-foreground);
  --color-popover: var(--popover); --color-popover-foreground: var(--popover-foreground);
  --color-border: var(--border); --color-input: var(--input); --color-ring: var(--ring);
  --color-destructive: var(--destructive);
  --radius-sm: calc(var(--radius) - 4px); --radius-md: calc(var(--radius) - 2px);
  --radius-lg: var(--radius); --radius-xl: calc(var(--radius) + 4px);
}
@layer base {
  * { @apply border-border; }
  body { @apply bg-background text-foreground antialiased; font-variant-numeric: tabular-nums; }
  button:not(:disabled) { cursor: pointer; }
  :focus-visible { outline: 2px solid var(--ring); outline-offset: 2px; }
}
[role="tablist"][data-surface="inset"] {
  background: var(--surface-sunken);
  box-shadow: var(--shadow-inset);
}
.tab-track {
  position: absolute; inset: 3px auto 3px 0; z-index: -1;
  width: var(--active-tab-width); transform: translateX(var(--active-tab-left));
  background: var(--surface-selected); border-radius: var(--radius-md);
  box-shadow: var(--shadow-control);
}
@media (prefers-reduced-motion: no-preference) {
  .tab-track { transition: transform 240ms cubic-bezier(.22,.75,.2,1), width 220ms ease; }
  [role=tabpanel]:not([hidden]) { animation: enter-view 200ms ease-out; }
}
@keyframes enter-view { from { opacity: .25; transform: translateY(5px); } }
