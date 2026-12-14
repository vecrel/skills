/* Semantic surfaces. Set data-surface-theme on a nested theme or portal root. */
:root, .light, [data-surface-theme="light"] {
  --surface-ink: #182235;
  --surface-muted: #505e74;
  --surface-focus: #1d60ef;
  --surface-panel: #fff;
  --surface-hover: #173b7910;
  --surface-inset: #edf1f7;
  --surface-inset-shadow: inset 0 1px 2px #162c5010, inset 0 0 0 1px #22386010;
  --surface-raised: linear-gradient(180deg,#fff 4%,#fafcff 55%,#f1f5fb);
  --surface-edge: inset 0 1px 0 #fff,0 0 0 1px #152f5326,0 1px 2px #1d35571a,0 2px 4px #1d355709;
  --surface-pressed: inset 0 1px 3px #17285026,inset 0 0 0 1px #15345e20;
  --surface-float: 0 0 0 1px #17285012,0 4px 10px #1728500a,0 14px 38px #1728501c;
  --surface-primary: linear-gradient(#2e62df,#194bcf);
  --surface-destructive: linear-gradient(#ca343d,#ab1628);
  --surface-accent-edge: inset 0 1px 0 #ffffff42,inset 0 -1px 1px #0002,0 0 0 1px #0002,0 2px 3px #06134422;
}
.dark, [data-surface-theme="dark"] {
  --surface-ink: #fafafa;
  --surface-muted: #b6b6c1;
  --surface-focus: #84b5ff;
  --surface-panel: #202023;
  --surface-hover: #ffffff0f;
  --surface-inset: #19191c;
  --surface-inset-shadow: inset 0 1px 2px #0003,inset 0 0 0 1px #ffffff0e;
  --surface-raised: linear-gradient(180deg,#303033,#27272a 60%,#242427);
  --surface-edge: inset 0 1px 0 #ffffff20,inset 0 0 0 1px #ffffff0e,0 1px 2px #0006,0 0 0 1px #08080980;
  --surface-pressed: inset 0 2px 4px #0006,inset 0 0 0 1px #ffffff0b;
  --surface-float: inset 0 1px 0 #ffffff12,0 0 0 1px #0004,0 14px 42px #0007;
  --surface-primary: linear-gradient(#3166e8,#214fd0);
  --surface-destructive: linear-gradient(#ce3546,#b1192b);
  --surface-accent-edge: inset 0 1px 0 #ffffff45,inset 0 -1px 1px #0002,0 0 0 1px #0005,0 2px 4px #0003;
}
[data-surface="raised"] { background:var(--surface-raised); box-shadow:var(--surface-edge); color:var(--surface-ink) }
[data-surface="inset"] { background:var(--surface-inset); box-shadow:var(--surface-inset-shadow); color:var(--surface-muted) }
[data-surface="flat"] { background:transparent; box-shadow:none }
[data-surface="floating"] { background:var(--surface-panel); box-shadow:var(--surface-float); color:var(--surface-ink) }
[data-surface="ghost"] { background:transparent; box-shadow:none; color:var(--surface-ink) }
[data-surface="primary"],[data-surface="destructive"] { background:var(--surface-primary); color:white; box-shadow:var(--surface-accent-edge) }
[data-surface="destructive"] { background:var(--surface-destructive) }
[data-ui-button] {
  box-sizing:border-box; display:inline-flex; justify-content:center; align-items:center; gap:7px;
  border:0; min-height:32px; border-radius:7px; padding:0 12px; vertical-align:middle;
  font-size:13px; font-weight:550; line-height:1.4; cursor:pointer;
}
[data-ui-icon] { width:32px; padding:0; flex:none }
[data-ui-segments] {
  display:inline-flex; align-items:stretch; isolation:isolate; position:relative;
  padding:3px; border-radius:8px; max-width:100%; vertical-align:middle;
}
[data-ui-segments]::before {
  content:""; position:absolute; top:3px; bottom:3px; left:0; z-index:-1; pointer-events:none;
  transform:translateX(var(--segment-x,0)); width:var(--segment-width,0); border-radius:6px;
  background:var(--surface-raised); box-shadow:var(--surface-edge);
}
[data-ui-segments] button {
  font:inherit; font-size:12px; font-weight:500; color:inherit; background:transparent; border:0;
  min-height:26px; padding:0 10px; cursor:pointer; border-radius:6px;
}
[data-ui-segments] [aria-checked=true] { color:var(--surface-ink) }
@media (hover:hover) {
  [data-ui-button]:enabled:hover { filter:brightness(1.035) }
  [data-ui-button][data-surface="ghost"]:enabled:hover { background:var(--surface-hover) }
  [data-ui-segments] button:enabled:hover { color:var(--surface-ink) }
}
[data-surface="pressed"],[data-ui-button]:enabled:active,[data-ui-button][aria-pressed=true]:enabled {
  box-shadow:var(--surface-pressed); filter:brightness(.95);
}
[data-ui-button][data-surface="raised"][aria-pressed=true] { background:var(--surface-inset); color:var(--surface-focus) }
[data-ui-button]:disabled,[data-ui-segments] button:disabled { opacity:.55; cursor:default; box-shadow:none }
[data-ui-button][aria-busy=true] { cursor:progress; opacity:.78 }
[data-ui-button]:focus-visible,[data-ui-segments] button:focus-visible {
  outline:2px solid var(--surface-focus); outline-offset:2px;
}
@media (prefers-reduced-motion:no-preference) {
  [data-ui-button] { transition:background-color 140ms ease,box-shadow 120ms ease,color 140ms ease,filter 120ms ease }
  [data-ui-segments]::before { transition:transform 230ms cubic-bezier(.22,.75,.2,1),width 210ms ease }
}
@media (forced-colors:active) {
  [data-ui-button] { outline:1px solid ButtonText }
  [data-ui-segments] [aria-checked=true],[data-ui-button][aria-pressed=true] { border-bottom:2px solid Highlight }
}
