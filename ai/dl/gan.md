$$\min_G\max_D V(D,G)$$

$$V(D,G)=
\mathbb E_{x\sim p_{data}}[\log D(x)] + \mathbb E_{z\sim p_z}[\log(1-D(G(z)))]$$

Generator 希望将其最小化

Dsicriminator 希望将其最大化
