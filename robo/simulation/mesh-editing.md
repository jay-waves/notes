
$X$ Mesh 的顶点几何，单个顶点为 $x_i$

## Implicit Integration (IVP)

## As-rigid-as-possible (ARAP) interpolation

[Sorkine, 2007] 让网格的局部区域只选转，不拉伸或剪切。即，**整个 Mesh 可以弯曲，但是每个
局部区域尽可能保持刚性**。

假设 $x_i$ 是原始顶点位置，$x_i'$ 是变形后的顶点，$N(i)$ 是邻居顶点。 ARAP 的目标是找到一组
最优的 $x_i'$ 和 $R_i$ (局部选转矩阵) 使得能量 $E_\text{ARAP}$ 尽可能小。

$$E_{\text{ARAP}}=
\sum_i\sum_{j\in N(i)} w_{ij} \left\| (x'_i-x'_j)-R_i(x_i-x_j) \right\|^2$$

<img src="../../attach/img/robo-arap.webp" width=50% alt="https://cg.tu-berlin.de/people/marc-alexa">

用 Local/Global Optimation 求解 $\min_{\{x'_i\},\{R_i\}} E_{\text{ARAP}}$ 。让原来的边向量
经过局部旋转后，仍尽可能接近变形后的边向量。

```
Find an initial guess of p
while not converged
    Fix p and solve locally (SVD) for each R_i 
    Fix R_i and solve globally for u
end
```

## Laplacian coordinates 

$$\delta = LX$ 其中 $X$ 是顶点 Vertex 坐标矩阵，$L$ 是网格的 Lapalcian 矩阵，$\delta$ 是 Laplacian 
坐标。$\delta$ 是相对于邻居顶点 $N(i)$ 的局部几何关系（不受平移影响）：

$$\delta_i=x_i-\frac{1}{|N(i)|} \sum_{j\in N(i)}x_j$$

Laplacian 方法希望新网格的局部几何结构尽可能接近原结构：

$$\min_{X'} \|LX'-LX\|^2$$

## 其他基于能量的方法：

见 ../dynamics/soft-body-dyn.typ

