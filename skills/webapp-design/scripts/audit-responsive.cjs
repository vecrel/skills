'use strict'
// Evaluate after the harness has set the viewport and opened the desired state.
module.exports = function responsive({selector='body',tolerance=1}={}) {
  const root=document.documentElement, width=root.clientWidth, height=root.clientHeight
  const pageOverflow=Math.max(0,root.scrollWidth-width)
  const regions=[]
  document.querySelectorAll(selector).forEach((el,index)=>{
    const r=el.getBoundingClientRect(),s=getComputedStyle(el)
    if(!r.width || !r.height || s.visibility!=='visible' ||
       (el.checkVisibility && !el.checkVisibility({opacityProperty:true})))return
    const outsideX=r.left < -tolerance || r.right>width+tolerance
    const outsideY=r.top < -tolerance || r.bottom>height+tolerance
    const maxX=Math.max(0,el.scrollWidth-el.clientWidth)
    const maxY=Math.max(0,el.scrollHeight-el.clientHeight)
    const clipped=(maxX>tolerance && ['hidden','clip'].includes(s.overflowX)) ||
                  (maxY>tolerance && ['hidden','clip'].includes(s.overflowY))
    regions.push({index,fixed:s.position==='fixed',outsideX,outsideY,maxX,maxY,clipped})
  })
  const review=pageOverflow>tolerance || regions.some(r=>r.outsideX||r.clipped||(r.fixed&&r.outsideY))
  return {status:!regions.length?'inconclusive':review?'review':'measured',
    width,height,pageOverflow,pageHeight:root.scrollHeight,regions}
}
