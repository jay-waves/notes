
HLL 可以估算集合中**去重后的唯一元素**的大概计数 (基数, cardinality)。

HyperLogLog 为每个元素计算一个哈希值，观察其连续前导零 000xxxx 的最大数量，反推元素总数。

对于均匀分布的理想哈希，前 $k$ 位都是 0 的概率为 $1/2^k$ ，这是一个小概率事件。HLL 中，对于一个 64b 哈希值，
其前 $p$ 位用于决定桶，剩余位统计前导零，每个桶记录目前为止见过的最大前导零长度 $M_1,M_2,\dots,M_m$ 。

假设有 $n$ 个元素，每个桶平均分到 $\lambda = n/m$ 个元素，利用 Poisson 分布近似：

$$P(M\leq k)=e^{-\lambda 2^{-k}}$$

$$P(M=k)= e^{-\lambda 2^{-k}} - e^{-\lambda 2^{-(k-1)}}$$

虽然我们可以用 $2^M$ 来近似 $\lambda = n/m$，但是它的概率分布有**很长的右尾，不是适合求平均
的无偏估计量**（存在算术平均过大的可能）。HLL 采用调和平均 $H(2^M) = 1/E[1/2^M]=1/E[2^{-M}]$ ，这里：

$$E[2^{-M}] = \sum_k 2^{-k}P(M=k)
\approx \frac{1}{2\ln 2\cdot\lambda}$$

推广到 $m$ 个桶： (注意公式倒过来就是 $n$ 的估算公式)

$$
E[\sum_{j=1}^{m}2^{-M_j}] = 
\sum_{j=1}^{m}E[2^{-M_j}] \approx
\frac{m}{2\ln 2\cdot\lambda} \approx
\frac{m^2}{2\ln 2\cdot n}
$$

由于 HLL 使用了哈希值，因此重复出现的元素的每次计算值是相同的，因此会被当作同一个随机样本。

| | HashSet 精确计数 | HyperLogLog 近似估计 |
|---|---------|------|
时间复杂度 | O(N) | O(N) 
空间复杂度 | O(N) | O(m) 固定桶数
去重算法 | Hash | Hash Probability

HyperLogLog 适合较大的数据规模。

