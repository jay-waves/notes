#import "@preview/cetz:0.5.2"

// Geometry
#let surface(f, u: (-1, 1), v: (-1, 1), steps: (16, 16),
  grid-step: (2, 2), stroke: 0.36pt + black, fill: white, back: auto) = (
  kind: "surface", f: f, u: u, v: v, steps: steps,
  stroke: stroke, fill: fill, back: back, grid-step: grid-step,
)

#let graph(f, x: (-1, 1), y: (-1, 1), ..style) = surface(
  (a, b) => (a, b, f(a, b)), u: x, v: y, ..style,
)

#let curve(f, t: (0, 1), steps: 100, stroke: 0.8pt + black) = (
  kind: "curve", f: f, t: t, steps: steps, stroke: stroke,
)

#let axes(x: (-2, 2), y: (-2, 2), z: (-2, 2),
  labels: ($x$, $y$, $z$), stroke: 0.55pt + black, steps: 60) = (
  kind: "axes", bounds: (x, y, z), labels: labels, stroke: stroke, steps: steps,
)

// Camera looks at the origin. Positive depth points toward the viewer.
#let camera(azimuth: -55deg, elevation: 24deg, scale: (1, 1, 1), distance: none) = {
  let (ca, sa) = (calc.cos(azimuth), calc.sin(azimuth))
  let (ce, se) = (calc.cos(elevation), calc.sin(elevation))
  (p) => {
    let (x, y, z) = p.zip(scale).map(((a, b)) => a * b)
    let r = ca * x + sa * y
    let d = ce * r + se * z
    assert(distance == none or (distance > 0 and distance > d), message: "Increase camera distance")
    let k = if distance == none { 1 } else { distance / (distance - d) }
    ((k * (ca * y - sa * x), k * (ce * z - se * r)), d)
  }
}

#let samples(bounds, n) = {
  assert(type(n) == int and n > 0)
  let (a, b) = bounds
  range(n + 1).map(i => a + (b - a) * (i / n))
}

#let prepare(objects, view: camera()) = {
  let items = ()
  for obj in objects {
    if obj.kind == "surface" {
      let (m, n) = obj.steps
      let vs = samples(obj.v, n)
      let rows = samples(obj.u, m).map(u => vs.map(v => view((obj.f)(u, v))))
      let (du, dv) = obj.grid-step
      assert((du, dv).all(k => type(k) == int and k > 0))
      // Keep the silhouette where adjacent projected faces change orientation.
      let facing = range(m).map(i => range(n).map(j => {
        let (a, b) = (rows.at(i), rows.at(i + 1))
        let ((x, y), (s, t), (h, k), (l, w)) = (a.at(j), b.at(j), b.at(j + 1), a.at(j + 1)).map(p => p.first())
        (h - x) * (w - t) < (k - y) * (l - s)
      }))
      for i in range(m) {
        let (a, b) = (rows.at(i), rows.at(i + 1))
        for j in range(n) {
          let cell = (a.at(j), b.at(j), b.at(j + 1), a.at(j + 1))
          let pts = cell.map(p => p.first())
          let rear = facing.at(i).at(j)
          if rear and obj.back == none { continue }
          let fill = if rear and obj.back != auto { obj.back } else { obj.fill }
          let edges = (
            calc.rem(j, dv) == 0 or facing.at(i).at(j - 1) != rear,
            i + 1 == m or calc.rem(i + 1, du) == 0 or facing.at(i + 1).at(j) != rear,
            j + 1 == n or calc.rem(j + 1, dv) == 0 or facing.at(i).at(j + 1) != rear,
            calc.rem(i, du) == 0 or facing.at(i - 1).at(j) != rear,
          )
          items.push((depth: cell.map(p => p.last()).sum() / 4,
            pts: pts, fill: fill, stroke: obj.stroke, close: true, edges: edges))
        }
      }
    } else {
      let axis = obj.kind == "axes"
      for idx in range(if axis { 3 } else { 1 }) {
        let bounds = if axis { obj.bounds.at(idx) } else { obj.t }
        let path = samples(bounds, obj.steps).map(t => {
          if axis {
            let p = (0, 0, 0)
            p.at(idx) = t
            view(p)
          } else { view((obj.f)(t)) }
        })
        for i in range(obj.steps) {
          let ((a, da), (b, db)) = (path.at(i), path.at(i + 1))
          if a == b { continue }
          let tip = axis and i == obj.steps - 1
          items.push((depth: (da + db) / 2, pts: (a, b), fill: none,
            stroke: obj.stroke, close: false, tip: tip))
        }
        if axis and obj.labels != none {
          let (end, d) = path.last()
          let (x, y) = end
          let (a, b) = path.first().first()
          let len = calc.sqrt((x - a) * (x - a) + (y - b) * (y - b))
          if len > 1e-8 {
            items.push((depth: d, pos: (x + 0.23 * (x - a) / len, y + 0.23 * (y - b) / len),
              label: obj.labels.at(idx)))
          }
        }
      }
    }
  }
  items.sorted(key: item => item.depth)
}

// May also be used inside an existing CeTZ canvas.
#let render(items) = {
  for item in items {
    if "label" in item {
      cetz.draw.content(item.pos, item.label)
    } else if "edges" in item and not item.edges.all(x => x) {
      if item.fill != none {
        // Seal antialiasing gaps between opaque white faces.
        let seam = if item.fill == white { 0.22pt + white } else { none }
        cetz.draw.line(..item.pts, close: true, stroke: seam, fill: item.fill)
      }
      if item.stroke != none {
        for (i, show-edge) in item.edges.enumerate() {
          let (a, b) = (item.pts.at(i), item.pts.at(calc.rem(i + 1, 4)))
          if show-edge and a != b { cetz.draw.line(a, b, stroke: item.stroke) }
        }
      }
    } else {
      let style = if item.at("tip", default: false) { (mark: (end: ">"),) } else { (:) }
      cetz.draw.line(..item.pts, close: item.close, stroke: item.stroke, fill: item.fill, ..style)
    }
  }
}

#let plot(view: camera(), unit: 1cm, ..objects) = {
  let items = prepare(objects.pos(), view: view)
  block(fill: white, inset: 4pt, cetz.canvas(length: unit, { render(items) }))
}

#let make-axes = axes

#let plot3d(axes: (:), view: camera(), unit: 1cm, ..objects) = {
  assert(objects.named().len() == 0, message: "Unknown plot3d option")
  let scene = objects.pos()
  if axes != none { scene.push(make-axes(..axes)) }
  plot(..scene, view: view, unit: unit)
}

