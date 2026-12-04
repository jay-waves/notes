
# Particle-based

## fire simulation

火焰从火源出发，向上运动同时加入扰动。靠近中心较亮，边缘较暗，寿命结束就消失。[Reeves, 1983]

## fluid simulation

1. 密度
2. 压力
3. 粘性 (viscosity) 液体相对滑动会交换动量，使速度差变小

### Navier Stokes Equation

对于随水运动的例子，NS 方程可以给出加速度：

$$\rho\frac{D\mathbf v}{Dt}
=-\nabla p+\mu\nabla^2\mathbf v+\rho\mathbf g$$

$p$ 是压力，$\mu$ 是运动粘度。

### SPH (Smoothed Particle Hydrodynamcis)

见 ./soft-body-dyn.typ 的 FPBD 方法，[Muller, 2003]

### Rendering by metaballs

[Blinn, 1982] 将每个例子的影响叠成空间的标量场 $f(x)$ ，取等值面 $s=f(x)$ 就是表面。

### Marching cubes

## Ragdoll Physics

模拟一个关节松软、可以自由摆动的布娃娃。

用于模拟游戏中手动撞击后，身体部位自然摆动、跌落、碰撞的效果。

# Rigid body 

$x, R, P, L$ (position, orientation, momentum, moment of inertia)

M, I (inertia tensor)


