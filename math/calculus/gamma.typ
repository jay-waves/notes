#import "@local/ypst-template:0.1.0": template, definition

#show: template

#definition(numbering: none)[
    对 $Re(z) > 0$，Gamma 函数定义为

    $ Gamma(z) = integral_0^oo x^(z - 1) e^(-x) dif x. $
]

令 $x = t^2$, 则有变形: $ Gamma(n) = 2 integral_0^oo t^(2 n - 1) e^(- t^2) dif t $

$Gamma$ 函数可亚纯延拓到整个复平面，在零和负整数处有极点。 满足递推关系: $ Gamma(n + 1) = n dot Gamma(n) $

当 $n$ 为非负整数时, $Gamma(n + 1) = n !$. 因此, $Gamma$ 函数可以视作阶乘的连续扩展.

$Gamma$ 函数的特殊值

- $Gamma(1) = 1$
- $Gamma(1 / 2) = sqrt(pi)$

=== Euler积分
$Gamma$ 函数在 $Re(z) > 0$ 时也可通过 Euler 积分表示：

$ Gamma(z) = integral_0^1(- ln t)^(z - 1) dif t $
