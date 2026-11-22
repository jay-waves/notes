#import "@local/ypst-template:0.1.0": template, theorem, proof

#show: template

#let deviation = $abs(X - mu)$
#let bound = $sigma^2/epsilon^2$

== 切比雪夫不等式
#theorem(numbering: none)[
    设随机变量 $X$ 具有期望 $E X = mu$ 和有限方差 $D X = sigma^2$, 对于任意正数 $epsilon$, 满足不等式:

    $ P { deviation gt.eq epsilon } lt.eq bound $

    等价于 $ P { deviation < epsilon } gt.eq 1 - bound $
]

#let indicator(event) = $bb(1)_event$

#proof[
    令 $A = lr({deviation >= epsilon})$，用 $indicator(A)$ 表示事件 $A$ 的指示变量。

    $
        P(A) &= E[indicator(A)] \
        &<= E[frac(deviation^2, epsilon^2)] \
        &= bound.
    $
]

当 $sigma > 0$ 时取 $epsilon = 2 sigma$, 于是: $ P { deviation < 2 sigma } gt.eq 1 - frac(sigma^2, ( 2 sigma )^2) = 3 / 4 $

类似地可以估计 $X$ 在 $n sigma$ 范围内的概率值.
