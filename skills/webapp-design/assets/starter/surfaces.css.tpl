/* Semantic surfaces. Set data-surface-theme on a nested theme or portal root. */
:root, .light, [data-surface-theme="light"] {
  --surface-ink: #182235;
  --surface-muted: #505e74;
  --surface-focus: #1d60ef;
  --surface-ground: #f4f4f8;
  --surface-panel: #fff;
  --surface-card: #fff;
  --border-panel: #e2e2ea;
  --border-card: #e3e3ea;
  --border-divider: #ececf2;
  --border-control: #dcdce4;
  --surface-sunken: #ededf2;
  --surface-selected: #fff;
  --shadow-inset: inset 0 1px 2px #14131e0a, 0 0 0 var(--hairline) #dad9e2;
  --shadow-control: inset 0 1px 0 #fff, 0 1px 2px #14131e24;
  --shadow-primary: inset 0 1px 0 rgb(255 255 255 / .14), 0 2px 5px rgb(20 19 30 / .23);
  --hairline: 1px;
  --surface-hover: #173b7910;
  --surface-inset: #edf1f7;
  --surface-inset-shadow: inset 0 1px 2px #162c5010, inset 0 0 0 1px #22386010;
  --surface-raised: linear-gradient(180deg,#fff 4%,#fafcff 55%,#f1f5fb);
  --surface-edge: inset 0 1px 0 #fff,0 0 0 1px #152f5326,0 1px 2px #1d35571a,0 2px 4px #1d355709;
  --surface-pressed: inset 0 1px 3px #17285026,inset 0 0 0 1px #15345e20;
  --surface-float: 0 0 0 1px #17285012,0 4px 10px #1728500a,0 14px 38px #1728501c;
  --surface-primary: linear-gradient(#5163e0,#4455d9);
  --surface-destructive: linear-gradient(#ca343d,#ab1628);
  --surface-accent-edge: inset 0 1px 0 #ffffff42,inset 0 -1px 1px #0002,0 0 0 1px #0002,0 2px 3px #06134422;
}
.dark, [data-surface-theme="dark"] {
  --surface-ink: #ededed;
  --surface-muted: #a1a0af;
  --surface-focus: #84b5ff;
  --surface-ground: #0e0d13;
  --surface-panel: #16151b;
  --surface-card: #19181f;
  --border-panel: #2a2932;
  --border-card: #2d2c35;
  --border-divider: #23222a;
  --border-control: #36353f;
  --surface-sunken: #121117;
  --surface-selected: #23222a;
  --shadow-inset: inset 0 1px 2px #0004, 0 0 0 var(--hairline) #27262e;
  --shadow-control: inset 0 1px 0 #ffffff0d, 0 1px 2px #0008;
  --shadow-primary: inset 0 1px 0 rgb(255 255 255 / .14), 0 2px 5px rgb(0 0 0 / .4);
  --surface-hover: #ffffff0f;
  --surface-inset: #19191c;
  --surface-inset-shadow: inset 0 1px 2px #0003,inset 0 0 0 1px #ffffff0e;
  --surface-raised: linear-gradient(180deg,#303033,#27272a 60%,#242427);
  --surface-edge: inset 0 1px 0 #ffffff20,inset 0 0 0 1px #ffffff0e,0 1px 2px #0006,0 0 0 1px #08080980;
  --surface-pressed: inset 0 2px 4px #0006,inset 0 0 0 1px #ffffff0b;
  --surface-float: inset 0 1px 0 #ffffff12,0 0 0 1px #0004,0 14px 42px #0007;
  --surface-primary: linear-gradient(#5566e3,#4455d9);
  --surface-destructive: linear-gradient(#ce3546,#b1192b);
  --surface-accent-edge: inset 0 1px 0 #ffffff45,inset 0 -1px 1px #0002,0 0 0 1px #0005,0 2px 4px #0003;
}
@media (min-resolution: 2dppx) {
  :root, .light, .dark, [data-surface-theme] { --hairline: .5px }
}
[data-surface="raised"] { background:var(--surface-raised); box-shadow:var(--surface-edge); color:var(--surface-ink) }
[data-surface="inset"] { background:var(--surface-inset); box-shadow:var(--surface-inset-shadow); color:var(--surface-muted) }
[data-surface="flat"] { background:transparent; box-shadow:none }
[data-surface="floating"] { background:var(--surface-panel); box-shadow:var(--surface-float); color:var(--surface-ink) }
[data-surface="ghost"] { background:transparent; box-shadow:none; color:var(--surface-ink) }
[data-surface="primary"] { background:var(--surface-primary); color:white; box-shadow:var(--shadow-primary) }
[data-surface="destructive"] { background:var(--surface-destructive); color:white; box-shadow:var(--surface-accent-edge) }
[data-ui-button] {
  box-sizing:border-box; display:inline-flex; justify-content:center; align-items:center; gap:7px;
  border:0; min-height:32px; border-radius:8px; padding:0 12px; vertical-align:middle;
  font-size:13px; font-weight:500; line-height:1.4; cursor:pointer;
}
[data-ui-icon] { width:32px; padding:0; flex:none }
[data-ui-segments] {
  background:var(--surface-sunken); box-shadow:var(--shadow-inset);
  display:inline-flex; align-items:stretch; isolation:isolate; position:relative;
  padding:2px; border-radius:8px; max-width:100%; vertical-align:middle;
}
[data-ui-segments]::before {
  content:""; position:absolute; top:2px; bottom:2px; left:0; z-index:-1; pointer-events:none;
  transform:translateX(var(--segment-x,0)); width:var(--segment-width,0); border-radius:6px;
  background:var(--surface-selected); box-shadow:var(--shadow-control);
}
[data-ui-segments] button {
  font:inherit; font-size:12px; font-weight:500; color:inherit; background:transparent; border:0;
  min-height:26px; padding:0 12px; cursor:pointer; border-radius:6px;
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
  [data-ui-button] { transition:background-color 150ms ease,box-shadow 150ms ease,color 150ms ease,filter 150ms ease,transform 150ms ease }
  [data-ui-button]:enabled:active { transform:scale(.98) }
  [data-ui-segments]::before { transition:transform 230ms cubic-bezier(.22,.75,.2,1),width 210ms ease }
}
@media (forced-colors:active) {
  [data-ui-button] { outline:1px solid ButtonText }
  [data-ui-segments] [aria-checked=true],[data-ui-button][aria-pressed=true] { border-bottom:2px solid Highlight }
}

/* Shared by status text and decorative identity marks. */
:root, .light, [data-surface-theme="light"] {
  --tone-info:#3f50c9; --tone-success:#087452; --tone-warning:#914b00; --tone-danger:#bb243a;
}
.dark, [data-surface-theme="dark"] {
  --tone-info:#aab6ff; --tone-success:#52dfab; --tone-warning:#ffbf67; --tone-danger:#ff8796;
}
:is([data-ui-status],[data-ui-entity])[data-tone="neutral"] { --ui-tone:var(--surface-muted) }
:is([data-ui-status],[data-ui-entity])[data-tone="info"] { --ui-tone:var(--tone-info) }
:is([data-ui-status],[data-ui-entity])[data-tone="success"] { --ui-tone:var(--tone-success) }
:is([data-ui-status],[data-ui-entity])[data-tone="warning"] { --ui-tone:var(--tone-warning) }
:is([data-ui-status],[data-ui-entity])[data-tone="danger"] { --ui-tone:var(--tone-danger) }
[data-ui-status], [data-ui-symbol] {
  display:inline-flex; align-items:center; justify-content:center; vertical-align:middle;
  color:var(--ui-tone); background:color-mix(in srgb, currentColor 9%, transparent);
  box-shadow:inset 0 0 0 1px color-mix(in srgb, currentColor 12%, transparent);
}
[data-ui-status] {
  gap:6px; padding:3px 8px; border-radius:6px; font-size:12px; font-weight:500;
  line-height:16px; white-space:nowrap;
}
[data-ui-status]::before { content:""; width:6px; height:6px; background:currentColor; border-radius:50% }
[data-ui-entity] {
  display:inline-flex; vertical-align:middle; align-items:center; text-align:start;
  gap:10px; min-width:0; max-width:100%; color:var(--surface-ink);
}
[data-ui-symbol] { flex:none; width:34px; height:34px; border-radius:10px }
[data-ui-caption] { min-width:0; line-height:1.5; font-size:14px; font-weight:550 }
[data-ui-caption] > span { display:block; overflow:hidden; white-space:nowrap; text-overflow:ellipsis }
[data-ui-caption] > span + span { color:var(--surface-muted); font-size:12px; font-weight:400 }
[data-ui-entity][data-compact=true] { gap:7px }
[data-compact=true] > [data-ui-symbol] { width:26px; height:26px; border-radius:7px }
[data-compact=true] > [data-ui-caption] { display:flex; align-items:baseline; gap:6px; font-size:13px }
[data-compact=true] > [data-ui-caption] > :first-child { flex-shrink:0; max-width:100% }
@media (forced-colors:active) {
  [data-ui-status], [data-ui-symbol] { outline:1px solid CanvasText }
}

[data-v-field], [data-v-switch], [data-v-popup], [data-v-popup] button {box-sizing:border-box;font:inherit;font-size:13px;color:var(--surface-ink)}
[data-v-field] {
  display:inline-flex; align-items:center; gap:8px; min-width:0; max-width:100%; height:35px;
  padding:0 11px; background:var(--surface-card); border:1px solid var(--border-control);
  box-shadow:0 1px 2px #0b153310; border-radius:8px; font-variant-numeric:tabular-nums;
}
button[data-v-field] {justify-content:space-between;cursor:pointer}
[data-v-field] svg,[data-v-popup] svg {display:block;color:var(--surface-muted)}
[data-v-field] > :first-child {overflow:hidden;white-space:nowrap;text-overflow:ellipsis}
[data-v-field]::placeholder {color:var(--surface-muted)}
[data-v-field][aria-invalid=true] {border-color:var(--tone-danger)}
[data-v-field]:focus-visible,[data-v-switch]:focus-visible,[data-v-popup] button:focus-visible {
  outline:2px solid var(--surface-focus);outline-offset:2px
}
[data-v-field]:disabled,[data-v-switch][data-disabled],[data-v-item][data-disabled],[data-v-popup] button:disabled {opacity:.5;cursor:default}
[data-v-switch] {
  display:inline-flex;align-items:center;vertical-align:middle;flex:none;width:36px;height:21px;border:0;
  padding:3px;border-radius:20px;background:var(--surface-muted);cursor:pointer
}
[data-v-switch][data-checked] {background:#4859dc}
[data-v-thumb] {width:15px;height:15px;border-radius:100%;background:white;box-shadow:0 1px 3px #0003}
[data-v-switch][data-checked] [data-v-thumb] {transform:translateX(15px)}
[data-v-switch]:dir(rtl)[data-checked] [data-v-thumb] {transform:translateX(-15px)}
[data-v-layer] {z-index:1000}
[data-v-popup] {
  padding:5px; border-radius:11px;max-width:min(var(--available-width),calc(100vw - 20px));
  max-height:var(--available-height);overflow:auto;overscroll-behavior:contain;
  transform-origin:var(--transform-origin); outline:none;
}
[data-v-popup="tip"] {padding:7px 10px;font-size:12px;max-width:min(260px,calc(100vw - 24px));overflow-wrap:anywhere}
[data-v-popup="select"] {min-width:min(var(--anchor-width),var(--available-width))}
[data-v-item] {display:flex;align-items:center;justify-content:space-between;padding:7px 10px;gap:16px;cursor:pointer;outline:none;border-radius:6px;overflow-wrap:anywhere}
[data-v-item][data-highlighted], [data-v-popup] button:enabled:hover {background:var(--surface-hover)}
[data-v-item][data-selected] {color:var(--tone-info)}
[data-v-popup="date"] {padding:12px;width:284px;font-variant-numeric:tabular-nums}
[data-v-paging] {display:flex;justify-content:space-between;align-items:center;font-weight:600;margin-bottom:6px}
[data-v-grid] {display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:3px}
[data-v-grid=day] {grid-template-columns:repeat(7,minmax(0,1fr))}
[data-v-grid] span {text-align:center;color:var(--surface-muted);font-size:12px;padding:4px 0}
[data-v-popup] button {display:grid;place-items:center;min-width:0;height:33px;border:0;border-radius:7px;cursor:pointer;background:none;padding:0}
[data-v-paging] button {width:33px}
[data-v-grid] button[aria-pressed=true]:enabled {background:var(--surface-primary);color:white}
@media (prefers-reduced-motion:no-preference) {
  [data-v-thumb] {transition:transform .18s cubic-bezier(.22,1,.36,1)}
  [data-v-field],[data-v-switch] {transition:background-color .16s,border-color .16s}
  [data-v-popup] {transition:opacity .16s,transform .18s cubic-bezier(.22,1,.36,1)}
  [data-v-popup]:is([data-starting-style],[data-ending-style]) {opacity:0;transform:translateY(-3px) scale(.97)}
  [data-v-grid] {animation:v-show .18s ease-out}
  @keyframes v-show {from {opacity:.5;transform:translateY(3px)}}
}
@media(forced-colors:active) {
  [data-v-popup],[data-v-switch] {outline:1px solid CanvasText}
  [data-v-thumb] {background:ButtonText}
  [data-v-switch][data-checked] [data-v-thumb] {background:Highlight}
  [data-v-grid] [aria-pressed=true], [data-v-item][data-highlighted] {outline:1px solid Highlight}
}
