# Opalith Typst — Macro, Environment & Module Reference

This document provides a practical reference for all options, environments, macros, and optional STEM modules in **Opalith Typst**.

---

## 1. Template Options (`opalith.with(...)`)

```typst
#import "lib.typ": *

#show: opalith.with(
  title: "Full Course Title",
  subtitle: "Optional Subtitle",
  author: "Your Name",
  professor: "Prof. Jane Doe",
  institution: "University Name",
  department: "Department Name",
  degree: "BSc in Computer Engineering",   // alias: `course`
  course-code: "IN01123456 · 9 CFU",
  academic-year: "2026/2027",
  date: "November 2026",
  logo: image("images/logo.png", width: 55%),
  header-title: "Short Header Title",      // alias: `subject` (defaults to `title`)
  lang: "en",                              // "en" | "it"
  accent: "C09000",                        // hex, rgb(...), or preset name
  blue-bold: true,
  inline-display: false,
  qed: "hollow",                           // "hollow" | "square" | "smiley"
  equation-numbering: none,                // none | "chapter" | "(1)"
  show-cover: true,
  show-toc: true,
  toc-depth: 3,
  notes-badge: auto,                       // auto | custom string | none
)
```

> **Note on `logo`:** Pass an `image(...)` content value (e.g., `logo: image("images/unipd_logo.png", width: 65%)`) rather than a string path so Typst resolves the path relative to your `.typ` file.

### Accent Presets

Built-in presets available by name or via `accents.<name>`:

| Preset | Hex | Inspiration |
|---|---|---|
| `"gold"` | `#C09000` | Default Opalith / Electronics (`Ele`) |
| `"green"` | `#2E7D32` | Telecommunications (`Tele`) |
| `"orange"` | `#CC7221` | Concurrent & Real-Time Programming (`CRTP`) |
| `"navy"` | `#0055A4` | Royal Academic Navy (`demo.pdf`) |
| `"teal"` | `#008080` | Formula Teal |
| `"crimson"` | `#9B1B30` | Academic Crimson |

Switch accents mid-document with `#set-accent("2E7D32")` (or `#set-accent(accents.green)`).

---

## 2. Pedagogical & Mathematical Environments

All numbered environments (except `#exer` and `#algo`) share **a single unified counter per section** (`Chapter.Section.N`, or `Chapter.N` before any section).

Every environment accepts either **one argument** (untitled) or **two arguments** (titled):

```typst
#dfn("Bandlimited Signal")[
  A signal whose Fourier transform vanishes outside $[-B, B]$.
]

#dfn[An untitled definition.]
```

### 2.1. Light-Boxed Environments

| Function | Alias(es) | English Label | Italian Label | Accent Color |
|---|---|---|---|---|
| `#thm` | — | Theorem | Teorema | Purple (`colthm`) |
| `#cor` | — | Corollary | Corollario | Violet (`colcor`) |
| `#lem` | `#mlenma` | Lemma | Lemma | Dark green (`collem`) |
| `#prp` | — | Proposition | Proposizione | Brick orange (`colprop`) |
| `#dfn` | — | Definition | Definizione | Brick red (`coldef`) |
| `#frm` | — | Formula | Formula | Teal (`colform`, centered, white bg) |
| `#oss` | `#remark` | Remark | Osservazione | Black (white bg) |
| `#nt` | `#note` | Note | Nota | Black (white bg) |
| `#warn` | — | Warning | Attenzione | Crimson (`colwarn`, white bg) |

### 2.2. Side-Bar Environments

- **`#ex("Title")[Body]`** (Example / Esempio): Warm orange left bar (`2.5pt`), shares the section counter.
- **`#exer("Title")[Body]`** (Exercise / Esercizio): Black left bar (`2.5pt`), uses an **independent per-section counter**.

### 2.3. Unboxed Environments

- **`#dem("Optional Title")[Body]`** (alias `#proof`): Italic bold header, right-aligned QED symbol (`hollow` `□`, `square` `■`, or `smiley`).
- **`#sol("Optional Title")[Body]`**: Italic bold header (defaults to *Solution* / *Soluzione*), right-aligned filled tombstone (`■`).

### 2.4. Algorithms (`#algo`)

Pure-Typst numbered algorithm block (numbered per chapter, e.g., `Algorithm 3.1`):

```typst
#algo(
  "Circular Buffer FIR Filter",
  input: [New sample `x_new`, write pointer `w_idx`],
  output: [Filter output `y`],
  lines: (
    [`B[w_idx]` $<-$ `x_new`],
    [*for* `k` $<-$ `0` *to* `M - 1` *do*],
    [#h(1.4em)`acc` $<-$ `acc + h[k] * B[(w_idx - k) mod N]`],
    [*end for*],
    [*return* `acc`],
  ),
)
```

---

## 3. Typography, Tables, Code & Placeholders

### 3.1. Text & Layout Utilities

- `*bold text*`: Colored in `boldblue` (`#0055A4`) when `blue-bold: true`.
- `#textbfblack[text]` (alias `#textbfnero[text]`): Standard black bold text.
- `#uline[text]`: Continuous underline that seamlessly underlines inline math expressions (e.g., `#uline[energy $E_x$]`).
- `#circled[1]`: Circled step number or symbol.
- `#hyper(<label>)[anchor text]`: Explicit red-underlined internal cross-reference (standard `#link(<label>)[text]` in body prose is also styled identically; external URLs render in `boldblue`).
- `#ct`: Full-width horizontal divider rule.
- `#figplaceholder("Description", width: 82%, height: 3.6cm)`: Framed placeholder box for missing slides/figures.

### 3.2. Publication-Ready Tables (`#booktable`)

```typst
#figure(
  booktable(
    columns: (auto, auto, auto),
    align: (left, center, right),
    header: ([Filter], [Order], [Latency]),
    [SMA], [8], [0.11 µs],
    [FIR], [16], [0.25 µs],
  ),
  caption: [Filter benchmark summary.],
) <tab:filters>
```

### 3.3. Code Blocks & Inline Code

Standard Markdown-style Typst raw blocks are automatically styled with line numbers, accent left bar, language badge, and disabled ligatures (`->`, `!=`, `<=` stay literal):

````typst
Inline identifier `ADC1->DR` and fenced block:

```c
int main(void) {
    return 0;
}
```
````

---

## 4. Math Macros & Shortcuts

### Number Sets
`CC` ($\mathbb{C}$), `RR` ($\mathbb{R}$), `ZZ` ($\mathbb{Z}$), `NN` ($\mathbb{N}$), `QQ` ($\mathbb{Q}$), `EE` ($\mathbb{E}$).

### Operators & Transforms
- General: `Re`, `Im`, `arg`, `arcsinh`, `arccosh`, `Var`, `Cov`, `Eop`, `argmin`, `argmax`.
- Signals & probability: `rectop` ($\operatorname{rect}$), `sinc`, `triang`, `sign`, `erf`, `erfc`.
  - *Note:* `rectop` is named to avoid shadowing Typst's built-in `#rect(...)` drawing primitive. If your file doesn't use `#rect(...)` in markup, you can alias `#let rect = rectop` locally.
- Transforms: `Lap` ($\mathcal{L}$), `FF` ($\mathcal{F}$), `F` (requires `#F` in math mode), `invF` ($\mathcal{F}^{-1}$).

### Calculus, Symbols & Spacing
- `dd` ($\mathrm{d}$), `defeq` ($\triangleq$), `bdot` ($\circ$).
- `dv(y, x)` ($\frac{\mathrm{d}y}{\mathrm{d}x}$), `dv(y, x, n: 2)` ($\frac{\mathrm{d}^2 y}{\mathrm{d}x^2}$).
- `pdv(f, x)` ($\frac{\partial f}{\partial x}$), `pdv(f, x, n: 2)` ($\frac{\partial^2 f}{\partial x^2}$).
- Spacing & arrows: `qquad` (`2em`), `quad` (`1em`), `enspace` (`0.5em`), `longrightarrow`, `longleftrightarrow`.
- Built-in Typst math delimiters `abs(x)`, `norm(x)`, `ceil(x)`, `floor(x)`, `round(x)` work natively without macros.

---

## 5. Built-in STEM Modules (`circuits` & `plots`)

Both modules are exposed as namespaces via `#import "lib.typ": *` (or `#import "@local/opalith:1.0.0": *`), and can also be imported directly from `src/circuits.typ` / `src/plots.typ`.

### 5.1. European Circuits (`circuits`)

Wraps `@preview/zap:0.5.0` with custom clean `diode`, compact European DC/AC/dependent `vsource`, compact `isource` with internal arrow, and IEEE triangular `opamp` defaults:

```typst
#align(center)[
  #circuits.circuit({
    import circuits: *
    opamp("oa", (3.5, 0))
    wire("oa.plus", (2.2, -0.415), (2.2, -1.0))
    earth("g", (2.2, -1.0))
    resistor("r1", (0, 0.415), "oa.minus", label: $R_1$)
    wire("oa.out", (5.0, 0))
  })
]
```

### 5.2. Analytical Plots (`plots`)

Wraps `@preview/cetz:0.5.2` with reusable helpers:
- `plot-canvas(length: 1cm, body)` — CeTZ canvas wrapper.
- `draw-axes(xmin:, xmax:, ymin:, ymax:, xlabel:, ylabel:, xticks:, yticks:, show-grid:, title:)` — Cartesian axes with stealth arrows and ticks.
- `plot-fn(fn, xmin, xmax, samples: 120, stroke: ...)` — Uniformly samples and plots any function `x => ...`.
- `plot-area(fn, xmin, xmax, samples: 80, baseline: 0, fill: ...)` — Shaded area under a curve.
- `plot-polygon(points, fill: ..., stroke: ...)` — Closed polygonal region (e.g., spectral triangles/trapezoids).

```typst
#import plots: *

#align(center, plot-canvas(length: 0.9cm, {
  draw-axes(
    xmin: -4, xmax: 4, ymin: -0.4, ymax: 1.3,
    xlabel: $t$, ylabel: $sinc(t)$,
    xticks: ((-2, $-2$), (2, $2$)), yticks: ((1, $1$),),
    show-grid: true,
  )
  plot-fn(
    t => if calc.abs(t) < 1e-4 { 1.0 } else { calc.sin(calc.pi * t) / (calc.pi * t) },
    -4, 4,
    stroke: (paint: red, thickness: 1.6pt),
  )
}))
```
