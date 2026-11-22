#import "@local/ypst-template:0.1.0": template, theorem, proof

#show: template

#let cis(t) = $cos(t) + i sin(t)$

== 欧拉公式
#theorem(numbering: none)[
    欧拉公式为 $e^(i theta) = cis(theta)$，其中 $i^2 = -1$。

    对整数 $m$，棣莫弗（de Moivre）公式为

    $ (cis(theta))^m = e^(i m theta) = cis(m theta). $
]

该公式可以用#link("https://notes.jay-waves.cn/math/linalg/congruence.typ/")[旋转矩阵]描述: $ R = mat(delim: "(", cos theta, - sin theta; sin theta, cos theta) $

=== 三角平方和公式
$ e^(i x) dot e^(- i x) = 1 = ( cos x + i sin x ) ( cos(- x) + i sin(- x) ) = cos^2 x + sin^2 x $

=== 三角函数的指数表示
$ e^(i x) & = cos x + i sin x\
e^(- i x) & = cos x - i sin x $

解得: $ cases(cos x = frac(e^(i x) + e^(-i x), 2), sin x = frac(e^(i x) - e^(-i x), 2 i)) $

=== 二倍角公式
令棣莫弗公式中 $m = 2$, 得到: $ ( e^(i theta) )^2 = cos 2 theta + i dot sin 2 theta = ( cos theta + i sin theta )^2 $

虚实对应有: $ cos(2 theta) & = cos^2 theta - sin^2 theta\
sin(2 theta) & = 2 sin theta cos theta $

=== 和差角公式
#proof[
    $ cis(alpha + beta) & = e^(i(alpha + beta))\
     & = e^(i alpha) dot e^(i beta)\
     & = (cis(alpha)) (cis(beta))\
     & = [ cos alpha cos beta - sin alpha sin beta ] + i [ sin alpha cos beta + cos alpha sin beta ] $
]
