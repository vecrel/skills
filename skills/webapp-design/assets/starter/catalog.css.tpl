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
.monitor-title,.monitor-tools,.only-filter,.metric-line{display:flex;align-items:center;justify-content:space-between;gap:12px}
.monitor-title{margin-bottom:20px}
.monitor-title h1{font-size:25px;letter-spacing:-.035em;margin:0}
.monitor h2{font-size:15px}
.monitor-panel{border:1px solid var(--border-card);border-radius:14px;overflow:hidden;margin-bottom:18px;box-shadow:0 2px 4px #00000005}
.metric-line{display:grid;grid-template-columns:repeat(4,1fr);padding:18px 0;gap:0;border-bottom:1px solid var(--border-divider)}
.metric-line>div{padding:0 22px}
.metric-line>div+div{border-left:1px solid var(--border-divider)}
.monitor .chart-area{padding:16px 22px}
.chart-area .monitor-tools{margin-bottom:14px}
.search-tools{padding:14px 18px;flex-wrap:wrap}
.search-tools label{position:relative;margin-left:auto;max-width:100%;min-width:0}
.search-tools label svg{position:absolute;inset:10px auto auto 10px;color:var(--surface-muted)}
.search-tools label input{padding-left:32px;width:200px}
[data-service]{display:flex;width:100%;padding:0;border:0;background:none;cursor:pointer}
[data-service]:hover [data-ui-caption]{text-decoration:underline}
[data-v-brand] svg{width:28px;height:28px;flex:none}
.env,.version,.sort-note{font-size:12px;color:var(--surface-muted)}
.env{margin-right:auto}
.version{margin:auto 8px 4px}
.sort-note{padding:0 18px 10px}
.inspect p{color:var(--surface-muted);margin:18px 0 26px}
.limit-form,.limit-form label{display:grid;gap:12px;font-size:14px}
.limit-form [role=alert]{color:var(--tone-danger)}
.limit-form button{justify-self:end}
.catalog header a{color:var(--tone-info);text-decoration:none;font-size:13px}
@media(max-width:960px){
 .metric-line>div{padding:0 12px}
}
@media(max-width:650px){
 .metric-line{grid-template-columns:1fr 1fr;row-gap:16px}
 .metric-line>div:nth-child(3){border:0}
 .metric-line b{font-size:21px}
 .monitor .chart-area,.search-tools{padding:12px}
 .monitor-tools{gap:6px;flex-wrap:wrap}
 .search-tools h2{width:100%;margin-bottom:6px}
 .search-tools label{flex:1}
 .search-tools label input{width:100%}
 .catalog header strong{display:none}
 .monitor-title h1{font-size:21px}
 .monitor [data-ui-segments] button{padding:0 8px}
}

[data-v-axis]{min-width:5ch}
.monitor-title h1{font-weight:650}
.monitor [data-v-table] [data-ui-caption]{font-weight:500}
@media(max-width:570px){
 .monitor [data-v-table] :is(th,td){padding-inline:7px}
 .monitor [data-v-table] :is(th,td):first-child{padding-inline-start:12px}
 .monitor [data-v-table] [data-ui-status]{padding:3px 6px;font-size:11px}
 .monitor [data-v-table] [data-ui-caption]{font-size:12px}
 .monitor [data-v-table] button{gap:3px}
 .monitor [data-v-metric]{font-size:12px}
}
@media(max-width:365px){.monitor [data-ui-symbol]{display:none}}
.docs main{max-width:840px}
.docs p{color:var(--surface-muted);line-height:1.75}
.docs h2{overflow-wrap:anywhere}
.docs section{margin-top:16px}
.docs pre{padding:14px;background:var(--surface-ground);border-radius:9px;font:13px/1.6 ui-monospace,monospace;white-space:pre-wrap;overflow-wrap:anywhere}
