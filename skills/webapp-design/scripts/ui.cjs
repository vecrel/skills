#!/usr/bin/env node
const fs=require('node:fs')
const path=require('node:path')
const assets=path.join(__dirname,'../assets/starter')
const read=name=>fs.readFileSync(path.join(assets,name+'.tpl'),'utf8')

function sources(){
  return {
    'surfaces.css':read('surfaces.css'),
    ...Object.fromEntries(['charts','overlays','data-table','shell'].map(name=>['components/'+name+'.tsx',read(name+'.tsx')])),
    'components/surface-controls.tsx':read('surface-controls.tsx'),
    'components/identity.tsx':read('identity.tsx'),
    'components/fields.tsx':read('fields.tsx'),
    'components/date-picker.tsx':read('date-picker.tsx'),
  }
}

function exportKit(dir){
  const files=sources()
  // A new directory keeps imports local and prevents mixing versions.
  fs.mkdirSync(dir)
  fs.mkdirSync(path.join(dir,'components'))
  for(const [name,body] of Object.entries(files))
    fs.writeFileSync(path.join(dir,name),body,{flag:'wx'})
}

module.exports={sources,exportKit}
if(require.main===module){
  const [action,dir,...other]=process.argv.slice(2)
  try{
    if(!dir || other.length || !['export','preview'].includes(action))
      throw Error('Usage: node ui.cjs export|preview <new-directory>')
    if(action==='export')exportKit(dir)
    else {
      const {generate,plan}=require('./scaffold.cjs')
      generate(dir,plan(),{catalog:true})
    }
  } catch(e){console.error(e.message);process.exitCode=1}
}
