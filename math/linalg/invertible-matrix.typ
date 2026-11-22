#import "@local/ypst-template:0.1.0": template, definition, theorem, proof

#show: template
#let bmat(..args) = math.mat(delim: "[", ..args)


= 矩阵的逆

#definition(numbering: none)[
    对于方阵 $B$，若存在矩阵 $B^(-1)$ 使 $B B^(-1) = B^(-1) B = I$，
    则称 $B^(-1)$ 为 $B$ 的逆矩阵，对应于 $B$ 的逆线性变换。
]

= 初等变换矩阵

用矩阵形式表示对一个矩阵的初等变换, 记为 $E$, 左乘目标矩阵是对其行做同等变换, 右乘目标矩阵是对其列做同等变换.

*行交换:* 交换第1行和第2行

$
bmat(0, 1, 0; 1, 0, 0; 0, 0, 1)
$

*行倍乘:* 第2行乘2

$
bmat(1, 0, 0; 0, 2, 0; 0, 0, 1)
$

*行倍加:* 第一行的2倍加到第3行

$
bmat(1, 0, 0; 0, 1, 0; 2, 0, 1)
$

= 求解逆矩阵

== 初等变换方法

行初等变换 $bmat(B, I)$ 为 $bmat(I, B^(- 1))$, 目的是将左侧 $B$ 变为 $I$, 与此同时右侧 $I$ 会变成 $B^(- 1)$.

#proof[
    可逆矩阵 $B$ 的行空间张成整个 $n$ 维空间，可由一系列初等行变换化为单位矩阵。
    记对应初等矩阵按左乘顺序的乘积为 $P = P_k dots.h P_1$，则 $P B = I$。

    $ P bmat(B, I) = bmat(P B, P I) = bmat(I, B^(-1)) $
]

== 伴随矩阵法

适用于简单二阶矩阵, 否则伴随矩阵会变得非常复杂. 原理如下:

#theorem(numbering: none)[
    $A A^* = det(A) I$。对可逆矩阵，两边左乘 $A^(-1)$，得到

    $ A^(-1) = frac(A^*, det(A)) $
]

对于二阶矩阵 $A = bmat(a, b; c, d)$, 有 $A^(*) = bmat(d, - b; - c, a)$
