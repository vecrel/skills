#!/usr/bin/env node
const fs = require('node:fs')
const path = require('node:path')
const root = path.join(__dirname,'../assets/starter')
const stack = require('../assets/starter/stack.json')
const json = x => JSON.stringify(x,null,2)+'\n'

function plan(framework='vite',preset='minimal',withFeatures=[]) {
  if (!Object.hasOwn(stack.frameworks,framework)) throw Error('Choose vite or next')
  if (!Object.hasOwn(stack.presets,preset)) throw Error('Unknown preset: '+preset)
  const features = [...new Set([...stack.presets[preset],...withFeatures])]
  for (const key of features) {
    if (!Object.hasOwn(stack.features,key)) throw Error('Unknown feature: '+key)
    if (key==='router' && framework==='next') throw Error('Next already includes routing')
  }
  const pkg = {name:'webapp',private:true,version:'0.1.0',type:'module',
    engines:{node:'^22.13.0 || ^24.0.0 || >=26.0.0'},
    scripts:{...(framework==='vite'?{dev:'vite',build:'tsc --noEmit && vite build',preview:'vite preview'}:
      {dev:'next dev',build:'next build',start:'next start'}),typecheck:'tsc --noEmit'},
    dependencies:{},devDependencies:{}}
  if (features.includes('test')) pkg.scripts.test='vitest run'
  for (const group of [stack.base,stack.frameworks[framework],...features.map(key=>stack.features[key])]) {
    for (const field of ['dependencies','devDependencies']) Object.assign(pkg[field],group[field])
  }
  return {framework,preset,layout:['dashboard','operations'].includes(preset)?'inset':'simple',features,pkg,registry:stack.registry}
}

function generate(target,selection,{catalog=false}={}) {
  if(catalog && (selection.framework!=='vite' || selection.preset!=='minimal')) throw Error('Catalog uses the Vite minimal preset')
  const {pkg,framework,registry,features}=selection
  const next=framework==='next'
  const inset = selection.layout==='inset'
  const operations = selection.preset==='operations'
  const template = name => fs.readFileSync(path.join(root,name+'.tpl'),'utf8')
  const files = {
    'package.json':json(pkg),
    'components.json':json({
      $schema:'https://ui.shadcn.com/schema.json',style:registry.style,rsc:next,tsx:true,
      tailwind:{config:'',css:'src/styles.css',baseColor:'neutral',cssVariables:true,prefix:''},
      iconLibrary:'lucide',aliases:{components:'@/components',ui:'@/components/ui',lib:'@/lib',utils:'@/lib/utils',hooks:'@/hooks'},
      registries:{'@reui':registry.url}
    }),
    'tsconfig.json':json({compilerOptions:{target:'ES2022',lib:['DOM','DOM.Iterable','ESNext'],
      strict:true,noEmit:true,allowJs:false,skipLibCheck:true,jsx:'react-jsx',module:'ESNext',
      moduleResolution:'bundler',resolveJsonModule:true,esModuleInterop:true,isolatedModules:true,
      paths:{'@/*':['./src/*']},...(next?{plugins:[{name:'next'}],incremental:true}:{types:['vite/client','node']})},
      include:['src/**/*.ts','src/**/*.tsx',...(next?['next-env.d.ts','.next/types/**/*.ts','.next/dev/types/**/*.ts']:['vite.config.ts'])],exclude:['node_modules']}),
    '.gitignore':'node_modules/\ndist/\n.next/\nnext-env.d.ts\n*.tsbuildinfo\n.env*\n',
    'src/lib/utils.ts':"import { clsx, type ClassValue } from 'clsx'\nimport { twMerge } from 'tailwind-merge'\n\nexport function cn(...inputs: ClassValue[]) { return twMerge(clsx(inputs)) }\n",
    'src/styles.css':template('styles.css')+(inset?template('app-shell.css'):'')+
      (features.includes('typography')?template('typography.css'):'')+
      (operations?template('operations.css'):''),
    ...Object.fromEntries(Object.entries(require('./ui.cjs').sources()).map(([name,body])=>['src/'+name,body])),
    'src/components/services.tsx':template('services.tsx'),
    'src/components/workspace.tsx':template(inset?'app-shell.tsx':'workspace.tsx').replace('__OPERATIONS__',String(operations))
  }
  if (next) {
    files['src/styles.d.ts']="declare module '*.css'\n"
    files['postcss.config.mjs']="export default { plugins: { '@tailwindcss/postcss': {} } }\n"
    files['src/app/layout.tsx'] = `import '../styles.css'
import type { ReactNode } from 'react'

export const metadata = { title: 'Workspace' }
export default function Layout({children}: {children: ReactNode}) {
  return <html lang="en"><body>{children}</body></html>
}
`
    files['src/app/page.tsx']="import Workspace from '@/components/workspace'\nexport default function Page() { return <Workspace /> }\n"
  } else {
    files['vite.config.ts']=`import { fileURLToPath } from 'node:url'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'

export default defineConfig({
  plugins: [react(), tailwindcss()],
  resolve: { alias: { '@': fileURLToPath(new URL('./src', import.meta.url)) } }
})
`
    files['index.html']='<!doctype html>\n<html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Workspace</title></head>\n<body><div id="root"></div><script type="module" src="/src/main.tsx"></script></body></html>\n'
    files['src/main.tsx']=`import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import Workspace from '@/components/workspace'
import './styles.css'

createRoot(document.getElementById('root')!).render(<StrictMode><Workspace /></StrictMode>)
`
  }
  if (catalog) {
    delete files['src/components/services.tsx']
    delete files['src/lib/utils.ts']
    delete files['components.json']
    files['src/components/workspace.tsx']=template('catalog.tsx')
    for(const name of fs.readdirSync(path.join(root,'fonts')))files['src/fonts/'+name]=fs.readFileSync(path.join(root,'fonts',name))
    files['src/components/console.tsx']=template('console.tsx')
    files['src/components/registry.ts']=template('registry.ts')
    files['src/styles.css']="@import './surfaces.css';\n"+template('catalog.css')
    files['index.html']=files['index.html'].replace('lang="en"','lang="zh-CN"').replace('<title>Workspace','<title>Vecrel Design System')
  }
  if (features.includes('test')) files['src/lib/utils.test.ts'] = `import { expect, test } from 'vitest'
import { cn } from './utils'

test('the last spacing override wins', () => {
  expect(cn('px-2', false, 'px-4')).toBe('px-4')
})
`
  // Build the full plan before touching disk. Never merge into an existing application.
  const stat=fs.lstatSync(target,{throwIfNoEntry:false})
  if (stat && (!stat.isDirectory() || fs.readdirSync(target).length)) throw Error('Target must be a new or empty directory')
  for (const [file,body] of Object.entries(files)) {
    const dest=path.join(target,file)
    fs.mkdirSync(path.dirname(dest),{recursive:true})
    fs.writeFileSync(dest,body,{flag:'wx'})
  }
}

module.exports={plan,generate}
if (require.main===module) {
  try {
    const args=process.argv.slice(2)
    if (args.includes('--help')) {
      console.log('scaffold.cjs [target] [--framework vite|next] [--preset '+Object.keys(stack.presets).join('|')+'] [--with a,b] [--plan]')
      console.log('Features: '+Object.keys(stack.features).join(', '))
      process.exit(0)
    }
    let target,framework,preset,preview=false
    const extra=[]
    while(args.length) {
      const arg=args.shift()
      if(arg==='--plan') preview=true
      else if(['--framework','--preset','--with'].includes(arg)){
        const val=args.shift()
        if(!val || val.startsWith('-')) throw Error('Missing value for '+arg)
        if(arg==='--framework') framework=val
        if(arg==='--preset') preset=val
        if(arg==='--with') extra.push(...val.split(','))
      }else if(!target && !arg.startsWith('-')) target=arg
      else throw Error('Unexpected argument: '+arg)
    }
    const selection=plan(framework,preset,extra)
    if(preview) process.stdout.write(json(selection))
    else {
      if(!target) throw Error('Specify a new directory or use --plan')
      generate(path.resolve(target),selection)
      console.log('Created '+selection.framework+' project in '+target+'. Run npm install and npm run dev there.')
    }
  }catch(error){console.error(error.message); process.exitCode=1}
}
