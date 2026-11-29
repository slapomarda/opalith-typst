// Optional European-style circuit schematic components for Opalith
// Built on @preview/zap:0.5.0 and @preview/cetz:0.5.2 (originated in Ele)
//
// Custom overrides over stock zap:
// - Clean `diode` without a pass-through wire inside the triangle (supports zener, schottky, tunnel)
// - Compact European battery-style DC `vsource` & compact AC / dependent `vsource`
// - Compact `isource` with internal direction arrow (supports independent & dependent)
// - `circuit` wrapper pre-configured with IEEE triangular op-amps

#import "@preview/zap:0.5.0"
#import "@preview/zap:0.5.0": *
#import "@preview/cetz:0.5.2": draw

#let _comp = zap.component
#let _iface = zap.interface

/// Clean diode (no wire crossing through the triangle).
/// `type`: `none` | `"zener"` | `"schottky"` | `"tunnel"` | `"emitting"` | `"receiving"`
#let diode(name, node, type: none, ..params) = {
  assert(
    type in ("emitting", "receiving", "tunnel", "zener", "schottky") or type == none,
    message: "type must be none, tunnel, zener, schottky, emitting, or receiving",
  )

  let draw-fn(ctx, position, style) = {
    import draw: line, merge-path, polygon, set-style, translate
    translate((-style.radius / 4, 0))
    _iface((-style.radius / 2, -style.radius), (style.radius, style.radius), io: position.len() < 2)

    set-style(stroke: style.stroke)
    polygon((0, 0), 3, radius: style.radius, fill: white)

    if type in ("tunnel", "zener", "schottky") {
      merge-path({
        if type == "schottky" {
          line(
            (style.radius + style.tunnel-length, style.width),
            (style.radius + style.tunnel-length, style.width - style.tunnel-length),
          )
        }
        if type == "tunnel" {
          line((style.radius - style.tunnel-length, style.width), (style.radius, style.width))
        } else {
          line((style.radius + style.tunnel-length, style.width), (style.radius, style.width))
        }
        line((style.radius, style.width), (style.radius, -style.width))
        line((style.radius, -style.width), (style.radius - style.tunnel-length, -style.width))
        if type == "schottky" {
          line(
            (style.radius - style.tunnel-length, -style.width),
            (style.radius - style.tunnel-length, -style.width + style.tunnel-length),
          )
        }
      })
    } else {
      line((style.radius, style.width), (style.radius, -style.width))
    }
  }

  _comp("diode", name, node, draw: draw-fn, ..params)
}

/// Compact voltage source:
/// - `current: "dc"` (default, independent): European double-bar battery (`-` short thick plate at p1, `+` long thin plate at p2)
/// - `current: "ac"`: compact circle with sine wave
/// - `dependent: true`: diamond-shaped controlled voltage source
#let vsource(name, node, dependent: false, current: "dc", ..params) = {
  assert(current in ("dc", "ac"), message: "current must be \"ac\" or \"dc\"")

  let draw-fn(ctx, position, style) = {
    import draw: circle, line, polygon, set-style
    if current == "dc" and not dependent {
      let gap = 0.08
      let h-long = 0.28
      let h-short = 0.14
      _iface((-gap, -h-long), (gap, h-long), io: position.len() < 2)
      // Negative plate (-) on p1 side: shorter and thicker
      line((-gap, -h-short), (-gap, h-short), stroke: (paint: style.stroke.paint, thickness: 1.5pt))
      // Positive plate (+) on p2 side: longer and thinner
      line((gap, -h-long), (gap, h-long), stroke: style.stroke)
    } else {
      let r = 0.28
      let factor = if dependent { 1.1 } else { 1 }
      _iface((-r * factor, -r * factor), (r * factor, r * factor), io: position.len() < 2)
      set-style(stroke: style.stroke)
      if dependent {
        polygon((0, 0), 4, fill: style.fill, radius: r * factor)
      } else {
        circle((0, 0), fill: style.fill, radius: r)
      }
      if current == "ac" {
        draw.bezier((-0.14, 0), (0, 0), (-0.09, 0.14), (-0.05, 0.14), stroke: style.stroke)
        draw.bezier((0, 0), (0.14, 0), (0.05, -0.14), (0.09, -0.14), stroke: style.stroke)
      } else {
        line((rel: (-r + style.padding, -style.sign-size)), (rel: (0, 2 * style.sign-size)), stroke: style.sign-stroke)
        line((r - style.padding - style.sign-delta, -style.sign-size), (rel: (0, 2 * style.sign-size)), stroke: style.sign-stroke)
        line((rel: (style.sign-size, -style.sign-size)), (rel: (-2 * style.sign-size, 0)), stroke: style.sign-stroke)
      }
    }
  }

  _comp("vsource", name, node, draw: draw-fn, ..params)
}

/// Compact current source with internal direction arrow (`dependent: true` renders a diamond).
#let isource(name, node, dependent: false, current: "dc", ..params) = {
  let draw-fn(ctx, position, style) = {
    import draw: circle, line, polygon, set-style
    let r = 0.28
    let factor = if dependent { 1.1 } else { 1 }
    _iface((-r * factor, -r * factor), (r * factor, r * factor), io: position.len() < 2)
    set-style(stroke: style.stroke)
    if dependent {
      polygon((0, 0), 4, fill: style.fill, radius: r * factor)
    } else {
      circle((0, 0), fill: style.fill, radius: r)
    }
    line(
      (-r + 0.08, 0),
      (r - 0.08, 0),
      mark: (end: ">", scale: 0.7),
      fill: black,
      stroke: 0.9pt + black,
    )
  }

  _comp("isource", name, node, draw: draw-fn, ..params)
}

/// Wrapper around `zap.circuit` pre-configured with IEEE triangular op-amps.
/// Inside `body`, run `import circuits: *` to access all zap components plus Opalith's custom `diode`, `vsource`, `isource`.
#let circuit(body) = zap.circuit({
  import zap: set-style
  set-style(opamp: (variant: "ieee"))
  body
})
