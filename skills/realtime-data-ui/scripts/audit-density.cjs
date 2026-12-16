'use strict'
// Read one stable slice. Select the actual label in a column with nested content.
module.exports = function density({selector,row='tbody tr',cell=':scope > td',labels={},limit=500,tolerance=1}) {
  if (typeof selector!=='string' || !selector || !Number.isInteger(limit) || limit<1)throw Error('Expected a list selector and positive sample limit')
  const roots=document.querySelectorAll(selector)
  if (roots.length!==1)return {status:'inconclusive',matches:roots.length}
  const root=roots[0]
  const shown=el=>el && el.getBoundingClientRect().height>0 && getComputedStyle(el).visibility==='visible' &&
    (!el.checkVisibility || el.checkVisibility({opacityProperty:true}))
  const candidates=[...root.querySelectorAll(row)]
  const rendered=candidates.filter(shown)
  const rows=rendered.slice(0,limit)
  if (!rows.length)return {status:'inconclusive',sampled:0}
  const bounds={top:0,bottom:document.documentElement.clientHeight}
  for(let p=rows[0].parentElement;p;p=p.parentElement){
    if(getComputedStyle(p).overflowY==='visible') continue
    const top=p.getBoundingClientRect().top+p.clientTop
    bounds.top=Math.max(bounds.top,top)
    bounds.bottom=Math.min(bounds.bottom,top+p.clientHeight)
  }
  const columns=[],heights=[]
  const fullyVisible=rendered.filter(el=>{
    const r=el.getBoundingClientRect()
    return r.top>=bounds.top-tolerance && r.bottom<=bounds.bottom+tolerance
  }).length
  let irregular=0
  function stats(values){
    if (!values.length)return null
    values.sort((a,b)=>a-b)
    const p=n=>Math.round(values[Math.ceil(values.length*n/100)-1]*10)/10
    return {p50:p(50),p90:p(90),p95:p(95)}
  }
  const count=rows[0].querySelectorAll(cell).length
  for(const el of rows){
    const r=el.getBoundingClientRect()
    heights.push(r.height)
    const cells=[...el.querySelectorAll(cell)]
    if(cells.length!==count || cells.some(c=>c.colSpan>1||c.rowSpan>1)){irregular++;continue}
    cells.forEach((c,i)=>{
      const col=columns[i]??={index:i,widths:[],lengths:[],clipped:0,overflow:0}
      const label=labels[i]?c.querySelector(labels[i]):c
      if(!shown(label)||!label.clientWidth)return
      col.widths.push(c.getBoundingClientRect().width)
      col.lengths.push(Array.from(label.textContent.trim()).length)
      const s=getComputedStyle(label)
      const x=label.scrollWidth>label.clientWidth+tolerance,y=label.scrollHeight>label.clientHeight+tolerance
      if(x||y)col.overflow++
      if((x&&['hidden','clip'].includes(s.overflowX))||(y&&['hidden','clip'].includes(s.overflowY)))col.clipped++
    })
  }
  const summary=columns.map(({index,widths,lengths,clipped,overflow})=>({
    index,measured:widths.length,widthPx:stats(widths),characters:stats(lengths),clipped,overflow,
    clippedFraction:widths.length?clipped/widths.length:null
  }))
  const status=!summary.some(c=>c.measured)?'inconclusive':summary.some(c=>c.overflow)?'review':
    irregular || summary.some(c=>c.measured<rows.length)?'partial':'measured'
  return {status,sampled:rows.length,rendered:rendered.length,candidates:candidates.length,fullyVisible,irregular,rowPx:stats(heights),columns:summary}
}
