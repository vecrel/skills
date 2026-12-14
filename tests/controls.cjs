const assert = require('node:assert/strict')
const fs = require('node:fs')
const os = require('node:os')
const path = require('node:path')
const {spawnSync} = require('node:child_process')
const scanner = require.resolve('../skills/webapp-design/scripts/scan-controls.cjs')
const {inspect} = require(scanner)
const inspectPage = require('../skills/webapp-design/scripts/rendered-controls.cjs')
const {chromium} = require(process.env.PLAYWRIGHT_PATH || 'playwright')

function sourceChecks() {
  const root = fs.mkdtempSync(path.join(os.tmpdir(),'controls-'))
  const run = (...args) => spawnSync(process.execPath,[scanner,...args],{cwd:root, encoding:'utf8'})
  try {
    assert.equal(run().status,2)
    fs.mkdirSync(path.join(root,'node_modules'))
    fs.writeFileSync(path.join(root,'node_modules','other.js'),'alert(1)')
    fs.writeFileSync(path.join(root,'page.vue'), `
      <select hidden></select><input type="checkbox" />
      <input
        type="datetime-local">
      <input type={'date'} />
      <datalist id="cities"></datalist>
      <Select/><Input type="time"/>
      <!-- <input type="month"> -->
      <script>
        // alert('ignore')
        const s = '<select class="ui"></select>'
        document.createElement('input').type='color'
        app.confirm('ignore')
      </script>`)
    const clean = run('--strict','--json')
    assert.equal(clean.status,0)
    const {files,findings} = JSON.parse(clean.stdout)
    assert.equal(files,1)
    assert.deepEqual(findings.map(r=>r.kind),['hidden-candidate','style','picker','picker','picker','picker','dynamic','dynamic'])
    assert.equal(findings[2].line,3)
    fs.writeFileSync(path.join(root,'actions.tsx'),"window.alert('private'); if(confirm('ok')) globalThis.prompt('message')")
    const strict = run('--strict','--json','.')
    assert.equal(strict.status,1)
    assert(!strict.stdout.includes('private'))
    assert.equal(JSON.parse(strict.stdout).findings.filter(r=>r.kind==='dialog').length,3)
    assert.equal(run('actions.tsx').status,0)
    for (const type of ['date','month','week','time','datetime-local','color']) {
      assert.equal(inspect('<input type="'+type+'">','form')[0].kind,'picker')
    }
  } finally { fs.rmSync(root,{recursive:true,force:true}) }
}

async function main() {
  sourceChecks()
  const browser = await chromium.launch()
  try {
    const page = await browser.newPage()
    await page.setContent(`
      <select id="period"><option>Private value</option></select>
      <button role="combobox" aria-expanded="false">Period</button>
      <section hidden><input id="when" type="date"></section>
      <div id="shadow"></div>`)
    await page.evaluate(()=>{
      document.querySelector('#period').hidden = true
      document.querySelector('#shadow').attachShadow({mode:'open'}).innerHTML='<input type="month">'
    })
    const before = await page.evaluate(inspectPage)
    assert.deepEqual(before.map(x=>x.state),['hidden-or-zero-size','rendered','hidden-or-zero-size','rendered'])
    assert(!JSON.stringify(before).includes('Private value'))
    await page.evaluate(()=>{
      document.querySelector('section').hidden = false
      document.querySelector('button').setAttribute('aria-expanded','true')
    })
    const after = await page.evaluate(inspectPage)
    assert.equal(after[1].expanded,'true')
    assert.equal(after[2].type,'date')
    assert.equal(after[2].state,'rendered')
    console.log('Source scan, hidden backing controls and conditional pickers passed')
  } finally {await browser.close()}
}
main().catch(error=>{console.error(error);process.exitCode=1})
