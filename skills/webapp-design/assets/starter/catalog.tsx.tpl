import {registry} from './registry'
import {Console} from './console'
import { useEffect, useRef, useState } from 'react'
import { Input, Select, Switch, Tooltip, SurfaceTheme } from './fields'
import { DatePicker, type Precision } from './date-picker'
import { CircleHelp, Box, Check, Database, Globe2, Moon, RefreshCw, Star, Sun, Zap } from 'lucide-react'
import { Button, IconButton, SegmentedControl, type ButtonProps } from './surface-controls'
import { EntityLabel, StatusBadge } from './identity'

const records=[
  {name:'Edge Gateway',detail:'ap-southeast-1',tone:'info',icon:<Globe2/>,status:'success',label:'正常'},
  {name:'Event Queue',detail:'eu-central-1',tone:'warning',icon:<Zap/>,status:'warning',label:'延迟'},
  {name:'Object Storage',detail:'us-west-2',tone:'success',icon:<Box/>,status:'success',label:'正常'},
  {name:'Primary DB',detail:'ap-east-1',tone:'neutral',icon:<Database/>,status:'danger',label:'异常'},
] as const

const themes=[{value:'light',label:<><Sun/>浅色</>},{value:'dark',label:<><Moon/>深色</>}]
const filters=[{value:'all',label:'全部'},{value:'issues',label:'需关注'},{value:'star',label:'收藏'}]
const variants=[
  {value:'primary',label:'主要'},{value:'raised',label:'常规'},
  {value:'ghost',label:'弱化'},{value:'destructive',label:'危险'},
] as const
const colors=['surface-ink','surface-muted','surface-focus','tone-info','tone-success','tone-warning','tone-danger','surface-sunken']

function Actions(){
  const [variant,setVariant]=useState('primary')
  const style:ButtonProps['variant']=variants.find(v=>v.value===variant)?.value
  const [phase,setPhase]=useState('idle')
  const busy=phase==='busy'
  useEffect(()=>{
    if(phase==='idle')return
    const timer=setTimeout(()=>setPhase(busy?'done':'idle'),1000)
    return ()=>clearTimeout(timer)
  },[phase,busy])
  return <section>
    <h2>操作按钮 <small>Button</small></h2>
    <div className="stage">
      <Button variant={style} loading={busy} onClick={()=>setPhase('busy')}>
        {phase==='done'?<Check/>:<RefreshCw/>}
        <span aria-live="polite">{busy?'运行中…':phase==='done'?'已完成':'试运行'}</span>
      </Button>
      <Button disabled>已禁用</Button>
    </div>
    <SegmentedControl aria-label="按钮样式" options={variants} value={variant} onValueChange={setVariant}/>
  </section>
}

function Services(){
  const [filter,setFilter]=useState('all')
  const [stars,setStars]=useState<string[]>(['Edge Gateway'])
  const list=records.filter(r=>filter==='star'?stars.includes(r.name):filter==='issues'?r.status!=='success':true)
  const group=useRef<HTMLDivElement>(null)
  return <section className="services">
    <div className="line" ref={group}>
      <h2>服务列表</h2>
      <SegmentedControl aria-label="服务筛选" options={filters} value={filter} onValueChange={setFilter}/>
    </div>
    <div className="rows" key={filter}>
      {list.map(r=>{
        const active=stars.includes(r.name)
        return <div className="row" key={r.name}>
          <EntityLabel entity={r}/>
          <StatusBadge tone={r.status}>{r.label}</StatusBadge>
          <IconButton aria-label={'收藏 '+r.name} aria-pressed={active} variant="ghost" onClick={()=>{
            setStars(active?stars.filter(s=>s!==r.name):[...stars,r.name])
            if(filter==='star')group.current?.querySelector<HTMLButtonElement>('[aria-checked=true]')?.focus()
          }}><Star fill={active?'currentColor':'none'}/></IconButton>
        </div>
      })}
      {!list.length && <p role="status">暂无收藏。切换到「全部」，点击星标收藏服务。</p>}
    </div>
    <footer>EntityLabel · StatusBadge · IconButton · SegmentedControl</footer>
  </section>
}

const periods=[{value:'day',label:'按日'},{value:'month',label:'按月'},{value:'year',label:'按年'}]
function Report(){
  const [period,setPeriod]=useState<Precision>('month')
  const [dates,setDates]=useState({day:'2024-02-29',month:'2026-12',year:'2026'})
  const [compare,setCompare]=useState(true)
  const [name,setName]=useState('Edge Gateway')
  const value=dates[period]
  const [y,m]=value.split('-').map(Number)
  const scale=period==='day'?'24 小时':period==='month'?new Date(Date.UTC(y,m,0)).getUTCDate()+' 天':'12 个月'
  return <section className="report">
    <h2>报表筛选 <small>Form controls</small></h2>
    <form onSubmit={e=>e.preventDefault()}>
      <label>服务名称<Input type="search" placeholder="全部服务" name="service" value={name} onChange={e=>setName(e.target.value)}/></label>
      <div>统计周期<Select label="统计周期" options={periods} name="period" value={period} onValueChange={v=>setPeriod(v as Precision)}/></div>
      <div>日期<DatePicker label="日期" name="date" precision={period} value={value} onValueChange={date=>setDates({...dates,[period]:date})}/></div>
      <div><span>对比上期 <Tooltip text="同时显示前一个完整周期的数据"><IconButton variant="ghost" aria-label="对比说明"><CircleHelp/></IconButton></Tooltip></span>
        <Switch label="对比上期" name="compare" checked={compare} onCheckedChange={setCompare}/></div>
    </form>
    <output>{name.trim()||'全部服务'} · {value} · {scale}{compare?' · 对比上期':''}</output>
  </section>
}

function Docs(){
  const [query,setQuery]=useState('')
  const entries=registry.filter(r=>(r.file+r.names.join(' ')+r.guide).toLowerCase().includes(query.trim().toLowerCase()))
  const [theme]=useState(()=>{try{return sessionStorage.getItem('vecrel.theme')||'dark'}catch{return 'dark'}})
  return <div className="catalog docs" data-surface-theme={theme}>
    <header><div className="line"><a href="#overview">← 运行概览</a><a href="#library">组件预览 →</a></div></header>
    <main>
      <h1>组件文档 <small>Vecrel UI · v0.7</small></h1>
      <p>从 UI 仓库根目录执行导出命令，目标目录需尚未创建。导入一次 surfaces.css，按需引入组件。</p>
      <Input type="search" aria-label="查找组件" placeholder="查找组件或用法" value={query} onChange={e=>setQuery(e.target.value)}/>
      {entries.map(r=><section key={r.file}>
        <h2>{r.names.join(' · ')}</h2>
        <p>{r.guide}</p>
        <pre>node scripts/export.cjs kit ./vecrel {r.file}</pre>
        <pre>{'import { '+r.names.join(', ')+' } from "./vecrel/components/'+r.file+'"\n\n'+r.example}</pre>
      </section>)}
      {!entries.length&&<p role="status">没有匹配的组件</p>}
    </main>
  </div>
}

export default function Workspace(){
  const getRoute=()=>location.hash.slice(1)||'overview'
  const [route,setRoute]=useState(getRoute)
  useEffect(()=>{
    const change=()=>{setRoute(getRoute());window.scrollTo(0,0)}
    addEventListener('hashchange',change)
    return ()=>removeEventListener('hashchange',change)
  },[])
  return route==='docs'?<Docs/>:route==='library'?<Catalog/>:<Console route={route==='services'?'services':'overview'} navigate={next=>{location.hash=next}}/>
}

function Catalog(){
  const [theme,setTheme]=useState(()=>{try{return sessionStorage.getItem('vecrel.theme')||'dark'}catch{return 'dark'}})
  return <SurfaceTheme value={theme==='light'?'light':'dark'}><div className="catalog"  data-surface-theme={theme}>
    <header><div className="line">
      <a href="#overview">← 运行概览</a><strong><svg viewBox="0 0 32 32" aria-hidden="true"><path d="M1 5h8l9 16-4 7z" fill="#8795ff"/><path d="M13 28 24 5h8L20 28Z" fill="#5465ee"/></svg>vecrel</strong>
      <SegmentedControl aria-label="主题" options={themes} value={theme} onValueChange={setTheme}/>
    </div></header>
    <main>
      <h1>Design System <small>v0.7</small></h1>
      <Report/>
      <div className="board">
        <Services/>
        <div className="samples">
          <Actions/>
          <section>
            <h2>状态标签 <small>StatusBadge</small></h2>
            <div className="badges">
              <StatusBadge>未启用</StatusBadge><StatusBadge tone="info">同步中</StatusBadge>
              <StatusBadge tone="success">正常</StatusBadge><StatusBadge tone="warning">延迟</StatusBadge>
              <StatusBadge tone="danger">异常</StatusBadge>
            </div>
          </section>
        </div>
      </div>
      <section className="palette">
        <h2>语义色 <small>Color tokens</small></h2>
        <div>{colors.map(key=><div key={key} title={'--'+key}>
          <i style={{background:'var(--'+key+')'}}/>{key.split('-')[1]}
        </div>)}</div>
      </section>
    </main>
  </div></SurfaceTheme>
}
