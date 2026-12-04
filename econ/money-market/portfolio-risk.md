
## Money market risk 

1. Credit Risk, 对手违约
2. Liquidity Risk, 能否及时变现
3. Interest Rate Risk, 利率变化导致的损失
4. Funding / Rollover Risk
5. FX Risk, 汇率变化造成的损失

| Instrument | First-order Risk   | Second-order Risk |
| ---------- | ------------------ | ----------------- |
| Stock      | Beta               | —                 |
| Bond       | Duration           | Convexity         |
| Option     | Delta, Vega, Theta | Gamma             |

### Interst Rata Risk 

* Duration 利率变化对债券架构的敏感度
* DV01 / PV01 利率变动 1bp 对价值的影响
* NII Sensitivity 利率变化对净利息收入的影响
* VaR 指定置信水平下的市场风险损失分位点
* ES (Expected Shortfall)

# Portfolio Risk

## VaR

设投资 Protfolio 组合有资产 A 和 B:

$$\mu_p=w_A\mu_A+w_B\mu_B$$

* $w$ Weight 
* $\mu$ Expected Return

预期风险 (Profolio Variance): 

$$\sigma_p^2 =
w_A^2\sigma_A^2+ w_B^2\sigma_B^2+ 2\rho w_Aw_B\sigma_A\sigma_B$$

其中 $\rho$ 代表资产间的相关性： +1 完全正相关，-1 完全负相关，0 不相关。
$\rho=0$ 有一定分散风险效果，$\rho=-1$ 则可以用于对冲。

最终计算 VaR (Value at Risk):

$$VaR = V(Z_\alpha \sigma_p - \mu_p)\approx V\times Z_\alpha\times \sigma_p$$

其中 $Z_\alpha$ 是标准正态分布的分位数。
