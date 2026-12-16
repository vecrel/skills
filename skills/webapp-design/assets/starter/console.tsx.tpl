import {useCallback,useEffect,useState} from 'react'
import {Activity,BookOpen,Boxes,Database,Globe,LayoutDashboard,Moon,Pause,Play,Search,Server,SlidersHorizontal,Sun,Wifi,Zap} from 'lucide-react'
import {Button,IconButton,SegmentedControl} from './surface-controls'
import {Input,SurfaceTheme,Switch} from './fields'
import {StatusBadge,EntityLabel} from './identity'
import {Dialog,Drawer,Popover,Toast} from './overlays'
import {AppShell} from './shell'
import {DataTable,Pagination,type Column,type Sort} from './data-table'
import {Chart,MetricCard,Sparkline} from './charts'

const names=['Edge Gateway','Stream Relay','Event Queue','Object Storage','Primary DB','Auth Service','Media CDN','Search Index','Task Runner','Mail Dispatcher','API Router','Metrics Store','Edge Cache','Image Proxy','File Archive','Audit Pipeline','Task Scheduler','Account Sync']
const sites=['新加坡','东京','法兰克福','香港','伦敦']
const glyphs=[Globe,Wifi,Zap,Boxes,Database,Server]
const items=[{id:'overview',name:'运行概览',icon:<LayoutDashboard/>},{id:'services',name:'服务监控',icon:<Activity/>},{id:'library',name:'组件预览',icon:<Boxes/>},{id:'docs',name:'组件文档',icon:<BookOpen/>}]
const intervals=[{value:'30',label:'30 秒'},{value:'60',label:'1 分钟'},{value:'120',label:'2 分钟'}]
const n=(tick:number,id:number)=>Math.max(1,Math.round(70+13*Math.sin(tick*1.51)+6*Math.cos(tick*.73)+26*Math.sin(tick/6+id*12)+12*Math.cos(tick*.72+id)+16*Math.cos(tick/2.8+id)+48*Math.max(0,Math.sin(tick/15+id*.19))))
function snapshot(tick:number){
  return names.map((name,id)=>({name,id,site:sites[id%sites.length],rate:n(tick,id)*7,ms:n(tick,id+3)+(id===2||id===8?190:0)}))
}
type RecordRow=ReturnType<typeof snapshot>[number]
function sorted(rows:RecordRow[],sort:Sort){
  const key=sort.column==='ms'?'ms':'rate'
  return [...rows].sort((a,b)=>(a[key]-b[key])*(sort.desc?-1:1)||a.id-b.id).map(r=>r.id)
}
const formatter=new Intl.NumberFormat('en-US')
const total=(tick:number)=>snapshot(tick).reduce((s,r)=>s+r.rate,0)
function sample(time:number){return {time:time*1000,value:total(time)}}
const tick=()=>Math.floor(Date.now()/1000)
export function Console({route,navigate}:{route:string;navigate:(r:string)=>void}){
  const [theme,setTheme]=useState<'dark'|'light'>(()=>{try{return sessionStorage.getItem('vecrel.theme')==='dark'?'dark':'light'}catch{return 'light'}})
  useEffect(()=>{try{sessionStorage.setItem('vecrel.theme',theme)}catch{}},[theme])
  const [width,resize]=useState(window.innerWidth)
  useEffect(()=>{
    const size=()=>resize(window.innerWidth)
    window.addEventListener('resize',size)
    return ()=>window.removeEventListener('resize',size)
  },[])
  const [paused,pause]=useState(false)
  const [history,store]=useState(()=>{const t=tick();return Array.from({length:121},(_,i)=>sample(t-120+i))})
  useEffect(()=>{
    if(paused)return
    const update=()=>{const t=tick();store(h=>h.at(-1)!.time>=t*1000?h:[...h.slice(-120),sample(t)])}
    update()
    const timer=setInterval(update,1000)
    return ()=>clearInterval(timer)
  },[paused])
  const now=history.at(-1)!.time/1000
  const rows=snapshot(now)
  const [order,setOrder]=useState(rows.map(r=>r.id))
  const [sort,setSort]=useState<Sort>()
  const [page,setPage]=useState(1)
  useEffect(()=>setPage(1),[route])
  const [query,setQuery]=useState('')
  const [only,setOnly]=useState(false)
  const [range,setRange]=useState('60')
  const [limit,setLimit]=useState(200)
  const [draft,setDraft]=useState('200')
  const [editor,edit]=useState(false)
  const [message,notify]=useState('')
  const dismiss=useCallback(()=>notify(''),[])
  const [selected,select]=useState<number|null>(null)
  const [detail,show]=useState(false)
  const current=selected===null?null:rows[selected]
  const valid=/^[1-9]\d{0,3}$/.test(draft)
  const alerts=rows.filter(r=>r.ms>limit)
  const [ids,filter]=useState<number[]>([])
  const filtered=order.map(id=>rows[id]).filter(r=>(!only||ids.includes(r.id))&&
    (r.name+' '+r.site).toLowerCase().includes(query.trim().toLowerCase()))
  const size=route==='services'?12:6
  const points=history.filter(p=>p.time>=(now-Number(range))*1000)
  const state=(r:RecordRow)=>r.ms>limit?<StatusBadge tone="warning">延迟</StatusBadge>:<StatusBadge tone="success">正常</StatusBadge>
  const columns:Column<RecordRow>[]=[
    {id:'service',title:'服务名称',render:r=>{
      const Icon=glyphs[r.id%glyphs.length]
      return <button type="button" data-service="" onClick={()=>{select(r.id);show(true)}}>
        <EntityLabel compact entity={{name:r.name,icon:<Icon/>,tone:r.id%2?'neutral':'info'}}/></button>
    }},
    {id:'site',title:'区域',width:'14%',render:r=>r.site},
    {id:'rate',title:'请求 / 秒',width:118,right:true,sortable:true,render:r=>formatter.format(r.rate)},
    {id:'ms',title:'延迟',width:108,right:true,sortable:true,render:r=>r.ms+' ms'},
    {id:'history',title:'最近 30 秒',width:145,render:r=><Sparkline label={r.name+' 请求速率'} maxGap={1500} color={r.ms>limit?'var(--tone-warning)':undefined}
      points={points.slice(-30).map(p=>({time:p.time,value:snapshot(p.time/1000)[r.id].rate}))}/>},
    {id:'status',title:'状态',width:100,right:true,render:state},
  ]
  const visible=width<=570?columns.filter(c=>['service','status','ms'].includes(c.id))
    .map(c=>({...c,width:c.id==='status'?78:c.id==='ms'?76:undefined})):
    width<1100?columns.filter(c=>c.id!=='history'&&c.id!=='site'):columns
  const summary=route==='overview'
  return <SurfaceTheme value={theme}><div className="monitor" data-surface-theme={theme}>
    <AppShell items={items} active={route} storageKey="vecrel.demo.rail" onSelect={id=>{setPage(1);navigate(id)}}
      brand={<><svg viewBox="0 0 32 32"><path d="M1 5h8l9 16-4 7z" fill="#8795ff"/><path d="M13 28 24 5h8L20 28Z" fill="#5465ee"/></svg><span>vecrel</span></>}
      foot={<div className="version">Vecrel UI · v0.6</div>}
      actions={<><span className="env">模拟环境</span>
        <IconButton aria-label="切换主题" variant="ghost" onClick={()=>setTheme(theme==='dark'?'light':'dark')}>{theme==='dark'?<Sun/>:<Moon/>}</IconButton>
        <Dialog title="设置延迟阈值" open={editor} onOpenChange={v=>{if(v)setDraft(String(limit));edit(v)}}
          trigger={<Button><SlidersHorizontal/>阈值</Button>}>
          <form className="limit-form" onSubmit={e=>{
            e.preventDefault()
            if(!valid)return
            setLimit(Number(draft));edit(false);setOnly(false);setPage(1);notify('已设置延迟阈值 '+draft+' ms')
          }}>
            <label>超过此值的服务标记为延迟（毫秒）<Input value={draft} inputMode="numeric" aria-invalid={!valid} onChange={e=>setDraft(e.target.value)}/></label>
            {!valid&&<span role="alert">请输入 1 至 9999 之间的整数</span>}
            <Button type="submit" variant="primary" disabled={!valid}>保存设置</Button>
          </form>
        </Dialog></>}>
      <div className="monitor-title"><h1>{summary?'运行概览':'服务监控'}</h1>
        <Button onClick={()=>pause(!paused)}>{paused?<Play/>:<Pause/>}{paused?'恢复更新':'暂停更新'}</Button>
      </div>
      {summary&&<div className="monitor-panel">
        <div className="metric-line">
          <MetricCard label="请求速率" value={formatter.format(total(now))} unit="req/s"/>
          <MetricCard label="平均延迟" value={Math.round(rows.reduce((s,r)=>s+r.ms,0)/rows.length)} unit="ms"/>
          <MetricCard label="正常服务" value={rows.length-alerts.length} unit={'/ '+rows.length}/>
          <MetricCard label="超过阈值" value={alerts.length} unit="项"/>
        </div>
        <div className="chart-area">
          <div className="monitor-tools"><h2>请求趋势</h2>
            <SegmentedControl aria-label="时间范围" options={intervals} value={range} onValueChange={setRange}/>
          </div>
          <Chart points={points} maxGap={1500} label="请求趋势" unit=" req/s"/>
        </div>
      </div>}
      <div className="monitor-panel">
        <div className="monitor-tools search-tools">
          <h2>{summary?'服务状态':'服务列表'}</h2>
          <label><Search/><Input type="search" aria-label="搜索服务" placeholder="服务或区域" value={query} onChange={e=>{setQuery(e.target.value);setPage(1)}}/></label>
          <Popover title="筛选服务" trigger={<Button aria-pressed={only}>筛选{only?' · 1':''}</Button>}>
            <div className="only-filter">仅看超限快照<Switch label="仅看超限快照" checked={only} onCheckedChange={v=>{setOnly(v);filter(alerts.map(r=>r.id));setPage(1)}}/></div>
          </Popover>
        </div>
        {sort&&<div className="sort-note">按点击时的数值排序，更新期间保持行序 <Button variant="ghost" onClick={()=>setOrder(sorted(rows,sort))}>重新排序</Button></div>}
        <DataTable label="服务状态" rows={filtered.slice((page-1)*size,page*size)} columns={visible}
          minWidth={width<=570?0:width<1100?530:790} rowKey={r=>String(r.id)} sort={sort} onSort={s=>{setSort(s);setOrder(sorted(rows,s));setPage(1)}}/>
        <Pagination page={page} total={filtered.length} size={size} onPage={setPage}/>
      </div>
    </AppShell>
    <Drawer title={current?.name??'服务详情'} open={detail} onOpenChange={show}>
      {current&&<div className="inspect">{state(current)}
        <p>{current.name}</p><p>{current.site} · {current.ms} ms · {current.rate} req/s</p>
        <Chart label="服务请求趋势" maxGap={1500} unit=" req/s" points={points.map(p=>({time:p.time,value:snapshot(p.time/1000)[current.id].rate}))}/>
      </div>}
    </Drawer>
    <Toast message={message} onDismiss={dismiss}/>
  </div></SurfaceTheme>
}
