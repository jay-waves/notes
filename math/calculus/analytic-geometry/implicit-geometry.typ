#import "@local/ypst-template:0.1.0": template, theorem, proof

#show: template

#let point = $vec(x, y, z)$
#let base = $vec(x_0, y_0, z_0)$
#let offset = $(point - base)$
#let tangent = $vec(x'(t_0), y'(t_0), z'(t_0))$
#let normal = $nabla F$
#let parametrization = $bold(r)(u, v)$

空间平面一般表示为: $A x + B y + C z + D = 0$, 还有点法式: $A(x - x_0) + B(y - y_0) + C(z - z_0) = ( A , med B , med C ) dot (x - x_0 , med y - y_0 , med z - z_0) = 0$

== 切线和法平面
取曲线上两点 $base$ 与 $base + bold(Delta)$，其中 $bold(Delta) = vec(Delta x, Delta y, Delta z)$。
割线可写为 $point = base + lambda bold(Delta)$。

#theorem(numbering: none)[
    设曲线在 $t_0$ 处可微且正则，$base$ 为该处的点。令割线的参数差趋于零，
    割线方向趋向切向量 $tangent$ 的方向。切线与法平面分别为

    $
        point &= base + lambda tangent, \
        offset dot tangent &= 0.
    $

    当 $t = x$ 时，切向量取 $vec(1, y'(x_0), z'(x_0))$，代入两式即得相应方程。
]

== 法线和切平面
给定隐式曲面 $F(x, y, z) = 0$，在讨论点设 $normal != 0$。

两边同时求全微分 $F_x dot d x + F_y dot d y + F_z dot d z = ( F_x , F_y , F_z ) dot (d x , d y , d z) = 0$

上式表明 $normal$ 与切向量正交，因此它是曲面的法向量。

特殊地, 若 $z = f(x, y)$, 可视为 $F(x , y , z) = f(x , y) - z = 0$, 故法向量为 $( F_x , F_y , F_z ) = ( f_x , f_y , - 1 )$

#table(
    columns: (1fr, 1fr, 1fr),
    align: center,
    table.header([$z = x^2 - y^2$ 图像], [梯度 $( frac(partial z, partial x) , frac(partial z, partial y) )$], [等高线 $x^2 - y^2 = C$],),
    table.hline(),
    [#box(image("../../../attach/img/math-gradient-surface.webp"))], [#box(image("../../../attach/img/math-gradient-vector.webp"))], [#box(image("../../../attach/img/math-analytic-geometry-level-curves.webp"))],
  )

#emph[图注]: 设 $z = 0$ 平面上点 $A : ( x , y )$, 该点梯度为 $nabla z = ( frac(partial z, partial x) , frac(partial z, partial y) )$. 该梯度向量即是等高线 $x^2 - y^2 = 0$ 的法向量, 也是 $z = x^2 - y^2$ 切向量在 $z = 0$ 的投影.

#box(image("../../../attach/img/math-surface-gradient.webp"))

#emph[图注]: 设曲面 $C = f(x , y , z)$, 其梯度方向代表 C 变化率最大的方向, 即垂直于曲面的方向.

=== 参数方程形式的隐函数法向量
设曲面的参数方程为 $parametrization = vec(x(u, v), y(u, v), z(u, v))$。

#proof[
    对恒等式 $F(parametrization) = 0$ 求全微分：

    $ normal dot bold(r)_u dif u + normal dot bold(r)_v dif v = 0. $

    因为 $dif u$、$dif v$ 独立，两个系数均为零。若参数曲面在该点正则，
    则 $bold(r)_u times bold(r)_v$ 非零，可作法向量。它与 $normal$ 平行。
]
