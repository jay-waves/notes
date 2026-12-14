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

### Market Risk

* Credit Risk. Borrower may fail to repay
* Liquidity Risk. Cannot sell assets into cash quickly
* Market Risk. Assets value changes due to rate monvements
* Inflation Risk.

### Ask-Bid

 买价 (bid) 是别人愿意买的价格，卖价 (ask, offer) 是别人愿意卖的价格。差价称为 **买卖差价 (bid-ask spread)**
 中间价 (mid) 是两者中间值。

**做市商 (dealer)** 以自由账户买卖证券，直接作为交易对手和付出流动性。也就是说，Dealer 直接付出
Principal 高买低卖，赚取 Bid-ask spread.
**经纪商 (broker)** 撮合买卖双方，作为 Agent/Intermediary 主要赚一个 Brokerage Fee.

 * **市价单 (market order)** 要求立即执行
 * **限价单  (limit order)** 限制可接受价格，但可能无法成交

Bid 一般低于 Ask/Offer，其价差 Spread 代表了交易成本 (做市难度)。当 Bid-Ask Spread 较大时，说明目前流动性风险比较高。

## Money Market

The money market is the term used to include all **short-term, low risk & highh Liquidity** financial 
instruments which are based on a *interest rate*.

常见的金融工具：
* Cash Instruments. 借贷来服务于流动性。
    - Money market
        - Deposit
        - CD
        - T-bill
    - Captial Market (Security 证券)
        - Bonds 债券
        - Equity / Shares 股票
* Derivatives. 主要是钱生钱工具，建立在 Cash Instruments 之上。
    - Exchange (交易所市场，集中、有组织、标准化，通过平台统一撮合)
        - Futures
        - IRF
        - Options
    - OTC (分散的场外交易市场，买卖双方直接协商交易)
        - Swaps
        - Options

### Money market cash instruments

Govern or Municipal Debt:  

* Treasury Bill (T-bill, 国库券, 短期国债) (Bill 票据),  政府发债。极低风险和极高流动性。

Bank Debt:

* Time Deposit (定期存款), **银行借钱，一般不可交易或无代价撤销**。
* Certificat of Deposit (CD, 大额可转让存单, 存款证), 银行借钱，固定利率和时间。
* Pepurchase Agreement (Repo, 回购协议), **用证券抵押 (Secured) 来借钱。抵押品 (collateral) 的市值
    需要经过折扣后计入融资金额 (haircut)**
* Fed Funds (Interbank, 银行间拆借)，用于管理准备金

Corporate Debt:

* Commercial Paper (CP, 商业票据), 公司借钱，风险高一些。

Foreign Exchange Instruments:

* FX Swaps, Exchange of currencies today with a reverse exchange at a future date.

#### CD Rating

* AAA, AA, A 信用质量高，风险程度低，评级为*投资级 (investment grade)*
* BBB, BB, B 信用质量偏低，风险偏高，评级为*投机级 (speculative grade)* 
* C 很差
* D 违约

#### Yield vs. Discount quote (收益率报价与贴现率报价)

Yield (收益率) 和 Discount rate 银行折现率) 都是描述金融工具的回报，两者只是计算基准不同。

Yield 以实际购买价格衡量。设本金为 $P$ ，到期价格为 $M$ (Maturity Value)

Yield = ( M - P ) / P 

Dicount Rate 以*面值 (Face Value / Par Value)*衡量

Discount rate = (Par - P) / Par

工具 | 兑付价格 | 计价方式
---- | ----  | ---- 
Bill (yield y) | $P = M / (1 + y \tau)$ | 单利收益率
dicount rate d | $P = M (1 - d \tau)$ | 以面值计算折价
CD (Primary Market) | $M = N (1 + c \tau_0)$ | 类似定期存款凭证，有兑付额
CD (Secondary Market) | $P_t = M / (1 + y_t \tau_r)$ | 按剩余期限和市场收益率再重新估价

### Money Market Derivatives

*Futures* (期货):   
a contract to but/sell an asset at a specified price on a future date.
The underlying asset is usually: govn bonds, stock index, interest rates, commodity. 

*Perpetual Futures (永续合约)* 

[*FRA (Forward Rate Agreement)*](./forward-rate.md):  
an OTC (场外交易) forward contract that locks in an interest rate for a future period. 

[*Options*](./options.md):   
Calls & Puts 

[*Swaps*](./swaps.md):

## RR (Risk-Free Rate)

### US SOFR (Secured Overnight Financing Rate)

SOFR 比 LIBOR 更真实、更不容易被操纵。银行报价可能被银行利益影响，并且真实的
银行间无担保借贷的交易量在不断减少，LIBOR 的真实数据依据和客观性都不好。

SOFR:
* Secured: 有美国国债作抵押
* Overnight：当日隔夜利率
* Transaction-based: 基于实际市场交易

具体而言，LIBOR 有直接的参考值 3M/6M/1y LIBOR，但是 SOFR 需要按天计算复利：

$$R_{SOFR} =
\left[
\prod_{i=1}^{n}
\left(1+SOFR_i \times \tau_i\frac{SOFR_i \times d_i}{360}\right)-1
\right] \times \frac{1}{\tau}$$

其中 $\tau$ 采用 ACT/360 自然日计算。$SOFR_i$ 按工作日取值，$d_i$ 按该利率经过的自然日计算。

### CN DR007 & FR 007

境内人民币的利率基准不适用 LIBOR，不同市场有不同基准（利率基准不统一）：

* 7D Reverse Repo Rate: 央行政策利率
* DR007: 银行间市场利率。存款类机构7天质押式回购加权平均利率
* FR007: 银行间7天回购定盘利率
* LPR: 贷款市场报价利率


## Glossory

$N$ 名义本金 (Notional)

$M$ 到期兑付额度 (Maturity redemption quota)

$T$ 总期限 (Tenor)

$C_i$ 在 $T_i$ 收到的现金流

$D(t, T)$ 折现因子 (discount factor, DF), 在 $t$ 时购买 $T$ 时的 \$1 所需的价格

Zero Coupon rate (零息利率): 从 Spt 到某个到期日，中间不付息，只看终值的年化收益率

Forward rate (远期利率): 未来的 Spot date 到 End date 的利率

Par swap rate (平价互换利率): 从 Spot date 开始连续付多期利息，多少的固定利率才能使 Swap 初始净值为零.

Calendar Day (自然日)

Business Day (工作日), 包含假期。

Day-count convention. 计息天数规则. 如 ACT/360 用 $\alpha = \frac{d}{360}$, ACT/365 用
$\alpha = \frac{d}{365}$ 

$\alpha$ 被称为 Year Fraction / Accrual Factor. $\tau$ 被称为 Time to Maturity (剩余期限)。
两者计法类似，只是应用场景不同。

Spot, fixing, accrual start, payment date. 即期交割日 (一般 T+2)、定盘日 (确定浮动利率或汇率的日期)、
计息起始日 (利率开始累计的日期)、付款日 (实际收付资金的日期)。

Eurocurrency: offshore US dollar 

Basis Point (基点, bp) ，1bp = 0.01%

Mark-to-Market (MTM, 盯市) 按当前市场价格，重新计算持仓的价值和盈亏，而不是按买入价计价。也就是每日重新结算

Break-even point (B/E) 盈亏平横点

Level payments. 等额付款。


p.a. is short for 'per annum' 
