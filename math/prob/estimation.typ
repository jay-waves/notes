#import "@local/ypst-template:0.1.0": template, definition

#show: template

#let group(title) = table.cell(
  colspan: 5,
  align: center,
  strong(title),
)

#let xb = $macron(X)$
#let yb = $macron(Y)$
#let dxy = $xb - yb$

#let knownse = $sigma / sqrt(n)$
#let samplese = $S / sqrt(n)$
#let varnum = $(n - 1) S^2$

#let sez = $sqrt(sigma_1^2 / n_1 + sigma_2^2 / n_2)$
#let sep = $S_W sqrt(1 / n_1 + 1 / n_2)$
#let df = $n_1 + n_2 - 2$

#let r1 = (
  [$mu$],
  [$sigma^2$ known],
  [$Z = frac(xb - mu, knownse) tilde.op N(0, 1)$],
  [$xb plus.minus knownse z_(alpha / 2)$],
  [
    $overline(mu) = xb + knownse z_alpha$ \
    $underline(mu) = xb - knownse z_alpha$
  ],
)

#let r2 = (
  [$mu$],
  [$sigma^2$ unknown],
  [$t = frac(xb - mu, samplese) tilde.op t(n - 1)$],
  [$xb plus.minus samplese t_(alpha / 2)(n - 1)$],
  [
    $overline(mu) = xb + samplese t_alpha(n - 1)$ \
    $underline(mu) = xb - samplese t_alpha(n - 1)$
  ],
)

#let r3 = (
  [$sigma^2$],
  [$mu$ unknown],
  [
    $chi^2 = frac(varnum, sigma^2) tilde.op chi^2(n - 1)$
  ],
  [ #block[
    $(
      frac(varnum, chi_(alpha / 2)^2(n - 1)),
      frac(varnum, chi_(1 - alpha / 2)^2(n - 1)),
    )$
  ]],
  [
    $overline(sigma^2) = frac(varnum, chi_(1 - alpha)^2(n - 1))$ \
    $underline(sigma^2) = frac(varnum, chi_alpha^2(n - 1))$
  ],
)

#let r4 = (
  [$mu_1 - mu_2$],
  [$sigma_1^2, sigma_2^2$ known],
  [
    $Z = frac(dxy - (mu_1 - mu_2), sez) tilde.op N(0, 1)$ ],
  [
    $dxy plus.minus z_(alpha / 2) sez$
  ],
  [
    $overline(mu_1 - mu_2) = dxy + z_alpha sez$ \
    $underline(mu_1 - mu_2) = dxy - z_alpha sez$
  ],
)

#let r5 = (
  [$mu_1 - mu_2$],
  [$sigma_1^2 = sigma_2^2 = sigma^2$ unknown],
  [
    $t = frac(dxy - (mu_1 - mu_2), sep) \ tilde.op t(df)$ \
    $S_W^2 = frac( (n_1 - 1) S_1^2 + (n_2 - 1) S_2^2, df,)$
  ],
  [
    $dxy \ plus.minus t_(alpha / 2)(df) sep$
  ],
  [
    $overline(mu_1 - mu_2) = dxy \ + t_alpha(df) sep$ \
    $underline(mu_1 - mu_2) = dxy \ - t_alpha(df) sep$
  ],
)

#let ssdiv = $S_1^2 slash S_2^2$
#let iidiv = $sigma_1^2 slash sigma_2^2$

#let r6 = (
  [$frac(sigma_1^2, sigma_2^2)$],
  [$mu_1, mu_2$ unknown],
  [
    $F = frac( ssdiv, iidiv) \ tilde.op F(n_1 - 1, n_2 - 1)$
  ],
  [ #block[
    $( frac( ssdiv, F_(alpha / 2)(n_1 - 1, n_2 - 1),),
    frac( ssdiv, F_(1 - alpha / 2)(n_1 - 1, n_2 - 1),))$
  ]],
  [
    $overline(iidiv) = frac( ssdiv, F_(1 - alpha)(n_1 - 1, n_2 - 1),)$ \
    $underline(iidiv) = frac( ssdiv, F_alpha(n_1 - 1, n_2 - 1),)$
  ],
)

#table(
    columns: (auto, 2fr, 4fr, 4fr, 5fr),
    inset: (x: 3pt, y: 6pt),
    table.header([待估参数], [其他参数], [枢轴量的分布], [置信区间], [单侧置信限],),
    table.hline(),
    group("单个正态总体"),
    ..r1,
    ..r2,
    ..r3,

    group("两个正态总体"),
    ..r4,
    ..r5,
    ..r6,
)

=== 似然度
#definition(numbering: none)[
    #strong[似然度 (likelihood)] 用于评估模型中#strong[参数]的可能性. 给定总体 $X$ (独立同分布随机变量), $theta$ 为各个随机变量 $X_i$ 的概率建模 (如概率分布函数) 中的某些参数, 似然度使用总体 $X$ 来估计参数, 结果为一个#strong[估计量] (随机变量) $hat(theta) ( X_1 , X_2 , dots.h , X_n )$
]

在具体的数据点 $lr({x_i})$ 上, $hat(theta) ( x_1 , x_2 , dots.h , x_n )$ 称为参数的具体#strong[估计值].

==== 最大似然估计 (Maximum Likelihood Estimation, MLE)

通过总体 $X$ 中随机变量的概率密度函数 $f(x_i | theta)$, 计算似然函数:

$ L(theta | X) = F(x_1, x_2, dots.h, x_n | theta) = product_(i=1)^n f(x_i | theta) $

最大似然估计要寻找 $hat(theta)$ 估计量使 $L(theta | X)$ 值最大, 此时称该参数使得观测到该组数据 $lr({x_i})$ 的可能性最大:

$ hat(theta) = arg max_theta L(theta) $

实际操作中, 由于似然函数的复杂性, 可先求导寻找候选驻点，再验证是否达到全局最大值。也可利用对数的单调性，在似然为正时最大化对数似然：

$ ell(theta | X) = ln L(theta | X) = sum_(i=1)^n ln f(x_i | theta) $
