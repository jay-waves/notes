#import "@local/ypst-template:0.1.0": template, definition, proof

#show: template

#let mass(k) = $frac(lambda^k, k!) e^(-lambda)$

= 泊松分布
#definition(numbering: none)[
    设离散型随机变量 $X$ 表示在固定时间, 空间或区间内发生某事件的次数, 尤其在事件发生较稀疏且独立时. 此时 $X$ 服从参数 $lambda$ 的泊松分布, 记为 $X tilde.op upright("Poisson") ( lambda )$.

    $ P(X = k) = mass(k) quad (k = 0, 1, dots.h) $
]

$E X = lambda$, $D X = lambda$

== 泊松分布与二项分布
当试验次数 n 较大, 单次试验事件发生概率 $p$ 较小时, 设 $lambda = n p$ 为参数, 假设 $p arrow.r 0 , n arrow.r oo , k "固定"$.

#proof[
    $
        P(X = k)
        &= binom(n, k) p^k (1 - p)^(n - k) \
        &= frac(lambda^k, k!) frac(n!, n^k (n - k)!) (1 - lambda/n)^(n - k) \
        &arrow.r mass(k) quad (n arrow.r oo)
    $

    其中 $frac(n!, n^k (n - k)!) arrow.r 1$，且 $(1 - lambda/n)^(n - k) arrow.r e^(-lambda)$。
]


在实际建模中, 将 $n$ 视为时间的度量, $lambda$ 视为事件的平均发生次数. 当两事件的随机变量独立时, 泊松分布也具有可加性.
