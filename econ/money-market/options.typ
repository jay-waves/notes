#import "@local/ypst-template:0.1.0": template, sidenote

#show: template

#table(
  columns: 3,
  [], [Call (看涨)], [Put (看跌)],
  [Buyer (Long)], [Right to buy X of stock at  \$Y], [Right to sell X of stock at \$Y ],
  [Seller (Writer, Short)], [Obligation to sell X of stock at \$Y], [Obligation to buy X of stock at \$Y],
)

- Y : *Strike price* / Exercise price of option buyer
- *Premium*: amount paid by buyer to the option writer
- *Exercise*: Process of deciding and advising option seller of intention to 
    exercise the right under the option
- Expiry Date / Maturity 

Premium = Intrinsic value + Time value
- Intrinsic Value: differnece between the underlying market price (S) and option strike prices (X)
- Time value: risk that the option will move in the money before expiry

Stock Price up -> Call Premium up; Strike Price up -> Call Premiuim down; 
Time to Expiry up -> Call Premium up; Volatility up -> Call Preium up;
Interest Rate up -> Call Premium up; 波动率越大，期权越贵。

#table(
  columns: 4,
  [*Moneyness of Option*], [*Call*], [*Put*], [*Remarks*],

  [In-the-money (ITM, 实值)], [$X < S$], [$X > S$], [Intrinsic Value $> 0$],

  [At-the-money (ATM, 平值)], [$X = S$], [$X = S$], [Intrinsic Value $= 0$],

  [Out-of-the-money (OTM, 虚值)], [$X > S$], [$X < S$], [Intrinsic Value $= 0$],

  [*Intrinsic Value*], [$max(0, S-X)$], [$max(0, X-S)$], [],
)

[^1]: likely the option will be exercised

[^2]: it is break-even

== Option Strategy

=== Vinilla

=== Straddles

=== Strangles

=== Strip

=== Strap

= Bonomial Modal

= Black Scholes Model

// #let dx(x) = $thin upright(d)#x$ 可以被 dif 替代

$ 
  V &= f(S, sigma, t, r) \
  & approx Delta dif S + 1/2 Gamma (dif S)^2 + nu dif sigma + Theta dif t + rho dif r && quad "taylor expansion"
$

== Greeks

Greek 就是 Black-scholes model 模型的偏导：

Delta $ Delta = (partial V)/(partial S) $ 代表方向风险。

Gamma $ Gamma = (partial^2 V)/(partial S)^2 $ 代表曲率风险。

Vega $v$ Volatility $sigma$ 代表波动率风险。

Theta $Theta$ time 代表时间衰减

Rho $rho$ Interest Rate r 代表利率风险


