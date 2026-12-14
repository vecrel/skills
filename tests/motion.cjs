const assert = require('node:assert/strict')
const {chromium} = require(process.env.PLAYWRIGHT_PATH || 'playwright')
const observe = require('../skills/webapp-design/scripts/observe-motion.cjs')
async function main() {
  const b = await chromium.launch()
  try {
    const page = await b.newPage({reducedMotion:'no-preference'})
    await page.setContent(`<style>
      #tabs::before{content:'';display:block;width:10px;height:10px;background:black;transform:translateX(0)}
      #tabs.active::before{transform:translateX(80px)}
      @media (prefers-reduced-motion:no-preference){#tabs::before{transition:transform 300ms linear}}
      </style><div id="tabs"></div><button onclick="document.getElementById('tabs').classList.toggle('active')">Move</button>`)
    async function toggle() {
      const result = page.evaluate(observe,{selector:'#tabs',pseudo:'::before',durationMs:700})
      await page.click('button')
      return result
    }
    const entry = await toggle(), exit = await toggle()
    assert(entry.distinct >= 3 && exit.distinct >= 3)
    assert.deepEqual(entry.first.state,exit.last.state)
    assert.notDeepEqual(entry.first.state,entry.last.state)
    await page.emulateMedia({reducedMotion:'reduce'})
    const instant = await toggle()
    assert(instant.reduced && instant.distinct === 2)
    assert.deepEqual(instant.last.state,entry.last.state)
    console.log('Indicator entry, exit and reduced motion passed')
  } finally {await b.close()}
}
main().catch(error=>{console.error(error);process.exitCode=1})
