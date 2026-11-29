# Opalith Typst — University Lecture Notes Template

[![Typst](https://img.shields.io/badge/Typst-0.13%2B-239DAD.svg)](https://typst.app/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**Opalith Typst** is the native [Typst](https://typst.app/) successor to [Opalith](https://github.com/slapomarda/opalith) (LaTeX), designed for university lecture notes, study guides, and problem sets in STEM disciplines.

It consolidates a clean academic visual hierarchy — giant accent-colored chapter numbers, light floating-title callout boxes, colored table of contents, crisp code listings, and instant live compilation — into a single portable Typst package ready for STEM coursework.

---

## Preview

**[Open the full compiled Demo PDF (`examples/demo.pdf`)](examples/demo.pdf)** — source in [`examples/demo.typ`](examples/demo.typ).

| Cover Page | Table of Contents |
| :---: | :---: |
| ![Cover Page](docs/preview/cover.png) | ![Table of Contents](docs/preview/toc.png) |

| Circuits & Callout Boxes | Algorithms & Code Listings |
| :---: | :---: |
| ![Circuits and Boxes](docs/preview/circuits.png) | ![Algorithms and Code](docs/preview/code.png) |

---

## Key Features

- **Thematic Callout Boxes:** Pre-configured environments for theorems, definitions, lemmas, corollaries, propositions, formulas, remarks, notes, and warnings with floating top-left title badges and subtle tinted backgrounds.
- **Unified Section Numbering:** Theoretical environments within a section share a single sequential counter (`1.2.1`, `1.2.2`, …) for intuitive referencing, while exercises keep an independent counter.
- **Dedicated Environments for Exercises, Proofs & Algorithms:** Side-bar callouts (`#ex`, `#exer`), unboxed `#dem` / `#sol` with configurable QED symbols (`hollow`, `square`, `smiley`), and pure-Typst `#algo` pseudocode blocks.
- **Syntax-Highlighted Code Blocks:** Clean line-numbered code listings with an accent left bar, language badge, and inline code pills.
- **Built-in STEM Modules:** Namespaced European circuit schematics (`circuits`, built on `@preview/zap`) and Cartesian analytical plotting helpers (`plots`, built on `@preview/cetz`) ready out of the box.
- **Fail-Safe Placeholders:** `#figplaceholder(...)` drops a clean framed placeholder box for figures to be cropped later from lecture slides without interrupting live note-taking.
- **Bilingual Support:** Native English (`lang: "en"`) and Italian (`lang: "it"`) localization for all headings, cover metadata, TOC entries, and environment labels.
- **One-Command Project Scaffolding:** Ships with `typst.toml` (`[template]`) and `install-local.sh`, so you can spin up a new course with `typst init @local/opalith:1.0.0 my-course`.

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
│   ├── demo.typ            # Full showcase source
│   └── demo.pdf            # Pre-compiled showcase PDF
├── docs/
│   ├── MACROS.md           # Full options, environments, macros, circuits & plots reference
│   └── preview/            # Preview images shown in this README
├── AI_PROMPT.md            # System prompt for LLM-assisted lecture transcription
└── LICENSE                 # MIT License
```

---

## Quick Start

### Prerequisites

Install the [Typst CLI](https://github.com/typst/typst) (**Typst 0.13+** recommended). For the classic LaTeX look, having **New Computer Modern** installed is recommended (otherwise Opalith automatically falls back to Typst's built-in **Libertinus Serif**).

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

### Recompiling the Demo

```bash
typst compile --root . examples/demo.typ examples/demo.pdf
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

*Tip: You can change the accent color mid-document using `#set-accent("2E7D32")` (or `#set-accent(accents.green)`). For the full list of environments, macros, circuits, and plots, see [`docs/MACROS.md`](docs/MACROS.md).*

---

## AI-Assisted Note Taking

A dedicated system prompt is available in [`AI_PROMPT.md`](AI_PROMPT.md). It instructs LLMs (Claude, ChatGPT, Gemini) to transcribe raw lecture slides, audio transcripts, or handwritten notes directly into valid Opalith Typst markup, using proper environment hierarchies, Typst math syntax, and `#figplaceholder(...)` tags for missing graphics.

---

## License

Distributed under the [MIT License](LICENSE). You are free to use, modify, and distribute this template for personal and academic work.
