#!/usr/bin/env node
// Fetch only the named, pinned helper directories. Never evaluate their code.
const fs = require('node:fs')
const path = require('node:path')
const os = require('node:os')
const {createHash} = require('node:crypto')
const {execFileSync} = require('node:child_process')
const manifest = require('../dependencies.json')

function digest(root) {
  const hash = createHash('sha256')
  function visit(dir) {
    for (const name of fs.readdirSync(dir).sort()) {
      const file = path.join(dir, name)
      const stat = fs.lstatSync(file)
      if (stat.isDirectory()) visit(file)
      else if (stat.isFile()) {
        const key = path.relative(root, file).split(path.sep).join('/')
        hash.update(key + '\0' + stat.size + '\0').update(fs.readFileSync(file))
      } else throw Error('Unsupported file or link in helper')
    }
  }
  visit(root)
  return hash.digest('hex')
}

function select(keys) {
  if (keys.length < 1 || keys.length > 2) throw Error('Select one or two focuses')
  if (keys.includes('visual') && keys.includes('redesign')) throw Error('Choose visual OR redesign')
  return [...new Set(keys)].map(key => {
    if (!Object.hasOwn(manifest,key)) throw Error('Unknown focus. Choose ' + Object.keys(manifest).join(', '))
    const entry = manifest[key]
    if (!/^[a-z0-9-]+$/.test(entry.name) || !/^[\w-]+\/[\w-]+$/.test(entry.repo) ||
        !['skills/'+entry.name, '.agents/skills/'+entry.name].includes(entry.dir) ||
        !/^[a-f0-9]{40}$/.test(entry.commit) || !/^[a-f0-9]{64}$/.test(entry.sha256))
      throw Error('Invalid dependency pin for ' + key)
    return entry
  })
}

function hasShadcn(project) {
  const read = name => {
    try { return JSON.parse(fs.readFileSync(path.join(project,name),'utf8')) }
    catch { return {} }
  }
  const config = read('components.json'), pkg = read('package.json')
  return Boolean(config?.$schema?.includes?.('ui.shadcn.com/') ||
    (config?.aliases?.components && config?.style && config?.tailwind) ||
    pkg?.dependencies?.shadcn || pkg?.devDependencies?.shadcn)
}

function matches(dir, spec) {
  try {
    return digest(dir) === spec.sha256 &&
      fs.readFileSync(path.join(dir,'SKILL.md'),'utf8').split(/\r?\n/).includes('name: '+spec.name)
  } catch { return false }
}

function fetchPinned(tmp, spec) {
  // Isolate Git config, hooks, credential helpers and URL rewrites.
  const env = Object.fromEntries(Object.entries(process.env).filter(([k])=>!/^GIT_/i.test(k)))
  // Honor the user's GitHub proxy without inheriting unrelated global Git options.
  if (!env.https_proxy && !env.HTTPS_PROXY) {
    try {
      const proxy = execFileSync('git',['config','--global','--get-urlmatch','http.proxy','https://github.com/'],
        {cwd:tmp, env, stdio:'pipe',encoding:'utf8',timeout:3000}).trim()
      if (proxy) env.https_proxy = proxy
    } catch { /* No global proxy configured. */ }
  }
  Object.assign(env, {GIT_CONFIG_NOSYSTEM:'1',GIT_CONFIG_GLOBAL:os.devNull,
    GIT_TERMINAL_PROMPT:'0',GIT_ALLOW_PROTOCOL:'https'})
  const git = (...args) => execFileSync('git', ['-c','core.autocrlf=false','-c','http.followRedirects=false','-c','http.lowSpeedLimit=1','-c','http.lowSpeedTime=20',...args],
    {cwd:tmp, env, timeout:60000, stdio:'pipe', encoding:'utf8'})
  git('init','--quiet','--template=')
  // Match the committed bytes even if upstream .gitattributes requests CRLF.
  fs.mkdirSync(path.join(tmp,'.git','info'),{recursive:true})
  fs.writeFileSync(path.join(tmp,'.git','info','attributes'),'* -text -eol -filter -ident -working-tree-encoding\n')
  git('remote','add','origin','https://github.com/'+spec.repo+'.git')
  git('fetch','--quiet','--no-tags','--filter=blob:none','--depth=1','origin',spec.commit)
  if (git('rev-parse','FETCH_HEAD').trim() !== spec.commit) throw Error('Commit mismatch')
  const tree = git('ls-tree','-r',spec.commit,'--',spec.dir)
  if (!tree.trim() || tree.trimEnd().split('\n').some(line=>!/^100(644|755) blob /.test(line)))
    throw Error('Unexpected file type in upstream tree')
  git('sparse-checkout','set','--no-cone','/'+spec.dir+'/')
  git('checkout','--quiet','--detach',spec.commit)
  return path.join(tmp,spec.dir)
}

function ensure(spec, project, {offline=false,check=false,home=os.homedir()}={}) {
  const {name,commit} = spec
  const result = (status, dir) => ({name,status,commit,...(dir && {entry:path.join(dir,'SKILL.md')})})
  if (name === 'shadcn' && !hasShadcn(project)) return result('not-applicable')
  for (const base of [project,home]) {
    for (const folder of ['.agents','.codex','.claude']) {
      const candidate = path.join(base,folder,'skills',name)
      if (matches(candidate,spec)) return result('existing',candidate)
    }
  }
  let root = project
  for (const part of ['.agents','.webapp-design']) {
    root = path.join(root,part)
    if (fs.lstatSync(root,{throwIfNoEntry:false})) {
      if (!fs.lstatSync(root).isDirectory()) throw Error('Unsafe project cache path')
    } else if (!check && !offline) {
      fs.mkdirSync(root,{mode:0o700})
      if (part === '.webapp-design') fs.writeFileSync(path.join(root,'.gitignore'),'*\n',{flag:'wx'})
    }
  }
  const target = path.join(root,name+'-'+commit)
  const stat = fs.lstatSync(target,{throwIfNoEntry:false})
  if (stat) {
    if (!stat.isDirectory() || !matches(target,spec)) throw Error('Local copy differs from pin. Left untouched.')
    return result('cached',target)
  }
  if (check || offline) return result('missing')
  const tmp = fs.mkdtempSync(path.join(root,'.fetch-'))
  try {
    const dir = fetchPinned(tmp,spec)
    if (!matches(dir,spec)) throw Error('Content verification failed')
    try { fs.renameSync(dir,target) }
    catch (e) {
      if (!fs.lstatSync(target,{throwIfNoEntry:false})?.isDirectory() || !matches(target,spec)) throw e
      return result('cached',target)
    }
    return result('installed',target)
  } finally { fs.rmSync(tmp,{recursive:true,force:true}) }
}

module.exports = {digest, select, ensure, hasShadcn}
if (require.main === module) {
  const args = process.argv.slice(2)
  const check = args.includes('--check'), offline = args.includes('--offline') || process.env.WEBAPP_DESIGN_OFFLINE === '1'
  try {
    if (args.some(k=>k.startsWith('-') && !['--check','--offline','--json'].includes(k))) throw Error('Unknown flag')
    const specs = select(args.filter(k=>!k.startsWith('-')))
    const results = specs.map(spec=>{
      try {return ensure(spec,process.cwd(),{check,offline})}
      catch (err) {return {name:spec.name,status:'unavailable',reason:err.status != null || err.code ? 'Git or filesystem unavailable. Check connectivity, Git and permissions.' : err.message}}
    })
    if (args.includes('--json')) console.log(JSON.stringify(results))
    else for (const r of results) console.log(r.name,r.status,r.entry || r.reason || '')
    if (results.some(r=>r.status==='unavailable' || (!check && r.status==='missing'))) process.exitCode=1
  } catch (err) {console.error(err.message);process.exitCode=2}
}
