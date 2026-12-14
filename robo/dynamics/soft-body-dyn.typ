#import "@local/ypst-template:0.1.0": template
#import "@preview/physica:0.9.8": *

#show: template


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

总的来说，PBD 的视觉稳定性更好，FEM 则是更准确的物理模型。

$ rho frac(partial^(2) vb(u), partial t^(2)) = nabla dot vb(sigma) + rho vb(b) $

- $rho$ 密度 Density 
- $vb(u)$ 位移场 Displacement Field
- $vb(sigma)$ 应力张量 Stree Tensor
- $b$ 单位质量外力 Body Force 
- $nabla$ 散度 

= PBD (position-based dynamics)

Postion-based 方法直接通过“约束”来修正位置；传统方法则按力学方式计算力、速度、位置。
对比而言，Position-based 数值稳定性更好，适合动画模拟。但细节会失真。

== Distance Constraint (Rod constraint)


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

$ C_(i j) = l_(i j) - L_(i j) $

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

约束是粒子之间的密度不可压缩 (incompressibility constraint) $ C_i (x)=rho_i/rho_0 - 1 $ 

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

假设四面体有四个顶点，静止时 $X_i$ ，变形后 $x_i$ ，构建三条边向量：

$ D_(m)= mat(delim: "[", X_(2)- X_(1), X_(3)- X_(1), X_(4)- X_(1)) $

$ D_(s)= mat(delim: "[", x_(2)- x_(1), x_(3)- x_(1), x_(4)- x_(1)) $

求线性变换 (形变梯度, Deformation Gradient) 使得：

$ F D_(m)= D_(s) $

 $ F = D_(s)D_(m)^(- 1) $

$det (F)= frac(V_(m), V_(m))$ 表示变形前后的体积变化，$det(F) > 1$ 代表体积膨胀。

对于连续材料，用 $phi(X)$ 表示材料点 $X$ 变形后的当前位置，对于附近的微小位移，有

$ phi (X + delta X) approx phi (X)+ F(X) delta X,quad F = frac(partial phi, partial X) $

这里将连续材料离散为四面体 Mesh，每个 Mesh 内使用线性变换近似变形。

== Energy 

在连续介质力学中，材料发生形变后会存储弹性势能 (Elastic Energy)。$Psi(F)$ 指材料的应变能
密度 (strain energy density)，描述形变所产生的单位体积能量。 $Psi (F)= frac(d E, d V_(0))$。

$F$ deformation gradient, $lr(||A||)_F = sqrt(sum_(i,j) |a_(i j)|^2)$ Frobenius norm. 

Starin energy U (应变能) 初始时：

$ U = integral_(Omega_(0)) Psi (F)thin d V_(0) $

=== Dirichlet Energy

希望所有边都缩短到零。其中 $F=0$ 时能量最小；材料越拉伸，能量越大。

$ E(F)= k/2bar.v.double F bar.v.double_(F)^(2) $

=== ACAP (As-close-as-possible)

希望材料尽可能恢复到原始状态。$F=I$ 时没有形变，能量为零。

$ E(F)= k/2bar.v.double F - I bar.v.double_(F)^(2) $

=== StVK (Saitn Venant-Kirchhoff)

希望保持局部长度和角度不变。当 $F=I$ 和 $F=R$ 时，$C=I$，能量为零。

$ E(F)= 1/2bar.v.double F^(T)F - I bar.v.double_(F)^(2) $

其中 $C = F^top F$ 是 Cauchy-Green 变形张量，用于描述材料中向量的长度变化：

对于材料中的微小向量的变形： $delta x = F delta X$ 

$ | delta x |^(2) 
  & = delta x^(T) delta x \ 
  & = (F delta X)^(T)(F delta X) \ 
  & = delta X^(T)F^(T)F delta X = delta X^T C delta X
$

*C 还有一个性质是消除旋转*，考虑 Polar Decomposition $F = R U$ (R, Rotation; U Stretch)

$ C & = F^(T)F \ & = (R U)^(T)(R U) \ & = U^(T)R^(T)R U \ & = U^(2) $

推论：$R$ 可以由 $C$ 求得：

$ R=F C^(-1/2)=F(F^T F)^(-1/2) $

=== ARAP (As-rigid-as-possible)

希望局部形变尽可能接近选转，而不进行剪切或拉伸，保持局部刚性。$F=R$ 时能量为零。

$ E(F)= min_(R in S O(3)) bar.v.double F - R bar.v.double_(F)^(2) $

== Neo-Hookean Model

用于描述橡胶等材料的大变形弹性行为。同样是衡量材料发生形变时，应该存储多少弹性能量。

$ Psi (F)= mu/2(op("tr") C - 3) - mu ln J + lambda/2(ln J)^(2) $

- $"tr"C$ 描述局部角度和长度变化
- $J = det(F) > 0$ 描述局部体积变化
- $lambda/2(ln J)^(2)$ 描述体积变化产生的能量

== Isotropic Materials 

An isotropic material has the same mechanical properties in every direction.

对于各向同性材料，能量可以标识为：

$ Psi (F)= hat(Psi) (I_(1),I_(2),I_(3)) $

$ I_(1)&= op("tr") (C) = sigma_1^2 +sigma_2^2 + sigma_3^2 \

  I_(2)&= 1/2[(op("tr") C)^(2)- op("tr") (C^(2))] 
    = sigma_(1)^(2) sigma_(2)^(2)+ sigma_(2)^(2) sigma_(3)^(2)+ sigma_(3)^(2) sigma_(1)^(2)  \

 I_(3)&= det (C)= J^(2) =  sigma_(1)^(2) sigma_(2)^(2) sigma_(3)^(2) = J^2 = "det"(F)^2 $

由于 $C$ 可以消除旋转，因此用于构造各向同性材料的势能。记 $C$ 有三个特征值 $sigma_1^2, sigma_2^2, sigma_3^2$ ,
其中 $sigma_i$ 也是 $F$ 的三个奇异值，成为*主伸长比 (Principal Stretches)*.

$ C = F^(T)F = V Sigma^(2)V^(T) $

对于各向同性的超弹性材料，由于旋转不会改变能量，所以 $Psi(F)$ 实际取决于奇异值：

$ Psi (F)= Psi (U Sigma V^(T)) = Psi(Sigma) = hat(Psi) (sigma_(1), sigma_(2), sigma_(3)) $
