// Default color palette for Opalith
// Preserves the exact visual hierarchy across Ele, Tele, CRTP, and opalith.cls

#let default-accent = rgb("C09000")  // Warm gold/ochre (classic Opalith / Ele)
#let boldblue = rgb("0055A4")        // Vibrant deep blue for strong/bold inline text

// Semantic environment colors
#let colthm  = rgb("800080")         // Theorem     — purple
#let colcor  = rgb("7A288A")         // Corollary   — violet
#let collem  = rgb("00754A")         // Lemma       — dark green
#let colprop = rgb("D05B43")         // Proposition — brick orange
#let coldef  = rgb("B22222")         // Definition  — brick red
#let colform = rgb("008080")         // Formula     — teal
#let colex   = rgb("E88132")         // Example     — warm orange (left bar)
#let colexer = rgb("000000")         // Exercise    — black (left bar)
#let colwarn = rgb("C62828")         // Warning     — alert red

// Extra utility colors (from Ele / CRTP macros)
#let darkgreen = rgb(0, 128, 0)
#let darkred   = rgb(128, 0, 0)

// Source-code block neutral palette
#let code-bg     = rgb("#F8FAFC")
#let code-border = rgb("#CBD5E1")
#let code-lnum   = rgb("#94A3B8")
#let code-inline = luma(244)

// Curated accent presets matching the original courses & classic academic tones
#let accents = (
  gold:   rgb("C09000"), // Default / Elettronica
  green:  rgb("2E7D32"), // Telecomunicazioni
  orange: rgb("CC7221"), // CRTP
  navy:   rgb("0055A4"), // Academic Navy Blue
  teal:   rgb("008080"), // Teal
  crimson: rgb("9B1B30"), // Crimson
)

/// Converts a color, preset name, or hex string ("0055A4" / "#0055A4") into a Typst color.
#let resolve-color(c) = {
  if type(c) == color {
    c
  } else if type(c) == str {
    let key = lower(c)
    if key in accents {
      accents.at(key)
    } else {
      rgb(c)
    }
  } else {
    default-accent
  }
}
