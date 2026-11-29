// Core Opalith Typst document template
// Unifies Ele, Tele, CRTP, and opalith.cls with full configurability.

#import "palette.typ": (
  default-accent, boldblue, coldef,
  code-bg, code-border, code-lnum, code-inline,
  resolve-color,
)
#import "state.typ": (
  opalith-lang, opalith-accent, opalith-qed,
  env-counter, exer-counter, algo-counter,
)
#import "i18n.typ": normalize-lang, t

/// Main Opalith document template. Apply with `#show: opalith.with(...)`.
///
/// Parameters:
/// - `title`: Full document / course title.
/// - `subtitle`: Optional subtitle shown under the title on the cover page.
/// - `author`: Author name (printed on cover page and odd-page running header).
/// - `professor`: Optional lecturer / professor name.
/// - `institution`: Optional university / institution name.
/// - `department`: Optional department / faculty name.
/// - `degree`: Degree programme (alias: `course` for compatibility with Ele/Tele/CRTP).
/// - `course-code`: Optional course ID / credits line (e.g. `"IN01123456 · 9 CFU"`).
/// - `academic-year`: Academic year string (e.g. `"2026/2027"`).
/// - `date`: Date string (pass `none` to omit).
/// - `logo`: Optional logo content, e.g. `image("images/logo.png", width: 50%)`.
/// - `header-title`: Short title for odd-page running headers (defaults to `subject` or `title`).
/// - `lang`: `"en"` (default) or `"it"` (also accepts `"english"` / `"italian"`).
/// - `accent`: Accent color (`rgb(...)`, hex string `"0055A4"`, or preset `"gold"`, `"green"`, `"orange"`, `"navy"`, `"teal"`, `"crimson"`).
/// - `blue-bold`: Highlight `*bold*` text in `boldblue` (`#0055A4`). Default: `true`.
/// - `inline-display`: Render inline math in display style (large fractions). Default: `false`.
/// - `qed`: End-of-proof symbol: `"hollow"` (default `□`), `"square"` (`■`), or `"smiley"`.
/// - `equation-numbering`: Equation numbering format (e.g. `none` or `"(1.1)"`). Default: `none`.
/// - `show-cover`: Render the academic cover page. Default: `true`.
/// - `show-toc`: Render the Opalith colored table of contents. Default: `true`.
/// - `toc-depth`: Maximum heading depth in the table of contents. Default: `3`.
/// - `notes-badge`: Custom uppercase badge text above the cover title (defaults to localized badge; pass `none` to hide).
/// - `paper`: Paper size (`"a4"` default).
/// - `font`: Body serif font list.
/// - `code-font`: Monospace font list for code blocks and inline code.
/// - `font-size`: Base text size (`10pt` default).
#let opalith(
  title: "Course Title",
  subtitle: none,
  author: none,
  professor: none,
  institution: none,
  department: none,
  degree: none,
  course: none,          // backward-compatible alias for `degree`
  course-code: none,
  academic-year: none,
  date: none,
  logo: none,
  header-title: none,
  subject: none,         // backward-compatible alias for `header-title`
  lang: "en",
  accent: default-accent,
  blue-bold: true,
  inline-display: false,
  qed: "hollow",
  equation-numbering: none,
  show-cover: true,
  show-toc: true,
  toc-depth: 3,
  notes-badge: auto,
  paper: "a4",
  font: ("New Computer Modern", "Libertinus Serif"),
  code-font: ("JetBrainsMono NF", "DejaVu Sans Mono"),
  font-size: 10pt,
  body,
) = {
  let lang-code = normalize-lang(lang)
  let init-accent = resolve-color(accent)
  let effective-degree = if degree != none { degree } else { course }
  let effective-header-title = if header-title != none {
    header-title
  } else if subject != none {
    subject
  } else {
    title
  }

  // Initialize reactive document state
  opalith-lang.update(lang-code)
  opalith-accent.update(init-accent)
  opalith-qed.update(qed)

  // PDF metadata
  set document(
    title: if type(title) == str { title } else { "" },
    author: if type(author) == str { author } else { () },
  )

  // Base typography
  set text(
    font: font,
    size: font-size,
    lang: lang-code,
  )

  // Clean parskip paragraphs (no first-line indent)
  set par(
    justify: true,
    leading: 0.65em,
    first-line-indent: 0pt,
    spacing: 0.9em,
  )

  // Lists
  set list(marker: ([•], [--]))

  // Equations (supports `none`, `"chapter"` for (ch.n), or any Typst numbering pattern/function)
  let eq-num = if equation-numbering == "chapter" {
    (..n) => {
      let ch = counter(heading).get().first()
      numbering("(1.1)", ch, ..n)
    }
  } else {
    equation-numbering
  }
  set math.equation(numbering: eq-num)
  show math.equation.where(block: false): it => {
    if inline-display { math.display(it) } else { it }
  }

  // Optional blue bold emphasis in running prose (`set` rule lets inner scopes like `algo` override it)
  show: it => if blue-bold {
    show strong: set text(fill: boldblue)
    it
  } else {
    it
  }

  // Keep table cells clean and un-justified by default
  show table: set par(justify: false)

  // Headings: never hyphenated, never justified, never orphaned at page bottom
  show heading: set text(hyphenate: false)
  show heading: set par(justify: false)
  show heading: set block(sticky: true)

  // Chapter (Level 1): Giant accent-colored number beside bold black title
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    env-counter.update(0)
    exer-counter.update(0)
    algo-counter.update(0)
    if equation-numbering == "chapter" {
      counter(math.equation).update(0)
    }
    v(1.2cm)
    context {
      let acc = opalith-accent.get()
      if it.numbering != none {
        let num = counter(heading).display(it.numbering)
        grid(
          columns: (auto, 1fr),
          gutter: 18pt,
          align: (bottom, bottom),
          text(size: 56pt, weight: "bold", fill: acc, num),
          text(size: 24pt, weight: "bold", fill: black, it.body),
        )
      } else {
        text(size: 24pt, weight: "bold", fill: black, it.body)
      }
    }
    v(1.0cm)
  }

  // Section (Level 2): resets section-scoped environment & exercise counters
  show heading.where(level: 2): it => block(
    width: 100%,
    sticky: true,
    breakable: false,
    above: 2.4em,
    below: 1.1em,
    [
      #env-counter.update(0)
      #exer-counter.update(0)
      #text(size: 14pt, weight: "bold", fill: black)[
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          h(0.8em)
        }
        #it.body
      ]
    ]
  )

  // Subsection (Level 3)
  show heading.where(level: 3): it => block(
    width: 100%,
    sticky: true,
    breakable: false,
    above: 2.0em,
    below: 0.9em,
    [
      #text(size: 11.5pt, weight: "bold", fill: black)[
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          h(0.8em)
        }
        #it.body
      ]
    ]
  )

  // Sub-subsection (Level 4)
  show heading.where(level: 4): it => block(
    width: 100%,
    sticky: true,
    breakable: false,
    above: 1.7em,
    below: 0.75em,
    [
      #text(size: 10pt, weight: "bold", fill: black)[
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          h(0.8em)
        }
        #it.body
      ]
    ]
  )

  // ===========================================================================
  // Two-Sided Academic Page Geometry & Running Headers / Footers
  // ===========================================================================
  set page(
    paper: paper,
    margin: (top: 2.2cm, bottom: 2.2cm, inside: 2.5cm, outside: 2.2cm),
    header-ascent: 30%,
    footer-descent: 30%,
    header: context {
      let phys-page = here().page()
      let page-num = counter(page).get().first()
      let ch-on-page = query(heading.where(level: 1)).filter(h => h.location().page() == phys-page)
      let acc = opalith-accent.get()

      if ch-on-page.len() > 0 {
        none
      } else if calc.even(page-num) {
        // Even page: "N   Chapter title ....................... page"
        let prev-chapters = query(selector(heading.where(level: 1)).before(here()))
        let ch-title = if prev-chapters.len() > 0 {
          let last = prev-chapters.last()
          let h-counter = counter(heading).at(last.location())
          let num-str = if h-counter.len() > 0 and h-counter.first() > 0 {
            text(fill: acc, weight: "bold", str(h-counter.first()) + "   ")
          } else { "" }
          num-str + last.body
        } else { "" }

        block(width: 100%, stroke: (bottom: 0.4pt + luma(140)), inset: (bottom: 5pt))[
          #grid(
            columns: (1fr, auto),
            align: (left, right),
            text(size: 8.5pt, ch-title),
            text(size: 8.5pt, str(page-num)),
          )
        ]
      } else {
        // Odd page: "page .................... Header Title, by Author"
        let right-text = if author != none and author != "" {
          [#effective-header-title, #t(lang-code, "by") #author]
        } else {
          [#effective-header-title]
        }
        block(width: 100%, stroke: (bottom: 0.4pt + luma(140)), inset: (bottom: 5pt))[
          #grid(
            columns: (auto, 1fr),
            align: (left, right),
            text(size: 8.5pt, str(page-num)),
            text(size: 8.5pt, style: "italic", right-text),
          )
        ]
      }
    },
    footer: context {
      let phys-page = here().page()
      let page-num = counter(page).get().first()
      let ch-on-page = query(heading.where(level: 1)).filter(h => h.location().page() == phys-page)
      if ch-on-page.len() > 0 {
        align(center, text(size: 9pt, str(page-num)))
      } else {
        none
      }
    },
  )

  // ===========================================================================
  // Cover Page (Title Page)
  // ===========================================================================
  if show-cover {
    page(header: none, footer: none, margin: (top: 2.2cm, bottom: 2.2cm, x: 2.4cm))[
      #set par(justify: false)
      #align(center)[
        #if logo != none [
          #v(0.2cm)
          #logo
          #v(0.7cm)
        ] else [
          #v(0.8cm)
        ]

        // Institution & Department
        #if institution != none [
          #text(size: 16pt, tracking: 0.08em, fill: black, smallcaps(institution))
          #if department != none [
            #v(0.2cm)
            #text(size: 10.5pt, tracking: 0.05em, fill: luma(85), smallcaps(department))
          ]
          #v(0.55cm)
        ]

        // Academic Double Horizontal Accent Rule (from opalith.cls)
        #line(length: 88%, stroke: 1.8pt + init-accent)
        #v(-0.55em)
        #line(length: 88%, stroke: 0.5pt + luma(190))

        #v(1.2cm)

        // Notes Badge
        #let badge-text = if notes-badge == auto { t(lang-code, "notes-badge") } else { notes-badge }
        #if badge-text != none and badge-text != "" [
          #text(size: 8.5pt, weight: "bold", tracking: 0.14em, fill: init-accent)[#badge-text]
          #v(0.45cm)
        ]

        // Title & Subtitle
        #text(size: 28pt, weight: "bold", fill: black, hyphenate: false)[#title]
        #if subtitle != none [
          #v(0.45cm)
          #text(size: 12.5pt, style: "italic", fill: luma(80))[#subtitle]
        ]

        #v(1.1cm)
        #line(length: 3.5cm, stroke: 0.6pt + luma(200))
        #v(1.1cm)

        // Author & Professor block
        #if author != none and professor != none [
          #grid(
            columns: (1fr, 1fr),
            gutter: 1.5cm,
            align: center + top,
            [
              #text(size: 8.5pt, tracking: 0.08em, fill: luma(100), smallcaps(t(lang-code, "author"))) \
              #v(0.2em)
              #text(size: 13pt, weight: "bold", fill: black)[#author]
            ],
            [
              #text(size: 8.5pt, tracking: 0.08em, fill: luma(100), smallcaps(t(lang-code, "professor"))) \
              #v(0.2em)
              #text(size: 13pt, weight: "bold", fill: black)[#professor]
            ],
          )
        ] else if author != none [
          #text(size: 8.5pt, tracking: 0.08em, fill: luma(100), smallcaps(t(lang-code, "author"))) \
          #v(0.2em)
          #text(size: 14pt, weight: "bold", fill: black)[#author]
        ] else if professor != none [
          #text(size: 8.5pt, tracking: 0.08em, fill: luma(100), smallcaps(t(lang-code, "professor"))) \
          #v(0.2em)
          #text(size: 14pt, weight: "bold", fill: black)[#professor]
        ]

        #v(1fr)

        // Bottom academic metadata
        #if effective-degree != none [
          #text(size: 12.5pt, tracking: 0.04em, fill: black, smallcaps(effective-degree))
        ]
        #if course-code != none [
          #v(0.2cm)
          #text(size: 9.5pt, fill: luma(85))[#course-code]
        ]
        #if academic-year != none [
          #v(0.45cm)
          #let yr-label = if type(academic-year) == str and (
            academic-year.starts-with("Anno") or academic-year.starts-with("Academic")
          ) {
            academic-year
          } else {
            [#t(lang-code, "academic-year") #academic-year]
          }
          #text(size: 10.5pt, fill: black)[#yr-label]
        ]
        #if date != none [
          #v(0.25cm)
          #text(size: 9.5pt, fill: luma(105))[#date]
        ]
        #v(0.4cm)
      ]
    ]
  }

  // ===========================================================================
  // Styled Table of Contents (dedicated frontmatter page without running header)
  // ===========================================================================
  if show-toc {
    counter(page).update(1)
    page(
      header: none,
      footer: context align(center, text(size: 9pt, fill: luma(100), counter(page).display("i"))),
    )[
      #show outline.entry.where(level: 1): it => {
        v(14pt, weak: true)
        context {
          let acc = opalith-accent.at(it.element.location())
          let ch-num = counter(heading).at(it.element.location()).first()
          link(it.element.location(), block(
            width: 100%,
            grid(
              columns: (auto, 1fr, auto),
              column-gutter: 8pt,
              align: (left + bottom, left + bottom, right + bottom),
              box(
                fill: acc,
                inset: (x: 10pt, y: 5pt),
                radius: 0pt,
                text(fill: white, weight: "bold", size: 10.5pt)[
                  #t(lang-code, "chapter") #ch-num
                ]
              ),
              [
                #set par(justify: false)
                #text(weight: "bold", fill: acc, size: 10.5pt, it.element.body)
                #h(4pt)
                #box(width: 1fr, line(length: 100%, stroke: (paint: acc, dash: "dotted", thickness: 0.8pt)))
              ],
              text(weight: "bold", fill: acc, size: 10pt)[#t(lang-code, "page") #it.page()],
            )
          ))
        }
      }

      #show outline.entry.where(level: 2): it => {
        v(3pt, weak: true)
        link(it.element.location(), pad(left: 1.5em)[
          #text(fill: black, size: 9.5pt)[
            #it.prefix()
            #h(0.5em)
            #it.element.body
          ]
          #h(4pt)
          #box(width: 1fr, repeat[ . ])
          #h(4pt)
          #text(fill: luma(80), size: 9pt)[#it.page()]
        ])
      }

      #show outline.entry.where(level: 3): it => {
        v(1.5pt, weak: true)
        link(it.element.location(), pad(left: 3em)[
          #text(fill: luma(90), size: 8.5pt)[
            -- #it.element.body
          ]
          #h(4pt)
          #box(width: 1fr, repeat[ . ])
          #h(4pt)
          #text(fill: luma(100), size: 8.5pt)[#it.page()]
        ])
      }

      #v(0.5cm)
      #text(size: 24pt, weight: "bold", fill: init-accent)[#t(lang-code, "contents")]
      #v(0.8cm)
      #outline(title: none, indent: auto, depth: toc-depth)
    ]
  }

  // Start main body numbering cleanly at Page 1
  counter(page).update(1)

  // Enable chapter.section numbering for body content
  set heading(numbering: "1.1")

  // Figure captions: small text with bold label
  show figure.caption: it => text(size: 9pt, {
    text(weight: "bold", fill: black)[#it.supplement #context it.counter.display(it.numbering)#it.separator]
    it.body
  })

  // Body links: red-underlined internal cross-references, blue external URLs
  show link: it => {
    if type(it.dest) == str {
      text(fill: boldblue, it)
    } else {
      underline(stroke: 0.6pt + coldef, offset: 1.5pt, text(fill: coldef, it))
    }
  }

  // ===========================================================================
  // Code Styling (from CRTP, refined with clean slate palette & accent bar)
  // ===========================================================================
  show raw: set text(font: code-font, ligatures: false, features: (calt: 0))

  show raw.where(block: false): it => box(
    fill: code-inline,
    inset: (x: 2.5pt, y: 0pt),
    outset: (y: 1.5pt),
    radius: 2pt,
    text(size: 0.88em, fill: black, it),
  )

  show raw.where(block: true): it => {
    v(0.45em, weak: true)
    context {
      let acc = opalith-accent.get()
      block(
        width: 100%,
        fill: code-bg,
        stroke: (left: 2.2pt + acc, rest: 0.45pt + code-border),
        inset: (x: 8pt, y: 7pt),
        radius: 2pt,
        breakable: true,
        {
          if it.lang != none and it.lang != "" {
            place(
              top + right,
              dx: 2pt,
              dy: -2pt,
              box(
                fill: code-border.lighten(55%),
                inset: (x: 4pt, y: 1.5pt),
                radius: 2pt,
                text(size: 6.5pt, weight: "bold", fill: luma(90), upper(it.lang)),
              )
            )
          }
          set text(size: 8pt)
          set par(justify: false, leading: 0.55em)
          grid(
            columns: (1.8em, 1fr),
            column-gutter: 0.8em,
            row-gutter: 0.42em,
            align: (right + top, left + top),
            ..it.lines.map(line => (
              text(fill: code-lnum, size: 7pt, str(line.number)),
              line.body,
            )).flatten(),
          )
        }
      )
    }
    v(0.45em, weak: true)
  }

  body
}

/// Backward-compatible alias for `opalith` (matches Ele / Tele / CRTP `project.with(...)`).
#let project = opalith
