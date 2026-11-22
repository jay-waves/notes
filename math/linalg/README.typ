#import "@local/ypst-template:0.1.0": template, sidenote

#set document(title: [矩阵关系])
#show: template

= 目录

- 向量
    - #link("https://notes.jay-waves.cn/math/linalg/vectors/change-of-basis.typ/")[空间基底变换]
    - #link("https://notes.jay-waves.cn/math/linalg/vectors/direct-sums-and-proj.typ/")[线性空间的直和与投影]
    - #link("https://notes.jay-waves.cn/math/linalg/vectors/vector-space.typ/")[向量空间]
    - #link("https://notes.jay-waves.cn/math/linalg/vectors/inner-product.typ/")[内积空间]
- #link("https://notes.jay-waves.cn/math/linalg/linear-systems/")[线性方程组]
- #link("https://notes.jay-waves.cn/math/linalg/matrix-ops.typ/")[矩阵基本运算]
- #link("https://notes.jay-waves.cn/math/linalg/invertible-matrix.typ/")[矩阵的逆]
- #link("https://notes.jay-waves.cn/math/linalg/othogonal-matrix.typ/")[正交矩阵]
- #link("https://notes.jay-waves.cn/math/linalg/equivalence.typ/")[矩阵的秩与等价]
- #link("https://notes.jay-waves.cn/math/linalg/jordan-matrix.typ/")[若当标准形]
- #link("https://notes.jay-waves.cn/math/linalg/congruence.typ/")[矩阵相合与正定矩阵]
- #link("https://notes.jay-waves.cn/math/linalg/similarity.typ/")[矩阵相似]
- #link("https://notes.jay-waves.cn/math/linalg/symmetric-matrix.typ/")[对称矩阵与相似对角化]
- #link("https://notes.jay-waves.cn/math/linalg/eigen-values.typ/")[矩阵的特征与特征多项式]

= 矩阵的关系

#let rows = (
  (
    [等价（相抵）],
    [$R_(m times n) tilde.equiv R_(m times n)$],
    [对于初等矩阵 $P_i,Q_j$，有 $B = P_1 ... P_s A Q_1 ... Q_t$],
    [相抵标准型 $E^((r))_(m times n)$],
    [秩],
  ),
  (
    [相似],
    [$R_(n times n) tilde R_(n times n)$],
    [存在可逆矩阵 $P$，有 $B=P^(-1) A P$],
    [复数域上的若当标准形],
    [特征值、秩],
  ),
  (
    [合同（相合）],
    [$R_(n times n) tilde.eq R_(n times n)$],
    [实对称矩阵满足 $B=P^top A P$，其中 $P$ 可逆],
    [合同标准型 $Lambda = upright("diag")(1,...,1,-1,...,-1,0,...)$],
    [惯性指数、秩],
  ),
)

#sidenote[
  #table(
    columns: 5,
    table.header(
      [矩阵关系],
      [定义域],
      [定义],
      [代表],
      [不变量],
    ),
    ..rows.flatten(),
  )
][
  矩阵等价，详见 #link("https://notes.jay-waves.cn/math/linalg/equivalence.typ/")[矩阵等价],\
  矩阵相似，详见 #link("https://notes.jay-waves.cn/math/linalg/similarity.typ/")[矩阵相似],\
  矩阵合同，详见 #link("https://notes.jay-waves.cn/math/linalg/congruence.typ/")[矩阵相合]
]

#image("../../attach/img/math-mat-relation.webp", width: 60%)


= 参考

- [The Art of Linear Algebra, Hiranabe, 2021]
- [Linear Algebra for Everyone, Strang, 2020]
- [Linear Algebra Done Right, Axler, 2015]
- [线性代数, 李尚志, 2004]
