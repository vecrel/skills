'use client'
import {useContext,useEffect,useState,type ReactElement,type ReactNode} from 'react'
import {Dialog as D} from '@base-ui/react/dialog'
import {Popover as P} from '@base-ui/react/popover'
import {CheckCircle2,X} from 'lucide-react'
import {SurfaceTheme} from './fields'
import {IconButton} from './surface-controls'

type Layer={title:string;trigger?:ReactElement;children:ReactNode;open?:boolean;onOpenChange?:(next:boolean)=>void}
function Modal({title,trigger,children,open,onOpenChange,side}:Layer & {side?:'left'|'right'}){
  const theme=useContext(SurfaceTheme)
  return <D.Root open={open} onOpenChange={onOpenChange}>
    {trigger && <D.Trigger render={trigger}/>}
    <D.Portal>
      <D.Backdrop data-v-shade=""/>
      <D.Popup data-v-modal={side??'center'} data-surface-theme={theme} data-surface="floating">
        <div data-v-caption=""><D.Title>{title}</D.Title>
          <D.Close render={<IconButton variant="ghost" aria-label="关闭"><X size={17}/></IconButton>}/>
        </div>
        {children}
      </D.Popup>
    </D.Portal>
  </D.Root>
}
export function Dialog(props:Layer){return <Modal {...props}/>}
export function Drawer({side='right',...props}:Layer & {side?:'left'|'right'}){return <Modal {...props} side={side}/>}
export function Popover({trigger,title,open,onOpenChange,children}:Layer & {trigger:ReactElement}){
  const theme=useContext(SurfaceTheme)
  return <P.Root open={open} onOpenChange={onOpenChange}>
    <P.Trigger render={trigger}/>
    <P.Portal><P.Positioner data-v-layer="" data-surface-theme={theme} sideOffset={7} align="end">
      <P.Popup data-v-popup="menu" data-surface="floating">
        <P.Title>{title}</P.Title>{children}
      </P.Popup>
    </P.Positioner></P.Portal>
  </P.Root>
}
export function Toast({message,onDismiss,duration=4000}:{message:string;onDismiss:()=>void;duration?:number}){
  const [hover,setHover]=useState(false)
  const [focus,setFocus]=useState(false)
  useEffect(()=>{if(!message){setHover(false);setFocus(false)}},[message])
  useEffect(()=>{
    if(!message||hover||focus||!duration)return
    const id=setTimeout(onDismiss,duration)
    return ()=>clearTimeout(id)
  },[message,hover,focus,duration,onDismiss])
  return <div data-v-toast="" data-surface="floating" data-open={!!message}
    onPointerEnter={()=>setHover(true)} onPointerLeave={()=>setHover(false)}
    onFocus={()=>setFocus(true)} onBlur={()=>setFocus(false)}>
    {message&&<CheckCircle2 size={16}/>}<span role="status">{message}</span>
    {message&&<IconButton variant="ghost" aria-label="关闭提示" onClick={()=>{setHover(false);setFocus(false);onDismiss()}}><X size={15}/></IconButton>}
  </div>
}
