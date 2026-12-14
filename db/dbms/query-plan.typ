
#let dataframe(header, ..cells) = {
  table(
    columns: header.children.len(),
    inset: (x: 6pt, y: 2pt),
    stroke: 0.3pt + luma(80%),
    fill: none,
    header,
    ..cells,
  )
}
#let TODO = none

#TODO

#let select = math.limits(sym.sigma)
#let project = math.limits(sym.pi) // inline: false
#let join = math.limits(sym.bowtie.big) // inline: false

#let rf = math.op("RF")
#let ndv = math.op("NDV")

SQL Query Execution Plan Gen:

```
SQL Logical Plan Trees --> Logical Rewrites --> Candidate Physical Plans

    --> Cardinality & Cost Estimation --> Plan Search --> Lowest Cost Plan
```

= Logical rewrites

逻辑层优化: (Compile-time)
- Predicate Pushdown (谓词下推): 尽可能早过滤数据
- Projection Pushdown (投影下推): 尽可能早过滤列 [^1]
- Join Reorder (连接重排)
- Query Block (子查询优化):
  - 无关子查询: 提前优化
  - 相关子查询 (引用外层数据): 

[^1]: 注意 SQL 使用  Bag (多重集) 而不是 Set (集合)，不会自动元素去重，除非明确用 `SELECT DISTINCT`

物理层优化: (Runtime) 考虑实际执行成本、磁盘 IO、内存
- JOIN 算法 (NLJ, HJ, SMJ)
- Pipeline 问题: 数据能否流式执行不必阻塞 
  - Sort 必须看到完整数据 (典型阻塞操作)
  - Hash Join 至少需要先完成 Build (Probe 无需阻塞)
  - Materialize 将某些中间结果存储起来，供多次读取

== Relation Algebra Equivalences 

Selections:
- Cascade: $select_(c_1 and dots.c and c_n)(R) equiv select_(c_1)(dots.c (select_(c_n)(R)) dots.c) $
- Commute: $select_(c_1)(select_(c_2)(R)) equiv select_(c_2)(select_(c_1)(R)) $

Projections:
- Casscade: $project_(a_1)(R) equiv project_(a_1)(dots.c (project_(a_1, dots.c, a_(n-1))(R)) dots.c) $

Cartesian product: 
- Associative: $R times (S times T) equiv (R times S) times T $
- Commute: $R times S equiv S times R $

Inner Join:(仅限内连接，外连接的约束更严格)
- Associative: $R join S =S join R$
- Commute: $(R join S)join T = R join (S join T)$

= System-R Optimizer 

比较经典的优化器是 *System R [Selinger, 1978]*:
+ Selectivity & Cardinality Estimation: 假设每个值分布平均，近似有： $rf("age" = 20)=1/ndv("age")$
+ Acess Path Selection: table scan / index scan / index + row lookup
+ Join ordering: Dynmaic programming + Left-deep-join tree + Interesting Ordering
+ Interesting Ordering

== Selinger Selectivity estimation

- $R$ relation 
- $N$ rows
- $P$ pages
- $ndv(R.a)$ cardinality of R.a (基数, number of distinct values)
- $rf(p)$ selectivity of condition $p$ (reduction factor)

$ abs(sigma_p(R)) = abs(R) rf(p), quad
  abs(R join_p S) = abs(R) abs(S) rf(p). $

selectivity estimation:
- Equiality Predicate `WHERE age = 20` : RF = 1/NDV (假设是均匀分布)
- AND Predicate: RF = RF1 \* RF2
- OR Predicate: RF = 1 - (1-RF1)(1-RF2)

== Selinger Dynamic programming

不枚举所有可能的执行计划。
+ 逐个表构建最佳方案
+ 同时考虑 Ordering 影响
+ 每次只考虑 Left-Deep Join Tree (可以优化为 bushy tree)

LDJT 形如:

```
       JOIN
      /    \
    JOIN    C
   /    \
  A      B
```

SystemR 不支持 Bushy tree:

```
       JOIN
      /    \
    JOIN    JOIN
   /    \    /  \
  A      C  B   D
```

Dynamic Programming: 
+ 计算 A,B,C,D 每个表的最佳 Access Path Cost. 如 Table scae, Index scan
+ 然后计算所有两两组合 (2 Relations) 
  + $A join B,quad A join C,quad A join D,quad dots$
  + 对于每个 $A join B$，还有考虑 Outer/Inner 选择、Join Algorithm、以及 Access Path 影响
  + 所有两两组合都存储起来 (DP 的重叠子问题)
+ 考虑所有左深子树的 3 Relatiosn 情况 
  + $(A join B) join C,(A join C) join B, dots$  这里所有 $(A join B)$ 都是复用的结构。
  + $"Cost"(A,B,C) = "Best"(A,B)+"Cost"((A join B) join C),...$

这里选择 Left-Deep Tree 的原因：
- 削减搜索空间 (有所牺牲)
- 更容易流水线执行
- 对于 JNLJ 而言，将新加入的 Relation 作为 Inner，利用 Index 来加速。

枚举所有 JOIN 的复杂度为 $O(n!)$, 而 DP复杂度约为 $O(n 2^n)$。

= Statistics

不属于 System R，但也常用于 Selectivity Estimation

PostgreSQL `pg_stats`:
- `null_frac`
- `n_distinct` 不同的非 NULL 值基数。NDV
- `most_common_vals, most_common_freqs` MCV 
- `histogram_bounds`
- `correlation`

命中 MCV 时直接使用其频率，否则将剩余质量平均分给其他值：

RF(a = x) $approx$ (1 - null_frac - $sum$ mcv_freq) / (NDV(a) - mcv_nums)

对于 Join RF，准确值为：其中 $n_R (v)$ 是 R 中出现 $n$ 的频数, $p_R (v)$ 是频率：

$ |R join S| = sum_v n_R (v) n_S (v) = |R| |S| sum_v p_R (v) p_S (v) $

$ rf (R join S) = sum_v p_R (v) p_S (v) $

但是已知 NDV 时，会用：其中 R 和 S 共有 $K$ 个共享的 JOIN 键，并假设 JOIN Key 接近均匀分布。

$ rf(R join S) = sum_v 1/ndv(R) 1/ndv(S) = K / (ndv(R) ndv(S)) $

如果 $K$ 完全被 R 或 S 包含，那么有： $ K = min(ndv(R),ndv(S)) $

如果 JOIN Key 是 R 的主键 R.id，那么 NDV(R.id) = |R|, 那么有： $ rf(R join S) = sum_v p_R (v) p_S (v) = 1/(|R|) sum_v p_S(v) = 1/(|R|) $

== Correlation

如果 JOIN 一侧有 WHERE: 假设 $rf("where")$

```sql
SELECT *
FROM R JOIN S ON R.key = S.key
WHERE R.status = 'active';
```

用 WHERE 优先谓词下推过滤后，需要考虑 WHERE 条件和 JOIN Key 是否独立，是否影响 Key 的分布。

又比如*同表依赖*，可以用：
- dependency: 直接记录列之间依赖关系
- mcv: 统计 (city, country) 的联合频率 MCV
- nddistinct: 估算 (city, country) 的联合基数 NDV

```sql
CREATE STATISTICS name (dependencies, mcv, ndistinct)
  ON city, country
  FROM address 
```

*误差传播*: 当数据存在跨表依赖时，Selectivity 可能将同一条件折减多次行数。核心仍是*独立性假设失效*

== Min-max statics (range predicate)

提前知晓某属性的值域范围 `Min(age) = 0, Max(age) = 100`

查询 `WHERE age BETWEEN 20 ADN 30` ，得到 RF = (30-20)/(100-0)

== Histograms 

将值域分桶
- Equi-width Histogram: 每个桶的数值范围相同
- Equi-depth Histogram: 每个桶的记录数量大致相同

== Sampling 

不扫描整个表，随机抽取一部分记录，来估计总体选择率。

== Sketches 

使用类似 #link("../../algo/hash-based/hyperloglog.md")[HyperLogLog] 或 CMS 来大致估算数据特征。

HyyperLogLog 用于统计基数 (NDV)

CMS( Count-Min Sketch) 用于估算某个值出现的概率。

Quantil Sketch 用于估算数据的分位数
