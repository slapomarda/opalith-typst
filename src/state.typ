// Shared reactive state and counters for Opalith

#import "palette.typ": default-accent, resolve-color
#import "i18n.typ": normalize-lang

// Active document configuration states
#let opalith-lang = state("opalith-lang", "en")
#let opalith-accent = state("opalith-accent", default-accent)
#let opalith-qed = state("opalith-qed", "square")

// Unified section counter for theoretical environments (thm, dfn, frm, ex, ...)
#let env-counter = counter("opalith-env-counter")
// Dedicated per-section counter for exercises
#let exer-counter = counter("opalith-exer-counter")
// Dedicated per-chapter counter for algorithms
#let algo-counter = counter("opalith-algo-counter")

/// Change the document accent color mid-document (chapters, headers, code blocks).
#let set-accent(c) = {
  opalith-accent.update(resolve-color(c))
}

/// Change the active language mid-document ("en" | "it").
#let set-lang(lang) = {
  opalith-lang.update(normalize-lang(lang))
}
