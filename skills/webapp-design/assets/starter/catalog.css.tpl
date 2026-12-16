* { box-sizing:border-box }
body,h1,h2 { margin:0 }
button { font:inherit }
svg { width:16px; height:16px; flex:none }
.catalog {
  font:14px/1.5 -apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC",sans-serif;
  color:var(--surface-ink); background:var(--surface-ground); min-height:100vh; padding-bottom:44px;
}
header { background:var(--surface-panel); border-bottom:1px solid var(--border-panel) }
header > div,main { max-width:1024px; width:92%; margin:auto }
header .line { height:68px }
.line,strong,.badges,.stage { display:flex; align-items:center; gap:10px; flex-wrap:wrap }
.line { justify-content:space-between }
strong { letter-spacing:-1px; font-size:22px; gap:8px }
strong svg { width:30px; height:30px }
header button svg { vertical-align:-3px; margin-right:6px; width:14px; height:14px }
h1 { font-size:clamp(29px,4vw,40px); letter-spacing:-.045em; line-height:1.2; margin:44px 0 26px }
h2 { font-size:16px; font-weight:600 }
small,footer,.palette>div { color:var(--surface-muted); font:12px/1.6 ui-monospace,Menlo,monospace; letter-spacing:0 }
small { margin-left:6px }
section { padding:22px; border-radius:16px; background:var(--surface-panel); border:1px solid var(--border-panel); box-shadow:0 2px 4px #12122005; min-width:0 }
.board,.samples { display:grid; gap:18px; min-width:0 }
.board { grid-template-columns:1.2fr 1fr }
.services { display:flex; flex-direction:column }
.rows { margin:14px 0; flex:1; min-height:268px }
.row { display:grid; grid-template-columns:minmax(0,1fr) auto auto; align-items:center; gap:14px; min-height:67px }
.row+.row,footer { border-top:1px solid var(--border-divider) }
footer { font-size:11px; padding-top:13px }
.row [aria-pressed=true] svg { color:var(--tone-info) }
.stage {
  margin:16px 0; min-height:110px; border-radius:10px; justify-content:center;
  background:radial-gradient(var(--border-control) .8px, transparent 1px) center/12px 12px var(--surface-ground);
}
.stage button:first-child { min-width:100px }
.badges { margin-top:20px; gap:8px }
.palette { margin-top:18px }
.palette>div { display:grid; grid-template-columns:repeat(8,1fr); gap:12px; margin-top:20px }
i { display:block; height:52px; margin-bottom:7px; border-radius:8px; box-shadow:inset 0 0 0 1px #72728020 }
@media (max-width:880px) {
  .board { grid-template-columns:1fr }
  .palette>div { grid-template-columns:repeat(4,1fr) }
  h1 { margin:26px 0 18px }
}
@media (max-width:520px) {
  section { padding:15px }
  .row { gap:6px }
  .palette>div { gap:6px; font-size:11px }
  strong { gap:4px; font-size:19px }
  strong svg { width:23px }
}
@media (prefers-reduced-motion:no-preference) {
  .catalog,header,section,i { transition:background-color .18s ease,color .18s ease,border-color .18s ease }
  .rows { animation:show .2s ease-out }
  [aria-busy=true] svg { animation:spin .8s linear infinite }
  @keyframes show { from { opacity:.45; transform:translateY(3px) } }
  @keyframes spin { to { transform:rotate(1turn) } }
}
.report {margin-bottom:18px}
.report form {display:grid;grid-template-columns:2fr 1fr 1fr auto;gap:20px;margin:16px 0}
.report form>*,.report output {color:var(--surface-muted);font-size:13px;min-width:0}
.report form>* {display:grid;gap:6px;grid-template-rows:20px 35px;align-items:center}
.report [data-ui-icon] {height:20px;min-height:20px;width:20px;color:var(--surface-muted)}
.report output {display:block;overflow-wrap:anywhere;font-variant-numeric:tabular-nums}
@media(max-width:740px){.report form{grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:14px}.report form label{grid-column:1/-1}.report form>div:last-child{display:flex;grid-column:1/-1;justify-content:space-between}}
body{font:14px/1.5 -apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC",sans-serif;color:var(--surface-ink)}
.search-tools{padding:14px 18px;flex-wrap:wrap}
.search-tools label{position:relative;margin-left:auto;max-width:100%;min-width:0}
.search-tools label svg{position:absolute;inset:10px auto auto 10px;color:var(--surface-muted)}
.search-tools label input{padding-left:32px;width:200px}
[data-service]{display:flex;width:100%;padding:0;border:0;background:none;cursor:pointer}
[data-service]:hover [data-ui-caption]{text-decoration:underline}
[data-v-brand] svg{width:28px;height:28px;flex:none}
.sort-note{font-size:12px;color:var(--surface-muted)}
.env{margin-right:auto}
.version{margin:auto 8px 4px}
.sort-note{padding:0 18px 10px}
.inspect p{color:var(--surface-muted);margin:18px 0 26px}
.limit-form,.limit-form label{display:grid;gap:12px;font-size:14px}
.limit-form [role=alert]{color:var(--tone-danger)}
.limit-form button{justify-self:end}
.catalog header a{color:var(--tone-info);text-decoration:none;font-size:13px}
.docs main{max-width:840px}
.docs p{color:var(--surface-muted);line-height:1.75}
.docs h2{overflow-wrap:anywhere}
.docs section{margin-top:16px}
.docs pre{padding:14px;background:var(--surface-ground);border-radius:9px;font:13px/1.6 ui-monospace,monospace;white-space:pre-wrap;overflow-wrap:anywhere}
body,.catalog{font:440 13px/1.5 Geist,"PingFang SC","Noto Sans SC",system-ui,sans-serif;font-variant-numeric:tabular-nums;-webkit-font-smoothing:antialiased}
button,input{font-family:inherit}
svg.lucide{stroke-width:1.8}
[data-surface-theme=dark]{--blue:#96a4ff;--gold:#ffb361;--green:#3ad49c;--node:#1c1b24;--dot:#474750;--mid:#ceccd9;--surface-raised:linear-gradient(#292832,#22212a);--surface-edge:var(--shadow-control);--tone-info:var(--blue);--surface-muted:#a19fac}
[data-surface-theme=light]{--blue:#4455d9;--gold:#b45009;--green:#088454;--node:#fff;--dot:#d7d7e5;--mid:#3e3d49;--surface-ink:#14131e;--surface-muted:#666574;--surface-raised:linear-gradient(#fff,#f9f9fc);--surface-edge:inset 0 0 0 var(--hairline) var(--border-control),var(--shadow-control)}
.monitor{background:var(--surface-ground)}
.monitor button{color:inherit}
.monitor [data-surface=primary]{color:#fff}
[data-v-brand] em{font-size:13px;font-weight:510;color:var(--mid);font-style:normal;letter-spacing:0}
[data-v-brand] em:before{content:'/';color:var(--surface-muted);margin:0 12px 0 4px;opacity:.65}
.pixel-field{position:absolute;inset:0 0 auto auto;width:480px;opacity:.82;display:grid;grid-template-columns:repeat(60,6px);gap:2px;mask-image:linear-gradient(90deg,transparent,#000 66%);z-index:-1;pointer-events:none}
.pixel-field i{height:6px;border-radius:0;background:#886dea;margin:0}
.pixel-field i:nth-child(3n){background:#4996ff}
[data-surface-theme=light] .pixel-field{opacity:.46}
.omni,.env,.cluster-box button,.cluster-box>div,.monitor-title,.monitor-tools,.only-filter,.endpoints>*,.rank-box >button,.metric-line label,.summary-stats{display:flex;align-items:center}
.omni,.env{height:32px;gap:8px;background:var(--surface-sunken);border:1px solid var(--border-control);border-radius:8px;color:var(--surface-muted);padding:0 10px}
.omni{width:100%;cursor:pointer}
.omni kbd{display:flex;align-items:center;gap:3px;margin-left:auto;border-radius:4px;padding:2px 5px;background:var(--surface-selected);font-size:11px}
.omni kbd svg{width:13px;height:13px}
.env{background:var(--surface-raised);box-shadow:var(--surface-edge);border:0;color:var(--surface-ink);font-size:12px}
.env time,.cluster-box small{font:11px "Geist Mono",monospace;color:var(--surface-muted)}
.env i,.router b i{display:inline-block;width:7px;height:7px;border-radius:50%;background:var(--green);box-shadow:0 0 0 3px color-mix(in srgb,var(--green) 12%,transparent);margin:0}
.env[data-paused=true] i{background:var(--gold)}
.cluster-box{margin:auto 4px 2px;background:var(--surface-card);border:1px solid var(--border-card);border-radius:12px;padding:11px 12px;font-size:12px}
.cluster-box button{width:100%;padding:0 0 11px;gap:9px;font-weight:560;text-align:left;cursor:pointer;border:0;background:none;border-bottom:1px solid var(--border-divider)}
.cluster-box button span{display:grid;place-items:center;width:32px;height:32px;border-radius:9px;color:var(--blue);background:color-mix(in srgb,currentColor 12%,transparent)}
.cluster-box button>svg{margin-left:auto;color:var(--surface-muted)}
.cluster-box small{display:block;margin:3px 0 0;font-size:10px}
.cluster-box>div{gap:6px;color:var(--mid);margin-top:10px}
.cluster-box>div:last-child{color:var(--surface-muted);font-size:11px}
.cluster-box>div svg{height:13px;width:13px}
.cluster-box b{margin-left:auto;font-weight:500}
.cluster-box>i,.share{height:4px;background:var(--border-control);border-radius:6px;margin:6px 0 0;overflow:hidden}
.cluster-box>i b,.share i{display:block;height:100%;background:var(--blue);margin:0;border-radius:0}
.cluster-box>i:first-of-type b{background:var(--green)}
.monitor-title{height:48px;border-bottom:1px solid var(--border-divider);padding:0 16px 0 20px;margin:0 -20px 18px;justify-content:space-between}
.monitor-title h1{font-size:13px;font-weight:500;letter-spacing:0;margin:0}
.monitor-panel,.metric-line{border-radius:11px;background:var(--surface-card);border:1px solid var(--border-card);margin-bottom:16px;overflow:hidden;min-width:0}
.monitor-panel h2{font-size:14px;font-weight:560}
.monitor-tools{min-height:52px;padding:9px 18px;justify-content:space-between;gap:8px}
.metric-line{display:grid;grid-template-columns:repeat(4,1fr);padding:14px 0;font-size:12px;color:var(--surface-muted)}
.metric-line>div{padding:0 20px;position:relative;min-width:0}
.metric-line>div+div{border-left:1px solid var(--border-control)}
.metric-line label{color:var(--mid);gap:8px;font-size:13px}
.metric-line label svg{color:var(--blue);width:15px;height:15px}
.metric-line>div:nth-child(2) svg{color:var(--gold)}
.metric-line>div:last-child svg{color:var(--green)}
.metric-line b{display:inline-block;margin:4px 2px 0 0;font-size:26px;font-weight:515;letter-spacing:-.035em;color:var(--surface-ink)}
.metric-line small{display:block;margin:2px 0 0;color:var(--surface-muted);font-family:inherit}
.metric-line [data-v-plot],.metric-line .share{position:absolute;right:16px;top:52%;transform:translateY(-50%);width:min(31%,85px);margin:0}
.share{display:block;background:var(--gold);height:5px}
.topology .monitor-tools span{color:var(--surface-muted);margin-left:auto;margin-right:8px;font-size:12px}
.paths{display:flex;position:relative;height:280px;margin:0 18px 12px;align-items:center;justify-content:space-between;isolation:isolate}
.paths:before{content:'';position:absolute;inset:0;z-index:-2;background:radial-gradient(var(--dot) .7px,transparent .8px) center/15px 15px;mask-image:radial-gradient(ellipse at center,#000 10%,transparent 84%)}
.flow-paths{position:absolute;inset:0;width:100%;height:100%;z-index:-1}
.endpoints{width:27%;display:grid;gap:9px}
.endpoints>*{height:51px;padding:0 11px;gap:10px;width:100%;border-radius:9px;border:1px solid var(--border-card);background:var(--node);box-shadow:0 1px 3px #0002;text-align:left;font-weight:520}
.endpoints button{border-left-width:3px;cursor:pointer}
.endpoints button:hover,.endpoints button[aria-pressed=true]{background:var(--surface-selected)}
.endpoints small{margin:0;display:block;font:440 11.5px/1.45 Geist,sans-serif;color:var(--surface-muted)}
.endpoints>*>div:last-child{margin-left:auto;text-align:right;color:var(--blue);font-size:12px}
.endpoints>*>div:last-child small{color:var(--gold)}
.endpoints i,.rank-box>button>i:first-of-type{margin:0;display:grid;place-items:center;width:30px;height:30px;border-radius:8px;border:1px solid color-mix(in srgb,currentColor 24%,transparent);background:color-mix(in srgb,currentColor 9%,transparent);color:var(--blue)}
.regions{gap:21px}
.router{text-align:center;display:grid;justify-items:center;gap:4px}
.machine{width:144px;height:98px;filter:drop-shadow(0 6px 5px #0002)}
.router b{font-size:14px;font-weight:550}
.router b i{margin-right:8px}
.router small{font-family:"Geist Mono",monospace;color:var(--surface-muted)}
.topology[data-expanded=true]{position:fixed;inset:12px;z-index:100;margin:0;display:grid;grid-template-rows:52px 1fr;align-items:center;box-shadow:0 0 0 100vmax #0009}
.duo{display:grid;grid-template-columns:1.55fr 1fr;gap:16px}
.chart-area [data-v-plot]{margin:14px 18px}
.chart-area [data-v-axis]{min-width:4ch}
.legend{font-size:12px;color:var(--blue);margin:3px 18px}
.legend:before{content:'';display:inline-block;vertical-align:middle;width:13px;height:4px;border-radius:3px;background:currentColor;margin-right:6px}
.summary-stats{justify-content:space-between;text-align:right;border-top:1px solid var(--border-divider);padding:10px 18px;color:var(--surface-muted);font-size:11px}
.summary-stats b{display:block;color:var(--mid);margin-top:4px;font-size:12px;font-weight:460}
.rank-box >button{width:100%;padding:0 18px;background:none;gap:8px;height:49px;border:none;cursor:pointer;font-size:12px}
.rank-box >button:hover{background:var(--surface-hover)}
.rank-box >button b{font-weight:500;text-overflow:ellipsis;overflow:hidden;white-space:nowrap}
.rank-box >button>span:first-child{color:var(--surface-muted);font-size:11px}
.rank-box >button>i:first-of-type{width:24px;height:24px;border-radius:6px}
.rank-box .share{margin:0 0 0 auto;width:22%;background:var(--border-control)}
.rank-box >button span:last-child{width:66px;text-align:right}
.results{display:grid;max-height:55dvh;overflow:auto;gap:4px}
.results input{position:sticky;top:0;z-index:1}
.results button{justify-content:flex-start}
.only-filter{justify-content:space-between}
@media(prefers-reduced-motion:no-preference){
 .travel{animation:stream 3.6s linear infinite}
 .pixel-field i{animation:glimmer 4s ease infinite alternate}
 .paths[data-paused=true] .travel,.monitor:has(.env[data-paused=true]) .pixel-field i{animation-play-state:paused}
 @keyframes stream{to{stroke-dashoffset:-500}}
 @keyframes glimmer{to{opacity:.32}}
}
@media(max-width:1200px){
 .metric-line [data-v-plot],.metric-line .share{width:23%;right:9px}
 .duo{grid-template-columns:1.25fr 1fr}
 .endpoints{width:30%}
}
@media(max-width:1060px){
 .metric-line [data-v-plot],.metric-line .share,[data-v-brand] em,.env time{display:none}
 .duo{grid-template-columns:1fr;gap:0}
 .metric-line>div{padding:0 12px}
 .endpoints>*{padding:0 6px;gap:5px;font-size:12px}
 .endpoints i{width:23px;height:23px}
}
@media(max-width:800px){
 .monitor-title{margin:0 -12px 12px;padding:0 12px}
 .omni{padding:6px;border:0;background:transparent}
 .omni span,.omni kbd,.pixel-field,.env{display:none}
 .metric-line{grid-template-columns:repeat(2,1fr);row-gap:14px}
 .metric-line>div:nth-child(3){border:0}
 .metric-line b{font-size:22px}
 .metric-line label{font-size:12px}
 .metric-line small{font-size:10px}
 .monitor-tools{flex-wrap:wrap;padding:10px 12px}
 .monitor [data-ui-segments] button{padding:0 8px}
 .search-tools h2{width:100%}
 .search-tools label{flex:1}
 .search-tools label input{width:100%}
}
@media(max-width:680px){
 .paths{height:auto;flex-direction:column;gap:14px;margin:0 10px 15px}
 .flow-paths{display:none}
 .router{position:relative}
 .router:before{content:'';position:absolute;inset:-14px 50%;width:2px;background:linear-gradient(var(--blue),transparent 35%,transparent 80%,var(--blue));z-index:-1}
 .machine{width:100px;height:68px}
 .router small{display:none}
 .endpoints{width:100%;grid-template-columns:1fr 1fr;gap:6px}
 .regions{grid-template-columns:1fr 1fr 1fr}
 .endpoints>*{padding:5px 6px;height:auto;min-height:48px;font-size:11px;flex-wrap:wrap;gap:4px}
 .endpoints small,.regions i{display:none}
 .endpoints>*>div:last-child{font-size:10px}
 .topology[data-expanded=true]{overflow:auto}
 .rank-box .share{width:15%}
 .rank-box >button{padding-inline:10px}
}
@font-face{font-family:Geist;font-weight:100 900;src:url('./fonts/geist.woff2') format('woff2')}
@font-face{font-family:"Geist Mono";font-weight:100 900;src:url('./fonts/geist-mono.woff2') format('woff2')}
@font-face{font-family:"Noto Sans SC";font-weight:100 900;src:url('./fonts/noto.woff2') format('woff2')}
.rank-box .share>i:first-of-type{display:block;border:0;background:var(--blue);height:100%;border-radius:0}
.rank-box>button:hover{background:var(--surface-hover)}
.rank-box>button>i{flex:none}
.monitor [data-v-brand] svg{width:23px;height:23px}
.metric-line small{font:440 11.5px/1.5 Geist,"PingFang SC","Noto Sans SC",sans-serif}
.monitor [data-v-table] th{background:var(--node)}
.monitor .env time{font-family:"Geist Mono",monospace}
.monitor [data-v-table] td{height:42px}
.monitor [data-v-table] td:last-child{overflow:visible}
[data-v-shell] .search-tools{gap:12px}
[data-v-group]{margin-top:20px}
[data-v-actions] .env{white-space:nowrap}
@media(max-width:570px){
 .monitor [data-v-table] :is(th,td){padding-inline:7px}
 .monitor [data-v-table] :is(th,td):first-child{padding-inline-start:12px}
 .monitor [data-v-table] [data-ui-status]{padding:3px 6px;font-size:11px}
 .monitor [data-v-table] [data-ui-caption]{font-size:12px}
 .monitor [data-v-table] button{gap:3px}
 .metric-line small{font-size:10px}
 .regions>div{justify-content:center}
 .regions>div>div:last-child{margin:0}
}
@media(max-width:365px){.monitor [data-ui-symbol]{display:none}.rank-box>button{gap:5px;padding:0 9px}}
