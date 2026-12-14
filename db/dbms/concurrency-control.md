
## Concurrency Control

**并发控制保证事务的隔离性和一致性**. 数据库中, 并发控制通过三种手段实现: 
* [锁 (Locked-based)](./lock-based-cc.md)
* 时间戳
* [快照隔离 (Snap isolation, MVCC)](./mvcc.md)

### 事务并发异常 (Concurrency Anomaly)

设 $A$ 代表 Abort，$C$ 代表 Commit。$R1$ 代表事务 $1$ 读取（默认是同一行)

SQL-92:
1. **Dirty writes**: W1->W2->A1->A2 覆盖未提交写入 (可能 A2 回滚失败)
2. **Dirty reads**: W1->R2->A1 读取未提交数据
3. **Non-repeatable reads**: R1->W2->C2->R1 两次读取结果不一致
4. **phantom read (幻读)**: R1(P)->W2(insert into P)->C2->R1(P). 同一事务，两次查询相同的*范围*， 
    结果集的数量发生变化。需要用 Range Lock 或 Predicat Locking (谓词锁).

[Berenson, 1995]:
1. Lost Update R1->R2->W1->C1->W2->C2 后一次写入覆盖前一次写入。
2. Write skew: R1(x,y)->R2(x,y)->W1(x)->W2(y)->C1->C2. Same snapshot, disjoint writes, joint constraint violated.
3. Read skew: R1(x)->W2(x)->W2(y)->C2->R1(y). One reader sees related items from different snapshots.

### 隔离级别 (Isolation Level)

事务的隔离级别: [^1]
1. 可串行化: 理想情况, 事务的任意并发执行结果等价于串行执行结果.
2. 可重复读: 只允许读取已提交的数据. 并且, 在同一个事务读取同一项数据期间, 其他事务不允许更新该数据项.
3. 已提交读: 只允许读取已提交的数据. 但同一事务读取同一项数据期间, 其他事务允许更改该数据项并提交.
4. 未提交读: 允许读取其他事务未提交的数据, 但不能写入其未提交数据. 由于其他事务随后可能回滚, 因此存在*读脏数据*. 是最低隔离性要求.

[^1]: 这部分可以参考并发安全、发生序、进程并发等章节。

按 SQL-92 的定义（不同数据库可能有出入):

| | RU (Read uncommitted) | RC (Read Commited) | Repeatable Read (RR) | Serializable
-----|----|-------------|--------------|--------------
Dirty write | N | N | N | N
Dirty read | Y | N | N | N
Non-repeatable read | Y | Y | N | N
Phantom Read | Y | Y | Y | N 
Lost Update [^5] | Y | Y  | N | N

[^5]: Lost updates 不在 SQL-92 定义中，属于后来加上的。这里按 PostgreSQL 的支持来写。

数据库事务的任何隔离级别都不允许 Dirty Write，即必须满足 W1->C1->W2 的写入提交顺序。
如果存在 Dirty Write，数据库事务就不具备 Recoverability.

### 实现

常见数据库：默认都禁止 Dirty Write 和 Dirty Read 
- PostgreSQL 默认 RC 级别，无 RU 级别。
    - psql RC 级别，MVCC + Snapshot
    - psql RR 级别，MVCC + Snapshot Isolation (SI)
    - psql Serializable 级别，MVCC + SSI 冲突检测 (检测读写依赖)
- InnoDB 默认 RR ，用 MVCC + Locking 实现
- DuckDB 默认用 SI ，用 MVCC + OCC 实现。OCC 让执行尽可能并发，写入发生冲突时回滚，避免 Dirty Write。
    但不保证 Write skew，也就是并非 serializable

Psql RR 级别比 SQL92 定义更强，防御 Phantom 和 Lost updates.

PostgreSQL SSI 模式通过 Write-Write Conflict 检测 Lost Update, 通过 Write-Read Conflict 
检测 Write Skew.

详见 ./mvcc.md

## TX Schedules

```
      +- Serializable -------------------------------------------+     
      |                                                          |     
      |     +- View Serializable --------------------------+     |    
      |     |                                              |     |   
      |     |     +- Conflict Serializable ----------+     |     |     
      |     |     |                                  |     |     |     
  +---+-----+-----+---------------------------+      |     |     |     
  :   |     |     |       +------------+      :      |     |     |     
  :   |     |     |       | Serial     |      :      |     |     |     
  :   |     |     |       |            |      :      |     |     |     
  :   |     |     |       +------------+      :      |     |     |     
  :   |     |     +---------------------------+------+     |     |     
  :   |     |                                 :            |     |     
  :   |     +---------------------------------+------------+     |     
  :   |                                       :                  |     
  :   +---------------------------------------+------------------+     
  : Cascadeless                               :                        
  +-------------------------------------------+                        
```

### Serial Schedule

ont transaction at a time. (完全串行调度，不交错执行)

### Serializable Schedule

S is serializable if S is equivalent to any serial schedule.

#### View Serializable Schedule

属于 Serializable 但是不属于 View Serializable (不存在等价的完全串行调度): [^2]

[^2]: COW book 的 Serializable 定义是比较松的，读数不一样但是最终数据状态一样，也被认为是 Serializable。

```
T1: R1(X), W1(Y=1)
T2: R2(Y), W2(X=2)
```

属于 View Serializable，但是不属于 Conlict Serilizable: 最终写入者都是 W1，与串行调度 T2->T1 等价。
但是由于同时存在 T1->T2 写写依赖，所以 Dependency Graph 存在环，不是 Conflict Serializable
```
T1: W1(X=1) -------- W1(X=3)
T2:       W2(X=2)

Schedule:
W1(X=1), W2(X=2), W1(X=3)
```

#### Conflict Serializable Schedule

S is conflict serializable if: 
    Every pair of conflicting actions in S and some serial schedule is ordered the same way

Conflict serializable 的优势是有一种简单的判定算法：Dependency Graph.
另一种方法是使用 [2PL](./lock-based-cc.md) ，可以保证 Conflict Serializable，不过不保证 Recoverable。
使用 Strict 2PL 来保证 Recoverable 和 Cascadeless。

RW, WW, WR 定义一条冲突边 T1->T2, 然后检查 #TODO

### Recovery Schedule

对于数据 X，如果有顺序 W1->R2, 那么 Recoverable 必须有 C1->C2. 即 W1->R2->C1->C2

### Cascadeless Schedule

Cascadeless 必须有 W1->C1->R2. 可知: $$Cascadelss \subsetneq Recoverable$$

```
T1: W(X)
T2: R(X), W(Y)
T3: R(X)
```

如果 T1 撤销，造成 T2 撤销，进而造成 T3 撤销。

