#import "@local/ypst-template:0.1.0": template, definition

#show: template

#let survival(t) = $e^(-lambda t)$

== 指数分布
在随机质点流计数过程中 (视为泊松过程, $N_t tilde.op P(lambda t)$), 第一个质点在时刻 $t$ 之后到来的概率为 $P_t = survival(t)$, 第一个质点在时间 $t$ 之前到来的概率为 $P = 1 - P_t = 1 - survival(t)$. 将时间视为连续的, 则有指数分布 $X tilde.op E(lambda)$.

指数分布也称为零件失效等待时间的分布, $ lambda$ 是失效频率. 在泊松过程中参数 $lambda_P$ 是较长时间内的发生次数, 指数分布中的参数 $ lambda_E = lambda_P div t $ 是单位时间内的平均发生次数.

#definition(numbering: none)[
    概率密度函数:

    $ f(x) = cases(lambda survival(x) & x > 0, 0 & x <= 0) $

    累积分布函数:

    $ F(x) = cases(1 - survival(x) & x >= 0, 0 & x < 0) $
]

期望为 $E X = 1 / lambda$, 方差为 $D X = 1 / lambda^2$, 无记忆性为

$ P(X >= t + s | X >= t) = P(X >= s) quad (s, t >= 0) $
