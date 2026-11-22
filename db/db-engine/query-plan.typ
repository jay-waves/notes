#import "@local/ypst-template:0.1.0" as theme 

#import theme: template, sidenote, theorem

#show: template

#let dataframe(header, ..cells) = {
  table(
    columns: header.children.len(),
    inset: (x: 6pt, y: 2pt),
    stroke: 0.3pt + luma(80%),
    fill: none,
    header,
    ..cells,
  )
}

#let select = math.limits(sym.sigma)
#let project = math.limits(sym.pi) // inline: false
#let join = math.limits(sym.bowtie.big) // inline: false

= Relation Algebra Equivalences 

Selections:

- Cascade:
$ select_(c_1 and dots.c and c_n)(R) equiv select_(c_1)(dots.c (select_(c_n)(R)) dots.c) $

- Commute:
$ select_(c_1)(select_(c_2)(R)) equiv select_(c_2)(select_(c_1)(R)) $

Projections:
- Casscade:
$ project_(a_1)(R) equiv project_(a_1)(dots.c (project_(a_1, dots.c, a_(n-1))(R)) dots.c) $

Cartesian product:
- Associative:
$ R times (S times T) equiv (R times S) times T $

- Commute:
$ R times S equiv S times R $

= Query Plan 

== Left-deep 

== bushy

= System-R Optimizer (Compile-time)

= Statistics (Runtime)

