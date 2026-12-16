'use strict'
const assert=require('node:assert/strict')
const {chromium}=require(process.env.PLAYWRIGHT_PATH || 'playwright')
const style=require('../skills/webapp-design/scripts/audit-consistency.cjs')
const overflow=require('../skills/webapp-design/scripts/audit-overflow.cjs')
const layout=require('../skills/webapp-design/scripts/audit-responsive.cjs')
const theme=require('../skills/webapp-design/scripts/audit-theme.cjs')
const density=require('../skills/realtime-data-ui/scripts/audit-density.cjs')

async function test(page) {
  const run=(fn,selector,opts)=>page.evaluate(fn,{selector,...opts})
  await page.setContent(`<style>
    body{margin:0;background:white;color:#111}
    button{outline:3px solid blue;background:#eee}
    button::before{content:"";background:white}
    .other::before{background:black}
    .other{outline-color:transparent}
    .hidden{display:none}
    .low{color:#aaa}
    .mixed{background:linear-gradient(black,white)}
  </style>
  <button id="ref">PrivateLabel</button><button id="other">Second</button><button class="hidden"></button>
  <p class="low">PrivateLabel</p><p class="mixed">paint</p><p>normal</p>
  <svg><text fill="white">label</text></svg>`)
  const ref=await run(style,'#ref')
  assert.equal(style.compare(ref,await run(style,'#other')).status,'matched')
  await page.evaluate(()=>document.querySelector('#other').className='other')
  assert(style.compare(ref,await run(style,'#other')).differences.includes('outlineColor'))
  await page.evaluate(()=>{document.querySelector('#other').style.transition='color .16s ease'})
  assert(style.compare(ref,await run(style,'#other')).differences.includes('transitionProperty'))
  const pseudo={pseudo:'::before'}
  assert(style.compare(await run(style,'#ref',pseudo),await run(style,'#other',pseudo)).differences.includes('backgroundColor'))
  assert.equal((await run(style,'button')).status,'ambiguous')
  assert.equal(style.compare(ref,await run(style,'.hidden')).status,'inconclusive')
  const contrast=await run(theme,'p,text')
  assert.deepEqual([contrast.measured,contrast.unsupported,contrast.low],[2,2,1])
  assert.equal((await run(theme,'text')).status,'inconclusive')
  await page.evaluate(()=>{document.body.style.cssText='background:black;color:white'})
  assert.equal((await run(theme,'p')).low,0)
  assert(!JSON.stringify({ref,contrast}).includes('PrivateLabel'))

  await page.setContent(`<style>
    body{margin:0}
    .box{width:100px;overflow:hidden}
    .scroll{width:300px;overflow:auto}
    .scroll button{margin-left:160px}
    .fixed{position:fixed;top:700px}
    .wide{width:600px}
    table{border-spacing:0;table-layout:fixed;width:300px}
    td{padding:0;height:30px}
    .name{display:block;overflow:hidden;white-space:nowrap;text-overflow:ellipsis}
  </style>
  <div class="box"><div class="scroll"><button>go</button></div></div>
  <div class="fixed">save</div><div class="wide">sample</div>
  <table><tbody><tr><td><span class="name">x</span></td><td>2</td></tr>
  <tr><td><span class="name">${'PrivateLabel'.repeat(10)}</span></td><td>22</td></tr></tbody></table>`)
  assert.equal((await run(overflow,'button')).clipped,1)
  assert.equal((await run(overflow,'.name')).clipped,1)
  assert.equal((await run(overflow,'.absent')).status,'inconclusive')
  const result=await run(density,'table',{labels:{0:'.name'}})
  assert.equal(result.columns[0].clippedFraction,.5)
  assert.equal(result.columns[0].characters.p95,120)
  assert.equal(result.columns[1].characters.p50,1)
  assert.equal(result.rowPx.p90,30)
  assert(!JSON.stringify(result).includes('PrivateLabel'))
  await page.setViewportSize({width:375,height:650})
  const narrow=await run(layout,'.fixed')
  assert(narrow.pageOverflow>0)
  assert(narrow.regions[0].outsideY)
  await page.evaluate(()=>document.querySelector('.wide').remove())
  assert.equal((await run(layout,'.fixed')).status,'review')
  await page.setViewportSize({width:960,height:800})
  assert.equal((await run(layout,'.fixed')).status,'measured')
  await page.setContent('<style>main{height:120px;overflow:auto}article{height:24px}</style><main>'+
    '<article><span>row</span></article>'.repeat(550)+'</main>')
  await page.evaluate(()=>document.querySelector('main').scrollTop=99999)
  const more=await run(density,'main',{row:'article',cell:'span'})
  assert.deepEqual([more.sampled,more.rendered,more.fullyVisible],[500,550,5])
  assert.equal((await run(overflow,'main')).scrolling,1)
  assert.equal((await run(density,'table')).status,'inconclusive')
}
;(async()=>{
  const browser=await chromium.launch()
  try {
    await test(await browser.newPage())
    console.log('Component states, clipping, viewport, contrast and density checks passed')
  } finally {await browser.close()}
})().catch(error=>{console.error(error);process.exitCode=1})
