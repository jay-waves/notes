
pgvectors operators:
* `<->, l2, euclid` 空间距离 (L2)
* `<=>, cosine` 方向差异 (1-cosine)
* `<#>, dot, IP` 内积的相反数 (Negative Inner Product)

假设 $x,y$ 都是单位向量，那么：

`<-> 2-2xy`,  `<=> 1-xy`, `<#> -xy`

三种距离都随着 `xy` 增大而减小。

## ANN 

近似最近邻搜索算法 (Approximate Nearest Neighbor, ANN)

* Recall@K = (Truth $\cap$ K)/K
* Selectivity 过滤能保留多少比例的数据
* Correlation 过滤条件和向量相似度是否相关

一般的向量数据库，会先执行 ANN 算法，再用 WHERE + LIMIT 过滤 (post-filtering)。
先执行 ANN 后，搜索精度会下降，但是速度更快。[^1]

```sql
SELECT movie_id FROM pa4_plot
WHERE popularity <= 10
ORDER BY embedding <=> query_vector
LIMIT 10;
```

[^1]: 其实就是 SQL 的谓词下推优化。逻辑上是 WHERE 优先于 ORDER BY，但是实际执行完全不一样。

### IVFFlat (Inverted File Flat)

1. build k-means clustering (计算每个簇的质心 centroid，建立一个倒排表 Inverted File `cluster->vectors`)
2. probe: scan the nearest clusters instead of vectors 
3. flat. 是指区块直接保存原始向量，而不做压缩和乘积量化，避免损失。

```sql
CREATE INDEX ... USING ivfflat (...) WITH (lists = 450)
```

* lists: 将数据划分为多少个聚类 (cluster_nums)。经验值如小表 N/1000, 大表 $sqrt(N)$
* probes: 查询参数，指定每次搜索多少个聚类。显然 `probes/lists` 越大，Recall 越高，性能开销也大。
* 不断插入可能让簇的质心偏移，需要重新聚类。

### HNSW (Hierarchical Navigable Small World Graphs)

* `m` 每个节点维护的邻居连接上限
* `ef_constructction` 建图时寻找邻居的搜索宽度
* `ef_search = 40 LIMIT 10` 搜索过程中维护的节点数，非返回结果数。
* `hnsw.iterative_scan` 当 HNSW 提供的候选被 Filter 耗尽时，继续迭代扫描，直到满足数量要求。

每次插入节点时：
1. 随机分配一个层数 $k$
2. 从 Top 层开始贪心搜索最近邻居，然后向下
    - 选择距离当前节点最近的若干邻居
    - 剔除集中在同一方向的邻居，让图的边覆盖更多方向 (Navigability)
3. 抵达第 $k$ 层后，搜索 `ef_constructction` 个候选邻居集合，最终裁剪为 `m` 个邻居连接。
4. 继续向下，此后每一层都重新建立 `m` 个邻居连接

HNSW 相比于 IVFFlat 优势：当数据集频繁变化时，可以增量修改，不需要定期重新聚类。但当数据
规模特别大时，HNSW 的体积通常更大、累计构建时间也更长。

<img width=30% src="../../attach/img/db-hnsw.webp">

当某个 Key Filter 的 Selectivity 过小时，可以考虑用 Index：
* 直接 B-tree 过滤，然后精确计算向量距离。当 selectivity 大时，每次都计算向量距离的成本高。
* 先进行 HNSW，然后再 Filter 过滤。这种方式在 selectivity 小时，会大量无效搜索。

<补一个图>

```sql
CREATE INDEX idx_popularity
    ON items USING btree(popularity);

CREATE INDEX idx_embedding
    ON items USING hnsw(embedding vector_cosine_ops);
```

### PQ (Product Quantization)


