// Mathematical, pedagogical, and algorithmic environments for Opalith

#import "palette.typ": (
  colthm, colcor, collem, colprop, coldef, colform,
  colex, colexer, colwarn, boldblue, code-lnum,
)
#import "state.typ": opalith-lang, opalith-accent, opalith-qed, env-counter, exer-counter, algo-counter
#import "i18n.typ": t

// Internal helper: parse (body) or (title, body)
#let _parse-args(args, default-title: "") = {
  let pos = args.pos()
  if pos.len() == 0 {
    panic("Environment requires a body argument.")
  } else if pos.len() == 1 {
    (default-title, pos.at(0))
  } else {
    (pos.at(0), pos.at(1))
  }
}

#let _has-title(title) = {
  title != "" and title != none and title != [] and repr(title) != "[]"
}

// Formats "Chapter.Section.N" (or "Chapter.N" if outside a section)
#let _format-counter(ctr) = context {
  let h = counter(heading).get()
  let n = ctr.get().first()
  if h.len() >= 2 {
    [#h.at(0).#h.at(1).#n]
  } else if h.len() == 1 {
    [#h.at(0).#n]
  } else {
    [#n]
  }
}

#let _get-env-num() = _format-counter(env-counter)
#let _get-exer-num() = _format-counter(exer-counter)

#let _get-algo-num() = context {
  let h = counter(heading).get()
  let n = algo-counter.get().first()
  if h.len() >= 1 {
    [#h.at(0).#n]
  } else {
    [#n]
  }
}

#let _qed-symbol() = context {
  let mode = opalith-qed.get()
  if mode == "square" {
    sym.square.filled
  } else if mode == "smiley" {
    // Crisp vector smiley matching LaTeX \Laughey without font dependency
    box(baseline: 18%, {
      let s = 0.78em
      box(
        width: s, height: s,
        radius: 50%,
        stroke: 0.65pt + black,
        {
          place(top + left, dx: 0.19em, dy: 0.22em, circle(radius: 0.055em, fill: black))
          place(top + right, dx: -0.19em, dy: 0.22em, circle(radius: 0.055em, fill: black))
          place(bottom + center, dy: -0.16em,
            curve(
              stroke: 0.6pt + black,
              curve.move((0pt, 0pt)),
              curve.quad((0.18em, 0.14em), (0.36em, 0pt)),
            )
          )
        }
      )
    })
  } else {
    sym.square.stroked
  }
}

/// Core Opalith light-bordered callout box with floating top-left title badge.
#let opalith-box(col, label-key, title, body, centered: false, white-bg: false, numbered: true) = {
  if numbered {
    env-counter.step()
  }
  let bg = if white-bg { white } else { col.lighten(95%) }
  let border = col.lighten(45%)

  v(1.25em, weak: true)
  block(
    width: 100%,
    stroke: 0.55pt + border,
    fill: bg,
    inset: (x: 10pt, top: 12pt, bottom: 9pt),
    radius: 0pt,
    breakable: true,
    [
      #place(
        top + left,
        dx: 0pt,
        dy: -18pt,
        box(
          fill: white,
          outset: (x: 4pt, y: 2pt),
          radius: 0pt,
          context text(fill: col, weight: "bold", size: 9.5pt)[
            #let lbl = t(opalith-lang.get(), label-key)
            #lbl#if numbered [ #_get-env-num()]#if _has-title(title) [ (#title)]
          ]
        )
      )
      #if centered {
        align(center, body)
      } else {
        body
      }
    ]
  )
  v(0.75em, weak: true)
}

// =============================================================================
// Light-Boxed Environments (shared per-section counter)
// =============================================================================

/// Theorem box (purple). Usage: `#thm("Title")[Body]` or `#thm[Body]`.
#let thm(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(colthm, "theorem", title, body)
}

/// Corollary box (violet). Usage: `#cor("Title")[Body]` or `#cor[Body]`.
#let cor(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(colcor, "corollary", title, body)
}

/// Lemma box (dark green). Usage: `#lem("Title")[Body]` or `#lem[Body]`.
#let lem(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(collem, "lemma", title, body)
}

/// Backward-compatible alias for `lem` (from Ele / Tele / CRTP).
#let mlenma = lem

/// Proposition box (brick orange). Usage: `#prp("Title")[Body]` or `#prp[Body]`.
#let prp(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(colprop, "proposition", title, body)
}

/// Definition box (brick red). Usage: `#dfn("Title")[Body]` or `#dfn[Body]`.
#let dfn(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(coldef, "definition", title, body)
}

/// Formula box (teal, white background, centered body). Usage: `#frm("Title")[Body]`.
#let frm(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(colform, "formula", title, body, centered: true, white-bg: true)
}

/// Remark / Observation box (black border, white background). Usage: `#oss("Title")[Body]`.
#let oss(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(black, "remark", title, body, white-bg: true)
}

/// English alias for `oss`.
#let remark = oss

/// Note box (black border, white background). Usage: `#nt("Title")[Body]`.
#let nt(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(black, "note", title, body, white-bg: true)
}

/// English alias for `nt`.
#let note = nt

/// Warning / Alert box (crimson border, white background). Usage: `#warn("Title")[Body]`.
#let warn(..args) = {
  let (title, body) = _parse-args(args)
  opalith-box(colwarn, "warning", title, body, white-bg: true)
}

// =============================================================================
// Side-Bar Environments
// =============================================================================

/// Example block with warm orange left accent bar (shares section counter).
#let ex(..args) = {
  let (title, body) = _parse-args(args)
  env-counter.step()

  v(0.65em, weak: true)
  block(
    width: 100%,
    stroke: (left: 2.5pt + colex),
    inset: (left: 10pt, top: 2.5pt, bottom: 2.5pt),
    breakable: true,
    [
      #context {
        let lbl = t(opalith-lang.get(), "example")
        text(fill: colex, weight: "bold")[#lbl #_get-env-num()#if _has-title(title) [ (#title)].]
      }
      #h(0.4em)
      #body
    ]
  )
  v(0.65em, weak: true)
}

/// Exercise block with crisp black left accent bar (independent per-section counter).
#let exer(..args) = {
  let (title, body) = _parse-args(args)
  exer-counter.step()

  v(0.65em, weak: true)
  block(
    width: 100%,
    stroke: (left: 2.5pt + colexer),
    inset: (left: 10pt, top: 2.5pt, bottom: 2.5pt),
    breakable: true,
    [
      #context {
        let lbl = t(opalith-lang.get(), "exercise")
        text(fill: colexer, weight: "bold")[#lbl #_get-exer-num()#if _has-title(title) [ (#title)].]
      }
      #h(0.4em)
      #body
    ]
  )
  v(0.65em, weak: true)
}

// =============================================================================
// Unboxed Environments (Proof & Solution)
// =============================================================================

/// Proof block with italic bold header and configurable QED symbol (`hollow` | `square` | `smiley`).
#let dem(..args) = {
  let (title, body) = _parse-args(args)

  v(0.55em, weak: true)
  block(
    width: 100%,
    breakable: true,
    [
      #context {
        let lbl = t(opalith-lang.get(), "proof")
        text(style: "italic", weight: "bold")[#lbl#if _has-title(title) [ (#title)]:]
      }
      #h(0.4em)
      #body
      #h(1fr)
      #_qed-symbol()
    ]
  )
  v(0.55em, weak: true)
}

/// English alias for `dem`.
#let proof = dem

/// Solution block with italic bold header and filled tombstone (`■`).
#let sol(..args) = {
  let (title, body) = _parse-args(args)

  v(0.55em, weak: true)
  block(
    width: 100%,
    breakable: true,
    [
      #context {
        let lbl = if _has-title(title) { title } else { t(opalith-lang.get(), "solution") }
        text(style: "italic", weight: "bold")[#lbl.]
      }
      #h(0.4em)
      #body
      #h(1fr)
      #sym.square.filled
    ]
  )
  v(0.55em, weak: true)
}

// =============================================================================
// Algorithm Block (pure Typst, styled after algorithm2e in opalith.cls)
// =============================================================================

/// Styled numbered algorithm block with ruled header, optional input/output, and numbered pseudocode lines.
/// Pass lines as an array of strings/content, or a single content block.
///
/// Example:
/// ```typ
/// #algo(
///   "Real-time FIR Filter",
///   input: [New sample `x_new`, write index `w_idx`],
///   output: [Updated buffer `B`, filter output `y`],
///   lines: (
///     [`B[w_idx]` $<-$ `x_new`],
///     [`w_idx` $<-$ `(w_idx + 1) mod N`],
///     [*return* `acc`],
///   ),
/// )
/// ```
#let algo(title, input: none, output: none, lines: (), body: none) = {
  algo-counter.step()

  v(0.75em, weak: true)
  context {
    let lbl = t(opalith-lang.get(), "algorithm")
    let acc = opalith-accent.get()
    block(
      width: 100%,
      breakable: true,
      inset: (y: 0pt),
      {
        // Top rule + Title header
        line(length: 100%, stroke: 1.1pt + black)
        block(
          width: 100%,
          inset: (x: 4pt, y: 5pt),
          stroke: (bottom: 0.5pt + luma(140)),
          text(size: 9.2pt)[
            #text(weight: "bold", fill: acc)[#lbl #_get-algo-num():] #text(weight: "bold", fill: black)[#title]
          ]
        )

        // Optional Input / Output header
        if input != none or output != none {
          block(
            width: 100%,
            inset: (x: 4pt, top: 5pt, bottom: 3pt),
            {
              set text(size: 8.6pt)
              set par(leading: 0.5em, spacing: 0.35em)
              if input != none [
                #text(weight: "bold", fill: black)[Input:] #input \
              ]
              if output != none [
                #text(weight: "bold", fill: black)[Output:] #output
              ]
            }
          )
        }

        // Body: either numbered `lines` array or arbitrary `body` content
        block(
          width: 100%,
          inset: (x: 4pt, top: 5pt, bottom: 7pt),
          {
            set text(size: 8.6pt, font: ("JetBrainsMono NF", "DejaVu Sans Mono"), ligatures: false)
            set par(justify: false, leading: 0.55em)
            // Keep bold keywords crisp black and suppress inline code pills inside algorithms
            show strong: set text(fill: black)
            show raw.where(block: false): it => text(size: 1em, fill: black, it.text)

            if lines.len() > 0 {
              grid(
                columns: (1.8em, 1fr),
                column-gutter: 0.7em,
                row-gutter: 0.42em,
                align: (right + top, left + top),
                ..lines.enumerate().map(((i, ln)) => (
                  text(fill: code-lnum, size: 7.4pt, font: ("New Computer Modern", "Libertinus Serif"), str(i + 1)),
                  ln,
                )).flatten()
              )
            } else if body != none {
              body
            }
          }
        )
        line(length: 100%, stroke: 0.9pt + black)
      }
    )
  }
  v(0.75em, weak: true)
}

// =============================================================================
// Figure Placeholder (fail-safe live note-taking helper from opalith.cls)
// =============================================================================

/// Renders a clean placeholder box for diagrams/screenshots to be inserted later.
/// Prevents compilation failures while taking live notes.
#let figplaceholder(description, width: 82%, height: 3.6cm) = {
  v(0.6em, weak: true)
  align(center, context {
    let lbl = t(opalith-lang.get(), "placeholder")
    block(
      width: width,
      height: height,
      stroke: (paint: luma(140), thickness: 0.75pt, dash: "dashed"),
      fill: luma(248),
      inset: 12pt,
      align(center + horizon)[
        #text(size: 9pt, font: ("JetBrainsMono NF", "DejaVu Sans Mono"), fill: luma(80))[\[#lbl\]]
        #if description != none and description != "" and description != [] [
          #v(0.4em)
          #text(size: 9pt, style: "italic", fill: luma(90))[#description]
        ]
      ]
    )
  })
  v(0.6em, weak: true)
}
