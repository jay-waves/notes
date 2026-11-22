#import "@local/ypst-template:0.1.0": template, definition

#show: template

#let vec(x) = math.upright(math.bold(x))

== 向量空间

#definition(numbering: none)[
    *向量空间 (vector space)* 满足下列条件。

    - 域 $bb(F)$ 用于定义标量运算.
    - 向量集合 $bb(V)$
    - 定义在 $bb(V)$ 上的矢量加法有封闭性 $forall vec(u), vec(v) in bb(V) \, med vec(u) + vec(v) in bb(V)$
    - 定义在 $bb(V)$ 上的标量乘法有封闭性 $forall a in bb(F) \, med vec(v) in bb(V) \, med a dot.op vec(v) in bb(V)$
    - 交换性 (commutativity): $forall vec(u) \, vec(v) in bb(V) \, med vec(u) + vec(v) = vec(v) + vec(u)$
    - 结合性 (associativity): $( vec(u) + vec(v) ) + vec(w) = vec(u) + ( vec(v) + vec(w) ) \, med ( a b ) vec(v) = a ( b vec(v) )$
    - 加法单位元 (additive identity): $exists vec(0) \, forall vec(v) in bb(V) \, med vec(v) + vec(0) = vec(v)$
    - 加法逆元 (additive inverse): $forall vec(w) in bb(V) \, exists vec(v) \, vec(v) + vec(w) = vec(0)$
    - 乘法单位元 (multiplicative identity): $forall vec(v) in bb(V) \, 1 vec(v) = vec(v)$
    - 分配律 (distributive properties): $a ( vec(u) + vec(v) ) = a vec(u) + a vec(v) \, ( a + b ) vec(v) = a vec(v) + b vec(v)$
]

上述条件中 $( bb(V) \, + )$ 构成了#link("https://notes.jay-waves.cn/math/algebra/group/abelian-group.md/")[交换群], 向量空间 $( bb(V) \, + \, dot.op )$ 构成了特殊的*模*代数结构 (模不要求系数环为域).

> *向量空间*, 也称为*线性空间*. 线性空间是苏系译法.

=== 向量加法


$
( a_1 \, a_2 \, dots.h \, a_n ) + ( b_1 \, b_2 \, dots.h \, b_n ) = ( a_1 + b_1 \, a_2 + b_2 \, dots.h \, a_n + b_n )
$


=== 向量哈达玛积

哈达玛积 (Hadamard Product)


$
( a_1 \, a_2 \, dots.h \, a_n ) compose ( b_1 \, b_2 \, dots.h \, b_n ) = ( a_1 dot.op b_1 \, a_2 dot.op b_2 \, dots.h \, a_n dot.op b_n )
$


=== 向量内积

向量内积见 #link("https://notes.jay-waves.cn/math/linalg/vectors/inner-product.typ/")[内积空间]. 在内积空间上, 可以定义距离 (范数) 和角度的度量.
