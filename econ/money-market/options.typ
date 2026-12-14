#import "@preview/cetz:0.5.3"

#set math.equation(numbering: "(1)")

#let one-bt = cetz.canvas({
  import cetz.draw: *

  let e = (a, b) => line(a, b)

  e((0.25, 0), (2.8, 1.4))
  e((0.25, 0), (2.8, -1.4))

  content((-0.35, 0), [$S_0$])
  content((3.35, 1.6), [$S_0 u$])
  content((3.35, -1.6), [$S_0 d$])

  content((1.3, 1), [$p$])
  content((1.3, -1), [$1-p$])
})

#let two-bt = cetz.canvas({
  import cetz.draw: *

  let l = (a, b) => line(a, b, stroke: 0.8pt)

  let s0 = (0, 0)
  let su = (2, 1)
  let sd = (2, -1)
  let suu = (4, 2)
  let sud = (4, 0.5)
  let sdu = (4, -0.5)
  let sdd = (4, -2)

  l(s0, su)
  l(s0, sd)
  l(su, suu)
  l(su, sud)
  l(sd, sdu)
  l(sd, sdd)

  content((-0.45, 0), [$S_0$])
  content((1.55, 1.25), [$S_u$])
  content((1.55, -1.25), [$S_d$])

  content((4.5, 2.15), [$S_"uu"$])
  content((4.5, 0.65), [$S_"ud"$])
  content((4.5, -0.65), [$S_"du"$])
  content((4.5, -2.15), [$S_"dd"$])
})
#let TODO = none

= Option

#table(
  columns: 3,
  [], [Call (看涨)], [Put (看跌)],
  [Buyer (Long)], [Right to buy X of stock at  \$K], [Right to sell X of stock at \$K ],
  [Seller (Writer, Short)], [Obligation to sell X of stock at \$K], [Obligation to buy X of stock at \$K],
)

定义：
- K : *Strike price* (行权价) / Exercise price of option buyer
- T: Expiry Date / Maturity 
- $S_T$ : underlying market price at T 
- *Premium* (期权权利金): amount paid by buyer to the option writer
- *Exercise*: Process of deciding and advising option seller of intention to 
    exercise the right under the option
- European Option: 到期时行权; American Option: 到期日前均允许行权。

符号定义：
- $S$ Stock Price 
- $K$ Execise Price 
- $T$ Time to Expiry , $tau$ 剩余到期时间
- $V$ 期权价值
- $B$ 持有多少现金。$B <0$ 表示需要借钱。按照无风险利率 $r$ 增长
- $Delta$ 持有多少股股票。持有股票有派息率 Dividend Yield $q$
- $sigma$ Volatility 年化波动率


Premium = Intrinsic value + Time value
- Intrinsic Value: Call $"IV" = max(S_T-K,0)$; Put: $"IV" = max(K-S_T,0)$
- Time value: risk that the option will move in the money before expiry (See below)

#table(
  columns: 4,
  [*Moneyness of Option*], [*Call*], [*Put*], [*Remarks*],

  [In-the-money (ITM, 实值)], [$K < S_0$], [$K > S_0$], [Intrinsic Value $> 0$],

  [At-the-money (ATM, 平值)], [$K = S_0$], [$K = S_0$], [Intrinsic Value $= 0$],

  [Out-of-the-money (OTM, 虚值)], [$K > S_0$], [$K < S_0$], [Intrinsic Value $= 0$],

  [*Intrinsic Value*], [$max(0, S_0-K)$], [$max(0, K-S_0)$], [],
) #footnote[这里的 $S_0$ 是指建仓时的股票价格，不是到期的 $S_T$ ]


== Put-Call 无套利定价

=== Put-Call Parity

#let note1 = [Call 本身不提供本金只提供买入权力，这里的 Bond 用于在到期时提供所需资金。]

平价关系 (put-call parity)：这两个投资组合收益相等
+ 买入一个 Call、买入一张到期支付 K 的零息债券 #footnote(note1)
+ 买入一个 Put、买入一份预付远期合约 (Forward) ，到期获得一股股票 (到期价格为 $S_T$)

$ c + K e^(-r T) =S_T e^(-q T) + p $ <put-call-parity>

其中：
- $q$ 是连续股息率 (dividend yield), $r$ 为无风险连续复利利率 (interest rate)
- c/p 为同标的、同执行价、同到期的欧式 call/put
- $T$ 是距离到期时间

#table(
  columns: 3,
  [*S at T*], [*Call + Bond*], [*Put + Forward*],
  [$S > K$], [$S - K + K = S$], [$0 + S = S$],
  [$S < K$], [$0 + K = K$], [$K - S + S = K$],
)

如上表所示，无论到期股价如何，两方收益均为 $max(S,K)$

下界由 @put-call-parity 和 $p>=0$, $c>=0$ 推得。

最终的无套利边界为：(No-arbitrage Bounds)

$ max(0,S e^(-q T)-K e^(-r T)) <= c <= S e^(-q T) $
$ max(0,K e^(-r T)-S e^(-q T)) <= p <= K e^(-r T) $

=== Fair Delivery Price

在风险中性世界中 (Risk-neuttral World) ，股票的预期增长率为 $r-q$。(其中 $q$ 用于给股东派息)

公平价格价：远期合约 (Forward) 在未来 $T$  时刻买卖标的物的价格。该合约在当下折现值应为零。

$ F_(0,T)=S_0 e^((r-q)T) $

合约签订后 $t$ 时刻，该合约的*评估价 (Value of Forward)* 为：

$ V_t = S_t e^(-q (T - t)) - K D(t, T) $

Long call + short put 复制交割价为 $K$ 的 long forward。

== Option Strategy

#table(
  columns: 2,
  [*策略*], [*组合（相同到期日）*],

  [牛市看涨价差 (Bull Call Spread) ], [Long $K_1$ Call + Short $K_2$ Call；$K_1 < K_2$],

  [保护性看跌 (Protective Put) ], [Long Stock + Long OTM Put],

  [备兑看涨 (Covered Call) ], [Long Stock + Short OTM Call],

  [买入跨式 (Long Straddle) ], [Long ATM Call + Long ATM Put；Same $K$],

  [Long Strip (Straddle) ], [Long ATM Call + Long *2* ATM Puts；Same $K$],

  [Long Strap (Straddle) ], [Long *2* ATM Calls + Long ATM Put；Same $K$],

  [买入宽跨式 (Long Strangle) ], [Long OTM Put ($K_p$) + Long OTM Call ($K_c$) ；$K_p < K_c$],

  [买入蝶式 (Long Butterfly) ], [Long $K_1$ Call + Short *2* $K_2$ Calls + Long $K_3$ Call；$K_2-K_1=K_3-K_2$],
)

#image("../../attach/img/econ-option-short-call.webp", width: 30%) #image("../../attach/img/econ-option-long-call.webp", width: 30%)

#image("../../attach/img/econ-option-short-put.webp", width: 30%) #image("../../attach/img/econ-option-long-put.webp", width: 30%)

#image("../../attach/img/econ-option-long-strangle.webp", width: 30%)

#image("../../attach/img/econ-option-long-butterfly.webp", width: 30%)

#image("../../attach/img/econ-option-short-straddle.webp", width: 30%)


  [温和看涨，限制成本与收益。最大亏损为净权利金 $b$；最大盈利为 $K_2-K_1-b$；盈亏平衡点为 $K_1+b$。],

  [给股票买保险。股价上涨时仍可获益；股价下跌时，Put 提供执行价 $K$ 的保护底线，但需要支付 Put 权利金。]

  [通过卖出 Call 收取权利金，增加持仓收入。股价横盘或小幅上涨时较有利；股价大幅上涨时，超过 $K$ 的收益让渡给 Call 买方；仍承担股票下跌风险。]

  [押注大幅波动，不押涨跌方向。股价大幅上涨或下跌均可能盈利；股价接近 $K$ 时亏损最大，为净权利金 $b$。盈亏平衡点：$K-b$ 和 $K+b$。]

  同时押偏向下跌：long strip; 同时押偏上涨：long strap

  [押注大幅波动，但初始成本通常低于 Straddle。代价是股价需要发生更大幅度的上涨或下跌才能盈利。盈亏平衡点：$K_p-b$ 和 $K_c+b$。]

  [押注股价到期时接近中间执行价 $K_2$。股价恰好等于 $K_2$ 时盈利最大；股价远离 $K_2$ 时亏损增加。最大亏损为净权利金 $b$；最大盈利为 $K_2-K_1-b$。]


== Option (Premium) Pricing

期权的定价需要考虑多种因素：
- $K$ 越大，$S$ 越小，Call Premium 上升；Put Premium 下降。
- Risk-free Intererst Rate。利率上升，影响未来 $K$ 的折现值，因此 Call Premium 上升，Put Premium 下降。
- Dividend Yield. 股息越高，除息因素会让股票价格不利于 Call，因此 Call Premium 下降，Put Premium 上升。
- Time Value. 通常而言 $T$ 时间越长，Call/Put Premium 都变高。
- Volatility (波动率)。波动率越大，Call/Put Premium 都变高（潜在收益越大）
- Arbitrage 约束平价价格

最终的收益 Profit = Payoff - Premium。

期权定价有三个关键的步骤：
+ Replication Pricing (复制定价) : Call Price = Replication Cost. 构造一个*复制组合 (Replication Profolio)*, 
  用市场定价的 Stock/Bond/Cash 复制 Options 的行为，从而得到市场认可的 Premium 定价。
+ Greeks 衡量定价对市场相关风险的敏感度 (Sensitivity)
+ Hedging (对冲) 选择需要用期权抵消的风险 (risk exposure) 

=== Bonomial Modal

*每个股票在任意时刻只有 Up/Down 两种可能，二叉树将每个节点的可能枚举，并反向折现到今天*。
通过买卖股票 (包含建仓价 $S_0$) 和借贷现金，复制 (Replicate) 期权未来的收益，再用复制组合今天的成本确定期权的价格。

#table(
  columns: 2, inset: 0pt, stroke: none,
  [#one-bt], [#two-bt],
)

假设无息股票下一期为只有两种情况：
- 上涨 (up): $S_u = S u$, $V_u$
- 下跌 (down): $S_d = S d$, $V_d$ 

用 $Delta$ 股和 $B$ 现金在两个状态都复制期权支付，得到 Replicating Portfolio 如下。其中 $h$ 是 T/N ，时间步长。

$ cases(Delta S_u + B e^(r h) = V_u, Delta S_d + B e^(r h) = V_d) $
 
即：

$ Delta=(V_u-V_d)/(S_u-S_d), quad B=e^(-r h)(V_d-Delta S_d) $

由此得到期权的折现价格 $V = Delta S + B$ (Option Price = Stock Postion + Cash Position):

$ V=Delta S+B=e^(-r h)[p^* V_u+(1-p^*)V_d] $

其中 $p^*$ 称为*风险中性概率 (risk-neutral probability)*, 就是某种加权平均 + 折现：

$ p^*=(e^((r-q) h)-d)/(u-d) $

$p^*$ 让股票的预期增长率恰好等于无风险利率，即： 

$ p^* S_u + (1-p^*) S_d = S e^((r-q) h) $

由于 $0< p^* < 1$，等价于  $d<e^((r-q) h)<u$

==== Backward induction

采用经典 CRR 二叉树模型 [Cox-Ross-Rubinstein Model, 1979], 有对称波动率： $u=e^(sigma sqrt(h))$, $u dot d = 1$. 

用二叉树模拟所有可能的价格路径后，再通过 $p^*$ 和后向递推 (Backward Induction) 来计算今天的折现值，流程如下。

+ 先计算已知参数： $ h = tau/N,quad D = e^(-(r-q)h),quad u = e^(sigma sqrt(h)),quad d = 1/u,quad p^*=(e^((r-q)h)-d)/(u-d) $
+ 对于第 $i$ 期的上涨了 $j$ 次的股票，价格为 $S_(i,j) = S_0 u^j d^(i-j)$
+ 在二叉树底部，用末端股价计算实际的 Payoff 
+ 欧式期货：逐层回推求 $ V_i=D [p^* V_u+(1-p^*)V_d] $ 注意这里每一步的贴现 $D$ 没有再计入 $q$ 
+ 美式期货：美式可以立即行权，因此每个节点都要选择：立即行权 (Exercise Value)，还是暂时不行权继续持有 (Continuation Value)。
  $ V_(i)= max [ "Intrinsic Value",thick e^(- r Delta t) (p^(*)V_(u)+ (1 - p^(*))V_(d)) ] $
+ 可以酌情增大步数 $N$，检查是否收敛以及 $0<p^*<1$ 约束。

对于不支付股息的股票 (q=0)，美式 Call 通常不提前行权。因为不行权也不会损失股息；
如果支付股息并即将除息，那么提前行权，成为股票持有者，相反可以获得股息。
*注意，Stock Holder 派息时可分红，但是 Option Holder 并不直接持有股票，因此相反需要除息 (Ex-dividend) 将股价下调，降低 Call 价值*。

=== Volatility from prices

股票收益率的年化标准差 (Annualized Standard Deviation of Returns)

采用对数收益率 (Log Return): $ R_t = ln (S_t/S_(t-1)) $

累加并计算平均收益率: $ overline(R) = 1/n sum_(i = 1)^(n)R_(i) $

计算样本标准差，$n$ 是收益率的观察总数量：
$ sigma_"daily" = sqrt(frac(sum_(i = 1)^(n)(R_(i)- overline(R))^(2), n - 1)) $

年化 (Annulaization) ，乘以交易日数量 $252$ (一般采用) 的平方根：

$ sigma_"annual" = sigma_"daily" sqrt(252) $

*这里的波动率称为_历史波动率_，还有一种隐含波动率 (Implied Volatility)，要通过 BS 模型推算*。

=== Black Scholes Model

*不假设二叉树，直接用随机过程 (Stochastic Process) 和连续时间建模*.

$ c=S e^(-q tau)Phi(d_1)-K e^(-r tau)Phi(d_2) $

$ p=K e^(-r tau)Phi(-d_2)-S e^(-q tau)Phi(-d_1) $

其中 $d_1$ 是参与股票加权的标准变化量；$d_2$ 是参与价格加权的标准变化量。 BS 核心优势就是有解析解 (Closed-form solution)，在
符合其假设的条件下，直接代入公式计算；Binonmail Model 通常需要多步迭代，才能收敛到解。

$ d_1=(ln(S/K)+(r-q+sigma^2/2)tau)/(sigma sqrt(tau)), quad d_2=d_1-sigma sqrt(tau) $

其中：
- $Phi$ 为标准正态累积分布函数 (CDF)
- $phi$ 为概率密度

#TODO *BS 模型随缘吧，不复习了*。。。

== Greeks & Hedging

Greeks 各个变量就是 Black-scholes 模型的偏导：

$ 
  V &= f(S, sigma, t, r) \
  & approx Delta dif S + 1/2 Gamma (dif S)^2 + nu dif sigma + Theta dif t + rho dif r && quad quad "taylor expansion"
$

#table(
  columns: 3,
  [Delta], [$Delta = (partial V)/(partial S)$], [方向风险，对应股价 $S$],
  [Gamma], [$Gamma = (partial^2 V)/(partial S)^2$], [曲率风险，对应股价 $S$ 二阶变化率],
  [Vega], [$nu$], [波动率风险，对应 $sigma$],
  [Theta], [$Theta = (partial V)/(partial t)$], [时间衰减],
  [Rho], [$rho$], [利率风险，对应 $r$]
)

按欧式 BSM (连续股息)，算 Call 方向，会得到：

$
  Delta = e^(-q tau)Phi(d_1)
  ,quad Gamma = e^(-q tau)phi(d_1)/(S sigma sqrt(tau))
  ,quad "Vega" = S e^(-q tau)phi(d_1)sqrt(tau)
  ,quad rho = K tau e^(-r tau)Phi(d_2)\
  ,quad Theta =-S e^(-q tau)phi(d_1)sigma/(2sqrt(tau))-r K e^(-r tau)Phi(d_2)+q S e^(-q tau)Phi(d_1)
$

=== Delta/Gamma Hedging

对冲的目标是消除 Portfolio 对 $dif S$ 的敏感性，包括一阶 $Gamma$ 和二阶 $Delta$。
*一般做法是，用期权消除 $Gamma$ ，然后用股票消除剩余的 $Delta$*。光靠股票自己不能消除 $Gamma$

- 原期权组合： $Delta_P, Gamma_P$
- 买入的对冲期权：$Delta_H, Gamma_H$ ，数量为 $n_H$
- 买入的股票有: $V = S, Delta = 1, Gamma = 0$ ，数量为 $n_S$ 

对冲期权数量 (H)：

$ n_(H)= - frac(Gamma_(P), Gamma_(H)) $

股票数量 (S): 

 $ n_(S)= - (Delta_(P)+ n_(H) Delta_(H)) $

=== Gamma Hedging

== Reference 

所有配图来自 Gxti, Wikimedia, CC BY3.0, #link("Wikipedia")[https://en.wikipedia.org/wiki/Option_(finance)#Option_styles"]

// Draw

