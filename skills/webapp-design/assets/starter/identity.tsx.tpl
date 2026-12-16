import type { ReactNode } from 'react'

export type Tone = 'neutral' | 'info' | 'success' | 'warning' | 'danger'

export function StatusBadge({tone='neutral', children}:{tone?:Tone; children:string}) {
  return <span data-ui-status="" data-tone={tone}>{children}</span>
}

export type Entity = {
  name: string
  detail?: string
  icon?: ReactNode
  tone?: Tone
}

// Supply identity and status separately. A compact row retains the full accessible name.
export function EntityLabel({entity, compact=false}:{entity:Entity; compact?:boolean}) {
  const {name,detail,icon,tone='neutral'}=entity
  return (
    <span data-ui-entity="" data-tone={tone} data-compact={compact}>
      {icon != null && <span data-ui-symbol="" aria-hidden="true">{icon}</span>}
      <span data-ui-caption="">
        <span title={name}>{name}</span>
        {detail && <span title={detail}>{detail}</span>}
      </span>
    </span>
  )
}
