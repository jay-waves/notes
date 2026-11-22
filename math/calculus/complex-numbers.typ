#import "@local/ypst-template:0.1.0": template, definition

#show: template

#let phase(f, t) = $2 pi f t$

#definition(numbering: none)[
    复数: $z = x + i dot y$, $x, y$ 均为实数, i 为虚数单位, 满足: $i^2 = - 1$.

    x 称为 z 的实部, y 为 z 的虚部, 表示为: $x = Re(z), quad y = Im(z)$. 复数集合为 $bb(C)$.
]

=== 复平面
x, y 可以视为复平面坐标. y 轴单位是 i.

#strong[极坐标表示]为 $z = r times ( cos(phi) + i dot sin(phi) )$, $r$ 为幅值, $phi$ 为幅角.

转化公式为

$ cases(x = r cos(phi), y = r sin(phi)) $

由欧拉公式: $ e^(i dot phi) = cos(phi) + i dot sin(phi) $

复平面极坐标可简化为: $z = r times e^(i dot phi)$.

定义幅值为 $| z | = r = sqrt(x^2 + y^2)$

==== 复平面单位根
根据#link("https://notes.jay-waves.cn/math/algebra/ring/polynomial-ring.typ/")[代数基本定理], $ x^n = 1 $ 在复数域上有 $n$ 个解, 分别为: $ exp [frac(2 k pi i, n)] = cos (frac(2 k pi, n)) + i dot sin (frac(2 k pi, n)) , quad k = 0 , 1 , 2 , dots.h , n - 1 $ 这些根都在复平面的单位圆上, 将圆平均切分为 $n$ 份.

==== 复平面旋转
$e^(phi dot i) = cos(phi) + i dot sin(phi)$, 表示复平面单位圆周上的点.

$e^(i phase(1, t))$ 在单位圆周上旋转，周期为 1 s，角频率为 $2 pi$ rad/s。

$e^(i phase(f, t))$, 以频率 f 旋转, 幅度为 1.

$e^(a + i phase(f, t))$ 以频率 $f$ 旋转。常数 $a in bb(R)$ 对应固定半径 $e^a$；若实部改为 $a t$，且 $a, f$ 均不为零，轨迹才是螺旋线。

$g(t) dot e^(i phase(f, t))$, 以频率 f 旋转, 幅度为 $abs(g(t))$.
