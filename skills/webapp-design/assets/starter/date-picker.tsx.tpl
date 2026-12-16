'use client'

import {useContext, useRef, useState, useLayoutEffect} from 'react'
import {Popover} from '@base-ui/react/popover'
import {CalendarDays, ChevronLeft, ChevronRight} from 'lucide-react'
import {SurfaceTheme} from './fields'

export type Precision='day'|'month'|'year'
const lengths={year:4,month:7,day:10}
const stamp=(y:number,m=1,d=1)=>new Date(Date.UTC(y,m-1,d))

// Calendar-only math. ISO keys never pass through the local time zone.
export function periodGrid(value:string,mode:Precision){
  const [year,month=1,day=1]=value.split('-').map(Number)
  const current=stamp(year,month,day)
  const length=lengths[mode]
  const iso=(date:Date)=>date.toISOString().slice(0,length)
  if(!Number.isFinite(+current)||year<1000||year>9999||iso(current)!==value)
    throw new RangeError('Expected a valid '+mode+' key with a four-digit year')
  const start=year-(year-1000)%12
  const daily=mode==='day'
  const monthly=mode==='month'
  const size=daily?stamp(year,month+1,0).getUTCDate():12
  const offset=daily?(stamp(year,month).getUTCDay()+6)%7:0
  const cols=daily?7:3
  const title=daily?year+' 年 '+month+' 月':monthly?year+' 年':start+' – '+(start+11)
  const items=Array.from({length:size},(_,i)=>({
    value:iso(daily?stamp(year,month,i+1):monthly?stamp(year,i+1):stamp(start+i)),
    label:daily?String(i+1):monthly?(i+1)+' 月':String(start+i),
  }))
  function move(n:number,page=false){
    let next:Date
    if(daily && page){
      next=stamp(year,month+n,Math.min(day,stamp(year,month+n+1,0).getUTCDate()))
    }else if(daily)next=stamp(year,month,day+n)
    else if(monthly)next=stamp(year,month+n*(page?12:1))
    else next=stamp(year+n*(page?12:1))
    return next.getUTCFullYear()<1000||next.getUTCFullYear()>9999?value:iso(next)
  }
  return {title,items,cols,offset,move}
}

type Props={
  label:string; value:string; precision:Precision; onValueChange:(next:string)=>void
  name?:string; disabled?:boolean
}
export function DatePicker(props:Props){
  return <Picker key={props.precision} {...props}/>
}
function Picker({label,precision,value,onValueChange,name,disabled}:Props){
  const theme=useContext(SurfaceTheme)
  const [open,setOpen]=useState(false)
  const [cursor,setCursor]=useState(value)
  const focus=useRef<HTMLButtonElement>(null)
  const moving=useRef(false)
  const {title,items,cols,offset,move}=periodGrid(cursor,precision)
  useLayoutEffect(()=>{
    if(moving.current)focus.current?.focus()
    moving.current=false
  },[cursor])
  return <Popover.Root open={open} onOpenChange={next=>{
    if(next)setCursor(value)
    setOpen(next)
  }}>
    {name && <input type="hidden" name={name} value={value} disabled={disabled}/>}
    <Popover.Trigger type="button" data-v-field="date" disabled={disabled} aria-label={label+' '+value}>
      <CalendarDays size={16}/>{value}
    </Popover.Trigger>
    <Popover.Portal><Popover.Positioner data-v-layer="" data-surface-theme={theme} sideOffset={6} align="start">
      <Popover.Popup data-v-popup="date" data-surface="floating" initialFocus={focus} aria-label={label}>
        <div data-v-paging="">
          <button type="button" aria-label="上一页" disabled={move(-1,true)===cursor} onClick={()=>setCursor(move(-1,true))}><ChevronLeft size={15}/></button>
          <span aria-live="polite">{title}</span>
          <button type="button" aria-label="下一页" disabled={move(1,true)===cursor} onClick={()=>setCursor(move(1,true))}><ChevronRight size={15}/></button>
        </div>
        <div data-v-grid={precision} key={title} role="group" aria-label={title}>
          {precision==='day' && [...'一二三四五六日'].map(d=><span key={d}>{d}</span>)}
          {items.map(({value:key,label:text},i)=><button key={key} type="button" aria-label={key}
            aria-pressed={key===value} tabIndex={key===cursor?0:-1} ref={key===cursor?focus:undefined}
            style={i===0?{gridColumnStart:offset+1}:undefined}
            onClick={()=>{setOpen(false);if(key!==value)onValueChange(key)}}
            onKeyDown={e=>{
              if(e.altKey||e.ctrlKey||e.metaKey)return
              const col=(offset+i)%cols
              const keys:Record<string,string>={ArrowLeft:move(-1),ArrowRight:move(1),ArrowUp:move(-cols),ArrowDown:move(cols),
                Home:items[Math.max(0,i-col)].value,End:items[Math.min(items.length-1,i+cols-1-col)].value,
                PageUp:move(-1,true),PageDown:move(1,true)}
              if(!Object.hasOwn(keys,e.key))return
              e.preventDefault()
              moving.current=keys[e.key]!==cursor
              setCursor(keys[e.key])
            }}>{text}</button>)}
        </div>
      </Popover.Popup>
    </Popover.Positioner></Popover.Portal>
  </Popover.Root>
}
