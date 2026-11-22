#import "@local/ypst-template:0.1.0": template, definition, theorem
#show: template

= 数列通项的特征根

$ a_n + c_1 a_(n - 1) + c_2 a_(n - 2) + dots.h.c + c_k a_(n - k) = f ( n ) $

对于数列 ${ a_n }$, 常系数 $c_i$ 满足 $c_k != 0$, 每一项由前 $k$ 项推导得出. 称为 $k$ 阶线性递推方程. 如斐波那契数列 $a_(n + 1) = a_n + a_(n - 1)$ 就是二阶齐次线性方程 $a_n - a_(n - 1) - a_(n - 2) = 0$

#let characteristic(x) = $x^k + c_1 x^(k - 1) + dots.h + c_k$

对于齐次方程, 设数列通项形式为: $a_n = x^n \, x eq.not 0$, 则递推公式化为:

$ F_n(x) = x^n + c_1 x^(n - 1) + dots.h.c + c_k x^(n - k) = 0 $

即: $ F_n(x) = characteristic(x) dot x^(n - k) = 0 \, x eq.not 0 $

特征多项式 $characteristic(x)$ 的次数为 $k$, 在复数域上有 $k$ 个根, 并且 $x eq.not 0$. 如果这些根互不相同, 由范德蒙德行列式可以证明由这些根得到的指数数列线性无关. 但若存在重根, 即形如:

$ F_n(x) = ( x - alpha )^t G ( x ) x^(n - k) = 0 $

此时 $alpha$ 为 特征多项式的 $t$ 重根。对 $F_n(x)$ 求导：

$ F_n' ( x ) = ( x - alpha )^t ( G ( x ) x^(n - k) )' + t ( x - alpha )^(t - 1) G ( x ) x^(n - k) $

仍有 $F_n' ( alpha ) = 0$, 考虑原方程形式:

$ F_n' ( x ) = n x^(n - 1) + c_1 ( n - 1 ) x^(n - 2) + dots.h.c + c_k ( n - k ) x^(n - k - 1) = 0 $

$ x F_n' ( x ) = n x^n + c_1 ( n - 1 ) x^(n - 1) + dots.h.c + c_k ( n - k ) x^(n - k) = 0 $

可见 $n alpha^n$ 是原方程的解#footnote[其他系数形式也可以，如 $A_n^m$。]. 同理 $( alpha^n \, n alpha^n \, dots.h.c \, n^(t - 1) alpha^n )$ 也是方程的解.

#definition(numbering: none)[
    称 $characteristic(x) = 0$ 为该齐次线性递推的特征方程，其复根称为特征根。
]

#theorem(numbering: none)[
    每个重数为 $t$ 的特征根 $alpha$ 对应 $alpha^n, n alpha^n, dots.h, n^(t - 1) alpha^n$。由所有特征根得到的这些数列的线性组合构成齐次通解。
]

对于非齐次方程, 其解系为齐次通解的线性组合加上非齐次特解. 若 $f(n)$ 是一个常数, 则使用 *不动点*技巧, 假设原数列是常数数列, 即 $a_n = a_(n - 1) = dots.h.c = C$, 然后代入原递推方程解出 $C$ 的值. 类似求 $a_(n + 1) = f ( a_n )$ 极限时, 令 $a_n = a_(n + 1)$. 若 $f(n)$ 不是常数, 则根据其形式凑解, 比如 $f ( n ) = C_1 q^n$, 则设特解为 $C_2 q^n$.

== 例子1

$a_n = a_(n - 1) + a_(n - 2) - n$, 其中$a_1 = 5,  a_2 = 8$

改写成

$a_n - a_(n - 1) - a_(n - 2) = - n$

凑一个特解, 特解的形式应该是$a_n = C_1 n + C_2$, 代回原方程：

$C_1 n + C_2 - C_1 (n-1) - C_2 - C_1(n-2) - C_2 = -n$

$-C_1 n + (3C_1 - C_2) = -n$

因此

$C_1 = 1,  C_2 = 3$

验证一下, $a_n = n + 3$ 的确是原递推方程的解.

再来求出通解, 去掉非齐次项代入一个等比数列, 特征方程是

$x^2 - x - 1 = 0$

特征根为

$x_1 = frac(1 + sqrt(5), 2) \, x_2 = frac(1 - sqrt(5), 2)$

所以解的形式可以表示特征解的线性和再加上特解：

$a_n = C_3 (frac(1 + sqrt(5), 2))^n + C_4 (frac(1 - sqrt(5), 2))^n + n + 3$

代入最早的递推关系中, 得到

${C_3 (frac(1 + sqrt(5), 2)) + C_4 (frac(1 - sqrt(5), 2)) = 1\
C_3 (frac(1 + sqrt(5), 2))^2 + C_4 (frac(1 - sqrt(5), 2))^2 = 3$.

得到$C_3 = C_4 = 1$, 因此

$a_n = (frac(1 + sqrt(5), 2))^n + (frac(1 - sqrt(5), 2))^n + n + 3$

== 例子2

有的时候, 递推方程一眼看上去根本不是线性的, 但可以经过变换变成线性递推方程, 比较经典的是分式的形式, 比如

$a_(n + 1) = frac(a_n - 1, 2 a_n - 3)$

我们希望把它凑成

$frac(1, a_(n + 1) - p) = frac(k_1, a_n - p) + k_2$ 的形式, 从而变成一个线性递推的方程. 整理得到

$a_(n + 1) = frac(a_n - p, k_2 a_n - p k_2 + k_1) + p = frac(( 1 + p k_2 ) a_n - p - p^2 k_2 + k_1 p, k_2 a_n - p k_2 + k_1)$

比较系数得到

$frac(1 + p k_2, k_2) = 1 / 2$

$frac(- p k_2 + k_1, k_2) = - 3 / 2$

$frac(- p - p^2 k_2 + k_1 p, k_2) = - 1 / 2$


= 微分方程的特征根

解高阶常系数微分方程的思想类似:

$ F ( x ) = y^(( n )) + a_(n - 1) y^(( n - 1 )) + dots.h.c a_1 y' + a_0 y = 0 $


= 参考

#link("https://www.zhihu.com/question/51662733/answer/126920544?utm_source=ZHShareTargetIDMore&utm_medium=social&utm_oi=1095759873433755648")[利用特征根与不动点推导数列通项公式-知乎-灵剑的回答]

线性微分方程
