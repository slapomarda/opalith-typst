// Unified mathematical & typographic macros for Opalith
// Consolidates Ele, Tele, CRTP, and opalith.cls with zero stdlib shadowing.

#import "palette.typ": boldblue, coldef, darkgreen, darkred

// =============================================================================
// Number Sets & Blackboard Bold
// =============================================================================
#let CC = $bb(C)$
#let RR = $bb(R)$
#let ZZ = $bb(Z)$
#let NN = $bb(N)$
#let QQ = $bb(Q)$
#let EE = $bb(E)$

// =============================================================================
// Mathematical Operators (unified from Ele, Tele, CRTP, opalith.cls)
// =============================================================================
#let arcsinh = math.op("arcsinh")
#let arccosh = math.op("arccosh")
#let Re      = math.op("Re")
#let Im      = math.op("Im")
#let arg     = math.op("arg")
#let Var     = math.op("Var")
#let Cov     = math.op("Cov")
#let Eop     = math.op("E")
#let argmin  = math.op("arg min", limits: true)
#let argmax  = math.op("arg max", limits: true)

// Signal processing & probability operators (from Tele)
// Note: `rectop` avoids shadowing Typst's built-in layout primitive `std.rect`.
// Use `$rectop(t)$` (or import `rect` explicitly from `src/signals.typ` if preferred).
#let rectop  = math.op("rect")
#let sinc    = math.op("sinc")
#let triang  = math.op("triang")
#let sign    = math.op("sign")
#let erfc    = math.op("erfc")
#let erf     = math.op("erf")

// Transforms (Laplace & Fourier)
// Note: in Typst math mode, multi-letter identifiers (`FF`, `invF`, `Lap`) resolve
// automatically without `#`, while single-letter `F` requires `#F`.
#let Lap  = $cal(L)$
#let FF   = $cal(F)$
#let F    = $cal(F)$
#let invF = $cal(F)^(-1)$

// =============================================================================
// Calculus, Differentials & Relations
// =============================================================================
#let dd    = $dif$
#let defeq = $eq.delta$
#let bdot  = $circle.small$

/// Total derivative: `dv(y, x)` -> dy/dx, `dv(y, x, n: 2)` -> d^2y/dx^2.
#let dv(f, x, n: none) = {
  if n == none {
    $(dif #f) / (dif #x)$
  } else {
    $(dif^#n #f) / (dif #x^#n)$
  }
}

/// Partial derivative: `pdv(f, x)` -> ∂f/∂x, `pdv(f, x, n: 2)` -> ∂^2f/∂x^2.
#let pdv(f, x, n: none) = {
  if n == none {
    $(partial #f) / (partial #x)$
  } else {
    $(partial^#n #f) / (partial #x^#n)$
  }
}

// =============================================================================
// Spacing & Arrow Shortcuts (backward-compatible with Ele / Tele / CRTP)
// =============================================================================
#let qquad              = h(2em)
#let quad               = h(1em)
#let enspace            = h(0.5em)
#let longrightarrow     = sym.arrow.r.long
#let longleftrightarrow = sym.arrow.l.r.long

// =============================================================================
// Typography & Layout Utilities
// =============================================================================

/// Clean continuous underline that also seamlessly underlines inline math equations.
#let uline(content) = context {
  let offset = 0.18em
  let s = 0.045em + text.fill
  show math.equation.where(block: false): it => context {
    let w = measure(it).width
    box(width: 0pt, place(dy: offset, line(length: w, stroke: s)))
    sym.wj
    it
  }
  underline(offset: offset, stroke: s, content)
}

/// Circled step number or symbol: `#circled[1]`.
#let circled(body) = box(
  stroke: 0.6pt + black,
  radius: 50%,
  inset: 2pt,
  baseline: 20%,
  body
)

/// Black bold text (bypasses the template's `boldblue` strong styling).
#let textbfblack(body) = text(weight: "bold", fill: black, body)

/// Italian backward-compatible alias for `textbfblack` (from Ele / CRTP).
#let textbfnero = textbfblack

/// Internal red-underlined cross-reference hyperlink: `#hyper(<sec:foo>)[label text]`.
#let hyper(target, body) = link(target, underline(stroke: 0.6pt + coldef, offset: 1.5pt, text(fill: coldef, body)))

/// Full-width horizontal divider rule (equivalent to `\ct` in opalith.cls).
#let ct = {
  v(0.6em, weak: true)
  line(length: 100%, stroke: 0.9pt + black)
  v(0.6em, weak: true)
}

/// Publication-ready booktabs-style table helper.
/// Example:
/// ```typ
/// #booktable(
///   columns: (auto, 1fr, auto),
///   align: (left, left, right),
///   header: ([Name], [Description], [Latency]),
///   [FIR], [Linear phase], [0.25 µs],
/// )
/// ```
#let booktable(columns: auto, align: auto, header: (), ..cells) = {
  set par(justify: false)
  set text(hyphenate: false)
  set table(
    stroke: none,
    inset: (x: 8pt, y: 5.5pt),
  )

  table(
    columns: columns,
    align: align,
    table.hline(stroke: 1.1pt + black),
    ..if header.len() > 0 {
      (
        table.header(
          ..header.map(h => text(weight: "bold", fill: black, h)),
          table.hline(stroke: 0.6pt + black),
        ),
      )
    } else { () },
    ..cells,
    table.hline(stroke: 1.1pt + black),
  )
}
