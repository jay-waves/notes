#import "@local/ypst-template:0.1.0": template, sidenote
#show: template

#let bmat(..args) = math.mat(delim: "[", ..args)
#let vec(x) = math.bold(math.upright(x))

at its most basic level a robot consists of rigid bodies connected by joints, with the joints driven by actuators

= Configuration Space of rigid bodies 

描述一个刚体的姿态的最小 $n$ 个实数，被称为*自由度（degrees of freedom）*。描述为一个向量，向量空间被称为 *configuration space (C-space)*.

The *task space* is a space in which the robot’s task can be naturally expressed.

The *workspace* is a specification of the configurations that the end-effector
of the robot can reach. 

== 独立刚体自由度

平面上的刚体有三个自由度： $(x, y, theta)$ 分别对应 xy 方向的平移与绕垂直轴旋转。

空间中的刚体有六个自由度： $(x,y,z, "roll","yaw","pitch")$ #footnote[roll,yaw,pitch 翻译为： 滚转、俯仰、偏航]

#image("../attach/img/robo-adam-lite.webp", width: 50%)

=== Gimbal lock (万向节锁)

在欧拉角 (roll-yaw-pitch) 的旋转描述下，在某些姿态中会消失一个控制方向。

#figure(
  image("../attach/img/robo-gimbal-lock.webp", width: 50%),
  caption: link("https://pasus.tistory.com/85", "Gimbal Lock")
)

图中 Pitch (俯仰) 等于 90° 时，Yaw 和 Roll 此时对姿态的影响不可区分。
因此欧拉角并不是正交的 （唯一、稳定、独立）描述三个旋转自由度，或者说存在奇异点。

== 刚体关节

#image("../attach/img/robo-robot-joints.webp", width: 70%)

- F: fixed joint. 完全刚性连接。0DoF
- R: revolute joint, hinge joint. 铰链关节。1DoF
- P: prismatic joint, linear, sliding joint. 滑动关节。1DoF
- H: helical joint, screw joint. 螺旋关节。1DoF
- C: cylindrical joint. 2DoF. 圆柱接头。
- U: universal joint, 2DoF. 万向接头，有两个正交的铰链接头组成。
- S: spherical joint, 3DoF. 球形接头。

设 $N$ 个用关节连接在一起的刚体，刚体自由度为 $m$ （如空间中刚体无约束自由度为 $m=6$ ），关节的自由度为 $f$ ，那么总体的自由度：

$
d o f 
& = m(N - 1)- sum^(J)_(i = 1)(m - f_i) \ 
& = m(N - 1 - J)+ sum^(J)_(i = 1)(f_i) 
$

== C-space Topology 

球面上的点： $S^1$

直线上的点： $E^1$ 或 $R^1$

平面： $R^2$

平面上的刚体： $R^2 times S^1$

双铰链机械臂： $S^1 times S^1=T^2$
