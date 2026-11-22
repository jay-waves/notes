#import "@local/ypst-template:0.1.0": template, definition, theorem, corollary, proof

#set document(title: [行列式])
#show: template

== 行列式等值变换

..

== 范德蒙行列式

#definition(numbering: none)[
    对于向量 $(x_1, x_2, dots.h, x_n)$，范德蒙矩阵是一个 $n times n$ 的矩阵.

    范德蒙矩阵:

    $
    V = mat(delim: "[",
    1, x_(1), x_(1)^(2), x_(1)^(3), dots.h, x_(1)^(n - 1) ;
    1, x_(2), x_(2)^(2), x_(2)^(3), dots.h, x_(2)^(n - 1) ;
    1, x_(3), x_(3)^(2), x_(3)^(3), dots.h, x_(3)^(n - 1) ;
    dots.v, dots.v, dots.v, dots.v, dots.down, dots.v ;
    1, x_(n), x_(n)^(2), x_(n)^(3), dots.h, x_(n)^(n - 1))
    $
]

范德蒙行列式 (Vandermonde Matrix):

$
| V | = product_(1 <= i < j <= n)(x_j- x_i)
$

#proof[...]

== 块三角矩阵


$
A = mat(delim: "[", B, C ; 0, D)
$


#theorem[
  $
  det A = det B det D
  $
]

#proof[
    在行列式的排列展开中，下方各行若选中左块的列，乘积便含零因子。
    因此非零项只来自上下两组行分别在 $B$、$D$ 的列内作排列。
    两组排列的符号相乘，故展开式为 $det B det D$。
]

#corollary[
  $
  det (A - lambda I)= det (B - lambda I)det (D - lambda I)
  $
]

#corollary[
  $
  A = mat(delim: "[", A_(1 1), A_(1 2), dots.h, A_(1 m) ;
  0, A_(2 2), dots.h, A_(2 m) ;
  dots.v, dots.v, dots.down, dots.v ;
  0, 0, dots.h, A_(m m))
  $

  其中每个 $A_(i i)$ 皆是方阵, 那么有:
  $
  det A=product^m_(i=1)det A_(i i)
  $
]
