'use client'

import { useLayoutEffect, useRef, type ComponentPropsWithRef, type ReactNode } from 'react'

export type ButtonProps = ComponentPropsWithRef<'button'> & {
  variant?: 'raised' | 'primary' | 'ghost' | 'destructive'
  loading?: boolean
}

export function Button({variant='raised', type='button', disabled, loading, children, ...props}: ButtonProps) {
  return (
    <button {...props} type={type} data-ui-button="" data-surface={variant}
      disabled={disabled || loading} aria-busy={loading || props['aria-busy']}>
      {children}
    </button>
  )
}

export function IconButton(props:ButtonProps & {'aria-label':string}) {
  return <Button {...props} data-ui-icon=""/>
}

export type Segment = { value:string; label:ReactNode; disabled?:boolean }
export type SegmentedControlProps = {
  id?:string
  className?:string
  'aria-label':string
  options:readonly Segment[]
  value:string
  onValueChange:(next:string)=>void
}

// A controlled single-choice filter. Keep the indicator aligned after a hidden
// panel reopens, a web font settles or the interface switches languages.
export function SegmentedControl({options,value,onValueChange,...props}:SegmentedControlProps) {
  const group=useRef<HTMLDivElement>(null)
  useLayoutEffect(()=>{
    const root=group.current!
    const align=()=>{
      const item=root.querySelector<HTMLButtonElement>('[aria-checked="true"]')
      if (!item || !item.offsetWidth) return
      root.style.setProperty('--segment-x',item.offsetLeft+'px')
      root.style.setProperty('--segment-width',item.offsetWidth+'px')
    }
    align()
    const observer=new ResizeObserver(align)
    observer.observe(root)
    for(const item of root.children) observer.observe(item)
    return ()=>observer.disconnect()
  },[options,value])

  const enabled=options.filter(o=>!o.disabled)
  const selected=enabled.find(o=>o.value===value)
  return (
    <div {...props} ref={group} role="radiogroup" data-ui-segments="" data-surface="inset">
      {options.map(item=>{
        const checked=item===selected
        return <button type="button" key={item.value} role="radio" data-value={item.value}
          disabled={item.disabled} aria-checked={checked} tabIndex={item===(selected ?? enabled[0])?0:-1}
          onClick={()=>{if (!checked) onValueChange(item.value)}}
          onKeyDown={event=>{
            if(event.altKey||event.metaKey||event.ctrlKey)return
            const rtl=getComputedStyle(event.currentTarget).direction==='rtl'
            const step=rtl?-1:1
            const index=enabled.indexOf(item)
            const next:Record<string,number>={
              ArrowLeft:index-step,ArrowRight:index+step,ArrowUp:index-1,ArrowDown:index+1,
              Home:0,End:enabled.length-1,
            }
            if(!Object.hasOwn(next,event.key))return
            event.preventDefault()
            const target=enabled[(next[event.key]+enabled.length)%enabled.length]
            const button=group.current!.children[options.indexOf(target)] as HTMLButtonElement
            button.focus()
            if(target.value!==value)onValueChange(target.value)
          }}>{item.label}</button>
      })}
    </div>
  )
}
