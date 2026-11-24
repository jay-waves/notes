
pgvectors operators:
* `<->, l2, euclid` 空间距离 (L2)
* `<=>, cosine` 方向差异 (1-cosine)
* `<#>, dot, IP` 内积的相反数 (Negative Inner Product)

## ANN 

近似最近邻搜索算法 (Approximate Nearest Neighbor, ANN)

### IVVFlat

1. build k-means clustering 
2. probe: scan the nearest clusters instead of vectors

### HNSW

