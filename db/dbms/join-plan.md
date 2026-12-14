
| Engines | equi-join | Sort-merge join when | NLJ when
------|-----------|----------------|-------------
PostgreSQL | In-Ram (or Grace) hash join | sorted order | tiny inner; non-equi;
DuckDB | Hash join | Rnage / inequi variants | arbitrary predicates
SQLite | NLJ | Never | 

符号:
- R, S: relations
- [R], [S], N: pages of relations
- |R|, |S|, p: tuples of relations
- B: available RAM buffer pages
- 1 I/O: one page read OR write

适用场景：
* NLJ: Outer 小，Inner 没有索引
* INLJ: Outer 小，Inenr 有索引
* Hash Join: 大表之间 Equi-Join 
* SMJ: 大表 Join 或输入已经有序

计算 IO Cost 时，最后结果输出 IO 通常不计入。

## 1. Nested Loop Join (NLJ)

## 2. Chunk Nested Loop Join (CNLJ)

## 3. Indexed Nested Loop Join (INLJ)

let $\sigma$ = fraction selected, $t$ = index traversal cost.

* Full scan: N
* Clusted Index: $t + \sigma N$
* Unclusted Index: $t + \sigma p N$


## 4. Sort-Merge Join (SMJ)

### External Sort-merge

Pass0 runs generation:

$$runs_R=\left\lceil\frac{[R]}{B}\right\rceil$$

$$cost = 2[R]$$

Pass1,2...,n merge pass:

每次最多合并 B-1 个 runs，留一个 buffer page 给输出 (不可能每个record都写磁盘)

$$Pass_R=\left\lceil\log_{B-1}
\left\lceil\frac{[R]}{B}\right\rceil\right\rceil$$

$$Sort(R)=2[R](1+Pass_R),\quad Sort(S)=2[S](1+Pass_S)$$

Merge Join: $[R]+[S]$ 

最后总的代价为：

$$SMJ=Sort(R)+Sort(S)+[R]+[S]$$

注意，最后的第 n 轮 Merge 可以和 Merge Join 直接合并 (*fuse*)，不需要再写磁盘，可以额外节省 2([R]+[S])。

### Join

$C = sort([R]) + sort([S]) + [R] + [S]$

two pass sorts: 5([R]+[S]). dpulicates: k_i cannot fit RAM, join may take O([R][S])

## 5. Hash Join (only equi-join)

### In-memory Hash join

* Build: small R. 构建哈希表存储在 RAM 中。
* Probe: stream S. 依次匹配哈希表，得到 pair

[R] < B - 2 (one for input, one for output page)

Cost = [R] + [S] 

### External Hashing

### Grace hashing join

两次哈希： partition --> build/probe

R+S --h1--> Disk pairs (R_i,S_i) --h2--> build: R_i; peobe: S_i.

[R] < (B-1)(B-2)

Cost = 2([R]+[S]) for partition + ([R]+[S]) for build/probe

对比 Hash 和 Sort-merge 方案：
* join-key order --> hash table
* sort each inputs --> build smaller side
* skew: dupcliated groups may rescan --> overfloe; same-key skew cannot rehash away.

### Radix hhasing join


