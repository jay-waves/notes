
1. [Waters, 1987] Muscle-based model.
2. [Sifakis, 2005] 从运动反推肌肉和软组织激活
3. [Sumner, 2004] Deformation Transfer for Triangle Meshes. 表情迁移. 
    - [Noh & Neumann, 2001] Expression Cloning

## Deformation transfer

**将一个 3D 模型的形变（动作）迁移到另一个类似但不同的 3D 模型**。这个任务不能直接迁移
顶点位置，需要迁移局部三角形的几何变换。

* $A_0$ A 的原始姿态  
* $A_1$ A 的目前姿态 
* $B_0$ B 的原始姿态

需要注意，原论文 [Sumner, 2004] 不需要三角形间一一对应，而是采用“语义对应”的方式，如
“骆驼的前腿”对应“马的前腿”，两个三角形可能用于拟合一个目标三角形。
通过人工标记对应点，以及 ICP 算法，让 $A_0$ 三角形位置关系对齐 $B_0$ ，得到一个对齐后的 $A*$ 

计算 A 的实际动作：

$S_i = Deformation(A_0, A_1)$

将这个动作 $S_i$ 迁移给 $B_0$，算法：

$$\min_{\tilde V_B}
\sum_{(i,j)\in M} \|S_i-D_j(\tilde V_B)\|_F^2$$

其中 $S_i$ 是 A 的局部形变，$D_j$ 是 B 的局部形变，$\tilde V_B$ 是 B 形变后的所有顶点位置。

## Blendshapes

Blendshape 和之前的 Motion blending 思路是类似的，先加权混合表情，再 Face IK 修正约束。

### Hand-based Deformation

基于控制手柄的网络变形 (Mesh Editing) ，用户指控制少数控制点 Handles，算法负责求出网格变化。

假设网格：

$$X=
\begin{bmatrix}
x_1\\x_2\\\vdots\\x_n
\end{bmatrix}$$

其中 $P$ 是用户指定的位置；$H$ 是选择矩阵，用于提取被选中的 Handles，$E(X)$ 是 Deformation Energy:

$$\min_X E(X) \quad \text{s.t.}\quad HX=P$$

在 Blendshapes 中，选取一个中性人脸 $X_0$ ，以及多个表情变形 $B=[B_1,B_2,\ldots,B_m]$, 
新人脸为：

$$X = X_0 + B w$$

同时需要用户拖动几个 Handles 控制点，来达到目标位置 y，即 

$$H(X_0+Bw) \approx y$$ 

于是构造整体的优化目标：

是可以构造：

$$\min_w
\underbrace{\|H(X_0+Bw)-y\|^2}_{\text{手柄跟踪误差}}
+
\lambda
\underbrace{\|w-w_{\mathrm{prev}}\|^2}_{\text{时间平滑项}}$$

在视频中，进一步引入相机投影 (Camera Projection) $\Pi$ 和姿态 $R, p$ :

$$\min_w \left\| \Pi(R\times H(x_0+Bw)+p)-y \right\|^2 + \lambda\|w-w_{\mathrm{prev}}\|^2$$

## Eigenfaces (特征脸)

## Face Capture (face reconstruction)

* Geomtetric Stereo 利用不同相机视角 (Monocular, Stereo)
* Diffuse Photometric Stereo 漫反射光照变化
* Specular Photometric Stereo 镜面反射高光
* Polarization 利用光的偏振特性

Geometric Stereo 直接用几何视差恢复深度；而光照方法则恢复表面法向量，进一步重建三维形状。

**l, r , v, n 分别代表 光照方向（指向光源, Light）、反射方向、观察视角（View）、法向 (Sutface normal)。
四个单位向量都从反射点出发**。

### Diffuse Photometric Stereo 

考虑 Lambertian Diffuse Relection:

$$I=\rho\max(0,n\cdot l),\quad n\cdot l = \cos \theta $$

$I$ 是图像中测量的亮度，$\rho$ 是漫反射反照率 Albedo, 

$$\begin{aligned}
I_1&=\rho n\cdot l_1\\
I_2&=\rho n\cdot l_2\\
I_3&=\rho n\cdot l_3
\end{aligned}$$

$$\rho n=L^{-1}I,\quad \|n\|=1$$

其中 $L$ 就是光源方向组成的矩阵，$I$ 是不同光源照射下，摄像机测量的亮度。

在实践中，通常光源数多余 $L$ 的秩，因此用最小二乘求解：

$$g=\arg\min_g\|Lg-i\|^2$$

### Specular Photometric Stereo 

镜面发射的公式：

$$I_s=k_s\max(0,r\cdot v)^m,\quad r=2(n\cdot l)n-l$$


设光线方向 $l$ ，以及观察方向 $v$ (View Direction)
 
$$n=\frac{l+v}{\|l+v\|}$$

<img src="../../attach/img/robo-photo-stereo.webp" alt="https://en.wikipedia.org/wiki/Photometric_stereo">

### Polarization (偏振)

偏振片 (Polarizer) 用来筛选光的偏振方向，从而区分镜反射和漫反射。
Polarzier 在光源前面放置，Analyzer 在相机前面放置。

<img src="../../attach/img/robo-polarization.webp" width=40%>

<img src="../../attach/img/robo-polarizer.webp" width=40%>

* Parallel Polarization: Polarzier 和 Analyzer 方向相同，主要通过镜面反射光和漫反射的去偏振部分
* Cross Polarization: Polarzier 和 Analyzer 方向垂直，挡住大部分镜面反射光，漫反射可通过。[^1]

[^1]: Malus's Law. $I=I_0\cos^2\theta$ 其中 $theta$ 是入射偏振方向和 Analyzer 方向的夹角。

$$I_{\parallel}=I_d+I_s,\quad I_\perp \approx l_d$$

于是： $I_s \approx I_\parallel - I_\perp$

### Position-Normal Fusion 

除了法向量，再通过一些粗略 3D 点位置，来构建更准确 3D Mesh。(混合方案)

## 3DMM

3DMM (3D Morphable modle, [Blanz & Vetter, 1999])。基于大量人脸三维扫描数据（Shapes S + Texture T)，
并 PCA (主成分分析) 得到：

$$
S = \bar{S} + \sum_i \alpha_i u_i,
\qquad
T = \bar{T} + \sum_i \beta_i v_i.
$$

其中 $\bar{x}$ 代表平均脸。

## Deep Video Portraits (Face2Face, [Thies, 2016])

<img width=40% src="../../attach/img/robo-face2face.webp" alt="https://www.catalyzex.com/paper/face2face-real-time-face-capture-and">

Face2face 实现视频换脸（表情迁移）
1. 构建 A 和 B 的人脸模型，将 A 的视频中实时表情迁移到 B 
2. 实时跟踪 A 和 B 的表情和姿态等信息 p
3. 迁移表情：Deformation Transfer 。将 A 从 Neutral Face 变为当前表情的过程，应用到 B (绘制新帧)
4. 计算拟合误差 Error(p) ，并指导算法调整模型参数。

p = Pose + Expression + Identity + Lighting (+ Texture + Shapes)

每帧的拟合误差为：

Error(p) = Photometric Error + Landmark Error + Regularization Error

$$p^*=\arg\min_p E(p)$$

## Monocular 3D Face Reconstruct

从单摄像头视角重建人脸的三维信息。

## Mouth Retrieval
