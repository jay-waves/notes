#import "@local/ypst-template:0.1.0": template, definition, theorem, proof

#show: template

== 正交多项式
#let inner(f, g) = $lr(⟨f, g⟩)$

#definition(numbering: none)[
    正交函数系 $lr({phi_0, phi_1, dots.h, phi_n})$ 满足

    $ inner(phi_i, phi_j) = cases(0 & i != j, a_i > 0 & i = j). $

    若每个 $phi_k$ 都是 $k$ 次多项式，则称该函数系为正交多项式系。
]

对 $f, g in C[a, b]$，可以定义带权#link("https://notes.jay-waves.cn/math/linalg/vectors/inner-product.typ/")[内积]

$ inner(f, g) = integral_a^b rho(x) f(x) g(x) dif x. $

其中权函数 $rho$ 非负、可积，且在任一非空子区间内的积分为正。取 $rho(x) = 1$ 即为无权情形。

=== 性质
正交多项式系 $lr({phi_i(x)})$ 是线性无关的函数系.

正交多项式系是一个次数依次递增的多项式系.

#strong[$phi_i(x)$ 对应的首一多项式是唯一的].

=== 定理
#theorem(numbering: none)[
    设 $phi_i$ 为 $i$ 次多项式。$lr({phi_0, dots.h, phi_k})$ 两两正交，当且仅当对每个 $i = 1, dots.h, k$，
    以及每个次数低于 $i$ 的多项式 $q$，都有 $inner(q, phi_i) = 0$。
]

=== 三项递推公式
#theorem(numbering: none)[
    对于一族首一正交多项式 $lr({phi_i})$，当 $n >= 1$ 时，

    $ phi_(n + 1)(x) = (x - alpha_n) phi_n(x) - beta_n phi_(n - 1)(x). $
]

#proof[
    将 $x phi_n$ 在 $phi_0, dots.h, phi_(n + 1)$ 下展开，首一性给出 $c_(n + 1) = 1$。
    两边与 $phi_k$ 取内积，得到 $inner(x phi_n, phi_k) = c_k inner(phi_k, phi_k)$。
    当 $k < n - 1$ 时，$x phi_k$ 的次数小于 $n$，所以
    $inner(x phi_n, phi_k) = inner(phi_n, x phi_k) = 0$。

    取 $k = n$ 得到 $alpha_n = c_n = frac(inner(x phi_n, phi_n), inner(phi_n, phi_n))$。
    取 $k = n - 1$，由于 $x phi_(n - 1) - phi_n$ 的次数低于 $n$，有

    $ inner(x phi_n, phi_(n - 1)) = inner(phi_n, x phi_(n - 1)) = inner(phi_n, phi_n). $

    于是 $beta_n = c_(n - 1) = frac(inner(phi_n, phi_n), inner(phi_(n - 1), phi_(n - 1)))$。
]

== Legendre 多项式
$ cases(L_0(x) = 1, L_n(x) = frac(1, 2^n n!) frac(d^n, d x^n) [(x^2 - 1)^n] & n >= 1) $

勒让德多项式系 $lr({L_n(x)})$ 是区间 $[ - 1 , 1 ]$ 上的正交多项式系.

== Hermite 多项式
$ H_n(x) = ( - 1 )^n e^(x^2) frac(d^n ( e^(- x^2) ), d x^n) $

$H_n(x)$ 是 $n$ 次多项式, 最高次项系数为 $a_n = 2^n$. Hermite 多项式系是 $( - oo , oo )$ 上带权 $e^(- x^2)$ 的正交多项式系.

$ integral_(- oo)^oo e^(- x^2) H_m(x) H_n(x) thin d x = cases(delim: "{", 0 , & m eq.not n, 2^n n ! sqrt(pi) , & m = n) $

== Chebyshev 多项式
