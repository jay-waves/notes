
## Boids 

[Reynolds, 1987] 群体模拟算法，通过三个简单的局部行为即可形成自然、协调的群体运动：
1. Separation 避免和邻居过于拥挤
2. Cohesoin   向周围邻居群体的中心移动
3. Alignment  使速度趋于邻居的平均速度

<img width=40% src="../../attach/img/robo-boids.webp" alt="https://www.red3d.com/cwr/boids/">

这三个行为合成一个加速度：

$$a_i =
w_s a_i^{sep} +w_c a_i^{coh} +w_a a_i^{ali}$$

$$ 
\begin{aligned} 
    a_i^{coh}&=k_c(\bar{x}\_i-x_i),\\ 
    a_i^{ali}&=k_a\sum_{j\in N_i}(v_j-v_i), \\
    a_i^{sep}&=k_s\sum_{j\in N_i^{close}} \frac{x_i-x_j}{\|x_i-x_j\|^2+\epsilon}. 
\end{aligned}  
$$

如果存在障碍物时，还需要 obstacle Avoidance

$$a_i =
w_o a_i^{obs}
+w_s a_i^{sep}
+w_c a_i^{coh}
+w_a a_i^{ali}$$

## Velocity obstacle (VO) 

VO [Fiorini & Shiller, 1998], 假设 B 速度不变，A 用相对速度完成避障。相对速度 $v_A - vB$ 要避免落入以下区域：

$$VO_A^B= \{ v_A\mid \exists t>0,\ |p_B-p_A-(v_A-v_B)t| \leq r_A+r_B \}$$

RVO [Berg, 2008] 互惠速度障碍 (Reciprocal Velocity Obstacle) 假设迎面的双方共同承担避障责任

<img src="../../attach/img/robo-rvo.webp" alt="https://www.peyton-ryan.com/blog">

## Continuum Crowds

连续人群模型 [Cooper, 2006] 将大型群体看作一个连续变化的流体，计算密度场和导航势场。
1. Desnsity Field: 某个区域的人数
2. Potential Field: 每个位置到目标出口的代价 （狭窄道路更容易堵塞）

## Actor-Critic RL 

基于 RL 的人群控制方法：

State -> Actor (策略网络) -> Action -> Environment (环境更新) -> Critic (价值网络)

其中 Critic 预测当前状态的价值 $V(s)$ ，即当前状态的未来累计收益折现。Actor 根据状态 $s$ 
选择一个动作 $a$ ，环境可以返回奖励 $r$ 和下一个状态 $s'$

$$V' = r + \gamma V(s')$$

然后 Critic 用 MSE 训练，Actor 则用 advantage 更新。

$$\text{Critic}:\ Loss=(V(s)-V')^2$$

$$\text{Actor}:\ A(s,a)=V'-V(s)$$

状态包含单人状态和和群体的相对状态：

$$s_t=
[d_t,\ v_t,\ \Delta p_{neighbors},\
\Delta v_{neighbors}]$$

奖励函数是：

$$r_t=w_p(d_t-d_{t+1})
+R_g\mathbf{1}_{goal} -C\mathbf{1}_{collision} -w_s\|a_t-a_{t-1}\|^2$$

* $w_p(d_t-d_{t+1})$ 前进奖励
* $R_g\mathbf{1}_{goal}$ 达到奖励
* $-C\mathbf{1}_{collision}$ 碰撞惩罚
* $-w_s\|a_t-a_{t-1}\|^2$ 平滑性惩罚。避免突然转向。

一般 RL 方法：计算从当前 $t$ 开始的所有未来奖励的折现。

$$\pi^*=\arg\max_\pi E\left[\sum_{t=0}^{T}\gamma^t r_t\right]$$
