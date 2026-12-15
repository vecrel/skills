const assert = require('node:assert/strict')
const fs = require('node:fs')
const os = require('node:os')
const path = require('node:path')
const {execFileSync} = require('node:child_process')
const script = require.resolve('../skills/webapp-design/scripts/scaffold.cjs')
const {plan,generate} = require(script)
const root=fs.mkdtempSync(path.join(os.tmpdir(),'starter-test-'))
try {
  const preview=JSON.parse(execFileSync(process.execPath,[script,'--plan','--preset','dashboard','--with','motion,query'],{cwd:root}))
  assert.deepEqual(fs.readdirSync(root),[])
  assert.deepEqual(preview.features,['table','charts','motion','query'])
  assert.throws(()=>plan('next','minimal',['router']))
  assert.throws(()=>plan('vite','unknown'))
  assert.throws(()=>plan('vite','minimal',['not-a-package']))
  for (const framework of ['vite','next']) {
    for (const preset of ['minimal','dashboard','operations','workflow']) {
      const target=path.join(root,framework+preset)
      const config=plan(framework,preset)
      generate(target,config)
      const inset=['dashboard','operations'].includes(preset)
      assert.equal(config.layout,inset?'inset':'simple')
      for(const name of ['components/services.tsx','components/surface-controls.tsx','surfaces.css']){
        assert(fs.existsSync(path.join(target,'src',name)))
      }
      const pkg=JSON.parse(fs.readFileSync(path.join(target,'package.json')))
      const ui=JSON.parse(fs.readFileSync(path.join(target,'components.json')))
      assert.equal(ui.rsc,framework==='next')
      assert.equal(ui.style,'base-nova')
      assert.equal(ui.registries['@reui'],'https://reui.io/r/{style}/{name}.json')
      assert(fs.existsSync(path.join(target,ui.tailwind.css)))
      assert.equal(!!pkg.dependencies.next,framework==='next')
      assert.equal(!!pkg.devDependencies.vite,framework==='vite')
      assert.equal(!!pkg.dependencies.recharts,['operations','dashboard'].includes(preset))
      assert.equal(!!pkg.devDependencies.vitest,preset==='operations')
      for(const family of ['geist','geist-mono']){
        assert.equal(!!pkg.dependencies['@fontsource-variable/'+family],preset==='operations')
      }
      assert.equal(!!pkg.dependencies.motion,preset==='workflow')
      assert.throws(()=>generate(target,config),/empty/)
      assert.deepEqual(JSON.parse(fs.readFileSync(path.join(target,'package.json'))),pkg)
    }
  }
  console.log('Scaffold plans, frameworks, presets and overwrite guards passed')
} finally {fs.rmSync(root,{recursive:true,force:true})}
