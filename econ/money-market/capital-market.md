
## Bond (债券)

固定利率债券面值 $N$ ，票面年利率 (coupon rate) $c$ ，到期时间 $T_n$ 。债券仅在到期时归还本金，期间只支付
每期*票息 (Coupon)* $C_i$ 。[^1]

[^1]: Zero-Coupon 就是指中途没有任何利息，到期一次性收回本息。这里计算 $PV$ 所用的 $DF$ 折现
    率，都来自于市场收益率曲线 (**Yield Curve**)

$$P=\sum_{i=1}^{n}C_i\times D_i+N\times D_n, \quad C_i = N c \alpha_i$$

到期收益率 (YTM, Yield to Maturity) 记为 $y$ , 它使用 Coupon Bond 现值反推出的年化折现率：[^2]

$$P=\sum_{k=1}^{n}\frac{C_k}{(1+y)^{\tau_k}}$$

* 当 $y = c$ 称为平价 (par). 即债券的价格恰好等于面值 (Par Value) 的票息率。
* 当 $y > c$ 称为折价 (discount)
* 当 $y < c$ 称为溢价 (premium)

[^2]: 已知 $y$ 求现值 $P$ 称为 Bond Pricing; 已知市场价格现值 $P$，反求 $y$ ，称为 YTM Calc.

包含应计利息 (accrued interst, AI) 的实际结算价格称为*全价 (Dirty Price)*, 
剔除 AI 则称为*净价 (Clean Price)*. 

### Duration 

### DV


