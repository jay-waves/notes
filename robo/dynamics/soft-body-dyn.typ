#import "@preview/physica:0.9.8": *

Glossary:
- Deformation 形变 （物体形状）
- Displacement Field 各点相对起始位置的位移
- Strain 应变（局部变形程度）
- Stress 应力 （内部单位面积上的受力）
- Constitutive Law 本构关系。描述应变如何产生应力
- Elasticity 弹性。受力形变后的恢复能力
  - 线性弹性 Linear elasticity. 小形变，近似胡克定律。
  - 超弹性 hyperelasticty. 大形变
  - 粘弹性 Viscoelasticity. 同时具有弹性和时间依赖性
  - 塑性 Palsticity . 形变超过屈服条件后的永久形变
- Viscosity 粘性。材料抵抗流动或形变速率的能力
- Damping 阻尼

软体动力学的渲染管线：

Initilization --> Force --> Time integration --> Constraints & Collision --> Rendering

软体动力学的仿真目标：
-  布料 Cloth (结构约束，剪切约束 shear，弯曲约束 bending）
- Rope 绳索
- Soft-body 软体 
- Fluid 流体 (密度约束)

#figure(
  image("../../attach/img/robo-cloth-sim.webp", width: 60%),
  caption: "cornell2023, Cloth Simluation"
)

== Deformation gradient

- Transfomation
- Rotation 
- Scaling 
- 

Robot sknning:

#figure(
  image("../../attach/img/robo-skinning.webp", width: 40%),
  caption: "https://documentation.simplygon.com/SimplygonSDK_10.2.400.0/api/concepts/skinningdata.html"
)

= Models

三种建模思路：
- Mass-spring model. 将物体离散为质点，通过弹簧连接。
- finit elemnt method (FEM). (Continuum Model). 将物体划分为单元，求每个单元的应力和形变
- position-based dynamics (PBD). 不直接求解物理力，而是通过约束 (constraints) 直接修正粒子位置

$ rho frac(partial^(2) vb(u), partial t^(2)) = nabla dot vb(sigma) + rho vb(b) $

- $rho$ 密度 Density 
- $vb(u)$ 位移场 Displacement Field
- $vb(sigma)$ 应力张量 Stree Tensor
- $b$ 单位质量外力 Body Force 
- $nabla$ 散度 

= PBD (position-based dynamics)

Postion-based 方法直接通过“约束”来修正位置；传统方法则按力学方式计算力、速度、位置。
对比而言，Position-based 数值稳定性更好，适合动画模拟。但细节会失真。

== Distance Constraint


#figure(
  image("../../attach/img/robo-pbd-distance.webp", width: 40%),
  caption: "mueller2007, Fig.4"
)

$ vb(v)_(i)^(*) = lambda (vb(v)_(i)+ Delta t vb(g)) $

$ vb(p)_i = vb(x)_i + Delta t vb(v)_i^* $

其中 $0 <= lambda <= 1$ 是阻尼系数，越小，速度衰减越明显。 $vb(p)_i$ 是预测位置。


一个软体网络由多个 Vertices 和 Edges 组成，设其边 $e(i,j)$ 的静止长度 Reset Lenght 为 $L_(i j)$。
PBD 的*简单距离约束主要就是指维持 Reset Length*.

用两个顶点的预测位置得出预测距离 $l_(i j) = vb(p)_i - vb(p)_j$ ，得到距离误差和方向向量：

$ C_（i j) = l_(i j) - L_(i j) $

$ vb(n)_(i j) = vb(d)_(i j) / l_(i j) $

*得到误差后，将长度误差分配给两个顶点。质量越小的粒子，承担越多的位置修正*。这里的 $w$ 是质量 $m$ 的逆。

  $ 
  Delta vb(p)_i &= - frac(w_i, w_i + w_j) C_(i j) vb(n)_(i j),\
  Delta vb(p)_j &= + frac(w_j, w_i + w_j) C_(i j) vb(n)_(i j),\
  w_i & = 1/m_i
  $

由于一个节点同时收到多个边的修正，需要将修正累计，并_松弛 (Relax Corrections)_。这里的 $overline(Delta vb(p))$
是所有修正的平均（逐点计算时，每个点都在独立地计算 $vb(p)$ ，没有松弛）

$ vb(p)_(i)^"new" <- vb(p)_(i)+ alpha overline(Delta vb(p))_(i),quad 0< alpha <=1 $

其中 $alpha$ 是松弛系数。

最后恢复速度和位置：

$ vb(v)_i^"new" = (x^"new" - x^"old")/(Delta t),quad x^"new" = p^"new"_i $

== Bending (angle) Constraint

弯曲角约束：限制相邻两个三角形之间的相对旋转，从而抵抗网格弯曲。

#figure(
  image("../../attach/img/robo-pbd.webp", width: 60%),
  caption: "mueller2007, Fig.4"
)

设三角边和共享的一条边：

$ 
T_(1) &= (p_1,p_2,p_3) \
 T_(2) &= (p_1,p_2,p_4) \
 e & = (p_1, p_2)
$

两个三角形的法向量（略计算）$n_1,n_2$ ，它们的夹角记为 二面角 (dihedral angle):

$
phi_0 = arccos (vb(n_1)dot vb(n_2))
$

因此定义 bending constraint 如下，目标是 $C = 0$ ，限制三角形之间的相对旋转。

$
C = phi - phi_0
$

计算四个梯度（误差 C 对各个顶点位置的敏感程度），然后计算 PBD 投影公式：

$ nabla_(p_(1))C,quad nabla_(p_(2))C,quad nabla_(p_(3))C,quad nabla_(p_(4))C $

$ 
  Delta p_(i)= 
  - frac(
      w_(i) C, 
      sum_(j = 1)^(4)w_(j)bar.v.double nabla_(p_(j))C bar.v.double^(2)
  ) 
  nabla_(p_(i))C 
$

== Flexion spring 

非相邻顶点的距离约束。限制间接弯曲。

== Volume constraint

== Area constraint

== Collision constraint

== Strain constraint

== Fluid PBF (Position-based Fluids)

将流体视为微小颗粒，每个颗粒的密度通过周围粒子估计：

$
  rho_i = sum_j m_j W(x_i - x_j, h)
$

其中 $W$ 是*核函数 (Smoothing Kernel)*，$h$ 是核函数半径，超过核函数半径后，周围粒子对该
粒子的密度贡献为零。核函数将粒子质量的贡献分散到空间，将粒子信息变为连续、平滑的密度估计。

$
 W(r,h)= cases(K(1 - | r |^(2))^(3)\,& | r | <= 1, 0\,& | r | > 1) 
$ 

$K$ 是一个归一化参数 normalization，用于保证 Kernel 在空间上积分为1. 我们希望 Kernel
只是对周围粒子的质量的空间加权，而不是凭空放大或缩小密度。

#image("../../attach/img/robo-pbf-kernel.webp", width: 30%)

约束是粒子之间的密度不可压缩 (incompressibility constraint) $ C_i(x)=rho_i/rho_0 - 1 $ 

其中 $rho_0$ 是目标静止密度 (rest density)，$rho_i$ 是粒子附近的流体密度。

PBF 目标是 $C(x) approx C(x+Delta x) approx 0$ 即理想情况，流体粒子流动 $Delta x$ 时的密度应该保持不变。

计算粒子的梯度 $nabla_(x_k) C_i$ ，代表粒子 $k$ 对粒子 $i$ 的密度约束的变化趋势。粒子 $i$ 处的整体
梯度记为：

$ nabla C_(i)= (nabla_(x_(1))C_(i), nabla_(x_(2))C_(i),..., nabla_(x_(n))C_(i)) $

将约束公式泰勒展开： $ C(x + Delta x) approx C(x) + nabla C(x)^top Delta x = 0 $ <pbf>

虽然有很多位置修正 $Delta x$ 都可能满足约束，但*我们希望总位置改动尽可能小*，即 $min norm(Delta x)^2$。

用拉格朗日法求解带约束优化问题： 

$ L = 1/2 bar.v.double Delta x bar.v.double^(2) + mu (C + nabla C^(T) Delta x) $

$ frac(partial L, partial Delta x) = Delta x + mu nabla C = 0 $

$ Delta x = - mu nabla C = lambda nabla C $

将 $-mu$ 重新记为 $lambda$ ，并带入 <pbf> 得到：

$ C + nabla C^(T)(lambda nabla C)= 0 $

$ lambda = - frac(C, bar.v.double nabla C bar.v.double^(2)) $

叠加所有修正：（包括邻居粒子的 $C$ 约束）

$ Delta x_(i)= sum_(ell) lambda_(ell) nabla_(x_(i))C_(ell) $

= FEM 

FEM (finite element method)

#image("../../attach/img/robo-fem.webp", width: 40%)

= Energy

== Strain Energy

== Dirichlet Energy

== As-constant-as-possible energy 
