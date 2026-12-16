import {useCallback,useEffect,useState} from 'react'
import {Activity,BookOpen,Boxes,Network,Clock3,ArrowUpRight,ArrowDownLeft,Layers,ChartNoAxesColumn,Cpu,Command,MemoryStick,Cable,Maximize,Minimize,LayoutGrid,TriangleAlert,ChevronRight,Database,Globe,LayoutDashboard,Moon,Pause,Play,Search,Server,SlidersHorizontal,Sun,Wifi,Zap} from 'lucide-react'
import {Button,IconButton,SegmentedControl} from './surface-controls'
import {Input,SurfaceTheme,Switch} from './fields'
import {StatusBadge,EntityLabel} from './identity'
import {Dialog,Drawer,Popover,Toast} from './overlays'
import {AppShell} from './shell'
import {DataTable,Pagination,type Column,type Sort} from './data-table'
import {Chart,Sparkline} from './charts'

const names=['Edge Gateway','Stream Relay','Event Queue','Object Storage','Primary DB','Auth Service','Media CDN','Search Index','Task Runner','Mail Dispatcher','API Router','Metrics Store','Edge Cache','Image Proxy','File Archive','Audit Pipeline','Task Scheduler','Account Sync']
const sites=['新加坡','法兰克福','硅谷','香港','伦敦','纽约']
const glyphs=[Globe,Wifi,Zap,Boxes,Database,Server]
const items=[{id:'overview',name:'运行概览',group:'监控',icon:<LayoutDashboard/>},{id:'services',name:'服务监控',icon:<Activity/>},{id:'library',name:'组件预览',group:'设计系统',icon:<Boxes/>},{id:'docs',name:'组件文档',icon:<BookOpen/>}]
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
  const [theme,setTheme]=useState<'dark'|'light'>(()=>{try{return sessionStorage.getItem('vecrel.theme')==='light'?'light':'dark'}catch{return 'dark'}})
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
  const [finding,find]=useState(false)
  const [term,search]=useState('')
  const [rank,rankBy]=useState('rate')
  const [full,expand]=useState(false)
  const [group,setGroup]=useState<number|null>(null)
  useEffect(()=>{
    const key=(e:KeyboardEvent)=>{
      if(e.key==='Escape')expand(false)
      if((e.metaKey||e.ctrlKey)&&e.key.toLowerCase()==='k'){
        e.preventDefault()
        if(!document.querySelector('[role="dialog"]'))find(true)
      }
    }
    document.addEventListener('keydown',key)
    return ()=>document.removeEventListener('keydown',key)
  },[])
  const details=(id:number)=>{select(id);show(true)}
  const routes=[...items.slice(0,2).map(item=>item.id==='services'?{...item,count:rows.length}:item),
    {id:'topology',name:'实时拓扑',icon:<Network/>},{id:'trend',name:'流量趋势',icon:<ChartNoAxesColumn/>},
    {id:'alerts',name:'超限服务',icon:<TriangleAlert/>,count:alerts.length},...items.slice(2)]
  const go=(id:string)=>{
    find(false)
    if(id==='alerts'){setQuery('');setOnly(true);filter(alerts.map(r=>r.id));setPage(1);navigate('services');return}
    if(id==='trend'||id==='topology'){
      navigate('overview')
      setTimeout(()=>document.getElementById(id)?.scrollIntoView({block:'center'}),100)
      return
    }
    navigate(id)
  }
  const matches=(text:string)=>text.toLowerCase().includes(term.trim().toLowerCase())
  const avg=(r:RecordRow[])=>Math.round(r.reduce((a,b)=>a+b.ms,0)/r.length)
  const sum=(r:RecordRow[])=>r.reduce((a,b)=>a+b.rate,0)
  const [rankLock,lock]=useState<number[]|null>(null)
  const ranking=rankLock?rankLock.map(id=>rows[id]):[...rows].sort((a,b)=>rank==='rate'?b.rate-a.rate:b.ms-a.ms).slice(0,5)
  const groups=['边缘服务','消息处理','存储服务','应用服务'].map((name,id)=>({name,id,list:rows.filter(r=>r.id%4===id)}))
  const zones=['亚太集群','欧洲集群','美洲集群'].map((name,id)=>({name,id,list:rows.filter(r=>r.id%3===id)}))
  const series=points.map(p=>p.value)
  const rates=series.map(v=>Math.round(v/1000*100)/100)
  const colors=['#ff9652','#c592ff','#edb630','#1ecaef']
  const clock=new Date(now*1000).toLocaleTimeString('zh-CN',{hour12:false})
  const summary=route==='overview'
  return <SurfaceTheme value={theme}><div className="monitor" data-surface-theme={theme}>
    <AppShell items={routes} active={route} storageKey="vecrel.demo.rail" onSelect={go}
      brand={<><svg viewBox="0 0 32 32" aria-hidden="true"><rect width="32" height="32" rx="8" fill="#4d69ed"/><path d="M5 7h6l7 14-3 5z" fill="#fff"/><path d="M14 26 22 7h6L19 26z" fill="#a4f3ff"/></svg><span>Vecrel</span><em>服务网络</em></>}
      center={<Dialog title="搜索页面和服务" open={finding} onOpenChange={v=>{find(v);search('')}}
        trigger={<button type="button" className="omni" aria-label="搜索页面和服务"><Search/><span>搜索页面和服务</span><kbd><Command/> K</kbd></button>}>
        <div className="results">
          <Input type="search" autoFocus value={term} placeholder="输入服务名或页面" aria-label="搜索关键词" onChange={e=>search(e.target.value)}/>
          {routes.filter(r=>matches(r.name)).map(r=><Button key={r.id} variant="ghost" onClick={()=>go(r.id)}>{r.icon}{r.name}</Button>)}
          {rows.filter(r=>matches(r.name)).map(r=><Button variant="ghost" key={r.id} onClick={()=>{find(false);details(r.id)}}><Server/>{r.name}</Button>)}
          {!routes.some(r=>matches(r.name))&&!rows.some(r=>matches(r.name))&&<p>无匹配结果</p>}
        </div>
      </Dialog>}
      foot={<div className="cluster-box">
        <button type="button" onClick={()=>go('services')}><span><Server/></span><div>服务集群<small>模拟环境 · 18 个服务</small></div><ChevronRight/></button>
        <div><Activity/>正常占比<b>{((1-alerts.length/rows.length)*100).toFixed(1)}%</b></div>
        <i><b style={{width:(1-alerts.length/rows.length)*100+'%'}}/></i>
        <div><Clock3/>平均延迟<b>{avg(rows)} ms</b></div>
        <i><b style={{width:Math.min(100,avg(rows)/limit*100)+'%'}}/></i>
        <div>Vecrel UI v0.7<b>{sites.length} 个区域</b></div>
      </div>}
      actions={<>
        <div className="pixel-field" aria-hidden="true">{Array.from({length:360},(_,i)=><i key={i} style={{opacity:(Math.sin(i*937)*.5+.5)**2*.58+.035,animationDelay:-(i%31)*.29+'s'}}/>)}</div>
        <span className="env" data-paused={paused}><i/>{paused?'已暂停':'模拟更新'}<time>{clock}</time></span>
        <IconButton aria-label={paused?'恢复更新':'暂停更新'} onClick={()=>pause(!paused)}>{paused?<Play/>:<Pause/>}</IconButton>
        <IconButton aria-label="切换主题" onClick={()=>setTheme(theme==='dark'?'light':'dark')}>{theme==='dark'?<Sun/>:<Moon/>}</IconButton>
        <Dialog title="设置延迟阈值" open={editor} onOpenChange={v=>{if(v)setDraft(String(limit));edit(v)}}
          trigger={<IconButton aria-label="阈值"><SlidersHorizontal/></IconButton>}>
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
        <Button variant="primary" onClick={()=>go(summary?'services':'overview')}><Network/>{summary?'查看服务':'运行概览'}</Button>
      </div>
      {summary&&<>
        <div className="metric-line">
          <div><label><ArrowDownLeft/>请求速率</label><b>{formatter.format(total(now))}</b> req/s<small>峰值 {formatter.format(Math.max(...series))} req/s</small>
            <Sparkline label="请求速率" maxGap={1500} points={points.slice(-24)}/></div>
          <div><label><Clock3/>平均延迟</label><b>{avg(rows)}</b> ms<small>最高 {Math.max(...rows.map(r=>r.ms))} ms</small>
            <Sparkline label="平均延迟" maxGap={1500} color="var(--gold)" points={points.slice(-24).map(p=>({...p,value:avg(snapshot(p.time/1000))}))}/></div>
          <div><label><Cable/>在线服务</label><b>{rows.length}</b> 项<small>{rows.length-alerts.length} 正常 · {alerts.length} 超限</small>
            <div className="share"><i style={{width:(1-alerts.length/rows.length)*100+'%'}}/></div></div>
          <div><label><Globe/>服务区域</label><b>{sites.length}</b> 个<small>{zones.length} 个活跃集群</small></div>
        </div>
        <div id="topology" className="monitor-panel topology" data-expanded={full}>
          <div className="monitor-tools"><h2>实时拓扑</h2><span>按服务组着色</span>
            <IconButton aria-label={full?'退出放大':'放大拓扑'} onClick={()=>expand(!full)}>{full?<Minimize/>:<Maximize/>}</IconButton>
          </div>
          <div className="paths" data-paused={paused}>
            <svg className="flow-paths" viewBox="0 0 1000 280" preserveAspectRatio="none" aria-hidden="true">
              {groups.map(({id,list})=>zones.filter(z=>list.some(r=>z.list.includes(r))).map(z=>{
                const a=50+60*id,b=72+68*z.id+id*4
                const path='M255 '+a+' C365 '+a+' 360 '+(106+id*3)+' 475 '+(106+id*3)+' L525 '+(106+id*3)+' C633 '+(106+id*3)+' 635 '+b+' 745 '+b
                return <g key={id+'-'+z.id} stroke={colors[id]} fill="none" opacity={group===null||id===group?1:.12}>
                  <path d={path} strokeWidth="1.5" opacity=".5"/>
                  <path className="travel" d={path} pathLength="500" strokeWidth="3" strokeLinecap="round" strokeDasharray="10 490" style={{animationDelay:-(z.id*1.2+id*.25)+'s'}}/>
                </g>
              }))}
            </svg>
            <div className="endpoints">{groups.map(({name,id,list})=>{
              const Mark=[Globe,Zap,Database,Boxes][id]
              return <button type="button" key={id} aria-pressed={group===id} onClick={()=>setGroup(group===id?null:id)}
                style={{borderLeftColor:colors[id]}}><i style={{color:colors[id]}}><Mark/></i><div>{name}<small>{list.length} 项服务</small></div>
                <div>{formatter.format(sum(list))} /s<small>{avg(list)} ms</small></div></button>
            })}</div>
            <div className="router">
              <svg viewBox="0 0 184 124" className="machine" aria-hidden="true">
          <defs>
           <linearGradient id="roof" x1="0" x2=".8" y1="0" y2="1"><stop stopColor="#64707d"/><stop offset="1" stopColor="#313941"/></linearGradient>
           <linearGradient id="face"><stop stopColor="#333b44"/><stop offset="1" stopColor="#20262f"/></linearGradient>
           <g id="box" strokeLinejoin="round" strokeWidth=".9">
            <path d="M12 48l80 34 80-34v17q0 4-5 6l-69 30q-6 3-12 0L17 71q-5-2-5-6Z" fill="url(#face)" stroke="#768290"/>
            <path d="M92 83l80-35v17q0 4-5 6l-69 30-6 1.5z" fill="#151b23"/>
            <path d="M16 43 86 13q6-3 12 0l70 30q9 4 0 8L98 82q-6 3-12 0L16 51q-9-4 0-8Z" fill="url(#roof)" stroke="#8995a4"/>
           </g>
           <pattern id="vents" width="4" height="14" patternUnits="userSpaceOnUse"><path stroke="#06090b" strokeWidth="2" d="M1 2v11"/></pattern>
           <g id="jack"><rect width="12" height="8" fill="#0b1016" stroke="#65717e" rx="1"/><path d="M2 1.5h3" stroke="#62d9a8" strokeWidth="1.4"/><path d="M7 1.5h3" stroke="#f5bd6d"/></g>
          </defs>
          <use href="#box" y="14"/><use href="#box" y="-2"/>
          <g transform="matrix(1 .44 0 1 21 57)"><use href="#jack"/><use href="#jack" x="16"/><use href="#jack" x="32"/><use href="#jack" x="48"/><path d="M1 21h36" stroke="#13181d" strokeWidth="3"/><path d="M49 21h10" stroke="#88d7fa" strokeWidth="2"/></g>
          <path d="M0 0h52v14H0z" fill="url(#vents)" transform="matrix(1 -.44 0 1 109 80)"/>
          <path d="M0 0h52v14H0z" fill="url(#vents)" transform="matrix(1 -.44 0 1 109 95)"/>
          <g transform="matrix(.54 .233 -.54 .233 92 28)" aria-hidden="true">
            <path d="M12 13L32 48 50 13" fill="none" stroke="#dbeaff" strokeWidth="8" strokeLinecap="round" strokeLinejoin="round"/>
            <circle cx="50" cy="13" r="5" fill="#6df5dc"/>
          </g>
        </svg>
              <b><i/>Vecrel Gateway</b>
              <small>{formatter.format(total(now))} req/s</small>
            </div>
            <div className="endpoints regions">{zones.map(({name,id,list})=>{
              const subset=list.filter(r=>group===null||r.id%4===group)
              return <div key={id}><i><Server/></i><div>{name}<small>{subset.length} 项服务</small></div>
                <div>{formatter.format(sum(subset))} /s<small>{avg(subset)} ms</small></div></div>
            })}</div>
          </div>
        </div>
        <div className="duo">
          <div className="monitor-panel chart-area" id="trend">
            <div className="monitor-tools"><h2>请求趋势</h2>
              <SegmentedControl aria-label="时间范围" options={intervals} value={range} onValueChange={setRange}/>
            </div>
            <div className="legend">请求量 · 千次/秒</div>
            <Chart points={points.map((p,i)=>({...p,value:rates[i]}))} maxGap={1500} label="请求趋势" unit="k req/s"/>
            <div className="summary-stats">{['当前','平均','峰值'].map((title,i)=><div key={title}>{title}<b>{formatter.format([total(now),Math.round(series.reduce((a,b)=>a+b,0)/series.length),Math.max(...series)][i])} /s</b></div>)}</div>
          </div>
          <div className="monitor-panel rank-box" onMouseEnter={()=>lock(ranking.map(r=>r.id))} onMouseLeave={e=>{if(!e.currentTarget.contains(document.activeElement))lock(null)}}
            onFocus={e=>{if(e.target.closest('button')?.parentElement===e.currentTarget)lock(ranking.map(r=>r.id))}}
            onBlur={e=>{if(!e.currentTarget.contains(e.relatedTarget))lock(null)}}>
            <div className="monitor-tools"><h2>服务排行</h2>
              <SegmentedControl aria-label="排行指标" options={[{value:'rate',label:'请求量'},{value:'ms',label:'延迟'}]} value={rank} onValueChange={v=>{lock(null);rankBy(v)}}/>
            </div>
            {ranking.map((r,j)=>{
              const Mark=glyphs[r.id%glyphs.length],field=rank==='rate'?'rate':'ms'
              return <button type="button" key={r.id} onClick={()=>details(r.id)}><span>{j+1}</span>
                <i style={{color:colors[r.id%4]}}><Mark/></i><b>{r.name}</b>
                <span className="share"><i style={{width:r[field]/Math.max(...rows.map(r=>r[field]))*100+'%'}}/></span>
                <span>{formatter.format(r[field])}{rank==='rate'?' /s':' ms'}</span></button>
            })}
          </div>
        </div>
      </>}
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
