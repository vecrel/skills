'use client'
import type {ReactNode} from 'react'
import {ArrowDown,ArrowUp,ArrowUpDown,ChevronLeft,ChevronRight} from 'lucide-react'
import {IconButton} from './surface-controls'

export type Column<T>={id:string;title:string;width?:number|string;right?:boolean;render:(record:T)=>ReactNode;sortable?:boolean}
export type Sort={column:string;desc:boolean}

// The parent owns row order. Streaming updates never imply a new sort.
export function DataTable<T>({rows,columns,rowKey,label,minWidth,sort,onSort,empty='暂无记录'}:{
  rows:readonly T[]; columns:readonly Column<T>[];rowKey:(item:T)=>string;label:string
  minWidth?:number;sort?:Sort;onSort?:(sort:Sort)=>void;empty?:ReactNode
}){
  return <div data-v-scroll="" role="region" aria-label={label} tabIndex={0}>
    <table data-v-table="" aria-label={label} style={{minWidth}}>
      <colgroup>{columns.map(c=><col key={c.id} style={{width:c.width}}/>)}</colgroup>
      <thead><tr>{columns.map(c=>{
        const selected=sort?.column===c.id
        const Arrow=selected?(sort.desc?ArrowDown:ArrowUp):ArrowUpDown
        return <th key={c.id} scope="col" data-right={c.right} aria-sort={selected?(sort.desc?'descending':'ascending'):undefined}>
          {c.sortable && onSort?<button type="button" onClick={()=>onSort({column:c.id,desc:selected?!sort.desc:true})}>{c.title}<Arrow size={13}/></button>:c.title}
        </th>
      })}</tr></thead>
      <tbody>{rows.map(r=><tr key={rowKey(r)} data-key={rowKey(r)}>
        {columns.map(c=><td key={c.id} data-right={c.right}>{c.render(r)}</td>)}
      </tr>)}
      {!rows.length && <tr><td colSpan={columns.length} data-v-empty="">{empty}</td></tr>}
      </tbody>
    </table>
  </div>
}

export function Pagination({total,page,size,onPage}:{total:number;page:number;size:number;onPage:(next:number)=>void}){
  const pages=Math.max(1,Math.ceil(total/size))
  return <div data-v-pages="">
    <span>共 {total} 条</span>
    <IconButton disabled={page<=1} aria-label="上一页" onClick={()=>onPage(page-1)}><ChevronLeft size={15}/></IconButton>
    <span aria-live="polite">{page} / {pages}</span>
    <IconButton disabled={page>=pages} aria-label="下一页" onClick={()=>onPage(page+1)}><ChevronRight size={15}/></IconButton>
  </div>
}
