#import "@local/ypst-template:0.1.0": template, sidenote, definition, theorem, proof
#set document(title: [矩阵分解])
#show: template

#let bmat(..args) = math.mat(delim: "[", ..args)

#sidenote[
  #image("../../attach/img/math-matrix-world.webp")
][
  图片来自 *the Art of Linear Algebra*,
  翻译版本请见 `../../attach/img/math-matrix-world-zh.webp`
]


= 矩阵分解的类型

  矩阵有五种分解:
  + 行列空间分解 (满秩分解) #footnote[详见 矩阵的等价关系 `./equivalence.typ`]
  + LU 分解 #footnote[LU 分解，详见 数值分析中对线性方程组的数值解法 `../numerical/linear-systems.typ`]
  + QR 分解 #footnote[QR 分解，详见 直和、投影与施密特正交化 `./vectors/direct-sums-and-proj.typ`]
  + 特征值分解 #footnote[特征值分解，详见 矩阵相似对角化 `./similarity.typ`]
  + 奇异值分解

  #linebreak()

  特征值分解中, 包含:
  - Jordan 分解: 相似变换, $A = S J S^(- 1)$, 其中 $S$ 是可逆矩阵. #footnote[Jordan 分解，详见 `./jordan-matrix.typ`]
  - Shcur 分解: 酉/正交相似, $A = U T U^H$, 其中 $U$ 是酉矩阵.
  - 谱定理 (正交分解): 酉/正交对角化, $A = U Lambda U^H$, 其中 $U$ 是酉矩阵, 并且要求 $A$ 是正规矩阵. #footnote[正交分解（谱定理），详见 `./symmetric-matrix.typ`]

== Schur 分解


#theorem(numbering: none)[
    任意复方阵 $A$ 都存在酉矩阵 $U$，使 $U^H A U = T$，
    其中 $T$ 为上三角矩阵，对角元素为 $A$ 的全部特征值，按代数重数计。
    #footnote[详见 #link("https://notes.jay-waves.cn/math/linalg/othogonal-matrix.typ/")[酉矩阵]。]
]

任意复矩阵都能通过单位正交变化, 变为上三角矩阵. 而上三角矩阵的对角元一定是其特征值.

=== Schur 分解的数值求法

*算法*:

对矩阵 $A$ 执行一次 #link("https://notes.jay-waves.cn/math/linalg/vectors/direct-sums-and-proj.typ/")[QR] 分解: $A = Q R$, 然后构造 $A_1 = R Q$.

接着不断作 QR 迭代，取 $A_0 = A$：

$ A_k = Q_k R_k, quad A_(k+1) = R_k Q_k. $

若迭代收敛到上三角矩阵 $T$，累积的酉变换给出 Schur 分解 $A = U T U^H$。
无移位迭代并不保证对任意初始矩阵都收敛到上三角形。

#proof[

  $A_k = R_(k - 1) Q_(k - 1) = Q_(k - 1)^H A_(k - 1) Q_(k - 1)$ 这是一次酉相似变换, 不改变特征值.

  其他证明看不懂, 先略.
]

== 奇异值分解

#theorem(numbering: none)[
    任意实或复矩阵 $A$ 均有奇异值分解（Singular Value Decomposition, SVD）：

    $ A = U Sigma V^H. $

    - $U$ 为 $m times m$ 酉矩阵，列向量是 $A A^H$ 的特征向量。
    - $V$ 为 $n times n$ 酉矩阵，列向量是 $A^H A$ 的特征向量。
    - $Sigma$ 为 $m times n$ 非负实对角矩阵。非零对角元为两矩阵非零特征值的平方根，
      并与 $U$、$V$ 相应的列向量配对。
]

=== 奇异值和奇异向量

#definition(numbering: none)[
    与奇异值 $sigma$ 配对的单位向量 $u in bb(K)^m$、$v in bb(K)^n$
    分别称为左、右奇异向量，满足

    $ A v = sigma u, quad A^H u = sigma v. $
]

#theorem[$A^H A$ 和 $A A^H$ 有完全相同的非零特征值 (含重数).]

#proof[
  假设 $lambda eq.not 0$, $A^H A x = lambda x$

  两边左乘 $A$, 得到: $A A^H ( A x ) = lambda ( A x )$

  由于 $lambda != 0$，有 $A x != 0$。反向以 $A^H / lambda$ 恢复 $x$，
  所以两个特征空间同维。两矩阵均为 Hermite 矩阵，几何重数即代数重数。
]

对于 $A^H A$ 和 $A A^H$ 的零特征值, 其个数由其矩阵维数决定, 因为两个矩阵可能不同型.

=== 奇异值分解的数值求法

- Householder 变换为双对角矩阵
- 对双对角矩阵继续 QR 迭代
