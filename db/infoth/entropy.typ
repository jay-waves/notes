
#quote[信息是负熵]

信息论：
- Self-information $I = - log p$
- Entropy $H(X)$ 
- Joint Entropy: $H(X,Y)=H(X)+H(Y|X)$
- Mutual information: $I(X;Y)=H(X)-H(X|Y)$

两个概率分布的比较：
- KL Divergence, Cross Entropy $H(p,q) = H(p) + D_"KL"(p ||q)$

Entropy Rate (挪到熵编码)

= 信息论

*自信息量* 描述某事件带来的信息量，概率越小信息量越大。设 $X$ 是离散型随机变量，概率分布为 $p(x) = P(X = x), x in X$。$X$ 的自信息量为：

$ I(x) = -log_2 P(x) $

*信息熵 (entropy)* 描述一个随机变量的不确定性。$X$ 的信息熵为：

$ H(x) = -sum_(x in X) P(x) dot log_2 P(x) = - bb(E)_(X~p)[log_2 p(X)] $

约定 $0 log 0 = 0$，熵单位为二进制位 bit。*当所有码字出现概率相等，即对所有结果没有偏见时，信息熵最大*

== 联合熵

Joint Entropy，联合熵指一对随机变量平均所需要的信息量。设 $X, Y$ 为一对离散随机变量，$X, Y ~ p(x, y)$
，联合熵定义为：


$ H(X, Y) = -sum_(x in X) sum_(y in Y) p(x,y) dot log_2 p(x,y) = -bb(E)_((X,Y)~p)[log_2 p(X,Y)] $

== 条件熵

Conditional Entropy 条件熵定义为：(给定随机变量 X)

$
H(Y | X) = -bb(E)_((X,Y) ~ p)[log_2 p(Y | X)]
$

由条件熵表示联合熵：

$
H(X,Y)
  &= -bb(E)_((X,Y) ~ p)[log_2 p(X,Y)] \
  &= -bb(E)_(X ~ p)[log_2 p(X)] - bb(E)_((X,Y) ~ p)[log_2 p(Y | X)] \
  &= H(X) + H(Y | X)
$

$p(x,y) = p(y) dot p(x|y) = p(x) dot p(y|x)$，所以也有：

$
  H(Y | X) &= sum_(x in X) p(x) H(Y | X = x) \
  &= -sum_(x in X) sum_(y in Y) p(x,y) log_2 p(y | x) \
  &= -sum_(x in X) p(x) dot sum_(y in Y) p(y | x) log_2 p(y | x) \
  &= -bb(E)_((X,Y) ~ p)[log_2 p(Y | X)]
$


== 互信息

互信息 (Mutual Information) 表示 Y 透露了多少关于 X 的信息量。定义为：

$
I(X; Y)
&= H(X) - H(X | Y) \
&= bb(E)_((X,Y) ~ p)[log_2 frac(p(X | Y), p(X))]
$

$ H(X, q) = H(X) + D(p || q) = -E_(X ~ p)[log_2 q(X)] $

互信息，条件熵与联合熵：

#image("../../attach/img/infoth-entropy.webp", width: 300pt)

由于 $H(X | X) = 0$，所以 $H(X) = H(X) - H(X | X) = I(X; X)$。因此熵又被称为*自信息*。
