
## Market

```mermaid
flowchart TB
    subgraph primary[Primary market]
        A[Investors] -->|Cash| B[Issuer]
        B -->|New securities| A
    end
    subgraph secondary[Secondary market]
        C[Buyer] -->|Cash| D[Seller]
        D -->|Existing securities| C
    end
    primary -.-> S[Execution, clearing, settlement and custody]
    secondary -.-> S
```

一级市场 (primary market) 发行新证券，二级市场 (secondary market) 转让既有证券，。

## 市场风险

* Credit Risk. Borrower may fail to repay
* Liquidity Risk. Cannot sell assets into cash quickly
* Market Risk. Assets value changes due to rate monvements
* Inflation Risk.

## 交易

 买价 (bid) 是别人愿意买的价格，卖价 (ask, offer) 是别人愿意卖的价格。差价称为 **买卖差价 (bid-ask spread)**
 中间价 (mid) 是两者中间值。

**做市商 (dealer)** 以自由账户买卖证券，直接作为交易对手和付出流动性。也就是说，Dealer 直接付出
Principal 高买低卖，赚取 Bid-ask spread.
**经纪商 (broker)** 撮合买卖双方，作为 Agent/Intermediary 主要赚一个 Brokerage Fee.

 * **市价单 (market order)** 要求立即执行
 * **限价单  (limit order)** 限制可接受价格，但可能无法成交

## Glossory

$N$ 名义本金 (Notional)

$M$ 到期兑付额度 (Maturity redemption quota)

$T$ 总期限 (Tenor)

$C_i$ 在 $T_i$ 收到的现金流

$D(t, T)$ 折现因子 (discount factor, DF), 在 $t$ 时购买 $T$ 时的 \$1 所需的价格

Zero Coupon rate (零息利率): 从 Spt 到某个到期日，中间不付息，只看终值的年化收益率

Forward rate (远期利率): 未来的 Spot date 到 End date 的利率

Par swap rate (平价互换利率): 从 Spot date 开始连续付多期利息，多少的固定利率才能使 Swap 初始净值为零.

Day-count convention. 计息天数规则. 如 ACT/360 用 $\alpha = \frac{d}{360}$, ACT/365 用
$\alpha = \frac{d}{365}$ 

$\alpha$ 被称为 Year Fraction / Accrual Factor. $\tau$ 被称为 Time to Maturity (剩余期限)。
两者计法类似，只是应用场景不同。

Spot, fixing, accrual start, payment date. 即期交割日 (一般 T+2)、定盘日 (确定浮动利率或汇率的日期)、
计息起始日 (利率开始累计的日期)、付款日 (实际收付资金的日期)。

Eurocurrency: offshore US dollar 

Basis Point (基点, bp) ，1bp = 0.01%

Mark-to-Market (MTM, 盯市) 按当前市场价格，重新计算持仓的价值和盈亏，而不是按买入价计价。也就是每日重新结算

Break-even 盈亏平横

Level payments. 等额付款。

OTC / Exchange Market. OTC 是分散、无固定交易场所的场外交易市场，买卖双方可以直接协商交易；
    Exchange 则是交易所市场，更集中、有组织、标准化，通过平台统一撮合。

p.a. is short for 'per annum' 
