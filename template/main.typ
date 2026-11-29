// Minimal starter document for Opalith Typst
// Created automatically via:  typst init @local/opalith:1.0.0 my-course
// Compile with:               typst compile main.typ   (or `typst watch main.typ`)

#import "@local/opalith:1.0.0": *
// Uncomment to unpack analytical plotting helpers (circuits are available under `circuits`):
// #import plots: *

#show: opalith.with(
  title: "Course Title",
  subtitle: "Lecture Notes",
  author: "Your Name",
  // professor: "Prof. Jane Doe",
  // institution: "University of Padua",
  // department: "Department of Information Engineering",
  // degree: "BSc in Computer Engineering",
  // course-code: "Course ID: IN01123456 · 9 CFU",
  academic-year: "2026/2027",
  // date: "November 2026",
  // logo: image("images/logo.png", width: 55%),
  // header-title: "Short Title",
  lang: "en",       // "en" | "it"
  accent: "C09000", // hex string, rgb(...), or preset: "gold", "green", "orange", "navy", "teal", "crimson"
  // blue-bold: true,
  // inline-display: false,
  // qed: "hollow", // "hollow" | "square" | "smiley"
)

= First Chapter

== First Section

Write your notes here. Key terms are #uline[underlined] and important concepts are in *bold* (or #textbfblack[black bold] when needed).

#dfn("Name of the Concept")[
  A formal definition goes inside a light-bordered brick-red callout box.
]

#thm("Name of the Result")[
  Every continuous-time signal $x(t) in cal(L)^2(RR)$ with finite energy satisfies Parseval's identity:
  $ E_x = integral_(-infinity)^(+infinity) |x(t)|^2 dd t = integral_(-infinity)^(+infinity) |X(f)|^2 dd f $
]

#dem[
  The proof ends with the configured QED symbol.
]

#exer("Short Title")[
  Text of the exercise goes inside a black side-bar callout with its own section counter.
]

#sol[
  Step-by-step worked solution ending with a filled tombstone.
]
