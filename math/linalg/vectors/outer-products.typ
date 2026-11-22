#import "@local/ypst-template:0.1.0": template, definition

#show: template

#let cross(a, b) = $arrow(a) times arrow(b)$

= 叉乘

#definition(numbering: none)[
    在#link("https://notes.jay-waves.cn/math/linalg/vectors/inner-product.typ/")[三维欧几里得空间]中，定义*叉乘（cross product）*： $cross(a, b)$ ，结果是一个向量，非零时方向垂直于 $arrow(a)$ 和 $arrow(b)$ ，由右手定则确定。（右手从 $a$ 握向 $b$）

    $
    cross(a, b) = mat(delim: "|", arrow(i), arrow(j), arrow(k); a_1, a_2, a_3; b_1, b_2, b_3)
    $
]

满足反对称性：
$
a times b = - b times a
$

线性：
$ ( a + c ) times b = a times b + c times b $

模长：

$ norm(cross(a, b)) = norm(arrow(a)) norm(arrow(b)) sin theta $

$
norm(cross(a, b))^2 = | arrow(a) |^2 | arrow(b) |^2 - ( arrow(a) dot.op arrow(b) )^2
$

三重标量积：
$
a dot.op ( b times c ) = b dot.op ( c times a ) = c dot.op ( a times b )
$

向量三重积：

$
a times ( b times c ) = ( a dot.op c ) b - ( a dot.op b ) c
$

= 外积
