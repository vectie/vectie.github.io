import assert from 'node:assert/strict'
import fs from 'node:fs'
import test from 'node:test'

const routes = [
  'dist/client/index.html',
  'dist/client/plan/index.html',
  'dist/client/products/moonclaw/index.html',
  'dist/client/products/moonfort/index.html',
  'dist/client/products/lunanexa/index.html',
  'dist/client/products/lunaflux/index.html',
  'dist/client/products/lunacake/index.html',
  'dist/client/products/lunachip/index.html',
  'dist/client/products/moonfind/index.html',
  'dist/client/products/moonwatt/index.html',
]

test('Rabbita build exposes home, plan, MoonSuite, and LunaNexus routes', () => {
  for (const route of routes) assert.equal(fs.existsSync(route), true, route)
})

test('the complete Lunar Glyphs logo family for MoonSuite and LunaNexus is published', () => {
  for (const name of [
    'moonsuite',
    'lunanexus',
    'moonclaw',
    'moonbook',
    'moontown',
    'moonflow',
    'moondesk',
    'moongate',
    'moonproj',
    'moonfort',
    'lunanexa',
    'lunaflux',
    'lunaflex',
    'lunacake',
    'lunarein',
    'lunakine',
    'lunachip',
    'moonrobo',
    'moonmoon',
    'moonmold',
    'mooncast',
    'moonfind',
    'moonfish',
    'moonlink',
    'moonpoly',
    'moonwatt',
  ]) {
    const file = `dist/client/logos/${name}.svg`
    assert.equal(fs.existsSync(file), true, file)
    assert.match(fs.readFileSync(file, 'utf8'), /viewBox="0 0 512 512"/)
  }
})

test('the static shell loads the compiled MoonSuite + LunaNexus Rabbita app', () => {
  const html = fs.readFileSync('dist/client/index.html', 'utf8')
  assert.match(html, /<html lang="en">/)
  assert.match(html, /assets\/index-[^"']+\.js/)
  assert.match(html, /VECTIE · MOONBIT/)
  const assets = fs.readdirSync('dist/client/assets')
  const rabbitaEntry = assets.find((name) => name.includes('rabbita_main-entry'))
  assert.notEqual(rabbitaEntry, undefined)
  const app = fs.readFileSync(`dist/client/assets/${rabbitaEntry}`, 'utf8')
  assert.match(app, /Autonomous agents that innovate/)
  assert.match(app, /and build real futures\./)
  assert.match(app, /全自主智能体系统，/)
  assert.match(app, /持续创新，建造真实未来。/)
  assert.match(app, /LunaNexa/)
  assert.match(app, /LunaFlux/)
  assert.match(app, /LunaCake/)
  assert.match(app, /LunaChip/)
  assert.match(app, /MoonFort/)
  assert.match(app, /research_brief@v13/)
  assert.doesNotMatch(app, /月爪|月书|月枢|月栖智能体套件|向量贴贴/)
})

test('the production CSS uses the brand-new Vectie redesign system', () => {
  const assets = fs.readdirSync('dist/client/assets')
  const cssEntry = assets.find((name) => name.endsWith('.css'))
  assert.notEqual(cssEntry, undefined)
  const css = fs.readFileSync(`dist/client/assets/${cssEntry}`, 'utf8')
  assert.match(css, /Instrument Serif/)
  assert.match(css, /Plus Jakarta Sans/)
  assert.match(css, /\.constellation-card/)
  assert.match(css, /\.bento-grid/)
  assert.match(css, /\.luna-stage/)
})

test('branch-based GitHub Pages receives the compiled root artifact', () => {
  const html = fs.readFileSync('index.html', 'utf8')
  assert.match(html, /<html lang="en">/)
  assert.match(html, /assets\/index-[^"']+\.js/)
  assert.equal(
    fs.readdirSync('assets').some((name) => name.includes('rabbita_main-entry')),
    true,
  )
  assert.equal(fs.existsSync('products/moonclaw/index.html'), true)
  assert.equal(fs.existsSync('products/lunanexa/index.html'), true)
  assert.equal(fs.existsSync('products/lunacake/index.html'), true)
  assert.equal(fs.existsSync('plan/index.html'), true)
  for (const shot of [
    'moonclaw.png',
    'moonbook.png',
    'moontown.png',
    'moondesk.png',
    'moongate.png',
    'moonproj.png',
    'moonrobo.png',
    'moonmoon.png',
    'mooncast.png',
  ]) {
    assert.equal(fs.existsSync(`shots/${shot}`), true, shot)
  }
})
