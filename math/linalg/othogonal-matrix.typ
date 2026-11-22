#import "@local/ypst-template:0.1.0": template, sidenote, definition, theorem
#show: template

= 正交矩阵

#definition(numbering: none)[
    实方阵 $Q$ 为正交矩阵，当且仅当 $Q^top Q = Q Q^top = I_n$，即 $Q^top = Q^(-1)$。
]

#theorem(numbering: none)[$det Q in lr({-1, 1})$。]

描述空间中一组正交的单位基底. 乘向量时 (表线性变换时), 保持长度。$det Q = 1$ 时保持定向，$det Q = -1$ 时反转定向（改变手性）。

设 $Q = [ q_1 \, q_2 \, dots.h \, q_n ]$, 那么有:

$
q_i^T q_j = cases(
  1 "if" quad i = j,
  0 "if" quad i eq.not j
)
$

= 酉矩阵

#sidenote[
  #definition(numbering: none)[
    酉矩阵（幺正矩阵，Unitary Matrix）是满足 $U^H U = U U^H = I_n$ 的复方阵，
    等价地，$U^(-1) = U^H$。
  ]
][
  $A^H$ 共轭矩阵是指：对每个复数取共轭，再转置矩阵。
]

#theorem(numbering: none)[
    酉矩阵 $U$ 的每个特征值均满足 $abs(lambda_i) = 1$，且 $abs(det U) = 1$。
    酉矩阵保持复内积：

    $ (U x)^H (U y) = x^H y. $
]
