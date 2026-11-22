#import "@local/ypst-template:0.1.0": template, theorem

#show: template

#let domain = $[a, b]$
#let interior = $(a, b)$
#let slope(f) = $(f(b) - f(a))/(b - a)$

== 介值定理

#theorem([Intermediate Value theorem], numbering: none)[
    $f : domain arrow.r bb(R)$ 连续, 且 $f(a) eq.not f(b)$, 则 $forall y in [min(f(a), f(b)), max(f(a), f(b))] : exists c in domain : f(c) = y$
]

== 零点定理

#theorem([Zero Point theorem], numbering: none)[
    $f : domain arrow.r bb(R)$ 连续, $f(a) dot f(b) < 0$, 则 $exists c in interior : f(c) = 0$
]

== 罗尔定理

#theorem([Rolle's Theorem], numbering: none)[
    $f : domain arrow.r bb(R)$ 是连续的, 在 $interior$ 上可导, 且 $f(a) = f(b)$, 那么 $exists c in interior : f'(c) = 0$
]

#quote(block: true)[
证明: 用罗尔定理证明拉格朗日和柯西中值定理
]

== 拉格朗日中值定理

#theorem([Lagrange's Mean Value Theorem], numbering: none)[
    $f : domain arrow.r bb(R)$ 连续, 在 $interior$ 上可导, 则 $exists xi in interior : f'(xi) = slope(f)$
]

== 柯西中值定理

#theorem([Cauchy's Mean Value theorem], numbering: none)[
    $f : domain arrow.r bb(R)$, $g : domain arrow.r bb(R)$ 皆连续, 在 $interior$ 可导, 则存在 $c in interior$ 使得
    $ (g(b) - g(a)) f'(c) = (f(b) - f(a)) g'(c) $
]
