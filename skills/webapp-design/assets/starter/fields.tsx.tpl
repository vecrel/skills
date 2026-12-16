'use client'

import {createContext, useContext, type ComponentPropsWithRef, type ReactElement} from 'react'
import {Select as S} from '@base-ui/react/select'
import {Switch as Toggle} from '@base-ui/react/switch'
import {Tooltip as Hint} from '@base-ui/react/tooltip'
import {Check, ChevronDown} from 'lucide-react'

// Nested previews and app shells can have a different theme from document.body.
export const SurfaceTheme=createContext<'light'|'dark'|undefined>(undefined)

type TextType='text'|'number'|'email'|'password'|'search'|'url'|'tel'
type InputProps=Omit<ComponentPropsWithRef<'input'>,'type'|'list'> & {type?:TextType}
export function Input({type='text',...props}:InputProps){
  return <input {...props} type={type} data-v-field="input"/>
}

type Field={name?:string; label:string; disabled?:boolean}
type Option={label:string; value:string; disabled?:boolean}
export function Select({name,label,value,options,disabled,onValueChange}:Field & {
  value:string; options:readonly Option[]; onValueChange:(next:string)=>void
}){
  const theme=useContext(SurfaceTheme)
  return <S.Root items={options} name={name} value={value} disabled={disabled||!options.length}
    onValueChange={v=>{if(v!==null)onValueChange(v)}}>
    <S.Trigger type="button" data-v-field="select" aria-label={label}>
      <S.Value placeholder="暂无选项"/><S.Icon><ChevronDown size={15}/></S.Icon>
    </S.Trigger>
    <S.Portal><S.Positioner data-v-layer="" sideOffset={6} align="start" alignItemWithTrigger={false} data-surface-theme={theme}>
      <S.Popup data-v-popup="select" data-surface="floating">
        {options.map(o=><S.Item key={o.value} disabled={o.disabled} value={o.value} data-v-item="">
          <S.ItemText>{o.label}</S.ItemText><S.ItemIndicator><Check size={15}/></S.ItemIndicator>
        </S.Item>)}
      </S.Popup>
    </S.Positioner></S.Portal>
  </S.Root>
}

export function Switch({label,...props}:Field & {checked:boolean; onCheckedChange:(next:boolean)=>void}){
  return <Toggle.Root {...props} data-v-switch="" aria-label={label}>
    <Toggle.Thumb data-v-thumb=""/>
  </Toggle.Root>
}

export function Tooltip({text,children}:{text:string;children:ReactElement}){
  const theme=useContext(SurfaceTheme)
  return <Hint.Root>
    <Hint.Trigger render={children} delay={250}/>
    <Hint.Portal><Hint.Positioner data-v-layer="" sideOffset={7} data-surface-theme={theme}>
      <Hint.Popup data-v-popup="tip" data-surface="floating">{text}</Hint.Popup>
    </Hint.Positioner></Hint.Portal>
  </Hint.Root>
}
