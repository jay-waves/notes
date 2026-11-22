# Motion Capture 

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

## 4. Foot Sliding — Verifying Foot Contact

A planted foot should remain stationary in world space.

Its horizontal sliding speed can be measured as:

$$v_{\mathrm{slide}}=
\frac{
\|\mathbf f_{xz}(t+\Delta t)-\mathbf f_{xz}(t)\|
}{\Delta t}
\approx 0.$$

**How to diagnose sliding:**

- Sudden foot movement at a transition: The two clips may disagree on foot contact.
- Continuous foot drift during support: Root motion and foot position are not properly synchronized.

**Solution:** Foot locking with Inverse Kinematics (IK) can keep the planted foot fixed in world 
space during playback.


* Hip / Pelvis Velocity (3) 区分加速、减速及身体的整体运动趋势
* Root angular Velocity (1) 提高转身动作的连续性
* Foot Contact State (2) 减少脚步滑动，区分*支撑脚和摆动脚 (stance leg & swing leg)*
* Past Trajectory (4-6) 保留一定的运动惯性，改善急转弯和急停 
* Knee Positions (6) 改善腿部姿态匹配和脚步过度
* Root Acceleration (2) 捕捉速度变化趋势
* Gait / Phase (1-3)  区分步点和步态周期
