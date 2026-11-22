#import "@local/ypst-template:0.1.0": template, theorem, proof

#show: template

== F(F(X))
给定随机变量 $X$ 及其连续的严格单调增加的累积分布函数 $F(x)$, 讨论 $F(X)$ 的分布.

#theorem(numbering: none)[
    $U = F(X)$ 在 $[ 0 , 1 ]$ 上服从均匀分布.
]

#proof[
    由于 $F(x)$ 是连续的, 也是严格递增的, 所以在定义域上可逆. 令 $U = F(X) in [ 0 , 1 ]$.

    对 $0 < u < 1$，有

    $ F_U(u) & = P(U lt.eq u)\
     & = P ( F(X) lt.eq u )\
     & = P ( X lt.eq F^(- 1)(u) )\
     & = F ( F^(- 1)(u) )\
     & = u $
]
