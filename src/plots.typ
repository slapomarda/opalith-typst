// Optional analytical plotting & signal diagram helpers for Opalith
// Built on @preview/cetz:0.5.2 (generalized from Tele/config/plots.typ)

#import "@preview/cetz:0.5.2": canvas, draw

/// Draws clean Cartesian axes with arrows, tick marks, labels, optional grid, and optional title.
///
/// Tick arrays use the format `((pos, label), ...)`, e.g. `xticks: ((-1, $-1$), (1, $1$))`.
#let draw-axes(
  xmin: -2,
  xmax: 2,
  ymin: -1,
  ymax: 1.5,
  xlabel: $t$,
  ylabel: none,
  xticks: (),
  yticks: (),
  xlabel-offset: 0.35,
  ylabel-offset: 0.35,
  axis-color: luma(70),
  show-grid: false,
  title: none,
) = {
  import draw: *

  // Optional subtle background grid at tick coordinates
  if show-grid {
    for (x, _) in xticks {
      if x != 0 {
        line((x, ymin), (x, ymax), stroke: (paint: luma(225), thickness: 0.4pt, dash: "dotted"))
      }
    }
    for (y, _) in yticks {
      if y != 0 {
        line((xmin, y), (xmax, y), stroke: (paint: luma(225), thickness: 0.4pt, dash: "dotted"))
      }
    }
  }

  // X Axis
  line((xmin, 0), (xmax + 0.3, 0), mark: (end: "stealth", fill: axis-color), stroke: 0.65pt + axis-color)
  if xlabel != none {
    content((xmax + xlabel-offset, 0), xlabel, anchor: "west")
  }

  // Y Axis
  line((0, ymin), (0, ymax + 0.3), mark: (end: "stealth", fill: axis-color), stroke: 0.65pt + axis-color)
  if ylabel != none {
    content((0, ymax + ylabel-offset), ylabel, anchor: "south")
  }

  // X Ticks
  for (x, lbl) in xticks {
    line((x, -0.08), (x, 0.08), stroke: 0.65pt + axis-color)
    content((x, -0.22), lbl, anchor: "north")
  }

  // Y Ticks
  for (y, lbl) in yticks {
    line((-0.08, y), (0.08, y), stroke: 0.65pt + axis-color)
    content((-0.18, y), lbl, anchor: "east")
  }

  // Optional centered title above the axes
  if title != none {
    content(((xmin + xmax) / 2, ymax + 0.95), title, anchor: "center")
  }
}

/// Samples a scalar function `fn(x)` uniformly on `[xmin, xmax]` and draws a polyline curve.
#let plot-fn(
  fn,
  xmin,
  xmax,
  samples: 120,
  stroke: (paint: red, thickness: 1.6pt),
) = {
  let pts = ()
  for i in range(0, samples + 1) {
    let x = xmin + ((xmax - xmin) * i) / samples
    pts.push((x, fn(x)))
  }
  draw.line(..pts, stroke: stroke)
}

/// Draws a filled region between `baseline` (default 0) and `fn(x)` over `[xmin, xmax]`.
#let plot-area(
  fn,
  xmin,
  xmax,
  samples: 80,
  baseline: 0,
  fill: red.lighten(70%),
  stroke: none,
) = {
  let pts = ((xmin, baseline),)
  for i in range(0, samples + 1) {
    let x = xmin + ((xmax - xmin) * i) / samples
    pts.push((x, fn(x)))
  }
  pts.push((xmax, baseline))
  draw.line(..pts, fill: fill, stroke: stroke)
}

/// Draws a closed polygonal spectrum or piecewise-linear shaded shape.
#let plot-polygon(
  points,
  fill: blue.lighten(85%),
  stroke: (paint: blue, thickness: 1.3pt),
) = {
  draw.line(..points, close: true, fill: fill, stroke: stroke)
}

/// Convenience wrapper around CeTZ `canvas`.
#let plot-canvas(length: 1cm, body) = canvas(length: length, body)
