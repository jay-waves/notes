#import "@local/ypst-template:0.1.0": template, definition, theorem, proof
#show: template

#let bmat(..args) = math.mat(delim: "[", ..args)
#let vec(x) = math.upright(math.bold(x))

= Jordan 标准型

$
vec(J) = bmat(J_(m_1) ( lambda_1 ), 0, dots.h.c, 0; 0, J_(m_2) ( lambda_2 ), dots.h.c, 0; dots.v, , dots.down, ; 0, 0, dots.h.c, J_(m_k) ( lambda_k ))
$


其中
$
J_(m_i) ( lambda_i ) = bmat(
    lambda_i, 1, , ;
    #none, dots.down, dots.down, ;
    #none, , dots.down, 1;
    #none, , , lambda_i
  )_(m_i times m_i)
$


若特征值为实数，可按 $lambda_1 >= lambda_2 >= dots.h >= lambda_k$ 排列。

#theorem(numbering: none)[
    若方阵 $A$ 的特征多项式在所用数域上分解为一次因子，则 $A$ 相似于 Jordan 标准型：

    $ A = P J P^(-1). $
]

特征值 $lambda_i$ 的代数重数 $beta_i$: $vec(J)$ 的对角线上 $lambda_i$ 出现次数

特征值 $lambda_i$ 的几何重数 $n_i$: 主对角元为 $lambda_i$ 的 Jordan 块个数. 可相似对角化时, 所有 Jordan 块都必须为一阶矩阵, 整个 $vec(J)$ 退化为对角矩阵.

https://wuli.wiki/online/ltrJor.html

https://blog.csdn.net/Insomnia_X/article/details/128796288

矩阵不一定能#link("https://notes.jay-waves.cn/math/linalg/similarity.typ/")[相似对角化], 但在复数域上一定能化为若当标准型. 当矩阵几何重数等于代数重数时, 若当标准型就是对角矩阵.

= 若当标准化

#let shift = $A - lambda_i I$

设矩阵 $A$, 要求若当标准型 $J$, 满足 $A = P J P^(- 1)$.

*步骤一*: 用矩阵特征多项式 $det ( A - lambda E ) = 0$, 计算所有特征值 $lambda_i$ 及其代数重数.

*步骤二*: 对于每个特征值 $lambda_i$ 计算满足 $( A - lambda_i E ) x = 0$ 的特征空间 $upright(x)$ 中线性无关向量, 其个数为 $lambda_i$ 的几何重数.

*步骤三*: 如果所有 $lambda_i$ 的几何重数皆等于代数重数, 那么矩阵 $A$ 是可相似对角化的.

*步骤四*: 如果某些特征值 $lambda_i$ 的几何重数不等于代数, 则不能完全相似对角化, 为了化为若当标准型 $J$, 需要找到其广义特征向量.
记 $N_i = shift$，通过解 $N_i^k v = 0$ 寻找广义特征向量。

#definition(numbering: none)[
    若 $v_1 != 0$，且以下递推关系成立，则 $v_1, v_2, dots.h, v_k$ 构成一条若当链：

    $
        N_i v_1 &= 0, \
        N_i v_j &= v_(j - 1) quad (2 <= j <= k).
    $

    因此 $N_i^j v_j = 0$。
]

实际操作中，逐步增大 $k$，直到 $N_i^k$ 的核空间稳定。

*步骤五*：每个特征值的若当块数等于几何重数 $g$，各链长度之和等于代数重数 $m$。
构造时可选择不同的广义特征向量，但各长度的块数由核空间维数决定。
特征值 $lambda_i$ 对应的若当标准型(一部分)形式如下:

$
J ( lambda_i ) = bmat(
  J_(k 1) ( lambda_i );
  0, J_(k 2) ( lambda_i );
  0, 0, J_(k 3) ( lambda_i );
  0, 0, 0, dots.down
  )
$

== 正确性证明

#let chain = $mat(v_1, v_2, v_3)$
#let blockthree(lambda) = $bmat(lambda, 1, 0; 0, lambda, 1; 0, 0, lambda)$

#proof[
    设 $lambda_i$ 的一个若当块为 $J_3(lambda_i) = blockthree(lambda_i)$，
    对应若当链为 $v_1, v_2, v_3$。类比
    #link("https://notes.jay-waves.cn/math/linalg/similarity.typ/")[矩阵相似对角化]，有

    $ A chain = chain blockthree(lambda_i)
        = mat(lambda_i v_1, v_1 + lambda_i v_2, v_2 + lambda_i v_3). $

    比较第二列，有 $A v_2 = v_1 + lambda_i v_2$，即 $N_i v_2 = v_1$，
    进而 $N_i^2 v_2 = 0$。
]

*由 #link("https://notes.jay-waves.cn/math/linalg/eigen-values.typ/")[Hamilton-Cayley 定理]可知, 若当链的长度上限, 是矩阵最小多项式中 $lambda_i$ 项对应的指数.*

== Smith-Frobenius 结构定理

#theorem[
  对矩阵 $x I - A$, 在多项式环 $F[x]$ 上存在可逆矩阵 $U ( x ) \, V ( x ) in G L_n ( F [ x ] )$, 使得:

  $
  U ( x ) ( x I - A ) V ( x ) = upright("diag") ( d_1 ( x ) \, dots.h \, d_n ( x ) )
  $

  $
  d_1 ( x ) | d_2 ( x ) | dots.h | d_n ( x )
  $

  其中，取 $d_i(x)$ 为首一多项式时，它们唯一确定, 称为*不变因子*.
]

$U/V$ 可以理解为初等行/列变换, 是多项式环上的不改变模的同构构造.

=== 初等因子

每个不变因子可以进一步分解:
$
d_i ( x ) = product_lambda ( x - lambda )^(e_(i \, lambda))
$
, 如果 $e_(i \, lambda) > 0$, 就存在一个与之对应的 Jordan 块 $J_(e_(i \, lambda)) ( lambda )$.

易知, 任一 Jordan 块的最小多项式等于它的特征多项式.
