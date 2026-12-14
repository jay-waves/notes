## Forward Rate (远期利率)

根据**无套利原则 (No-Arbitrage Principle)** ，直接投资 $T_2$ 到期的零息债券：

$$N \times D_2$$

与先投资到 $T_1$ 的零息债券，再按 $T_1$ 时某种锁定的远期利率 $F$ 投资到 $T_2$ 

$$N \times D_1 \times \frac{1}{1+\alpha F_{1,2}}$$

应该得到相同的终值，即：

$$1+F_{1,2}\alpha=\frac{D(0,T_1)}{D(0,T_2)}$$

* $D(0, T_i)$ 今天到 $T_i$ 的折现因子。即 $T_i$ 的 \$1 折现到今天的价值
* $F_{1,2}$ 是从 $T_1$ 到 $T_2$ 的远期年化利率
* $\alpha$ 是远期区间 $[T_1, T_2]$ 计息年分数

Forward Rate 有**三种重要衍生品**：
* FRA 短期计息。只在约定日期固定结算一次，参考期初利率 $L$，OTC 市场交易；
    FRA 是一种零和衍生品。主要是用于对冲利率波动，而不是投机获利。
* IRF 短期计息。每日结算 (MTM)，容易平仓和调整，在 Exchange 市场交易。
    IRF 有流动性风险，即，中途可能价格不利变化，需要追加保证金 (Margin Call)
* IRS 长期多次计息。

## FRA (Forward Rate Agreement, 远期利率协议)

3x6FRA 是指：在三个月后开始的为期三个月的远期利率。
* $T_0$ 是今天。锁定*合约固定利率* $K$ 
* $T_1$ 是3个月后，传统 FRA 在此时**定盘 (fixing)** 并取得市场参考利率 $L$ ，进行现金结算 
    (cash settlement in advance)。此时期末利差为 $N\alpha (L-K)$，但是要折现到 $T_1$ 完成
    交易。这部分是 FRA 对冲的补偿，期初提前结算。
* $T_2$ 是6个月后，存款结束，此时结算实际的借款利息。FRA 不涉及本金借贷。

$$settlement_{T_1} = N \alpha (L-K)\cdot D(T_1, T_2) =  N \alpha \frac{L - K}{1 + L \alpha}$$

Long (bug) FRA, --> Pay fixed, Receive floating, --> Expect R $\uparrow$.

### FRA arbitrage

FRA bid / offer
- Dealer A 3x6 FRA:  5.0% / 5.1%
- Dealer B 3x6 FRA:  5.3% / 5.4%

Buy A, pay fixed 5.1%, receive floating R. Buy B, receive fixed 5.3%, pay floating R.

arbitrage = R - 5.1% + 5.3% - R = 0.2%

### FRA Strip

0~3M Deposit + 3x6 FRA + 6x9 FRA

## IRF ([Short-term] Interest Rate Futures, 利率期货)

短期利率期货通常采用： Futures Price = 100 - Interest Rate (bp). [^1] 在交易所中，通过买卖 IRF 合约
来锁定未来利率，盈亏则每日结算 (Mark-to-Market)，在 Future 到期时，参考届时市场利率决定。

[^1]: 例子见 [Appendix A](#sirf-example). bp (basic point) 就是 0.01% 

也就是说，做空期货 (Short IRF)，等于做多利率 (Long FRA)。

Buy Futures -> expect Future Price $\uparrow$ -> i $\downarrow$ (effectively = sell FRA)  
Sell Futures -> expect Future Price $\downarrow$ -> i $\uparrow$ (effectively = buy FRA)

BPV (BP value) 就是指 1bp 所对应的价值。
假设计息比例 $\alpha$ ，名义本金 (Notional) $N$。使用简单利息 $\text{Interest} = N\alpha \times R$
，那么利率每上升 $1 bp$，需要额外付出的利息就是 Spot BPV。

要对冲利率变化，需要购买的期货数量为：

$$n \approx \frac{\text{Spot BPV}}{\text{Futures BPV}}\quad \text{Spot BPV} = N \alpha \times 10^{-4}$$

购买时，需要参考合约允许的最小价格变动单位，称为 tick.

## IRS (Interst rate swap, 利率互换, 利率掉期)

IRS 就是多期利率互换 (FRA $\times$ N) , 多个 FRA 进行 Strip 就可以组合出 IRS。**不过 IRS 
价差利息不在 Fixing 时支付 (FRA)，而是在 Payment 时支付。不过利息计算仍然在 Fixing 时刻**

Swap 有两个 Legs。同币种的 IRS 一般只考虑利息不考虑本金。以收浮动、付固定为例：
* Fixed leg 按合同固定利率 $K$ 付息 $N K \alpha_i$ 
* Floating leg 按市场浮动利率 $F_i$ 收息 $N F_i \beta_i$ 。

估值时需要折现：固定方每期累积折现： [^3]

$$PV_{\text{fixed}}=N\times K\sum_i\alpha_iD(t,T_i)$$

[^3]: $A_t=\sum_i\alpha_i D(t,T_i)$ 也被称为年金因子 (annuity factor)，是固定方每单位票息的现值

浮动方：

$$
PV_{\text{float}}=N\sum_i F_i \beta_i D(t,T_i) 
$$ 

Long Swap 的总价值：

$$V=PV_{\text{float}}-PV_{\text{fixed}}$$

在单曲线假设下，用同一条曲线 $D(t, T)$ 来计算 FRA 利率和折现 (CF * D)，$\beta_i F_i = D_{i-1}/D_i - 1$,
因此 $PV_f =N \sum_{i=1}^n (D_{i-1}-D_i) = N(D_0 - D_n)$. 这也被称为望远镜求和 (telescoping sum)

但是 $D(t, T)$ 单一曲线实际上并不存在，可能需要参考
* 3M Term SOFFR 做 FRA/Forward Curve 利率预测
* SOFR OIS Discount Curve 做折现。

### Par Swap Rate (平价互换利率)

签订互换时，希望合同价值为零，即希望两方现值相等：

$$PV_\text{float}=PV_\text{fixed}$$

解出合理的固定利率：

$$
K^*=\frac{\sum_{i=1}^{n}\beta_i D_iF_i}{\sum_{i=1}^{n}\alpha_i D_i}
$$

这个 $K^*$ 实际隐含了市场的远期利率 (Forward Rates)，是未来各期远期利率的折现加权平均。

### Old Swap

已经签订了 IRS，计算当前 Long Swap (Pay Fixed, Recv Floating) 的价值:

$$
V_t = PV_\text{float} - PV_\text{fixed} 
    =  N K_\text{old} \sum_{i=1}^{n}\alpha_i D(t, T_i) - N \sum_{i = 1}^n F_i \beta_i D(t, T_i)
$$

$K$ 仍然按照合约的旧价，但是折现因子 $D(t, T_i$ 基于当前估值日 (Valuation Date) $t$ 重新计算。
如果某期已经完成 Payment，那么直接剔除；如果某期已经 Fixing 但尚未 Payment，用实际已确定
的利率来算浮动腿，不使用 $F_i$ 。

### IRS Flowchart

```mermaid
flowchart TD
    A["Remaining Cash Flows"] --> B["Fixed Leg"]
    A --> C["Floating Leg"]

    B --> D["CF = N × K × α"]
    C --> E["Rate: Fixing / Forward"]
    E --> F["CF = N × L × β"]

    D --> G["PV Fixed"]
    F --> H["PV Floating"]

    G --> I["Swap PV = PV Floating − PV Fixed"]
    H --> I

    classDef fixed fill:#DBEAFE,stroke:#3B82F6,color:#1E40AF
    classDef floating fill:#FFEDD5,stroke:#F97316,color:#9A3412

    class B,D,G fixed
    class C,E,F,H floating
```

## Hedging FRA with Futures

## Appendix

### SIRF Example 

