import fs from 'node:fs'
import path from 'node:path'

const routes = [
  {
    path: 'plan',
    title: 'China Market Entry Plan · Vectie',
    description:
      '180-day China roadmap for MoonSuite and LunaNexus: local model adapters, design partners, and compliant on-prem delivery.',
  },
  // MoonSuite Core (8)
  {
    path: 'products/moonclaw',
    title: 'MoonClaw · Autonomous Agent Runtime · Vectie',
    description:
      'Bounded self-modifying agent runtime that executes tools, verifies patches, and promotes tested upgrades.',
  },
  {
    path: 'products/moonbook',
    title: 'MoonBook · Organizational Memory Ledger · Vectie',
    description:
      'Three-gap memory ledger and claim verification engine built in MoonBit with native and WebAssembly backends.',
  },
  {
    path: 'products/moontown',
    title: 'MoonTown · Resident Multi-Agent Field · Vectie',
    description:
      'Persistent multi-agent town where specialized resident roles coordinate continuous long-horizon work.',
  },
  {
    path: 'products/moonflow',
    title: 'MoonFlow · Evidence Work Graph · Vectie',
    description:
      'Durable dependency work graph linking founder intent, attempts, acceptance contracts, and shipped artifacts.',
  },
  {
    path: 'products/moondesk',
    title: 'MoonDesk · Executable Intent Desktop · Vectie',
    description:
      'Native desktop workspace combining MoonWiki, MoonCode, review queues, and MoonStem publishing.',
  },
  {
    path: 'products/moongate',
    title: 'MoonGate · Model & Spend Control Plane · Vectie',
    description:
      'Provider gateway for routing, spend metering, credential isolation, and failover across domestic and LunaNexus models.',
  },
  {
    path: 'products/moonproj',
    title: 'MoonProj · Institutional Governance Ledger · Vectie',
    description:
      'Authority checks, segregation of duties, and local posting for one-person companies and autonomous teams.',
  },
  {
    path: 'products/moonfort',
    title: 'MoonFort · Fail-Closed Execution Sandbox · Vectie',
    description:
      'Process-level isolation with one-shot tokens, confined filesystems, blocked egress, and Firecracker boundaries.',
  },
  {
    path: 'products/moonos',
    title: 'MoonOS · Arm64 Mobile Agentic OS · Vectie',
    description:
      'Arm64 operating system prototype for mobile agentic devices with six-boot task continuity and ELF 2 hardware bring-up.',
  },
  // LunaNexus Stack (7)
  {
    path: 'products/lunanexa',
    title: 'LunaNexa · GPU Cluster & MaaS Control Plane · Vectie',
    description:
      'Sovereign GPU node enrollment, exclusive leases, metered quotas, and live cluster governance in MoonBit.',
  },
  {
    path: 'products/lunaflux',
    title: 'LunaFlux · Native BF16 Inference Engine · Vectie',
    description:
      'Native BF16 inference engine with paged KV caches qualified on sm120 hardware with zero Python glue.',
  },
  {
    path: 'products/lunaflex',
    title: 'LunaFlex · Narrow MoonBit Inference Core · Vectie',
    description:
      'Pure MoonBit tensor operators and attention primitives backed by 819 deterministic unit tests.',
  },
  {
    path: 'products/lunacake',
    title: 'LunaCake · Weight & KV Transfer Fabric · Vectie',
    description:
      'High-speed prefix KV cache restore and weight synchronization measured at 4.14 to 4.89 ms P95 on GB10.',
  },
  {
    path: 'products/lunarein',
    title: 'LunaRein · Reinforcement Learning Control Plane · Vectie',
    description:
      'Closed-loop RL training controller coordinating LunaFlux rollouts, reward logging, and LunaCake weight sync.',
  },
  {
    path: 'products/lunakine',
    title: 'LunaKine · Embodied Policy Runtime · Vectie',
    description:
      'Low-jitter 100 Hz native policy actor bridging LunaNexus training directly into MoonRobo hardware loops.',
  },
  {
    path: 'products/lunachip',
    title: 'LunaChip · Deterministic Silicon Simulation · Vectie',
    description:
      'Typed single-clock hardware simulator and RTL verification stack written in MoonBit.',
  },
  {
    path: 'products/lunagrad',
    title: 'LunaGrad · MoonBit-Native Differentiable Training · Vectie',
    description:
      'Zero-Torch differentiable training engine in MoonBit separating semantics, autograd, optimizers, and CUDA lowering.',
  },
  // Real-World Domain Products (9)
  {
    path: 'products/moonrobo',
    title: 'MoonRobo · Physical Robotics Safety Loop · Vectie',
    description:
      'Telemetry, calibration, and hard safety gates connecting embodied policies to physical hardware.',
  },
  {
    path: 'products/moonmoon',
    title: 'MoonMoon · Lunar Traverse Evidence · Vectie',
    description:
      'Slope, energy, and hazard modeling for autonomous surface traversal with auditable safety holds.',
  },
  {
    path: 'products/moonmold',
    title: 'MoonMold · CAD & Simulation Lineage · Vectie',
    description:
      'Editable CAD, simulation, and render lineage with explicit loss tracking across every conversion.',
  },
  {
    path: 'products/mooncast',
    title: 'MoonCast · Governed Media Production Rail · Vectie',
    description:
      'Rights-locked shot pipelines, review gates, and live budget tracking for autonomous creative production.',
  },
  {
    path: 'products/moonfind',
    title: 'MoonFind · Research Question Frontier · Vectie',
    description:
      'Structured claim tracking, counterexample search, and open gap verification for autonomous R&D.',
  },
  {
    path: 'products/moonfish',
    title: 'MoonFish · Shadow-Mode Market Research · Vectie',
    description:
      'Thesis logging, explicit invalidation rules, and weekly review cycles under strict shadow-only boundaries.',
  },
  {
    path: 'products/moonlink',
    title: 'MoonLink · Hardware BOM & Assembly Record · Vectie',
    description:
      'Requirements, part selection, interface specs, and assembly records for physical product builds.',
  },
  {
    path: 'products/moonpoly',
    title: 'MoonPoly · Public Policy Appraisal · Vectie',
    description:
      'Structured policy framing, stakeholder modeling, and delivery appraisal backed by 789 automated tests.',
  },
  {
    path: 'products/moonwatt',
    title: 'MoonWatt · Interactive Circuit Lab · Vectie',
    description:
      'Live circuit simulation, signal inspection, and study automation built in MoonBit.',
  },
  {
    path: 'products/moonbird',
    title: 'MoonBird · Document Review & Agent Workspace · Vectie',
    description:
      'MoonBit document browser and multi-pass agent workspace for issue triage, opinion drafting, second review, and client delivery.',
  },
]

function escapeAttr(text) {
  return text.replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;')
}

function injectMeta(baseHtml, route) {
  const title = escapeAttr(route.title)
  const desc = escapeAttr(route.description)
  const canonical = `https://vectie.github.io/${route.path}/`
  const ogTags = [
    `<meta name="description" content="${desc}" />`,
    `<meta property="og:title" content="${title}" />`,
    `<meta property="og:description" content="${desc}" />`,
    `<meta property="og:type" content="website" />`,
    `<meta property="og:url" content="${canonical}" />`,
    `<link rel="canonical" href="${canonical}" />`,
  ].join('\n    ')

  let html = baseHtml.replace(/<title>[^<]*<\/title>/, `<title>${title}</title>`)
  if (/<meta name="description"[^>]*>/.test(html)) {
    html = html.replace(/<meta name="description"[^>]*>/, ogTags)
  } else {
    html = html.replace('</head>', `    ${ogTags}\n  </head>`)
  }
  return html
}

const root = path.join('dist', 'client')
const baseHtml = fs.readFileSync(path.join(root, 'index.html'), 'utf8')
for (const route of routes) {
  const folder = path.join(root, route.path)
  fs.mkdirSync(folder, { recursive: true })
  fs.writeFileSync(path.join(folder, 'index.html'), injectMeta(baseHtml, route))
}
