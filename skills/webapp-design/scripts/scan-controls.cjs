#!/usr/bin/env node
// Read source as text only. Findings are candidates, not a verdict on rendered UI.
const fs = require('node:fs')
const path = require('node:path')
const ignore = new Set(['.git', '.next', '.nuxt', '.venv', 'node_modules', 'dist', 'build', 'vendor', 'coverage', '.agents', '.codex', '.claude', '.serena'])
const extensions = /\.(?:[cm]?[jt]sx?|html?|vue|svelte|astro|php|erb|twig|hbs|ejs|razor|cshtml)$/i

function inspect(source, file) {
  const hits = []
  const add = (offset, kind, control) => hits.push({offset, kind, control})
  // Preserve offsets for line numbers. Keep markup in template literals and JS strings.
  const masked = source.replace(/<!--[\s\S]*?-->|\/\*[\s\S]*?\*\/|^[ \t]*\/\/[^\n]*/gm,
    s => s.replace(/[^\n]/g, ' '))
  for (const m of masked.matchAll(/(?<![\w$.])(?:(?:window|globalThis|self)\s*\??\.\s*)?(alert|confirm|prompt)\s*(?:\?\.)?\s*\(/g)) {
    if (!/function\s+$/.test(masked.slice(Math.max(0,m.index-32),m.index))) add(m.index, 'dialog', m[1])
  }
  for (const m of masked.matchAll(/<(select|input|textarea|dialog|datalist)(?=[\s/>])(?:[^<>"']|"[^"]*"|'[^']*')*>/gi)) {
    const tag = m[1].toLowerCase()
    if (m[1] !== tag && m[1] !== m[1].toUpperCase()) continue // JSX components
    const type = m[0].match(/\s(?:[:@]|v-bind:)?type\s*=\s*\{?\s*["']?([\w-]+)/i)
    const value = type?.[1].toLowerCase()
    const name = tag === 'input' ? 'input:' + (value || 'default/dynamic') : tag
    const hidden = /\shidden(?=\s|\/?\>)/i.test(m[0]) || (tag === 'input' && value === 'hidden')
    const picker = ['select','datalist'].includes(tag) || (tag === 'input' && ['date','month','week','time','datetime-local','color'].includes(value))
    add(m.index, hidden ? 'hidden-candidate' : picker ? 'picker' : 'style', name)
  }
  for (const m of masked.matchAll(/\bcreateElement\(\s*['"](select|input|textarea|dialog|datalist)['"]/g)) {
    add(m.index, 'dynamic', m[1])
  }
  for (const m of masked.matchAll(/\.type\s*=\s*['"](date|month|week|time|datetime-local|color|file|checkbox|radio)['"]/g)) {
    add(m.index, 'dynamic', 'input:' + m[1])
  }
  const result = []
  let line = 1, start = 0
  for (const {offset, kind, control} of hits.sort((a,b) => a.offset-b.offset)) {
    for (let i=start; i<offset; i++) if (source[i] === '\n') line++
    start = offset
    result.push({file, line, kind, control})
  }
  return result
}

function scan(roots) {
  const seen = new Set(), findings = []
  function visit(file) {
    file = path.resolve(file)
    if (seen.has(file)) return
    seen.add(file)
    const stat = fs.lstatSync(file)
    if (stat.isSymbolicLink()) return
    if (stat.isDirectory()) {
      for (const child of fs.readdirSync(file).sort()) {
        if (!ignore.has(child)) visit(path.join(file, child))
      }
    } else if (stat.isFile() && extensions.test(file) && !/\.min\.[cm]?js$/i.test(file)) {
      files++
      findings.push(...inspect(fs.readFileSync(file,'utf8'), path.relative(process.cwd(), file)))
    }
  }
  let files = 0
  roots.forEach(visit)
  if (!files) throw Error('No supported source files scanned')
  return {files, findings}
}
module.exports = {inspect, scan}
if (require.main === module) {
  const args = process.argv.slice(2)
  const roots = args.filter(a => !a.startsWith('--'))
  try {
    if (args.some(a => a.startsWith('--') && !['--json','--strict'].includes(a))) throw Error('Use [--json] [--strict] [files or directories]')
    const result = scan(roots.length ? roots : ['.'])
    if (args.includes('--json')) console.log(JSON.stringify(result))
    else {
      for (const r of result.findings) console.log(r.file + ':' + r.line, r.kind, r.control)
      console.log(result.files + ' files, ' + result.findings.length + ' candidates. Verify rendered states.')
    }
    if (args.includes('--strict') && result.findings.some(r => r.kind === 'dialog')) process.exitCode = 1
  } catch (error) {
    console.error(error.message)
    process.exitCode = 2
  }
}
