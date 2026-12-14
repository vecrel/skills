// Pass to page.evaluate in an existing browser test. Collect no values or labels.
module.exports = function renderedControls() {
  const records = []
  function visit(root) {
    for (const el of root.querySelectorAll('*')) {
      if (el.shadowRoot) visit(el.shadowRoot)
      if (!el.matches('select,input,textarea,dialog,datalist,[role="switch"],[role="combobox"],[role="tooltip"]')) continue
      const css = getComputedStyle(el)
      const rect = el.getBoundingClientRect()
      const visible = el.checkVisibility
        ? el.checkVisibility({opacityProperty:true, visibilityProperty:true})
        : css.visibility === 'visible' && css.opacity !== '0'
      const painted = visible && rect.width > 0 && rect.height > 0
      records.push({
        tag: el.localName, id: el.id || null, role: el.getAttribute('role'),
        type: el.localName === 'input' ? el.type : null,
        state: painted ? 'rendered' : 'hidden-or-zero-size',
        appearance: css.appearance, expanded: el.getAttribute('aria-expanded')
      })
    }
  }
  visit(document)
  return records
}
