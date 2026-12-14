
== 相对熵

相对熵 (relative entropy) 也称为 KL 距离 (Kullback-Leibler Divergence)。两个概率分布 $p(x)$ 和 $q(x)$ 
的相对熵定义为：

$ D(p || q) = sum_(x in X) p(x) log_2 frac(p(x), q(x)) $

其中 $0 log_2 (0/q) = 0, p log(p/0) = infinity$。

相对熵用来衡量两个随机分布的差距 (默认 p 应大于 q?)，当两个随机分布相同时，相对熵为 0；两随机分布差别增加时，相对熵也增加。

== 交叉熵

交叉熵 (Cross Entropy) 用来衡量模型和真实概率分布之间的差异。若随机变量 $X ~ p(x)$，
$q(x)$ 为用于近似 $p(x)$ 的概率分布，那么真实分布 p 和近似分布 q 之间交叉熵定义为：

$ H(p, q) = H(p) + D_"KL"(p || q) = -sum_x p(x) log_2 q(x) $
