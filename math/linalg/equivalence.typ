#import "@local/ypst-template:0.1.0": template, sidenote, definition, theorem, lemma, corollary, proof

#show: template
#let bmat(..args) = math.mat(delim: "[", ..args)
#let vec(x) = math.upright(math.bold(x))

= 矩阵的秩

#let rank = math.op("rank")
#let ker = math.op("ker")
#let imageof = math.op("im")

#definition(numbering: none)[
    矩阵的行秩和列秩分别为行空间和列空间的维数。
]

#sidenote[
    #theorem[矩阵行秩等于列秩。]
][
    这里的证明参考了#link("https://zh.wikipedia.org/wiki/线性代数基本定理")[维基百科]。
]

#lemma[
    对于 $m times n$ 矩阵，行秩和列秩均不超过 $min(m, n)$。
]

#proof[
    $m$ 个行向量在 $n$ 维空间中，$n$ 个列向量在 $m$ 维空间中，
    因此任一最大线性无关组都至多含 $min(m, n)$ 个向量。
]

#proof[
    将 $A$ 行化简为行最简形 $R$。初等行变换保持行空间，
    并对列向量同时施加可逆线性变换，故保持列秩。
    若 $R$ 有 $r$ 个非零行，则这些行由各自的主元可见线性无关。
    同时，$R$ 的 $r$ 个主元列构成列空间的一组基，所以两种秩均为 $r$。
]

#theorem[
  对于齐次线性方程组 $A_(m times n) vec(x) = vec(0)$,
  其解空间 $ker(A)$ 和 $A$ 列空间的秩的关系为:

  $ rank(A) + dim ker(A) = n $
]

#corollary[若 $A$ 有 $n$ 列且 $A B = 0$，则 $rank(A) + rank(B) <= n$。]

#theorem[
  $
  rank(A B) <= min(rank(A), rank(B))
  $
]

这反映了矩阵变换不会使空间增广, 只会使秩减小或不变.

#theorem[
  $ rank ( A plus.minus B ) lt.eq rank ( A ) + rank(B) $
]

#theorem[
  $
  dim ker(A B) lt.eq dim ker(A) + dim ker(B)
  $
]

#proof[
    把 $B$ 限制在 $ker(A B)$ 上。其核是 $ker(B)$，其像为 $ker(A) inter imageof(B)$。
    由秩–零度定理，

    $ dim ker(A B) = dim ker(B) + dim(ker(A) inter imageof(B)) <= dim ker(B) + dim ker(A). $
]

#theorem[
    若 $A$ 有 $n$ 列、$B$ 有 $n$ 行，则
    $ rank(A B) >= rank(A) + rank(B) - n. $
]

#proof[
    设 $B$ 有 $p$ 列。将上一条不等式用秩–零度定理改写，得到

    $ p - rank(A B) <= (p - rank(B)) + (n - rank(A)). $
]

两条不等式取等当且仅当 $ker(A) subset.eq imageof(B)$。

#theorem[对实矩阵 $A$，有 $rank(A A^T) = rank(A^T A) = rank(A) = rank(A^T)$]

#proof[

  即证 $A vec(x) = 0$ 和 $A^T A vec(x) = 0$ 是同解方程组

  充分性: 由 $A vec(X) = 0$, 得 $A^T A vec(x) = A^T vec(0) = 0$

  必要性: 由 $A^T A vec(x) = 0$, 得 $vec(x^T) A^T A vec(x) = (A vec(x))^T A vec(x) = bar.v.double A vec(x) bar.v.double^2 = 0$, 所以 $A vec(x) = 0$
]

实质上 $C ( A^T A ) = R ( A^T A ) = C ( A^T ) = R ( A )$


= 矩阵等价

如果存在可逆矩阵 $P$ 和 $Q$, 使得 $P A Q = B$, 那么称矩阵 $A$ 和 $B$ 等价, 记 $A tilde.equiv B$.

$P A = B$, 说明 $A$ 和 $B$ 的行向量组等价, 左乘可逆矩阵是对行向量组的线性组合; $A P = B$, 说明 $A$ 和 $B$ 的列向量组等价, 右乘可逆矩阵是对列向量组的线性组合. $P A Q = B$ 没有上述结论, 这说明矩阵等价不意味着两矩阵的向量组等价, 只能说明两者秩相同.

== 满秩分解

#theorem[
  $A in bb(C)_r^(m times n) ( r > 0 )$,
  存在列满秩矩阵 $B in bb(C)_r^(m times r)$ 和行满秩矩阵 $C in bb(C)_r^(r times n)$ 使得:
  $A = B C$
]

#proof[
  $A$ 和 $bmat(I_r, 0; 0, 0)$ *等价*, 因此存在可逆矩阵 $P,Q$, 满足:

  $ A = P bmat(I_r, 0; 0, 0) Q = P bmat(I_r; 0) bmat(I_r, 0) Q $

  那么有 $B = P bmat(I_r; 0)$ 以及 $C = bmat(I_r, 0) Q$, 即 $A = B C$.
]

这里 $B$ 是 $A$ 的列空间基向量. 显然, 满秩分解并不唯一.

== 满秩分解的求法

不妨设 $A$ 的秩为 $r$.

行变换, 将 $A$ 化简为行最简矩阵: $ P A = R $

取出 $R$ 的非零行作为 $C$:

$ P A = bmat(I_r; 0) C $

因此有:

$ A = P^(- 1) bmat(I_r; 0) C = B C $
