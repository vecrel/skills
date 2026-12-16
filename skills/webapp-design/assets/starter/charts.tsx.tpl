'use client'
import {useId,useState,type ReactNode} from 'react'

export type Sample={time:number;value:number|null}
type Props={points:readonly Sample[];label:string;color?:string;unit?:string;maxGap?:number}
const clock=(t:number)=>new Date(t).toISOString().slice(11,19)
function Plot({points,label,color='var(--tone-info)',unit='',maxGap=Infinity,mini=false}:Props & {mini?:boolean}){
  const id=useId()
  const [inspect,setInspect]=useState<number|null>(null)
  const series=points.filter(p=>Number.isFinite(p.time))
  const values=series.flatMap(p=>p.value!=null && Number.isFinite(p.value)?[p.value]:[])
  if(!values.length)return <span data-v-empty="">暂无数据</span>
  const min=Math.min(0,...values),max=Math.max(0,...values)||1
  const height=mini?32:134
  const width=mini?110:900
  const start=series[0].time,end=series.at(-1)!.time
  const x=(t:number)=>end===start?width/2:width*(t-start)/(end-start)
  const chunks:string[][]=[]
  let last:number|undefined
  for(const {time,value} of series){
    if(value===null||!Number.isFinite(value)){last=undefined;continue}
    if(last===undefined||time-last>maxGap)chunks.push([])
    chunks.at(-1)!.push(x(time)+','+(height-3-(value-min)/(max-min)*(height-7)))
    last=time
  }
  const item=inspect===null?null:series.reduce((a,b)=>Math.abs(a.time-inspect)<Math.abs(b.time-inspect)?a:b)
  const time=item?.time??end
  const inspected=(item??series.at(-1)!).value
  const pos=x(time)/width*100
  return <div data-v-plot={mini?'mini':'full'} style={{color}}>
    {!mini&&<div data-v-axis="">{[1,.5,0].map(t=><span key={t}>{+(min+(max-min)*t).toFixed(1)}</span>)}</div>}
    <div data-v-track="" role={mini?'img':'slider'} aria-label={mini?label+' '+values.at(-1)+unit:label}
      tabIndex={mini?undefined:0} aria-valuemin={mini?undefined:start} aria-valuemax={mini?undefined:end}
      aria-valuenow={mini?undefined:time} aria-valuetext={mini?undefined:clock(time)+' UTC '+(inspected===null?'无样本':inspected+unit)}
      onPointerMove={mini?undefined:e=>{const r=e.currentTarget.getBoundingClientRect();setInspect(start+(end-start)*(e.clientX-r.left)/r.width)}}
      onPointerLeave={()=>setInspect(null)} onBlur={()=>setInspect(null)}
      onKeyDown={e=>{
        const i=item?series.indexOf(item):series.length-1
        const key:Record<string,number>={ArrowLeft:i-1,ArrowRight:i+1,Home:0,End:series.length-1}
        if(e.key==='Escape')setInspect(null)
        if(!Object.hasOwn(key,e.key))return
        e.preventDefault()
        setInspect(series[Math.max(0,Math.min(key[e.key],series.length-1))].time)
      }}>
      <svg aria-hidden="true" viewBox={'0 0 '+width+' '+height} preserveAspectRatio="none">
        <defs><linearGradient id={id} x1="0" y1="0" x2="0" y2="1">
          <stop stopColor="currentColor" stopOpacity=".23"/><stop offset="1" stopColor="currentColor" stopOpacity=".01"/>
        </linearGradient></defs>
        {chunks.map((chunk,i)=>{
          const left=chunk[0].split(',')[0],right=chunk.at(-1)!.split(',')[0]
          const path='M'+chunk.join(' L')
          return <g key={i}>
            <path d={path+' L'+right+','+height+' L'+left+','+height+' Z'} fill={'url(#'+id+')'}/>
            <path d={path+(chunk.length===1?'h.1':'')} stroke="currentColor" fill="none" vectorEffect="non-scaling-stroke" strokeLinecap="round" strokeWidth={mini?1.5:2} strokeLinejoin="round"/>
          </g>
        })}
      </svg>
      {!mini&&item&&<div data-v-marker="" style={{left:pos+'%'}}><span style={pos>50?{right:5}:{left:5}}>{clock(time)} · {item.value===null?'无样本':item.value+unit}</span></div>}
    </div>
    {!mini&&<div data-v-times=""><span>{clock(start)}</span><span>UTC</span><span>{clock(end)}</span></div>}
  </div>
}
export function Chart(props:Props){return <Plot {...props}/>}
export function Sparkline(props:Props){return <Plot {...props} mini/>}
export function MetricCard({label,value,unit,children}:{label:string;value:ReactNode;unit?:string;children?:ReactNode}){
  return <div data-v-metric=""><div>{label}</div><div><b>{value}</b> {unit}</div>{children}</div>
}
