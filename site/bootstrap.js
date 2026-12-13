import '../app/redesign.css'
import { initObservatory } from './observatory.js'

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
