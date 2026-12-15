'use client'

import { useEffect, useState } from 'react'
import { Dialog } from '@base-ui/react/dialog'
import { Activity, Layers, LayoutDashboard, Menu, Moon, PanelLeft, Search, Sun, X } from 'lucide-react'
import { cn } from '@/lib/utils'
import { IconButton } from './surface-controls'
import { Services, metrics } from './services'

const operations = __OPERATIONS__
const pages = [
  { id: 'overview', label: 'Overview', icon: LayoutDashboard },
  { id: 'services', label: 'Services', icon: Activity },
] as const
const storageKey = 'systems.sidebar'

export default function Workspace() {
  const [dark, setDark] = useState(false)
  const [rail, setRail] = useState(false)
  const [drawer, setDrawer] = useState(false)
  const [search, setSearch] = useState(false)
  const [hint, setHint] = useState<{text:string, top:number} | null>(null)
  const [term, setTerm] = useState('')
  const [current, setCurrent] = useState<(typeof pages)[number]>(pages[0])

  useEffect(() => {
    const desktop = matchMedia('(min-width: 800px)')
    const reconcile = () => { if (desktop.matches) setDrawer(false) }
    const readRoute = () => setCurrent(pages.find(page => '#'+page.id===location.hash) ?? pages[0])
    const key = (event: KeyboardEvent) => {
      if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase()==='k') {
        event.preventDefault()
        setTerm('')
        setSearch(true)
      }
    }
    try { setRail(localStorage.getItem(storageKey)==='rail') } catch {}
    readRoute()
    desktop.addEventListener('change',reconcile)
    window.addEventListener('hashchange',readRoute)
    window.addEventListener('keydown',key,true)
    return () => {
      desktop.removeEventListener('change',reconcile)
      window.removeEventListener('hashchange',readRoute)
      window.removeEventListener('keydown',key,true)
    }
  }, [])
  useEffect(() => {
    if (!search) return
    const escape = (event:KeyboardEvent) => {
      if (event.key !== 'Escape') return
      event.preventDefault()
      event.stopPropagation()
      setSearch(false)
    }
    window.addEventListener('keydown',escape,true)
    return () => window.removeEventListener('keydown',escape,true)
  }, [search])

  function showHint(target:EventTarget) {
    if (!rail || !(target instanceof Element)) return
    const item=target.closest('[aria-label]:is(a,button)')
    if (item) setHint({text:item.getAttribute('aria-label')!,top:item.getBoundingClientRect().top})
  }
  function toggleRail() {
    setRail(!rail)
    try { localStorage.setItem(storageKey,rail?'expanded':'rail') } catch {}
  }
  function choose() {
    setDrawer(false)
    setSearch(false)
    setTerm('')
  }
  function searchButton(compact = false) {
    return <button className="shell-search" aria-label="Search pages" onClick={()=>{setTerm('');setSearch(true)}}>
        <Search size={16}/>{!compact && <><span>Search pages</span><kbd className="ml-auto text-xs">⌘K</kbd></>}
      </button>
  }
  function themeButton() {
    return <IconButton aria-label="Dark theme" aria-pressed={dark} onClick={()=>setDark(!dark)}>
      {dark ? <Sun size={16}/> : <Moon size={16}/>}
    </IconButton>
  }
  function navigation(compact:boolean, drawerView=false) {
    return <>
      {(!operations || drawerView) && searchButton(compact)}
      <nav aria-label="Workspace">
        {pages.map(({id,label,icon:Icon})=>
          <a key={id} href={'#'+id} aria-label={label} aria-current={current.id===id?'page':undefined} onClick={choose}>
            <Icon size={17}/>{!compact && label}
          </a>
        )}
      </nav>
    </>
  }
  const matches = pages.filter(page=>page.label.toLowerCase().includes(term.trim().toLowerCase()))
  const theme = dark?'dark':''
  return (
    <div className={cn('shell text-foreground text-sm',theme,rail && 'rail',operations && 'operations')}>
      {rail && hint && <span aria-hidden className="rail-hint" style={{top:hint.top}}>{hint.text}</span>}
      {operations && <div className="operations-bar">
        <div className="shell-brand">
          <IconButton variant="ghost" onClick={toggleRail} aria-expanded={!rail} aria-label={rail?'Expand sidebar':'Collapse sidebar'}><PanelLeft size={17}/></IconButton>
          <Layers size={18}/><strong>Systems</strong>
        </div>
        {searchButton()}
        <div className="operations-tools">{themeButton()}</div>
      </div>}
      <aside className="shell-side"
        onPointerOver={event=>{if(event.pointerType!=='touch')showHint(event.target)}}
        onFocus={event=>showHint(event.target)}
        onBlur={()=>setHint(null)} onPointerOut={()=>setHint(null)}
        onScroll={()=>setHint(null)} onKeyDown={()=>setHint(null)} onClick={()=>setHint(null)}>
        {!operations && <div className="shell-brand"><Layers size={20}/>{!rail && <strong>Systems</strong>}
          <IconButton variant="ghost" onClick={toggleRail} aria-expanded={!rail} aria-label={rail?'Expand sidebar':'Collapse sidebar'}><PanelLeft size={17}/></IconButton>
        </div>}
        {navigation(rail)}
      </aside>
      <main className="min-w-0 rounded-2xl border bg-card px-4 shadow-xs sm:px-6">
        <header className="flex h-15 items-center gap-3">
          <Dialog.Root open={drawer} onOpenChange={setDrawer}>
            <Dialog.Trigger className="shell-menu" aria-label="Open menu"><Menu size={18}/></Dialog.Trigger>
            <Dialog.Portal>
              <Dialog.Backdrop className="shell-shade"/>
              <Dialog.Popup className={cn('shell-drawer',theme)}>
                <div className="shell-brand"><Dialog.Title>Systems</Dialog.Title>
                  <Dialog.Close aria-label="Close menu"><X size={18}/></Dialog.Close>
                </div>
                {navigation(false,true)}
              </Dialog.Popup>
            </Dialog.Portal>
          </Dialog.Root>
          <h1 className="font-semibold">{current.label}</h1>
          <span className="ml-auto text-xs text-muted-foreground">Sample data · Last hour</span>
          <div className="shell-page-theme">{themeButton()}</div>
        </header>
        <div key={current.id} className="shell-view space-y-4 pb-5">
          {current.id==='overview' &&
            <dl className="grid divide-y rounded-xl border py-4 sm:grid-cols-3 sm:divide-x sm:divide-y-0">
              {metrics.map(([label,value])=>(
                <div key={label} className="px-5 py-2">
                  <dt className="text-muted-foreground">{label}</dt>
                  <dd className="mt-1 text-2xl font-semibold tracking-tight">{value}</dd>
                </div>
              ))}
            </dl>}
          <Services/>
        </div>
      </main>
      <Dialog.Root open={search} onOpenChange={setSearch}>
        <Dialog.Portal>
          <Dialog.Backdrop className="shell-shade"/>
          <Dialog.Popup className={cn('shell-commands',theme)}>
            <Dialog.Title className="sr-only">Search pages</Dialog.Title>
            <div className="flex gap-2 border-b p-2">
              <input aria-label="Search pages" className="min-w-0 flex-1 rounded-md p-1" placeholder="Search pages" value={term}
                onChange={event=>setTerm(event.target.value)}
                onKeyDown={event=>{
                  if(event.key==='Enter' && !event.nativeEvent.isComposing && matches.length) {
                    location.hash=matches[0].id
                    choose()
                  }
                }}/>
              <Dialog.Close aria-label="Close search"><X size={17}/></Dialog.Close>
            </div>
            {matches.map(page=><a key={page.id} href={'#'+page.id} onClick={choose}>{page.label}</a>)}
            {!matches.length && <p className="p-4 text-muted-foreground">No results</p>}
          </Dialog.Popup>
        </Dialog.Portal>
      </Dialog.Root>
    </div>
  )
}
