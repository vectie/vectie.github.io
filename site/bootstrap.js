import '../app/redesign.css'
import { initObservatory } from './observatory.js'

// Apply initial theme before hydration to avoid flash
;(() => {
  const param = new URLSearchParams(window.location.search).get('theme')
  let theme = param === 'light' || param === 'dark' ? param : null
  if (!theme) {
    try {
      const saved = window.localStorage.getItem('vectie-theme')
      if (saved === 'light' || saved === 'dark') theme = saved
    } catch {}
  }
  document.documentElement.dataset.theme = theme || 'dark'
})()

void import('/main.js')
initObservatory()

// Interactive card spotlight glow
document.addEventListener('pointermove', (e) => {
  const card = e.target?.closest?.('.bento-card, .luna-tier-card, .foundation-tile')
  if (!card) return
  const rect = card.getBoundingClientRect()
  card.style.setProperty('--mx', `${e.clientX - rect.left}px`)
  card.style.setProperty('--my', `${e.clientY - rect.top}px`)
})
