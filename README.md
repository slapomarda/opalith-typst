# Opalith Typst — University Lecture Notes Template

**English** (this file) · **Italiano** ([README.it.md](README.it.md))

[![Typst](https://img.shields.io/badge/Typst-0.13%2B-239DAD.svg)](https://typst.app/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**Opalith Typst** is the native [Typst](https://typst.app/) successor to [Opalith](https://github.com/slapomarda/opalith) (LaTeX), designed for university lecture notes, study guides, and problem sets in STEM disciplines.

It consolidates a clean academic visual hierarchy — giant accent-colored chapter numbers, light floating-title callout boxes, colored table of contents, crisp code listings, and instant live compilation — into a single portable Typst package ready for STEM coursework.

---

## Preview

- **[Open the full English Demo PDF (`examples/demo.pdf`)](examples/demo.pdf)** — source in [`examples/demo.typ`](examples/demo.typ)
- **[Open the full Italian Demo PDF (`examples/demo-it.pdf`)](examples/demo-it.pdf)** — source in [`examples/demo-it.typ`](examples/demo-it.typ)

| Cover Page | Table of Contents |
| :---: | :---: |
| ![Cover Page](docs/preview/cover.png) | ![Table of Contents](docs/preview/toc.png) |

| Circuits & Callout Boxes | Algorithms & Code Listings |
| :---: | :---: |
| ![Circuits and Boxes](docs/preview/circuits.png) | ![Algorithms and Code](docs/preview/code.png) |

---

## Key Features

- **Callout Boxes:** Clean floating-title boxes for theorems, definitions, lemmas, formulas, notes, and warnings.
- **Unified Numbering:** Shared section counter for theory (`1.2.1`, `1.2.2`, …), independent counter for exercises.
- **Exercises, Proofs & Algorithms:** Side-bar `#ex`/`#exer`, unboxed `#dem`/`#sol` (configurable QED), and pure-Typst `#algo` blocks.
- **Code Listings:** Line-numbered syntax-highlighted blocks with an accent bar and language badge.
- **STEM Modules:** Built-in European circuits (`circuits`) and Cartesian plots (`plots`).
- **Live-Note Placeholders:** `#figplaceholder(...)` for figures to crop later without breaking compilation.
- **Bilingual & Themeable:** English/Italian localization, accent presets, and `#set-accent(...)` mid-document.
- **Zero-Copy Setup:** Install once via `./install-local.sh` and reuse `@local/opalith:1.0.0` across all courses.

---

## Repository Structure

```text
.
├── typst.toml              # Package & template manifest (@local/opalith:1.0.0)
├── lib.typ                 # Main entrypoint (re-exports template, environments, macros, circuits, plots)
├── install-local.sh        # Symlinks this repo as @local/opalith:<version>
├── src/                    # Modular library source
│   ├── template.typ        # Core show-rule, cover page, TOC, headers, code blocks
│   ├── environments.typ    # Callout boxes, side-bar blocks, proof/sol, algo, figplaceholder
│   ├── macros.typ          # Unified math operators, sets, differentials, uline, booktable
│   ├── palette.typ         # Semantic colors & accent presets
│   ├── i18n.typ            # English / Italian localization
│   ├── state.typ           # Shared counters & mid-document accent/lang state
│   ├── circuits.typ        # European circuit components (@preview/zap + cetz)
│   └── plots.typ           # Cartesian plot helpers (@preview/cetz)
├── template/
│   └── main.typ            # Minimal starter copied by `typst init @local/opalith:1.0.0`
├── examples/
│   ├── demo.typ / demo.pdf       # Full showcase in English
│   └── demo-it.typ / demo-it.pdf # Full showcase in Italian
├── docs/
│   ├── MACROS.md           # Full options, environments, macros, circuits & plots reference
│   └── preview/            # Preview images shown in this README
├── AI_PROMPT.md            # System prompt for LLM-assisted transcription (English)
├── AI_PROMPT.it.md         # System prompt for LLM-assisted transcription (Italian)
├── README.md / README.it.md
└── LICENSE                 # MIT License
```

---

## Quick Start

### Prerequisites

Use either **[Tinymist](https://myriad-dreamin.github.io/tinymist/)** (VS Code / Neovim extension with live preview) or the **[Typst CLI](https://github.com/typst/typst)** (**0.13+**). Having **New Computer Modern** installed gives the classic LaTeX look; otherwise Opalith falls back automatically to Typst's built-in **Libertinus Serif**.

### Option A — Local Package + `typst init` (recommended for multiple courses)

1. Clone this repository and link it once as a local Typst package:
   ```bash
   git clone https://github.com/slapomarda/opalith-typst.git
   cd opalith-typst
   ./install-local.sh
   ```
2. Create a new course project anywhere on your machine from [`template/main.typ`](template/main.typ):
   ```bash
   typst init @local/opalith:1.0.0 my-course
   cd my-course
   typst watch main.typ
   ```

### Option B — Direct import (self-contained project)

Copy or submodule this repository inside your project and import `lib.typ`:

```typst
#import "opalith-typst/lib.typ": *

#show: opalith.with(
  title: "Digital Signal Processing",
  subtitle: "Lecture Notes",
  author: "Author Name",
  professor: "Prof. Alan Turing",
  institution: "Faculty of Engineering",
  academic-year: "2026/2027",
  lang: "en",
  accent: "0055A4",
)

= Discrete Systems

== Linear Time-Invariant Systems

#dfn("LTI System")[
  A system $cal(H)$ is linear time-invariant if it satisfies both
  superposition and time-invariance.
]

#thm("Impulse Response Representation")[
  Every stable discrete LTI system is uniquely determined by its impulse response $h[n]$:
  $ y[n] = x[n] * h[n] = sum_(k=-infinity)^(+infinity) x[k] h[n - k] $
]

#exer("Calculation")[
  Compute the output response for $x[n] = u[n]$ and $h[n] = 0.5^n u[n]$.
]

#sol[
  Applying the discrete convolution sum yields...
]
```

---

## Template Options

Pass options to `#show: opalith.with(...)` (all fields are optional):

| Option | Values | Default | Description |
|---|---|---|---|
| `lang` | `"en"`, `"it"` (or `"english"`, `"italian"`) | `"en"` | Sets hyphenation, cover labels, TOC text, and environment names. |
| `accent` | `rgb(...)`, hex string (`"C09000"`), or preset (`"gold"`, `"green"`, `"orange"`, `"navy"`, `"teal"`, `"crimson"`) | `"C09000"` | Primary accent color (chapters, TOC badges, headers, code bar). |
| `blue-bold` | `true`, `false` | `true` | Highlights `*bold*` inline text in accent blue (`#0055A4`) for fast scanning. |
| `inline-display` | `true`, `false` | `false` | Enforces display-style formatting in inline math (larger fractions/sums). |
| `qed` | `"hollow"`, `"square"`, `"smiley"` | `"hollow"` | End-of-proof symbol (`□`, `■`, or vector smiley). |
| `equation-numbering` | `none`, `"chapter"`, or Typst numbering pattern | `none` | Equation numbering (`"chapter"` numbers as `(1.1)`, resetting per chapter). |
| `show-cover` | `true`, `false` | `true` | Toggle the cover page. |
| `show-toc` | `true`, `false` | `true` | Toggle the colored table of contents. |
| `toc-depth` | integer (`1`–`4`) | `3` | Maximum heading level shown in the table of contents. |
| `logo` | `none` or `image(...)` | `none` | Optional university logo rendered at the top of the cover page. |

*Tip: You can change the accent color mid-document using `#set-accent("2E7D32")` (or `#set-accent(accents.green)`).*

---

## Environments & Utilities

All environments accept either `#env("Title")[Body]` or `#env[Body]` (untitled):

| Command | Alias | Style | Counter |
|---|---|---|---|
| `#thm`, `#cor`, `#lem`, `#prp`, `#dfn` | `#mlenma` | Tinted floating-title box | Shared per section |
| `#frm` | — | White box, centered body | Shared per section |
| `#oss`, `#nt`, `#warn` | `#remark`, `#note` | White box (black / red border) | Shared per section |
| `#ex` | — | Orange left side-bar | Shared per section |
| `#exer` | — | Black left side-bar | Independent per section |
| `#dem`, `#sol` | `#proof` | Unboxed, italic header + QED | Unnumbered |
| `#algo(...)` | — | Ruled pseudocode block | Per chapter |
| `#figplaceholder(...)` | — | Dashed missing-figure box | Unnumbered |
| `#booktable(...)` | — | Publication-style table | — |

**Full reference:** See **[`docs/MACROS.md`](docs/MACROS.md)** for all math macros (`RR`, `FF`, `Lap`, `dv`, `pdv`, `sinc`, `rectop`, `#uline`, `#circled`, `#hyper`), European `circuits`, and Cartesian `plots`. In VS Code / Neovim, **Tinymist** also provides live autocomplete and hover docs for every symbol.

---

## AI-Assisted Note Taking

Dedicated system prompts are available in [`AI_PROMPT.md`](AI_PROMPT.md) (English) and [`AI_PROMPT.it.md`](AI_PROMPT.it.md) (Italian). They instruct LLMs (Claude, ChatGPT, Gemini) to transcribe raw lecture slides, audio transcripts, or handwritten notes directly into valid Opalith Typst markup, using proper environment hierarchies, Typst math syntax, and `#figplaceholder(...)` tags for missing graphics.

---

## License

Distributed under the [MIT License](LICENSE). You are free to use, modify, and distribute this template for personal and academic work.
