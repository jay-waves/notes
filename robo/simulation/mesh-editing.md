
## Implicit Integration (IVP)

## As-rigid-as-possible (ARAP) interpolation

[Sorkine, 2007] 让网格的局部区域只选转，不拉伸或剪切。即，**整个 Mesh 可以弯曲，但是每个
局部区域尽可能保持刚性**。

假设 $p_i$ 是原始顶点位置，$p_i'$ 是变形后的顶点，$N(i)$ 是邻居顶点。 ARAP 的目标是找到一组
最优的 $p_i'$ 和 $R_i$ (局部选转矩阵) 使得能量 $E_\text{ARAP}$ 尽可能小。

$$E_{\text{ARAP}}=
\sum_i\sum_{j\in N(i)} w_{ij} \left\| (p'_i-p'_j)-R_i(p_i-p_j) \right\|^2$$

<img src="../../attach/img/robo-arap.webp" width=50% alt="https://cg.tu-berlin.de/people/marc-alexa">

用 Local/Global Optimation 求解 $\min_{\{p'_i\},\{R_i\}} E_{\text{ARAP}}$

```
Find an initial guess of p
while not converged
    Fix p and solve locally (SVD) for each R_i 
    Fix R_i and solve globally for u
end
```

## Laplacian coordinates 
