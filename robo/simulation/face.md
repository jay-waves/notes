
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

Blendshape 和之前的 Motion blending 思路是类似的，先加权混合表情，再 IK 修正约束。

### Face IK

## Eigenfaces (特征脸)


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
