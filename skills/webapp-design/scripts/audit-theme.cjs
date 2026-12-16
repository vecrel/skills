'use strict'
// Direct text on simple solid sRGB backgrounds only. Skip uncertain paint.
module.exports = function theme({selector='body *',limit=12}={}) {
  const rgb=value=>{
    const parts=value.match(/^rgba?\(([\d.,\s]+)\)$/)
    if (!parts) return null
    const [r,g,b,a=1]=parts[1].split(',').map(Number)
    return [r,g,b,a]
  }
  function luminance(channels){
    const [r,g,b]=channels.slice(0,3).map(v=>v/255).map(v=>v<=0.04045?v/12.92:((v+0.055)/1.055)**2.4)
    return .2126*r+.7152*g+.0722*b
  }
  const examples=[]
  let measured=0,unsupported=0,low=0
  document.querySelectorAll(selector).forEach((el,index)=>{
    if (![...el.childNodes].some(n=>n.nodeType===3&&n.textContent.trim()))return
    const s=getComputedStyle(el)
    if(!el.getClientRects().length||s.visibility!=='visible')return
    if (!(el instanceof HTMLElement)){unsupported++;return}
    const fg=rgb(s.color)
    let bg=null
    for(let p=el;p;p=p.parentElement){
      const css=getComputedStyle(p)
      if(css.opacity!=='1'||css.mixBlendMode!=='normal'||css.filter!=='none'){unsupported++;return}
      if(bg)continue
      const color=rgb(css.backgroundColor)
      if(!color||css.backgroundImage!=='none'||(color[3]!==0 && color[3]!==1)){unsupported++;return}
      if(color[3]===1) bg=color
    }
    if(!bg || !fg || fg[3]!==1 || s.textShadow!=='none' ||
       (s.webkitTextFillColor && s.webkitTextFillColor!==s.color)){unsupported++;return}
    const a=luminance(fg),b=luminance(bg)
    const ratio=(Math.max(a,b)+.05)/(Math.min(a,b)+.05)
    const size=parseFloat(s.fontSize)
    const min=size>=24 || (size>=56/3 && parseFloat(s.fontWeight)>=700)?3:4.5
    measured++
    if(ratio<min){
      low++
      if(examples.length<limit)examples.push({index,ratio:+ratio.toFixed(2),min})
    }
  })
  return {status:!measured?'inconclusive':low?'review':unsupported?'partial':'measured',measured,unsupported,low,examples}
}
