
## Stereo Vision (双目立体视觉)

<img width=40% src="../attach/img/robo-stereo-epipolar.webp" alt="https://www.researchgate.net/figure/Epipolar-geometry-of-stereo-vision_fig1_329443348">

Epipolar Geometry : 同一个三维空间点 $P$ ，在两个相机的图像平面上分别投影为 $p$ 和 $p'$ ，这两个
二维点之间存在一个由相机相对位置决定的数学约束：

$$p^\top E p' = 0$$

其中 $p,p'$ 是两个图像中的二维点，$E$ Essential Matrix 则编码了两相机之间的相对旋转和相对平移。


