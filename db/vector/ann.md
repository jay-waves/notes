
pgvectors operators:
* `<->, l2, euclid` 空间距离 (L2)
* `<=>, cosine` 方向差异 (1-cosine)
* `<#>, dot, IP` 内积的相反数 (Negative Inner Product)

## Recall@K 

1. 精确扫描返回 $K$ 条准确结果 (Ground Truth)
2. 算法搜索返回 $TopK$ 条结果

定义召回率 

$$Recall@K = \frac{K\cap TopK}{K}$$

## ANN 

近似最近邻搜索算法 (Approximate Nearest Neighbor, ANN)

### IVVFlat

1. build k-means clustering 
2. probe: scan the nearest clusters instead of vectors

### HNSW

