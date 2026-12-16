'use strict'
// Pass this function to page.evaluate. Compare two like states in Node.
module.exports = function consistency({selector, pseudo = null}) {
  if (!selector || ![null,'::before','::after'].includes(pseudo)) throw Error('Expected a selector and optional pseudo-element')
  const items = [...document.querySelectorAll(selector)].filter(el => {
    const r = el.getBoundingClientRect()
    return r.width && r.height && (el.checkVisibility
      ? el.checkVisibility({opacityProperty:true,visibilityProperty:true})
      : getComputedStyle(el).visibility === 'visible')
  })
  if (items.length !== 1) return {status:items.length ? 'ambiguous' : 'missing',matches:items.length}
  const css = getComputedStyle(items[0],pseudo)
  if (pseudo && (['none','normal'].includes(css.content) || css.display === 'none')) return {status:'missing-pseudo'}
  // Ignore label-dependent width, position, transforms and generated content.
  const props = ['backgroundColor','boxShadow','borderColor','borderWidth','borderStyle',
    'borderRadius','padding','height','gap','color','lineHeight','fontFamily','fontSize',
    'fontWeight','letterSpacing','opacity','outlineStyle','outlineWidth','outlineColor','outlineOffset','transitionProperty','transitionDelay','transitionDuration',
    'transitionTimingFunction','fill','stroke','strokeWidth']
  const style = Object.fromEntries(props.map(key => [key,css[key]?.includes('url(')?'paint-server':css[key]]))
  style.backgroundLayer = css.backgroundImage.includes('url(') ? 'image' : css.backgroundImage
  return {status:'measured',style}
}

module.exports.compare = (reference,candidate) => {
  if ([reference,candidate].some(v=>v?.status !== 'measured')) return {status:'inconclusive'}
  const differences = Object.keys(reference.style).filter(k=>reference.style[k] !== candidate.style[k])
  return {status:differences.length ? 'review' : 'matched',differences}
}
