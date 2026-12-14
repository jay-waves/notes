// Import this file and apply #show: math-rules after any document template.
#let _statements = figure.where(kind: "math-statement")

#let math-rules(body) = {
  show heading: it => {
    if it.level == 1 and it.numbering != none {
      counter(_statements).update(0)
    }
    it
  }
  show _statements: it => it.body
  body
}

#let _number(n) = {
  let chapter = counter(heading).get().first()
  if chapter == 0 { str(n) } else { numbering("1.1", chapter, n) }
}

#let _statement(kind, name, numbering: _number, framed: false, qed: false, ..args) = {
  let parts = args.pos()
  assert(args.named() == (:) and parts.len() in (1, 2), message: "Expected [body] or [title][body]")
  let body = parts.last()
  let render = context {
    let title = [#name]
    if numbering != none { title += [ #counter(_statements).display(numbering)] }
    if parts.len() == 2 { title += [ (#parts.first())] }
    let lead = if kind == "proof" { emph(title) } else { strong(title) }
    let content = [#lead. #body]
    if qed {
      content += if target() == "html" {
        html.elem("span", attrs: (class: "qed", style: "float: inline-end; margin-inline-start: .5em;"), $square$)
      } else {
        h(1fr) + $square$
      }
    }
    if target() == "html" {
      let style = "display: flow-root; margin-block: 1em;" + if framed { " border: 1px solid currentColor; padding: .75em 1em;" } else { "" }
      html.elem("section", attrs: (class: kind, "aria-label": name, style: style), content)
    } else {
      set align(start)
      block(width: 100%, stroke: if framed { 0.5pt }, inset: if framed { 0.8em } else { 0pt }, content)
    }
  }
  figure(render, kind: "math-statement", supplement: name, numbering: numbering, outlined: false)
}

#let theorem = _statement.with("theorem", "Theorem")
#let lemma = _statement.with("lemma", "Lemma")
#let proposition = _statement.with("proposition", "Proposition")
#let corollary = _statement.with("corollary", "Corollary")
#let definition = _statement.with("definition", "Definition")
#let example = _statement.with("example", "Example")
#let proof = _statement.with("proof", "Proof", numbering: none, qed: true)

