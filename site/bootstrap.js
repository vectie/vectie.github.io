import '../app/redesign.css'

void import('/main.js')

// Interactive card spotlight glow
document.addEventListener('pointermove', (e) => {
  const card = e.target?.closest?.('.bento-card, .luna-tier-card, .foundation-tile')
  if (!card) return
  const rect = card.getBoundingClientRect()
  card.style.setProperty('--mx', `${e.clientX - rect.left}px`)
  card.style.setProperty('--my', `${e.clientY - rect.top}px`)
})
