'use client'
import {useState,useEffect,type ReactNode} from 'react'
import {Menu,PanelLeft} from 'lucide-react'
import {Drawer} from './overlays'
import {IconButton} from './surface-controls'
import {Tooltip} from './fields'

type Entry={id:string;name:string;icon:ReactNode;group?:string;count?:number}
type Nav={items:Entry[];active:string;onSelect:(id:string)=>void}
export function Sidebar({items,active,onSelect,compact=false}:Nav & {compact?:boolean}){
  return <nav data-v-nav="" aria-label="页面">
    {items.map(({id,name,icon,group,count})=>{
      const link=<button key={id} type="button" aria-label={name} aria-current={active===id?'page':undefined}
        onClick={()=>onSelect(id)}>{icon}{!compact&&name}{!compact&&count!==undefined&&<span data-v-count=''>{count}</span>}</button>
      return <div key={id}>{group&&!compact&&<div data-v-group="">{group}</div>}{compact?<Tooltip key={id} text={name}>{link}</Tooltip>:link}</div>
    })}
  </nav>
}
export function Header({children}:{children:ReactNode}){
  return <div data-v-bar="">{children}</div>
}
export function AppShell({items,active,onSelect,brand,actions,center,foot,children,storageKey}:Nav & {
  brand:ReactNode;center?:ReactNode;actions?:ReactNode;foot?:ReactNode;children:ReactNode;storageKey?:string
}){
  const [compact,setCompact]=useState(false)
  const [open,setOpen]=useState(false)
  useEffect(()=>{
    try{if(storageKey)setCompact(localStorage.getItem(storageKey)==='yes')}catch{}
    const media=matchMedia('(min-width: 801px)')
    function close(){if(media.matches)setOpen(false)}
    media.addEventListener('change',close)
    return ()=>media.removeEventListener('change',close)
  },[storageKey])
  const nav={items,active,onSelect}
  return <div data-v-shell="" data-compact={compact}>
    <Header>
        <div data-v-identity="">
        <IconButton variant="ghost" data-v-desktop="" aria-label={compact?'展开导航':'折叠导航'} onClick={()=>{
          setCompact(!compact)
          try{if(storageKey)localStorage.setItem(storageKey,compact?'no':'yes')}catch{}
        }}><PanelLeft/></IconButton>
        <Drawer title="导航" side="left" open={open} onOpenChange={setOpen}
          trigger={<IconButton data-v-mobile="" variant="ghost" aria-label="打开导航"><Menu/></IconButton>}>
          <Sidebar {...nav} onSelect={id=>{setOpen(false);onSelect(id)}}/>
        </Drawer>
        <div data-v-brand="">{brand}</div>
        </div>
        <div data-v-center="">{center}</div>
        <div data-v-actions="">{actions}</div>
    </Header>
    <aside>
      <Sidebar {...nav} compact={compact}/>
      {!compact&&foot}
    </aside>
    <div data-v-pane="">
      <main data-v-content="" key={active}>{children}</main>
    </div>
  </div>
}
