# Motion Editing & Merging

## PBF

假设已经有很多动捕姿态数据，和目标位置 $p$ ，要计算目标姿态参数：
1. 加权多个动捕姿态数据来达到 $p_i$ 所需的姿态。PBF 是一种常见加权方法
3. 用 IK 约束动作参数。

PBF (radial basis function) $\phi$ 是高斯径向基函数，

$$\phi(\|p-p_i\|),\quad \phi(r)=e^{-\frac{r^2}{2\sigma^2}}$$

设样本 $i$，$y_i$ 是人体的动作参数，$p_i$ 是样本位置，求解 

$$\Phi_{ij} = \phi(||p_i - p_j||)$$

$$c = \Phi^{-1}y$$ 

$$\hat y(p)=\sum_j c_j\phi(\|p-p_j\|)$$

## DTW (dynamic time warping)

DTW 主要关注时间轴对齐的问题。不同动捕数据的走路姿势和速度不同，因此布点无法直接对齐。

为了对齐两个动作 $A,B$ ，DTW 计算每一帧的动作距离 $d_{ij} = |A_i - B_j|$ , 然后引入*动态规划*，
计算累计代价最小：

$$D_{ij}=d_{ij}+ \min \begin{cases}
D_{i-1,j}\\
D_{i,j-1}\\
D_{i-1,j-1}
\end{cases}$$

<img width=70% src="../../attach/img/robo-dtw.webp" alt="https://www.mdpi.com/2072-4292/15/14/3456">

### CNN-based Motion matching

将一段动捕动作看作一维时间序列，用 1D CNN 提取动作的时序特征，并根据特征相似度互相匹配。

对于某帧 $t$ 数据 $X_t$ 进行一维卷积：

$$X_t=[p_1,r_1,p_2,r_2,\ldots,p_n,r_n]\in \mathbb{R}^{T\times D}$$

$$h_t^{(1)}=\sigma\left(\sum_{k=-K}^{K}W_kX_{t+k}+b\right)$$

### PFNN (Phase-Functioned)

让神经网络的权重随着运动相位 (Motion phase, $phi$) 周期性变化。一种最常见的 PFNN 就是基于 
Foot contact 的，将走路的步态周期作为一个运动相位。 [Holden, 2017]

<img width=50% src="../../attach/img/robo-pfnn.webp" alt="https://pmc.ncbi.nlm.nih.gov/articles/PMC10384445">

# Motion Matching

Motion matching 直接在动捕库里找两个相似的帧 $p_i, p_j$ 组成动画：
1. 在数据库匹配 Pose Error 和 Trajectory Error 
2. 从 $p_i$ 切换到 $p_j$ ，必要时进行 Blending (动画平滑，主要是插值)
3. 引入 IK 进行约束修正 (Foot sliding, Foot grounding, Hand contact)

$$E = w_p E_{\text{pose}} + w_t E_{\text{trajectory}}$$

其他可能的 Error 参数：

* Hip / Pelvis Velocity (3) 区分加速、减速及身体的整体运动趋势
* Root angular Velocity (1) 提高转身动作的连续性
* Foot Contact State (2) 减少脚步滑动，区分*支撑脚和摆动脚 (stance leg & swing leg)*
* Past Trajectory (4-6) 保留一定的运动惯性，改善急转弯和急停 
* Knee Positions (6) 改善腿部姿态匹配和脚步过度
* Root Acceleration (2) 捕捉速度变化趋势
* Gait / Phase (1-3)  区分步点和步态周期

## 1. Interpolation — Blending Between Poses

Interpolation blends two poses over time:

$$P(t)=(1-\alpha)P_A+\alpha P_B,
\qquad \alpha\in[0,1].$$

It creates a smooth transition between the start and end poses.

**Limitation:** Interpolation cannot fix incompatible poses. If the two poses have different foot 
contacts, blending them may cause foot sliding.

## 2. Stitching — Finding Where to Connect

Stitching selects compatible frames from two motion clips before blending them.

Search around the intended cut points:

$$(i^*,j^*)=
\arg\min_{i\in W_A,\,j\in W_B}
d_{\mathrm{pose}}(A_i,B_j).$$

- \(W_A,W_B\): Search windows around the cut points.
- \(d_{\mathrm{pose}}\): Difference between the two poses.
- \(i^*,j^*\): Best pair of frames to connect.

**Root alignment:** After selecting the frames, align the incoming clip's root with the outgoing 
clip in world space.

A simple estimate of root displacement during the blend is:

$$\Delta\mathbf r_{xz} = T\frac{\mathbf v_{A,xz}+\mathbf v_{B,xz}}{2}.$$

Here, \(T\) is the blend duration, and \(\mathbf v_A,\mathbf v_B\) are the root velocities on both 
sides of the transition.

**Important:** Similar poses do not guarantee a good transition. Root velocity and foot contact must
 also be compatible.

## 3. Motion Matching — Selecting the Next Motion

Motion Matching searches a motion database at runtime and selects the frame that best matches the 
current movement and intended trajectory.

$$k^*=\arg\min_k
\left[
w_p\|\hat{\mathbf p}_k-\hat{\mathbf p}_{\mathrm{now}}\|^2
+
w_t\|\hat{\boldsymbol\tau}_k-\hat{\boldsymbol\tau}_{\mathrm{desired}}\|^2
\right].$$

The cost has two parts:

- **Pose matching:** Does the candidate frame match the character's current movement?
- **Trajectory matching:** Does its future movement match the player's intended direction and path?

The features typically include:

- Current pose: Foot positions and velocities.
- Future trajectory: Predicted positions and headings.
- Normalization: Hats indicate normalized feature values.

The lowest-cost frame is selected. Its full pose is played, and animation continues along its 
original clip.



# Foot Sliding 

A planted foot should remain stationary in world space.

解决办法通包括：
1. detect foot contact. 检查脚底和世界是否有横线速度差
2. foot locking. 避免两个动画帧之间的脚突然移动（由于有地面对比，突然滑动会比较明显）
3. IK 修正根节点

