import fs from 'node:fs'
import path from 'node:path'

const routes = [
  'plan',
  // MoonSuite Core (8)
  'products/moonclaw',
  'products/moonbook',
  'products/moontown',
  'products/moonflow',
  'products/moondesk',
  'products/moongate',
  'products/moonproj',
  'products/moonfort',
  // LunaNexus Stack (7)
  'products/lunanexa',
  'products/lunaflux',
  'products/lunaflex',
  'products/lunacake',
  'products/lunarein',
  'products/lunakine',
  'products/lunachip',
  // Real-World Domain Products (9)
  'products/moonrobo',
  'products/moonmoon',
  'products/moonmold',
  'products/mooncast',
  'products/moonfind',
  'products/moonfish',
  'products/moonlink',
  'products/moonpoly',
  'products/moonwatt',
]

const root = path.join('dist', 'client')
const html = fs.readFileSync(path.join(root, 'index.html'))
for (const route of routes) {
  const folder = path.join(root, route)
  fs.mkdirSync(folder, { recursive: true })
  fs.writeFileSync(path.join(folder, 'index.html'), html)
}
