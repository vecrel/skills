'use client'

import { useState } from 'react'
import { Services, metrics } from './services'
import { Layers, Moon, Sun } from 'lucide-react'
import { cn } from '@/lib/utils'

export default function Workspace() {
  const [dark, setDark] = useState(false)
  return (
    <main className={cn('min-h-screen bg-background text-foreground text-sm',dark && 'dark')}>
      <header className="border-b">
        <div className="mx-auto flex max-w-5xl items-center gap-3 px-4 py-3 sm:px-8">
          <Layers aria-hidden className="size-5" />
          <span className="font-semibold">Systems</span>
          <span className="text-muted-foreground">/</span>
          <span>Overview</span>
          <button aria-label="Dark theme" aria-pressed={dark} onClick={() => setDark(!dark)}
            className="ml-auto rounded-md border bg-card p-2 shadow-xs hover:bg-muted">
            {dark ? <Sun size={16}/> : <Moon size={16}/>}
          </button>
        </div>
      </header>
      <div className="mx-auto max-w-5xl space-y-5 px-4 py-8 sm:px-8">
        <div className="flex flex-wrap items-baseline justify-between gap-2">
          <h1 className="text-2xl font-semibold tracking-tight">Service health</h1>
          <p className="text-xs text-muted-foreground">Sample data · Last hour</p>
        </div>
        <dl className="grid gap-1 rounded-xl border bg-muted p-1 sm:grid-cols-3">
          {metrics.map(([label,value]) => (
            <div key={label} className="rounded-lg border bg-card p-4 shadow-xs">
              <dt className="text-muted-foreground">{label}</dt>
              <dd className="mt-2 text-2xl font-semibold tracking-tight">{value}</dd>
            </div>
          ))}
        </dl>
        <Services/>
      </div>
    </main>
  )
}
