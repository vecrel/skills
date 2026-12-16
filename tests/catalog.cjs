const assert=require('node:assert/strict')
const {chromium}=require(process.env.PLAYWRIGHT_PATH||'playwright')
const controls=require('../skills/webapp-design/scripts/rendered-controls.cjs')
;(async()=>{
  assert(process.argv[2],'Pass the catalog URL')
  const browser=await chromium.launch({executablePath:process.env.CHROME})
  try{
    const p=await browser.newPage()
    p.setDefaultTimeout(4000)
    const errors=[]
    p.on('pageerror',e=>errors.push(e.message))
    await p.goto(process.argv[2].split('#')[0]+'#library')
    await p.waitForSelector('.row')
    const group=p.locator('.services [role=radiogroup]')
    const rows=p.locator('.row')
    const active=group.locator('[aria-checked=true]')
    const x=()=>group.evaluate(el=>new DOMMatrix(getComputedStyle(el,'::before').transform).m41)
    const left=await active.evaluate(el=>el.offsetLeft)
    await p.waitForTimeout(300)
    const motion=await group.evaluate(async el=>{
      const button=el.querySelector('[aria-checked=true]')
      button.dispatchEvent(new KeyboardEvent('keydown',{key:'End',bubbles:true}))
      const offsets=[]
      for(let i=0;i<20;i++){
        await new Promise(requestAnimationFrame)
        const x=new DOMMatrix(getComputedStyle(el,'::before').transform).m41
        offsets.push(x)
        if(x>button.offsetLeft && x<el.lastElementChild.offsetLeft)break
      }
      return offsets
    })
    assert.equal(await rows.count(),1)
    const right=await active.evaluate(el=>el.offsetLeft)
    assert(motion.some(x=>x>left&&x<right),JSON.stringify(motion))
    await active.press('Home')
    await p.waitForTimeout(350)
    assert.equal(await x(),left)
    assert.equal(await rows.count(),4)
    await active.press('ArrowRight')
    assert.equal(await rows.count(),2)
    await group.locator('[data-value=star]').click()
    await rows.locator('button').click()
    assert.equal(await rows.count(),0)
    assert(await active.evaluate(el=>el.matches(':focus')))
    await active.press('Home')
    await rows.first().locator('button').click()
    assert.equal(await rows.first().locator('button').getAttribute('aria-pressed'),'true')
    for(const name of ['ghost','raised','destructive','primary']){
      await p.locator('[data-value='+name+']').click()
      assert.equal(await p.locator('.stage button').first().getAttribute('data-surface'),name)
    }
    const button=p.locator('.stage button').first()
    await button.click()
    assert(await button.isDisabled())
    await p.getByText('已完成').waitFor()
    await p.getByText('试运行').waitFor()
    const rendered=await p.evaluate(controls)
    assert.deepEqual(rendered.filter(c=>c.tag==='select'||c.type==='date'||c.type==='month'),[])
    assert.equal(rendered.filter(c=>c.role==='combobox'||c.role==='switch').length,2)
    assert(await p.locator('form input:not([data-v-field])').evaluateAll(nodes=>nodes.every(n=>n.type==='hidden'||(n.tabIndex===-1&&n.getBoundingClientRect().width<=1))))
    await p.emulateMedia({reducedMotion:'reduce'})
    for(const width of [1280,881,880,390,320]){
      await p.setViewportSize({width,height:840})
      for(const theme of ['dark','light']){
        await p.locator('[data-value='+theme+']').click()
        assert.equal(await p.locator('.catalog').getAttribute('data-surface-theme'),theme)
        assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))
        assert(await p.locator('.row span, button').evaluateAll(nodes=>nodes.every(e=>e.scrollWidth<=e.clientWidth+1)))
        assert.equal(await group.evaluate(el=>getComputedStyle(el,'::before').transitionDuration),'0s')
      }
    }
    assert.deepEqual(errors,[])
    console.log('Catalog filtering, focus, motion, loading, themes and widths passed')
  }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
