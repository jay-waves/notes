#import "@preview/cetz:0.5.2"
#import cetz.draw: line, rect, circle, content

#let ink = black
#let accent = black
#let pen = 0.55pt + ink

#let diagram(body, unit: 1cm, size: 9pt) = {
  set text(size: size, fill: ink)
  block(fill: white, inset: 4pt, cetz.canvas(length: unit, body))
}

// Coordinates refer to node centers. Ports sit on the visible boundary.
#let node(id, at, label, width: 3.4, height: 0.65, tone: false, round: false) = (
  id: id, at: at, label: label, w: if round { height } else { width },
  h: height, tone: tone, round: round,
)
#let port(n, side) = {
  let (x,y) = n.at
  let (dx,dy) = (n: (0,1), s: (0,-1), e: (1,0), w: (-1,0), c: (0,0)).at(side)
  (x + dx*n.w/2, y + dy*n.h/2)
}
#let edge(a,b, out: "n", into: "s", via: (), dashed: false, offset: (0,0)) = (
  a: a, b: b, out: out, into: into, via: via, dashed: dashed, offset: offset,
)
#let draw-node(n, color: accent) = {
  let (x,y) = n.at
  let level = if type(n.tone) == bool { if n.tone { 2 } else { 0 } } else { n.tone }
  let c = if level > 0 { color } else { ink }
  let fill = color.lighten((100%, 95%, 88%, 77%).at(level))
  if n.round {
    circle(n.at, radius: n.h/2, fill: fill, stroke: 0.65pt + c)
  } else {
    rect((x - n.w/2,y - n.h/2),(x + n.w/2,y + n.h/2),
      radius: 0.08, fill: fill, stroke: 0.65pt + c)
  }
  content(n.at, text(fill: c, n.label))
}
#let draw-graph(nodes, edges, color: accent) = {
  let index = nodes.map(n => (n.id,n)).to-dict()
  assert(index.len() == nodes.len(), message: "Duplicate node id")
  for e in edges {
    let stroke = if e.dashed { (paint: ink, thickness: 0.5pt, dash: "dashed") } else { pen }
    let (x,y) = port(index.at(e.b), e.into)
    let (dx,dy) = e.offset
    line(port(index.at(e.a), e.out), ..e.via, (x + dx,y + dy),
      stroke: stroke, mark: (end: ">"))
  }
  for n in nodes { draw-node(n, color: color) }
}
#let graph(nodes, edges, color: accent, ..opts) = diagram({
  draw-graph(nodes, edges, color: color)
}, ..opts)

// Feed-forward networks, left to right.
#let mlp(widths, labels: none, gap: 1.74, pitch: 0.67, radius: 0.155,
  color: accent, ..opts) = {
  assert(widths.len() >= 2 and widths.all(k => type(k) == int and k > 0))
  assert(labels == none or labels.len() == widths.len())
  let layers = widths.enumerate().map(((i,k)) => range(k).map(j => (
    i*gap, ((k - 1)/2 - j)*pitch,
  )))
  diagram({
    for i in range(1, layers.len()) {
      for a in layers.at(i - 1) {
        for b in layers.at(i) { line(a,b,stroke: 0.32pt + ink.lighten(62%)) }
      }
    }
    for (i, layer) in layers.enumerate() {
      for p in layer {
        draw-node(node("",p,[],round: true,height: 2*radius,
          tone: i > 0 and i < layers.len() - 1),color: color)
      }
      if labels != none {
        content((i*gap, -calc.max(..widths)*pitch/2 - 0.22),labels.at(i))
      }
    }
  }, ..opts)
}

// Sequential blocks, bottom to top.
#let layer(label, tone: false, height: 0.65, side: none) = (
  label: label, tone: tone, height: height, skip: false, side: side,
)
#let norm(label: [LayerNorm]) = layer(label,tone: 1)
#let attention(masked: false) = {
  let title = if masked { [Masked Self-Attention] } else { [Self-Attention] }
  layer(title,tone: 3)
}
#let ffn() = layer([Feed Forward],tone: true)
#let residual(..layers) = (skip: true, layers: layers.pos())

#let stack(..parts, input: $x$, output: $y$, width: 3.9, gap: 0.62, color: accent, unit: 1cm, size: 9pt) = {
  let nodes = ()
  let edges = ()
  let y = 0
  let taps = ()
  let side-inputs = ()
  for p in parts.pos() {
    let group = if p.skip { p.layers } else { (p,) }
    assert(group.len() > 0 and group.all(l => not l.skip))
    let start = y + gap*0.34
    for l in group {
      let id = str(nodes.len())
      let h = l.height
      nodes.push(node(id,(0,y + gap + h/2),l.label,width: width,height: h,tone: l.tone))
      if nodes.len() > 1 { edges.push(edge(str(nodes.len() - 2), id)) }
      if l.side != none { side-inputs.push((y + gap + h/2,l.side)) }
      y += gap + h
    }
    if p.skip {
      let id = str(nodes.len())
      y += gap + 0.2
      nodes.push(node(id,(0,y),$+$,round: true,height: 0.4))
      edges.push(edge(str(nodes.len() - 2),id))
      taps.push((start,y))
      y += 0.2
    }
  }
  assert(nodes.len() > 0)
  diagram({
    draw-graph(nodes,edges,color: color)
    line((0,0),(0,gap),stroke: pen,mark: (end: ">"))
    content((0,-0.22),input)
    line((0,y),(0,y + gap),stroke: pen,mark: (end: ">"))
    content((0,y + gap + 0.22),output)
    for (h,label) in side-inputs {
      line((width/2 + 0.83,h),(width/2,h),stroke: pen,mark: (end: ">"))
      content((width/2 + 0.83,h + 0.24),label)
    }
    for (a,b) in taps {
      let x = -width/2 - 0.44
      line((0,a),(x,a),(x,b),(-0.2,b),stroke: pen,mark: (end: ">"))
      circle((0,a),radius: 0.037,fill: ink,stroke: none)
    }
  }, unit: unit,size: size)
}

// A shape omits the batch axis. Spatial layers use (C,H,W).
#let module(label, transform, tone: 2, spatial: false, caption: auto) = (
  label: label, transform: transform, tone: tone, spatial: spatial,
  caption: if caption == auto { label } else { caption },
)
#let positive(n) = type(n) == int and n > 0
#let preserve(s) = s
#let features(s, n) = {
  assert(s.last() == n, message: "Expected last dimension " + str(n) + ", got " + repr(s))
  s
}
#let Linear(a,b) = module([Linear #a → #b], s => {
  assert(positive(a) and positive(b))
  features(s,a).slice(0,-1) + (b,)
})
#let Embedding(vocab,dim) = module([Embedding #vocab × #dim], s => {
  assert(positive(vocab) and positive(dim))
  s + (dim,)
})
#let LayerNorm(n) = module([LayerNorm #n],s => features(s,n),tone: 1)
#let MultiheadAttention(dim,heads) = {
  assert(positive(heads) and calc.rem(dim,heads) == 0)
  module([Self-Attention · #heads heads],s => {
    assert(s.len() == 2)
    features(s,dim)
  },tone: 3)
}
#let ReLU() = module([ReLU],preserve,tone: 0)
#let GELU() = module([GELU],preserve,tone: 0)
#let Dropout(p: 0.5) = {
  assert(p >= 0 and p <= 1)
  module([Dropout #p],preserve,tone: 1)
}
#let Flatten() = module([Flatten],s => (s.product(),),tone: 0)
#let spatial-size(s,k,stride,padding) = {
  assert(s.len() == 3 and positive(k) and positive(stride) and type(padding) == int and padding >= 0)
  s.slice(1).map(d => calc.floor((d + 2*padding - k)/stride) + 1)
}
#let Conv2d(a,b,kernel-size: 3,stride: 1,padding: 0) = {
  let k = kernel-size
  module([Conv2d #k × #k · #a → #b · s#stride p#padding],s => {
    assert(s.first() == a, message: "Conv2d input channels mismatch")
    (b,) + spatial-size(s,k,stride,padding)
  },spatial: true,caption: [Conv #k × #k])
}
#let MaxPool2d(k,stride: auto,padding: 0) = {
  let step = if stride == auto { k } else { stride }
  module([MaxPool #k × #k · s#step p#padding],s => {
    (s.first(),) + spatial-size(s,k,step,padding)
  },tone: 1,spatial: true,caption: [MaxPool #k × #k])
}
#let BatchNorm2d(n) = module([BatchNorm2d #n],s => {
  assert(s.len() == 3 and s.first() == n)
  s
},tone: 1)
#let AdaptiveAvgPool2d(n) = module([AvgPool → #n × #n],s => {
  assert(s.len() == 3)
  (s.first(),n,n)
},tone: 1,spatial: true,caption: [AvgPool])
#let Sequential(..layers) = layers.pos()
#let trace(model,input) = {
  assert(input.len() > 0 and input.all(positive))
  let shapes = (input,)
  for l in model {
    let s = (l.transform)(shapes.last())
    assert(s.len() > 0 and s.all(positive),message: "Invalid output shape " + repr(s))
    shapes.push(s)
  }
  shapes
}
#let dims(s) = s.map(str).join(" × ")
#let attention-map(weights,labels: none,queries: none,keys: none,cell: 0.76,causal: false) = {
  let n = weights.len()
  assert(n > 0)
  let m = weights.first().len()
  assert(m > 0 and weights.all(row => row.len() == m))
  assert(not causal or m == n, message: "Causal mask expects square self-attention")
  let rows = if queries == none { labels } else { queries }
  let cols = if keys == none { labels } else { keys }
  assert(rows == none or rows.len() == n)
  assert(cols == none or cols.len() == m)
  diagram({
    for j in range(m) {
      cetz.draw.content((j*cell,cell),if cols == none { str(j + 1) } else { cols.at(j) })
    }
    for (i,row) in weights.enumerate() {
      cetz.draw.content((-cell,-i*cell),if rows == none { str(i + 1) } else { rows.at(i) })
      for (j,w) in row.enumerate() {
        let (x,y,r) = (j*cell,-i*cell,cell/2)
        let mask = causal and j > i
        assert(mask or (w >= 0 and w <= 1))
        cetz.draw.rect((x - r,y - r),(x + r,y + r),stroke: 0.35pt + black,
          fill: if mask { white } else { luma(100% * (1 - w)) })
        if mask { cetz.draw.line((x - r,y - r),(x + r,y + r),stroke: 0.3pt + gray) }
      }
    }
  })
}
#let plot(model,input: none,shapes: auto,width: 4.8,..opts) = {
  assert(shapes == auto or type(shapes) == bool)
  let sizes = trace(model,input)
  let layers = model.enumerate().map(((i,l)) => {
    let label = l.label
    let annotate = if shapes == auto { sizes.at(i) != sizes.at(i + 1) } else { shapes }
    if annotate { label = [#label #linebreak() #text(size: 7.5pt, fill: luma(28%), dims(sizes.at(i + 1)))] }
    layer(align(center,label),tone: l.tone,height: if annotate { 0.92 } else { 0.65 })
  })
  stack(..layers,width: width,input: dims(input),output: $y$,..opts)
}
