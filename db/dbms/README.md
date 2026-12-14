
# algorithm for ops

* equi-JOIN: [hash join](./join-plan.md)
* JOIN with sorted input/output: [merge join](./join-plan.md)
* non-equi JOIN: [nested loop join](./join-plan.md) 
* GROUP BY, DISTINCT:  hash aggregation
* ORDER BY: radix/quicksort on normalised keys.  external merge sort if larger than RAM
* LIMIT k: top-k heap sort
* Windows functions: external sort and materilized

# psql 

以 psql 的查询优化为例。`EXPLAIN (ANALYZE, BUFFERS)` 核心有四类信息：
* cost 估算执行成本
* rows 估算结果行数
* actual time / rows / loops 实际执行成本
* buffers 数据页如何访问. shread hit /read / dirtied / written

```
Seq Scan on student
(cost=0.00..180.00 rows=3000 width=40)                  --> 预计成本，预计行数，每行平局大小 (B)
(actual time=0.020..1.500 rows=3200 loops=1)            --> 单轮执行时间 ms, 单轮行数。总数需要 x loops
Filter: (age > 20)
Rows Removed by Filter: 6800
Buffers: shared hit=20 read=80                          --> 总读取 = 缓存数据页 hit + 磁盘读取 read
Planning Time: 0.200 ms
Execution Time: 1.800 ms


SET track_io_timing = ON;

    I/O Timings:
    shared read=10.5
    shared write=2.0
```
