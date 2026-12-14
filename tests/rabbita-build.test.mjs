import assert from 'node:assert/strict'
import fs from 'node:fs'
import test from 'node:test'

const routes = [
  'dist/client/index.html',
  'dist/client/plan/index.html',
  'dist/client/products/moonclaw/index.html',
  'dist/client/products/moonfort/index.html',
  'dist/client/products/moonos/index.html',
  'dist/client/products/lunanexa/index.html',
  'dist/client/products/lunaflux/index.html',
  'dist/client/products/lunacake/index.html',
  'dist/client/products/lunagrad/index.html',
  'dist/client/products/lunachip/index.html',
  'dist/client/products/moonfind/index.html',
  'dist/client/products/moonbird/index.html',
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
    'moonos',
    'lunanexa',
    'lunaflux',
    'lunaflex',
    'lunacake',
    'lunarein',
    'lunakine',
    'lunachip',
    'lunagrad',
    'moonrobo',
    'moonmoon',
    'moonmold',
    'mooncast',
    'moonfind',
    'moonfish',
    'moonlink',
    'moonpoly',
    'moonwatt',
    'moonbird',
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
  assert.match(html, /VECTIE · MOONVIS SMOKED SPATIAL GLASS/)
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
  assert.match(app, /LunaGrad/)
  assert.match(app, /MoonFort/)
  assert.match(app, /MoonOS/)
  assert.match(app, /MoonBird/)
  assert.match(app, /MoonRend/)
  assert.match(app, /research_brief@v13/)
  assert.doesNotMatch(app, /moongeph|mooncatch/i)
  assert.doesNotMatch(app, /月爪|月书|月枢|月栖智能体套件|向量贴贴/)
})

test('the production CSS uses the unified MoonVis Smoked Spatial Glass system', () => {
  const assets = fs.readdirSync('dist/client/assets')
  const cssEntry = assets.find((name) => name.endsWith('.css'))
  assert.notEqual(cssEntry, undefined)
  const css = fs.readFileSync(`dist/client/assets/${cssEntry}`, 'utf8')
  assert.match(css, /Instrument Serif/)
  assert.match(css, /IBM Plex Mono/)
  assert.match(css, /#080b0d/i)
  assert.match(css, /#7fa4c6/i)
  assert.match(css, /\.observatory-stage/)
  assert.match(css, /\.observatory-dock/)
  assert.match(css, /\[data-theme=["']?light["']?\]/)
  assert.match(css, /#f3efe6/i)
  assert.match(css, /\.bento-grid/)
  assert.match(css, /\.luna-stage/)
  assert.match(css, /\.evidence-grid/)
  assert.match(css, /\.arch-workspace/)
  assert.match(css, /\.mobile-drawer/)
})

test('static routes receive per-route SEO title and OpenGraph metadata', () => {
  const nexaHtml = fs.readFileSync('dist/client/products/lunanexa/index.html', 'utf8')
  assert.match(nexaHtml, /<title>LunaNexa · GPU Cluster &amp; MaaS Control Plane · Vectie<\/title>/)
  assert.match(nexaHtml, /property="og:title" content="LunaNexa/)
  assert.match(nexaHtml, /rel="canonical" href="https:\/\/vectie\.github\.io\/products\/lunanexa\/"/)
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
