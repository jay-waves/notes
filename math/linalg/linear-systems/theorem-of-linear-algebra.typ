#import "@local/ypst-template:0.1.0": template, theorem
#show: template

#let ker = math.op("Ker")
#let imageof = math.op("Im")

= 线性代数基本定理

任意秩为 $r$ 的矩阵 $A_(m times n)$ 可被奇异值分解:
$
A = U Sigma V^top
$


因而, 矩阵 $A in bb(R)^(m times n)$ 产生了四个基本线性子空间:

#table(
    columns: (2fr, 2fr, auto, auto, 2fr),
    table.header([名称], [记号], [包含于], [维数], [基]),
    [列空间、值域、像], [$imageof(A)$ 或 $upright("Range")(A)$], [$bb(R)^m$], [$r$], [$U$ 的前 $r$ 列],
    [左零空间、上核], [$ker(A^top)$ 或 $upright("Null")(A^top)$], [$bb(R)^m$], [$m-r$], [$U$ 的后 $m-r$ 列],
    [行空间、余像], [$imageof(A^top)$ 或 $upright("Range")(A^top)$], [$bb(R)^n$], [$r$], [$V$ 的前 $r$ 列],
    [零空间、核], [$ker(A)$ 或 $upright("Null")(A)$], [$bb(R)^n$], [$n-r$], [$V$ 的后 $n-r$ 列],
)

其中, 存在两对#link("https://notes.jay-waves.cn/math/linalg/vectors/direct-sums-and-proj.typ/")[直和与投影]:
#theorem(numbering: none)[
    - 在 $bb(R)^n$ 中，$ker(A) = imageof(A^top)^perp$，即零空间为行空间的正交补。
    - 在 $bb(R)^m$ 中，$ker(A^top) = imageof(A)^perp$，即左零空间为列空间的正交补。
]

#figure(
  image("../../../attach/img/linalg-four-linear-subspaces.webp", width: 60%),
  caption: [Art of Linear Algebra]
)

#figure(
  image("../../../attach/img/linalg-four-linear-subspaces-2.webp", width: 60%),
  caption: [wikipedia]
)

在复数域上用共轭转置代替转置。对于 $A in bb(C)^(m times n)$，有

$ ker(A) ⊕ imageof(A^H) = bb(C)^n. $

== 秩-零化度定理

...
