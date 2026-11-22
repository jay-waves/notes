#import "@local/ypst-template:0.1.0": template, definition

#show: template

#let normal = $N(0, 1)$
#let chisq(nu) = $chi^2_nu$

= Chi-Square

#definition(numbering: none)[
    $Z_i tilde.op normal$ 且彼此相互独立，则：

    $ sum_(i = 1)^(nu) Z_(i)^(2) tilde.op chisq(nu) $
]

= Student's t

#definition(numbering: none)[
    $ Z tilde.op normal, U tilde.op chisq(nu) $

    其中 $Z,U$ 相互独立，$nu$ 是自由度：

    $ T = frac(Z, sqrt(U slash nu)) tilde t_(nu) $
]

= F Distribution

#definition(numbering: none)[
    $U_1 tilde.op chisq(nu_1), quad U_2 tilde.op chisq(nu_2)$

    其中 $U_1$ 和 $U_2$ 相互独立。

    $ F = frac(U_1/nu_1, U_2/nu_2) $
]
