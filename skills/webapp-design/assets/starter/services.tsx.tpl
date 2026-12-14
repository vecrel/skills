'use client'

import { Tabs } from '@base-ui/react/tabs'
import { cn } from '@/lib/utils'

const records = [
  {name:'Search', requests:38520, latency:68, status:'Healthy'},
  {name:'Payments', requests:19480, latency:321, status:'Slow'},
  {name:'Delivery', requests:12080, latency:42, status:'Healthy'},
  {name:'Identity', requests:7620, latency:54, status:'Healthy'},
]
const groups = ['All', 'Slow'] as const
const format = new Intl.NumberFormat('en-US')
export const metrics = [
  ['Requests', format.format(records.reduce((sum,r) => sum+r.requests,0))],
  ['Peak latency', Math.max(...records.map(r => r.latency))+' ms'],
  ['Slow services', records.filter(r => r.status==='Slow').length + ' of ' + records.length],
]

export function Services() {
  return (
    <Tabs.Root defaultValue="All" className="overflow-hidden rounded-xl border shadow-xs">
      <div className="flex items-center justify-between p-4">
        <h2 className="font-semibold">Services</h2>
        <Tabs.List aria-label="Service status" className="relative isolate flex rounded-lg bg-muted p-[3px]">
          {groups.map(group => <Tabs.Tab key={group} value={group}
            className="rounded-md px-4 py-1 text-muted-foreground aria-selected:text-foreground">{group}</Tabs.Tab>)}
          <Tabs.Indicator className="tab-track"/>
        </Tabs.List>
      </div>
      {groups.map(group => (
        <Tabs.Panel key={group} value={group} className="overflow-auto">
          <table aria-label="Service health" className="w-full min-w-[450px] table-fixed text-left">
            <thead className="bg-muted text-xs text-muted-foreground">
              <tr>{['Service','Requests','Latency','Status'].map((name,i) =>
                <th key={name} className={cn('border-t px-4 py-2 font-medium',i>0 && 'text-right')}>{name}</th>)}</tr>
            </thead>
            <tbody>{records.filter(r=>group==='All'||r.status===group).map(r=>(
              <tr key={r.name} className="border-t text-right hover:bg-muted/50">
                <th scope="row" className="px-4 py-3 text-left font-medium">{r.name}</th>
                <td className="px-4">{format.format(r.requests)}</td>
                <td className="px-4">{r.latency} ms</td>
                <td className="px-4"><span className={cn('rounded-md px-2 py-1 text-xs font-medium',
                  r.status==='Slow' ? 'bg-amber-500/10 text-amber-800 dark:text-amber-300' :
                    'bg-emerald-500/10 text-emerald-800 dark:text-emerald-300')}>{r.status}</span></td>
              </tr>
            ))}</tbody>
          </table>
        </Tabs.Panel>
      ))}
    </Tabs.Root>
  )
}
