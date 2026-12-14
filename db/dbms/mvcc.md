
MVCC 和 RW Lock 都能保证数据一致性，但是 W Lock 会阻止所有 R Lock，但是 MVCC 中读不用等写。
但是 MVCC 仍然需要 写锁，并且不能保证在大量存在 WW 时性能比 RW Lock 快 (因为存在 Lost updates 可能要回滚)。
**MVCC 假设读写并发总是小于读读并发，并且写写冲突不会过度集中在少数数据上**

# MVCC

Multi-version Concurrency Control $\approx$ snapshot isolation (SI)

* pessimistic: 2nd writer waits, then aborts if the 1st commits (PostgreSQL, Oracle)
* optimistic: 2nd writer aborts at once. (DuckDB)

psql: 
* xmin  创建该版本的事务 ID
* xmax  删除或更新该版本的事务 ID
* cmin  创建该版本的命令 ID
* cmax  删除或更新该版本的事务 ID
* xip[] 创建快照时，仍在执行的事务 ID 列表 

<img width=70% src="../../attach/img/db-psql-mvcc.webp">

## Timestamp Ordering 

每个事务分配一个时间戳 TS(T), 每个记录 X 维护两个时间戳 RTS(X), WTS(X)
* 读取时，检查 TS(T) < WTS(X)
* 写入时，检查 TS(T) < max(RTS(X), WTS(X))

## Multi-version Timestamp Ordering (MVTO)

每次写入立即产生新版本，同时保留旧版本。即 X0, X1, X2, ...
* 读取时，检查 $WTS(X_i) \leq TS(T)$ 。旧事务可以读取旧版本，无需等待新事务写入
* 写入时，创建新版本，并且检查时间戳顺序、检查 Lost updates 顺序。

psql RC: 每个 SQL 新建一个 Snapshot 。允许 Non-repeatable Read, 并发更新同一行时需要 Lock。

psql RR: 整个Transaction 使用同一个 Snapshot (Snapshot Isolation)。所有 SELECT 都看到同一个副本，
因此防止了 Lost Update 和 Phantom Read , 但是并发更新仍然需要 Lock。允许 Write Skew 

## SSI (for Write skew)

SSI 不仅检查 WW Conflict，还通过谓词锁 (Predicate Lock, Range Lock) 追踪 Read-Write Conflict

谓词锁一般不阻塞，只是用于后续 RW Conflicts 检查。
* T1: R1(x,y) -> W1(x)
* T2: R2(x,y) -> W2(y)
* RW conflicts: T1->T2, T2->T1 (conflicted)

## OCC ( Optimistic Concurrency Control)

假设事务之间很少冲突。先执行，不着急加锁。Commit 时才检查 WW 冲突，并回滚。



## 分布式锁
