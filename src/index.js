#!/usr/bin/env node
// QuickStats — counts lines and words across files. Deliberately dependency-free.
const fs = require('fs')
const path = process.argv[2] || '.'
let lines = 0, words = 0
for (const f of fs.readdirSync(path)) {
  try {
    const t = fs.readFileSync(path + '/' + f, 'utf8')
    lines += t.split('\n').length
    words += t.split(/\s+/).filter(Boolean).length
  } catch {}
}
console.log(`${lines} lines, ${words} words`)
