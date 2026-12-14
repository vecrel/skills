// Pass to page.evaluate in a visible browser tab. Arm before the user action.
module.exports = function observeMotion({selector, pseudo = null, durationMs = 600}) {
  if (!selector || !Number.isFinite(durationMs) || durationMs <= 0) throw Error('Expected selector and positive durationMs')
  const start = performance.now()
  const frames = []
  const reduced = matchMedia('(prefers-reduced-motion: reduce)').matches
  return new Promise(resolve => {
    function read() {
      const el = document.querySelector(selector)
      const css = el && getComputedStyle(el, pseudo)
      const visible = css && css.display !== 'none' && css.visibility !== 'hidden' && el.getClientRects().length
      const ms = Math.round(performance.now() - start)
      const state = visible ? [css.opacity, css.transform, css.translate, css.scale, css.rotate] : null
      frames.push({ms, state})
      if (ms < durationMs) return requestAnimationFrame(read)
      const painted = frames.filter(f => f.state !== null)
      const distinct = new Set(painted.map(f => JSON.stringify(f.state))).size
      resolve({reduced, samples: frames.length, distinct, first: frames[0], last: frames.at(-1),
        middle: painted[Math.floor(painted.length / 2)] || null})
    }
    read()
  })
}
