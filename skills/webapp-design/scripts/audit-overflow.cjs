'use strict'
// Report indices into the supplied selector. Leave intentional scrolling to the caller.
module.exports = function overflow({selector,tolerance=1,limit=12}) {
  const items = document.querySelectorAll(selector)
  let measured=0, clipped=0, scrolling=0
  const examples=[]
  items.forEach((el,index)=>{
    const rect=el.getBoundingClientRect(), css=getComputedStyle(el)
    if (!rect.width || !rect.height || css.visibility!=='visible' ||
        (el.checkVisibility && !el.checkVisibility({opacityProperty:true}))) return
    measured++
    const reasons=new Set()
    let scroll=false
    for (const axis of ['X','Y']) {
      const size=axis==='X'?'Width':'Height'
      const mode=css['overflow'+axis]
      if (el['client'+size] && el['scroll'+size]-el['client'+size]>tolerance) {
        if (['hidden','clip'].includes(mode)) reasons.add('self'+axis)
        if (['auto','scroll'].includes(mode)) scroll=true
      }
    }
    let scrollX=false,scrollY=false
    for(let p=el.parentElement;p && p!==document.documentElement;p=p.parentElement){
      const s=getComputedStyle(p)
      if(s.display==='contents')continue
      const r=p.getBoundingClientRect(),x=r.left+p.clientLeft,y=r.top+p.clientTop
      if(!scrollX && ['hidden','clip'].includes(s.overflowX) && (rect.left<x-tolerance || rect.right>x+p.clientWidth+tolerance)) reasons.add('ancestorX')
      if(!scrollY && ['hidden','clip'].includes(s.overflowY) && (rect.top<y-tolerance || rect.bottom>y+p.clientHeight+tolerance)) reasons.add('ancestorY')
      if(['auto','scroll'].includes(s.overflowX) && p.scrollWidth>p.clientWidth+tolerance)scrollX=true
      if(['auto','scroll'].includes(s.overflowY) && p.scrollHeight>p.clientHeight+tolerance)scrollY=true
      if(scrollX && scrollY)break
    }
    if (scroll) scrolling++
    if (!reasons.size) return
    clipped++
    if (examples.length<limit)examples.push({index,reasons:[...reasons]})
  })
  return {status:!measured?'inconclusive':clipped?'review':'measured',measured,clipped,scrolling,examples}
}
