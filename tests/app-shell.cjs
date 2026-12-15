const {chromium}=require(process.env.PLAYWRIGHT_PATH||'playwright')
const assert=require('node:assert/strict')
;(async()=>{
 assert(process.argv.length>2,'Pass a running dashboard or operations starter URL')
 const b=await chromium.launch({executablePath:process.env.CHROME})
 try{
  for (const url of process.argv.slice(2)){
   const p=await b.newPage({viewport:{width:1250,height:800}})
   p.setDefaultTimeout(3500)
   const errors=[]
   p.on('pageerror',e=>errors.push(e.message))
   await p.goto(url)
   await p.waitForTimeout(450)
   if(await p.locator('.operations').count()){
     const bar=p.locator('.operations-bar')
     await bar.locator('.shell-search').click()
     await p.waitForSelector('.shell-commands input')
     await p.keyboard.press('Escape')
     await p.waitForSelector('.shell-commands',{state:'hidden'})
     assert.equal(await p.locator('.shell-side .shell-search:visible').count(),0)
     assert(await p.evaluate(()=>document.fonts.check('14px Geist') && document.body.scrollWidth<=innerWidth))
   }
   const group=p.locator('[data-ui-segments]')
   const reset=p.getByRole('button',{name:'Reset'})
   assert(await reset.isDisabled())
   const first=group.locator('button').first()
   await first.focus()
   const trace=group.evaluate(el=>new Promise(resolve=>{
     const positions=new Set(),start=performance.now()
     function frame(){
       const x=new DOMMatrix(getComputedStyle(el,'::before').transform).m41
       positions.add(x)
       if(performance.now()-start<470)requestAnimationFrame(frame)
       else resolve([positions.size,Math.abs(x-el.querySelector('[aria-checked=true]').offsetLeft)])
     }
     frame()
   }))
   await p.keyboard.press('ArrowRight')
   const [steps,error]=await trace
   assert(steps>2&&error<1)
   assert.equal(await group.locator('[aria-checked=true]').innerText(),'Latency')
   assert.equal(await p.locator('tbody:visible tr:first-child th').innerText(),'Payments')
   await p.keyboard.press('Home')
   await p.keyboard.press('End')
   await reset.click()
   assert(await reset.isDisabled())
   assert.equal(await first.getAttribute('aria-checked'),'true')
   await p.click('[aria-label="Collapse sidebar"]')
   await p.waitForTimeout(300)
   assert(await p.locator('main').evaluate(el=>el.getBoundingClientRect().left===64))
   if(await p.locator('.operations').count()){
     const bar=p.locator('.operations-bar')
     assert(await bar.evaluate(el=>[...el.querySelectorAll('button,strong')].every(node=>{
       const r=node.getBoundingClientRect(),bounds=el.getBoundingClientRect()
       return r.top>=bounds.top && r.bottom<=bounds.bottom
     })))
   }
   await p.reload()
   await p.waitForSelector('.rail')
   await p.focus('nav [href="#services"]')
   await p.waitForSelector('.rail-hint')
   await p.click('nav [href="#services"]')
   await p.waitForSelector('h1:text("Services")')
   await p.click('[aria-label="Dark theme"]')
   await p.waitForSelector('.shell.dark')
   const levels=await group.evaluate(el=>{
     const luma=(node,pseudo)=>{
       const rgb=getComputedStyle(node,pseudo).backgroundColor.match(/[0-9.]+/g).map(Number)
       if(rgb.length===4 && rgb[3]===0)throw Error('Expected a solid control surface')
       return rgb[0]*.213+rgb[1]*.715+rgb[2]*.072
     }
     const tabs=document.querySelector('[role=tablist]')
     return {page:luma(el.closest('main')),track:luma(el),thumb:luma(el,'::before'),
       tabs:luma(tabs),selected:luma(tabs.querySelector('.tab-track'))}
   })
   assert(levels.track<levels.page && levels.thumb>levels.page)
   assert.equal(levels.tabs,levels.track)
   assert.equal(levels.selected,levels.thumb)
   await p.keyboard.press('Control+k')
   await p.fill('.shell-commands input','over')
   await p.keyboard.press('Enter')
   await p.waitForSelector('h1:text("Overview")')
   await p.setViewportSize({width:360,height:740})
   await p.click('.shell-menu')
   await p.click('.shell-drawer .shell-search')
   await p.keyboard.press('Escape')
   await p.waitForSelector('.shell-commands',{state:'hidden'})
   await p.waitForSelector('.shell-drawer')
   await p.keyboard.press('Escape')
   await p.waitForSelector('.shell-menu:focus')
   await p.click('.shell-menu')
   await p.click('.shell-drawer nav [href="#services"]')
   await p.waitForSelector('h1:text("Services")')
   assert(await p.evaluate(()=>document.body.scrollWidth<=innerWidth))
   await p.setViewportSize({width:1000,height:800})
   await p.waitForSelector('.rail aside:visible')
   await p.emulateMedia({reducedMotion:'reduce'})
   await p.click('[aria-label="Expand sidebar"]')
   assert.equal(await p.locator('.shell').evaluate(el=>el.getAnimations().length),0)
   assert.deepEqual(errors,[])
   console.log(url,'rail, persistence, search, mobile, reduced motion OK')
   await p.close()
  }
 }finally{await b.close()}
})()
