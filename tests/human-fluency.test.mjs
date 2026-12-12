import assert from 'node:assert/strict'
import fs from 'node:fs'
import test from 'node:test'
import {
  evaluateAcademicText,
  evaluateEnglishAcademicText,
  evaluateSlidingWindowDetectors,
} from './academic_review_metrics.js'

const SOURCE_FILES = [
  'main/data_core.mbt',
  'main/data_luna.mbt',
  'main/data_more.mbt',
  'main/home.mbt',
  'main/plan.mbt',
  'main/product.mbt',
  'main/components.mbt',
  'main/logos.mbt',
]

function extractProse() {
  const zhAll = []
  const enAll = []
  const zhNarr = []
  const enNarr = []

  for (const file of SOURCE_FILES) {
    const src = fs.readFileSync(file, 'utf8')
    const strings = src.match(/"(?:[^"\\]|\\.)*"/g) || []
    for (const raw of strings) {
      const s = raw
        .slice(1, -1)
        .replace(/\\n/g, ' ')
        .replace(/\\\{[^}]+\}/g, 'Product')
        .trim()
      if (!s || s.startsWith('/') || s.startsWith('http') || s.includes('class=')) continue
      const cnCount = (s.match(/[\u4e00-\u9fff]/g) || []).length
      const enWords = (s.match(/[A-Za-z]+/g) || []).length
      if (cnCount >= 14 && s.includes('。')) {
        zhAll.push(s)
        if ((s.match(/。/g) || []).length >= 2) zhNarr.push(s)
      } else if (cnCount === 0 && enWords >= 10 && /[.!?]$/.test(s)) {
        enAll.push(s)
        if ((s.match(/[.!?]/g) || []).length >= 2) enNarr.push(s)
      }
    }
  }

  return {
    zhText: zhAll.join('\n\n'),
    enText: enAll.join('\n\n'),
    zhNarrText: zhNarr.join('\n\n'),
    enNarrText: enNarr.join('\n\n'),
    zhCount: zhAll.length,
    enCount: enAll.length,
  }
}

test('English site copy passes anti-AI and human fluency metrics', () => {
  const { enText, enNarrText, enCount } = extractProse()
  assert.ok(enCount >= 40, `expected >= 40 EN prose blocks, got ${enCount}`)

  const metrics = evaluateEnglishAcademicText(enText)
  const detectors = evaluateSlidingWindowDetectors(enNarrText, 'en')
  const anti = metrics.dimensions.antiAiStyle
  const rhythm = metrics.dimensions.sentenceRhythm
  const voice = metrics.dimensions.voiceClarity

  console.log('EN Fluency Report:', JSON.stringify({
    blocks: enCount,
    words: metrics.wordCount,
    antiAiScore: anti.score,
    rhythmScore: rhythm.score,
    avgSentLen: rhythm.avgSentLen,
    burstinessCv: rhythm.burstinessCv,
    voiceScore: voice.score,
    emDash: anti.emDashCount,
    semicolon: anti.semicolonCount,
    ratherThan: anti.ratherThanCount,
    notMerely: anti.notMerelyCount,
    transitions: anti.transitionCount,
    shellPhrases: anti.shellPhraseCount,
    fillerAdj: anti.fillerAdjCount,
    turnitinTotalPct: detectors.turnitin.totalRiskPct,
    gptzeroHumanPct: detectors.gptzero.humanPct,
    copyleaksRisk: detectors.copyleaks.regularityRisk,
    originalityRisk: detectors.originality.strictRisk,
  }, null, 2))

  assert.equal(anti.emDashCount, 0, 'EN copy must have 0 em-dashes')
  assert.equal(anti.semicolonCount, 0, 'EN copy must have 0 semicolons')
  assert.equal(anti.notMerelyCount, 0, 'EN copy must have 0 "not merely/simply/just"')
  assert.equal(anti.ratherThanCount, 0, 'EN copy must have 0 "rather than"')
  assert.equal(anti.transitionCount, 0, 'EN copy must have 0 AI transition crutches')
  assert.equal(anti.shellPhraseCount, 0, 'EN copy must have 0 shell phrases')
  assert.equal(anti.fillerAdjCount, 0, 'EN copy must have 0 AI filler adjectives')
  assert.ok(anti.score >= 95, `EN antiAiScore=${anti.score}`)
  assert.ok(voice.score >= 95, `EN voiceScore=${voice.score}`)
  assert.ok(rhythm.burstinessCv >= 0.40, `EN burstinessCv=${rhythm.burstinessCv}`)
  assert.ok(detectors.turnitin.totalRiskPct <= 15, `EN Turnitin risk=${detectors.turnitin.totalRiskPct}%`)
  assert.ok(detectors.gptzero.humanPct >= 75, `EN GPTZero human=${detectors.gptzero.humanPct}%`)
})

test('Chinese site copy passes anti-AI and human fluency metrics', () => {
  const { zhText, zhNarrText, zhCount } = extractProse()
  assert.ok(zhCount >= 40, `expected >= 40 ZH prose blocks, got ${zhCount}`)

  const metrics = evaluateAcademicText(zhText)
  const detectors = evaluateSlidingWindowDetectors(zhNarrText, 'zh')
  const def = metrics.dimensions.defensiveRestraint
  const anti = metrics.dimensions.antiAiStyle
  const rhythm = metrics.dimensions.sentenceRhythm
  const stat = metrics.dimensions.statisticalAiSignals

  const emDashCount = (zhText.match(/——/g) || []).length

  console.log('ZH Fluency Report:', JSON.stringify({
    blocks: zhCount,
    cnChars: metrics.cnChars,
    defensiveScore: def.score,
    defensivePer10k: def.per10k,
    antiAiScore: anti.score,
    triadPer10k: anti.triadPer10k,
    maxOpenerRepeat: anti.maxOpenerRepeat,
    semicolonCount: anti.semicolonCount,
    shellVerbCount: anti.shellVerbCount,
    emDashCount,
    rhythmScore: rhythm.score,
    avgSentLen: rhythm.avgSentLen,
    burstinessCv: rhythm.burstinessCv,
    statAiScore: stat.score,
    consecUniform: stat.consecUniform,
    turnitinTotalPct: detectors.turnitin.totalRiskPct,
    gptzeroHumanPct: detectors.gptzero.humanPct,
    cnkiRisk: detectors.cnki.structuralRisk,
  }, null, 2))

  assert.equal(emDashCount, 0, 'ZH copy must have 0 em-dashes (——)')
  assert.equal(anti.semicolonCount, 0, 'ZH copy must have 0 semicolons (；)')
  assert.equal(anti.shellVerbCount, 0, 'ZH copy must have 0 shell verbs (进行/开展/实现/提供)')
  assert.equal(def.per10k.ba, 0, 'ZH copy must have 0 把 translationese')
  assert.equal(def.per10k.ruoZe, 0, 'ZH copy must have 0 若…则/就')
  assert.equal(def.per10k.budeng, 0, 'ZH copy must have 0 不等于/不代表/不意味着')
  assert.equal(def.per10k.bushi, 0, 'ZH copy must have 0 不是/并非')
  assert.equal(def.per10k.erfei, 0, 'ZH copy must have 0 而不是/而非')
  assert.ok(anti.score >= 90, `ZH antiAiScore=${anti.score}`)
  assert.ok(rhythm.burstinessCv >= 0.40, `ZH burstinessCv=${rhythm.burstinessCv}`)
  assert.ok(detectors.turnitin.totalRiskPct <= 15, `ZH Turnitin risk=${detectors.turnitin.totalRiskPct}%`)
  assert.ok(detectors.gptzero.humanPct >= 75, `ZH GPTZero human=${detectors.gptzero.humanPct}%`)
})
