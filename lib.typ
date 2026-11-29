// Opalith — University Lecture Notes Typst Template
// Main entrypoint: `#import "lib.typ": *` (or `#import "@local/opalith:1.0.0": *`)
//
// Optional STEM modules (loaded separately so core documents have zero external dependencies):
//   #import "src/circuits.typ" as cz      // European circuits (zap + cetz)
//   #import "src/plots.typ": *            // Cartesian plots & curves (cetz)

#import "src/palette.typ": (
  default-accent, boldblue,
  colthm, colcor, collem, colprop, coldef, colform, colex, colexer, colwarn,
  darkgreen, darkred, accents,
)
#import "src/state.typ": set-accent, set-lang
#import "src/template.typ": opalith, project
#import "src/environments.typ": (
  opalith-box,
  thm, cor, lem, mlenma, prp, dfn, frm,
  oss, remark, nt, note, warn,
  ex, exer, dem, proof, sol,
  algo, figplaceholder,
)
#import "src/macros.typ": (
  CC, RR, ZZ, NN, QQ, EE,
  arcsinh, arccosh, Re, Im, arg, Var, Cov, Eop, argmin, argmax,
  rectop, sinc, triang, sign, erfc, erf,
  Lap, FF, F, invF,
  dd, defeq, bdot, dv, pdv,
  qquad, quad, enspace, longrightarrow, longleftrightarrow,
  uline, circled, textbfblack, textbfnero, hyper, ct, booktable,
)
