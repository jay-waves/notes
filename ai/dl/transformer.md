
给定输入 $x$ ，模型 $f_(theta (x))$ 输出预测

$ J(theta) = 1/N sum_(i=1)^N ell(f_theta(x_i), y_i), quad theta <- theta - eta nabla_theta J. $

Attention:
* $Q$ Query 搜索的关键词
* $K$ Key   每个文档的索引特征。 $Q\times K^\top$ 表示相关度
* $V$ Value 文档真正包含的内容

$$Attention(Q,K,V)=
Softmax\left(\frac{QK^T}{\sqrt{d_k}}\right)V$$

## Transformer 

gradient-based learning applied to document recognition 

ImageNet Classification with Deep CNN -- Krizhevsky & Hinton -- 2012

embedding:
GloVe, Global Vectors for Word Representation -- Pennington -- 2013

Efficient Estimation of Word Representations in Vector Space -- Mikolov -- 2013

[The Unreasonable Effectiveness of Recurrent Neural Networks](https://karpathy.github.io/2015/05/21/rnn-effectiveness/)

[Understanding LSTM Networks](https://colah.github.io/posts/2015-08-Understanding-LSTMs/)

Attention is All you need

[The Illustrated Transformer](https://jalammar.github.io/illustrated-transformer/)
