// Lunar Observatory — Interactive 37-node dual-plane astrolabe & eclipse horizon
// Synced with MoonVis Smoked Spatial Glass palette tokens.

const PALETTE = {
  obsidian: '#080b0d',
  umbra: '#050709',
  frost: '#f0f4f2',
  mineral: '#98a49f',
  route: '#d8b56a',
  luna: '#7fa4c6',
  signal: '#8ec97f',
}

const SUITE_NODES = [
  'MoonClaw', 'MoonBook', 'MoonTown', 'MoonFlow', 'MoonDesk', 'MoonGate',
  'MoonProj', 'MoonFort', 'MoonRobo', 'MoonMoon', 'MoonMold', 'MoonCast',
  'MoonFind', 'MoonFish', 'MoonLink', 'MoonPoly', 'MoonWatt', 'MoonVis',
  'MoonEdit', 'MoonStem',
]

const LUNA_NODES = [
  'LunaNexa', 'LunaFlux', 'LunaFlex', 'LunaCake', 'LunaRein', 'LunaKine',
  'LunaChip', 'MoonLeaf', 'MoonPhys', 'MoonNum', 'MoonChat', 'MoonMini',
  'MoonLib', 'MoonProp', 'MoonRev', 'Lepusa', 'RBA',
]

const FEATURED = new Set([
  'MoonClaw', 'MoonBook', 'MoonFlow', 'MoonGate', 'MoonDesk',
  'LunaNexa', 'LunaFlux', 'LunaCake', 'LunaChip',
])

function buildNodes() {
  const nodes = []
  SUITE_NODES.forEach((name, i) => {
    const angle = (i / SUITE_NODES.length) * Math.PI * 2
    const tier = i % 2 === 0 ? 1.0 : 0.74
    nodes.push({
      name,
      plane: 'suite',
      angle,
      radiusScale: tier,
      speed: 0.00018 + (i % 3) * 0.00004,
      featured: FEATURED.has(name),
      isGate: name === 'MoonGate',
    })
  })
  LUNA_NODES.forEach((name, i) => {
    const angle = (i / LUNA_NODES.length) * Math.PI * 2 + 0.42
    const tier = i % 2 === 0 ? 1.18 : 0.88
    nodes.push({
      name,
      plane: 'luna',
      angle,
      radiusScale: tier,
      speed: -0.00015 - (i % 3) * 0.000035,
      featured: FEATURED.has(name),
      isGate: false,
    })
  })
  return nodes
}

function mountObservatory(canvas) {
  if (canvas.dataset.observatoryMounted === '1') return
  canvas.dataset.observatoryMounted = '1'

  const ctx = canvas.getContext('2d')
  if (!ctx) return

  const nodes = buildNodes()
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches

  let width = 0
  let height = 0
  let dpr = Math.min(window.devicePixelRatio || 1, 2)
  let visible = true
  let rafId = 0
  let startTime = performance.now()
  let pointerX = 0.65
  let pointerY = 0.48
  let smoothX = 0.65
  let smoothY = 0.48
  let pointerActive = false
  let pointerPx = -999
  let pointerPy = -999

  function resize() {
    const rect = canvas.getBoundingClientRect()
    width = Math.max(1, rect.width)
    height = Math.max(1, rect.height)
    dpr = Math.min(window.devicePixelRatio || 1, 2)
    canvas.width = Math.round(width * dpr)
    canvas.height = Math.round(height * dpr)
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0)
    if (reducedMotion) render(performance.now())
  }

  function projectNode(node, t, cx, cy, baseR, tiltX, tiltY) {
    const a = node.angle + (reducedMotion ? 0 : t * node.speed)
    const r = baseR * node.radiusScale
    const isSuite = node.plane === 'suite'
    const planeTilt = isSuite ? 0.34 + tiltY * 0.14 : -0.42 + tiltY * 0.14
    const planeRoll = isSuite ? -0.24 + tiltX * 0.1 : 0.32 + tiltX * 0.1

    const x0 = Math.cos(a) * r
    const y0 = Math.sin(a) * r * Math.sin(planeTilt)
    const z0 = Math.sin(a) * r * Math.cos(planeTilt)

    const cosR = Math.cos(planeRoll)
    const sinR = Math.sin(planeRoll)
    const xr = x0 * cosR - y0 * sinR
    const yr = x0 * sinR + y0 * cosR

    const depth = (z0 / (baseR * 1.4) + 1) * 0.5
    return {
      x: cx + xr,
      y: cy + yr,
      z: z0,
      depth,
      node,
    }
  }

  function drawOrbitEllipse(cx, cy, r, tilt, roll, strokeStyle, dashed) {
    ctx.save()
    ctx.translate(cx, cy)
    ctx.rotate(roll)
    ctx.beginPath()
    ctx.ellipse(0, 0, r, Math.abs(r * Math.sin(tilt)), 0, 0, Math.PI * 2)
    ctx.strokeStyle = strokeStyle
    ctx.lineWidth = 1
    if (dashed) ctx.setLineDash([3, 6])
    ctx.stroke()
    ctx.restore()
  }

  function drawFiducials(w, h) {
    ctx.save()
    ctx.strokeStyle = 'rgba(240, 244, 242, 0.14)'
    ctx.lineWidth = 1
    const cols = w < 640 ? [0.12, 0.88] : [0.08, 0.36, 0.64, 0.92]
    const rows = [0.22, 0.78]
    for (const rx of cols) {
      for (const ry of rows) {
        const x = Math.round(w * rx) + 0.5
        const y = Math.round(h * ry) + 0.5
        ctx.beginPath()
        ctx.moveTo(x - 6, y)
        ctx.lineTo(x + 6, y)
        ctx.moveTo(x, y - 6)
        ctx.lineTo(x, y + 6)
        ctx.stroke()
      }
    }
    ctx.restore()
  }

  function drawEclipse(cx, cy, moonR, t) {
    // Outer atmospheric corona (Lunar Gold upper-left + Luna Cerulean lower-right)
    const coronaGold = ctx.createRadialGradient(
      cx - moonR * 0.42,
      cy - moonR * 0.38,
      moonR * 0.45,
      cx - moonR * 0.2,
      cy - moonR * 0.15,
      moonR * 1.75,
    )
    coronaGold.addColorStop(0, 'rgba(216, 181, 106, 0.24)')
    coronaGold.addColorStop(0.45, 'rgba(216, 181, 106, 0.06)')
    coronaGold.addColorStop(1, 'rgba(8, 11, 13, 0)')
    ctx.fillStyle = coronaGold
    ctx.beginPath()
    ctx.arc(cx, cy, moonR * 1.8, 0, Math.PI * 2)
    ctx.fill()

    const coronaLuna = ctx.createRadialGradient(
      cx + moonR * 0.46,
      cy + moonR * 0.42,
      moonR * 0.35,
      cx + moonR * 0.22,
      cy + moonR * 0.18,
      moonR * 1.85,
    )
    coronaLuna.addColorStop(0, 'rgba(127, 164, 198, 0.26)')
    coronaLuna.addColorStop(0.5, 'rgba(127, 164, 198, 0.06)')
    coronaLuna.addColorStop(1, 'rgba(8, 11, 13, 0)')
    ctx.fillStyle = coronaLuna
    ctx.beginPath()
    ctx.arc(cx, cy, moonR * 1.85, 0, Math.PI * 2)
    ctx.fill()

    // Calibrated Astrolabe Degree Ring around the lunar sphere
    const dialR = moonR * 1.18
    ctx.save()
    ctx.translate(cx, cy)
    ctx.rotate(reducedMotion ? 0 : t * 0.000015)
    ctx.beginPath()
    ctx.arc(0, 0, dialR, 0, Math.PI * 2)
    ctx.strokeStyle = 'rgba(240, 244, 242, 0.09)'
    ctx.lineWidth = 1
    ctx.stroke()

    for (let deg = 0; deg < 360; deg += 5) {
      const rad = (deg * Math.PI) / 180
      const major = deg % 30 === 0
      const r0 = dialR - (major ? 7 : 3)
      const r1 = dialR + (major ? 3 : 0)
      ctx.beginPath()
      ctx.moveTo(Math.cos(rad) * r0, Math.sin(rad) * r0)
      ctx.lineTo(Math.cos(rad) * r1, Math.sin(rad) * r1)
      ctx.strokeStyle = major
        ? 'rgba(216, 181, 106, 0.42)'
        : 'rgba(240, 244, 242, 0.11)'
      ctx.lineWidth = 1
      ctx.stroke()
    }
    ctx.restore()

    // Sculpted Obsidian Umbra Disk
    const diskGrad = ctx.createRadialGradient(
      cx - moonR * 0.35,
      cy - moonR * 0.35,
      moonR * 0.05,
      cx,
      cy,
      moonR,
    )
    diskGrad.addColorStop(0, '#141c20')
    diskGrad.addColorStop(0.58, '#090d10')
    diskGrad.addColorStop(1, '#040608')
    ctx.fillStyle = diskGrad
    ctx.beginPath()
    ctx.arc(cx, cy, moonR, 0, Math.PI * 2)
    ctx.fill()

    // Razor-sharp Crescent Rim Arcs (Gold upper-left + Cerulean lower-right)
    ctx.save()
    ctx.lineWidth = 2.2
    const rimGold = ctx.createLinearGradient(
      cx - moonR,
      cy - moonR,
      cx + moonR * 0.3,
      cy + moonR * 0.3,
    )
    rimGold.addColorStop(0, 'rgba(246, 224, 172, 0.92)')
    rimGold.addColorStop(0.55, 'rgba(216, 181, 106, 0.42)')
    rimGold.addColorStop(1, 'rgba(216, 181, 106, 0)')
    ctx.strokeStyle = rimGold
    ctx.beginPath()
    ctx.arc(cx, cy, moonR - 0.8, Math.PI * 0.88, Math.PI * 1.78)
    ctx.stroke()

    const rimLuna = ctx.createLinearGradient(
      cx + moonR,
      cy + moonR,
      cx - moonR * 0.2,
      cy - moonR * 0.2,
    )
    rimLuna.addColorStop(0, 'rgba(176, 212, 244, 0.86)')
    rimLuna.addColorStop(0.55, 'rgba(127, 164, 198, 0.34)')
    rimLuna.addColorStop(1, 'rgba(127, 164, 198, 0)')
    ctx.strokeStyle = rimLuna
    ctx.lineWidth = 1.8
    ctx.beginPath()
    ctx.arc(cx, cy, moonR - 0.8, -Math.PI * 0.14, Math.PI * 0.68)
    ctx.stroke()

    // Inner subtle latitude wire arc on the sphere
    ctx.strokeStyle = 'rgba(240, 244, 242, 0.06)'
    ctx.lineWidth = 1
    ctx.beginPath()
    ctx.ellipse(cx, cy, moonR * 0.98, moonR * 0.28, -0.24, 0, Math.PI * 2)
    ctx.stroke()
    ctx.restore()
  }

  function render(now) {
    const t = now - startTime
    smoothX += (pointerX - smoothX) * 0.06
    smoothY += (pointerY - smoothY) * 0.06

    ctx.clearRect(0, 0, width, height)

    const isMobile = width < 760
    const cx = isMobile ? width * 0.56 : width * 0.68
    const cy = isMobile ? height * 0.42 : height * 0.48
    const moonR = isMobile
      ? Math.min(width * 0.36, 150)
      : Math.min(width * 0.21, height * 0.34, 270)
    const orbitBaseR = moonR * 1.56
    const tiltX = (smoothX - 0.5) * 0.6
    const tiltY = (smoothY - 0.5) * 0.6

    // 1. Subtle architectural crosshair meridians
    ctx.save()
    ctx.strokeStyle = 'rgba(240, 244, 242, 0.045)'
    ctx.lineWidth = 1
    ctx.beginPath()
    ctx.moveTo(cx, 0)
    ctx.lineTo(cx, height)
    ctx.moveTo(0, cy)
    ctx.lineTo(width, cy)
    ctx.stroke()
    ctx.restore()

    drawFiducials(width, height)

    // 2. Project all 37 nodes
    const projected = nodes.map((n) =>
      projectNode(n, t, cx, cy, orbitBaseR, tiltX, tiltY),
    )

    // Back orbital ellipses
    drawOrbitEllipse(
      cx, cy, orbitBaseR, 0.34 + tiltY * 0.14, -0.24 + tiltX * 0.1,
      'rgba(216, 181, 106, 0.18)', false,
    )
    drawOrbitEllipse(
      cx, cy, orbitBaseR * 0.74, 0.34 + tiltY * 0.14, -0.24 + tiltX * 0.1,
      'rgba(216, 181, 106, 0.1)', true,
    )
    drawOrbitEllipse(
      cx, cy, orbitBaseR * 1.18, -0.42 + tiltY * 0.14, 0.32 + tiltX * 0.1,
      'rgba(127, 164, 198, 0.22)', false,
    )
    drawOrbitEllipse(
      cx, cy, orbitBaseR * 0.88, -0.42 + tiltY * 0.14, 0.32 + tiltX * 0.1,
      'rgba(127, 164, 198, 0.1)', true,
    )

    // 3. Back nodes (behind lunar sphere)
    const backNodes = projected.filter((p) => p.z < 0)
    const frontNodes = projected.filter((p) => p.z >= 0)

    for (const p of backNodes) {
      const color = p.node.isGate
        ? PALETTE.signal
        : p.node.plane === 'suite'
          ? PALETTE.route
          : PALETTE.luna
      ctx.globalAlpha = 0.25 + p.depth * 0.3
      ctx.fillStyle = color
      ctx.beginPath()
      ctx.arc(p.x, p.y, p.node.featured ? 2.4 : 1.5, 0, Math.PI * 2)
      ctx.fill()
    }
    ctx.globalAlpha = 1

    // 4. Sculpted Lunar Eclipse Sphere
    drawEclipse(cx, cy, moonR, t)

    // 5. Find nearest front node to cursor for interactive telemetry reticle
    let hovered = null
    if (pointerActive && !isMobile) {
      let bestDist = 96
      for (const p of frontNodes) {
        const d = Math.hypot(p.x - pointerPx, p.y - pointerPy)
        if (d < bestDist) {
          bestDist = d
          hovered = p
        }
      }
    }

    // 6. Subtle sightlines between featured front nodes
    const featuredFront = frontNodes.filter((p) => p.node.featured)
    ctx.save()
    for (let i = 0; i < featuredFront.length; i++) {
      const a = featuredFront[i]
      const b = featuredFront[(i + 1) % featuredFront.length]
      if (Math.hypot(a.x - b.x, a.y - b.y) < orbitBaseR * 1.25) {
        ctx.beginPath()
        ctx.moveTo(a.x, a.y)
        ctx.lineTo(b.x, b.y)
        ctx.strokeStyle =
          a.node.plane === 'luna'
            ? 'rgba(127, 164, 198, 0.14)'
            : 'rgba(216, 181, 106, 0.14)'
        ctx.lineWidth = 1
        ctx.stroke()
      }
    }
    ctx.restore()

    // 7. Front nodes + crisp telemetry labels
    ctx.font = '500 10px "IBM Plex Mono", ui-monospace, monospace'
    for (const p of frontNodes) {
      const isHover = hovered === p
      const color = p.node.isGate
        ? PALETTE.signal
        : p.node.plane === 'suite'
          ? PALETTE.route
          : PALETTE.luna
      const r = isHover ? 4.4 : p.node.featured ? 3.1 : 1.9

      if (p.node.featured || isHover) {
        ctx.beginPath()
        ctx.arc(p.x, p.y, r + 5.5, 0, Math.PI * 2)
        ctx.strokeStyle = isHover
          ? PALETTE.signal
          : p.node.plane === 'luna'
            ? 'rgba(127, 164, 198, 0.38)'
            : 'rgba(216, 181, 106, 0.38)'
        ctx.lineWidth = 1
        ctx.stroke()
      }

      ctx.fillStyle = isHover ? PALETTE.frost : color
      ctx.beginPath()
      ctx.arc(p.x, p.y, r, 0, Math.PI * 2)
      ctx.fill()

      if ((!isMobile && p.node.featured) || isHover) {
        const zoneFade = isHover
          ? 1
          : p.x < width * 0.44
            ? Math.max(0.14, (p.x / (width * 0.44)) * 0.45)
            : 0.78
        ctx.fillStyle = isHover
          ? PALETTE.frost
          : `rgba(240, 244, 242, ${zoneFade.toFixed(2)})`
        ctx.fillText(p.node.name, p.x + 11, p.y + 3)
      }
    }

    if (hovered) {
      ctx.save()
      ctx.strokeStyle = 'rgba(142, 201, 127, 0.35)'
      ctx.setLineDash([2, 4])
      ctx.beginPath()
      ctx.moveTo(cx, cy)
      ctx.lineTo(hovered.x, hovered.y)
      ctx.stroke()
      ctx.restore()
    }
  }

  function tick(now) {
    if (!visible || reducedMotion) return
    render(now)
    rafId = requestAnimationFrame(tick)
  }

  const onPointerMove = (e) => {
    const rect = canvas.getBoundingClientRect()
    pointerPx = e.clientX - rect.left
    pointerPy = e.clientY - rect.top
    pointerX = Math.min(1, Math.max(0, pointerPx / Math.max(1, rect.width)))
    pointerY = Math.min(1, Math.max(0, pointerPy / Math.max(1, rect.height)))
    pointerActive = true
  }

  const onPointerLeave = () => {
    pointerActive = false
  }

  const heroSection = canvas.closest('.hero') || window
  heroSection.addEventListener('pointermove', onPointerMove, { passive: true })
  heroSection.addEventListener('pointerleave', onPointerLeave, { passive: true })

  const ro = new ResizeObserver(resize)
  ro.observe(canvas)

  const io = new IntersectionObserver(
    (entries) => {
      visible = entries[0]?.isIntersecting ?? true
      if (visible && !reducedMotion) {
        cancelAnimationFrame(rafId)
        rafId = requestAnimationFrame(tick)
      }
    },
    { threshold: 0.01 },
  )
  io.observe(canvas)

  resize()
  render(performance.now())
  if (!reducedMotion) {
    rafId = requestAnimationFrame(tick)
  }
}

export function initObservatory() {
  const tryMount = () => {
    const el = document.getElementById('observatory-canvas')
    if (el) mountObservatory(el)
  }
  tryMount()
  const mo = new MutationObserver(tryMount)
  mo.observe(document.body, { childList: true, subtree: true })
}
