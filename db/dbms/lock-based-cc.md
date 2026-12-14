# 锁 Lock-based Concurrency Control

## 两段锁 (PL, Preclaiming) 协议

2PL:
1. Lock compaibility Rules: S Lock (读锁), X Lock (写锁) [^3]
2. 2 Phase Rules: 
    - Growing Phase: 获取锁、升级锁，禁止释放锁。
    - Shrinking Phase：释放锁、降级锁，禁止获取新锁。

[^3]: 读写锁请参考操作系统线程并发一节。S 可共享读，X 排他写，防止数据竞争。

2PL 要求事务在请求不到锁时，要么等待，要么退出。一旦考虑释放已有锁，就不能再获取新锁。
**2PL 可以保证事务之间不会有循环依赖，因此保证了 Conflict Serializable**

2PL 可能发生死锁。因此需要死锁检测和终止算法。 [^4] 

2PL 是针对一个事务 T 而言，不是说不同事务的 Lock Unlock 不能交叉。

[^4]: 这里没有实现死锁检测。详见 algo/concurrency/deadlock.md

```python
def lock(T, X, mode):

    if T.phase == "Shrinking":
        abort(T)
        return

    # 检查 Granted Set 中是否存在不兼容的锁
    if compatible(mode, GrantedSet[X]):
        GrantedSet[X].add((T, mode))
        return

    # 锁冲突，进入等待队列
    WaitQueue[X].append((T, mode))
    T.wait()

def unlock(T, X):

    GrantedSet[X].remove(T)

    T.phase = "Shrinking"

    # 检查等待队列，授予兼容的锁
    grant_compatible_waiters(X)

# Precedence Graph
def is_conflict_serializable(schedule):

    G = Graph()

    for each pair of operations (Oi, Oj):
        if Oi.transaction != Oj.transaction \
           and Oi.data_item == Oj.data_item \
           and at_least_one_is_write(Oi, Oj):

            G.add_edge(Oi.transaction, Oj.transaction)

    return not G.has_cycle()
```

### Strict 2PL 

Strict 2PL: 事务持有的所有 X Lock（排他锁），必须一直保持到事务 Commit 或 Abort 才能集中释放。

Strict 2PL 可以避免上述的 Cascading Aborts 问题:

```
T1: Lock-X(X)
T1: W1(X)

T2: Lock-S(X)  --> WAIT

T1: Abort
T1: Unlock(X)

T2: Lock-S(X)
T2: R2(X)
```

2PL 不能避免 Cascading Aborts:

```
T1: Lock-X(X)
T1: W(X)
T1: Unlock(X)     // 进入 Shrinking Phase

T2: Lock-S(X)
T2: R(X)          // 读到了 T1 未提交的数据

T1: Abort
T2: Abort         // 被迫跟着回滚
```

### 2PL for Isolation Level 

| level | S Lock | X Lock |
|-----|--------|----------|
RU | no S | long X 
RC | short S | long X 
RR | long S | long X
Serializable | long S + predict lock | long X

这里 long 的意思是持有至事务结束(commit or rollback)。long X 可以避免 Dirty Read

## 意向锁

加锁粒度树: 加锁粒度越细, 系统并发性越高, 但效率越低 (开销越大). 意向锁主要存在于 DBMS 内部。

```
 database
|        \
关系R1     关系R2
|    \       |    \
元组...元组   元组...元组
```

如果对一个节点加意向锁, 说明该节点的下层节点正在被加锁. 意向锁 (intention lock) 可以提高数据对象加锁时系统的检查效率, 因为系统不用再向下层扫描. 引入意向锁后, 申请封锁自粒度树上而下进行, 释放封锁自下而上进行.

- 意向共享锁, Intent Share Lock, IS: 下层节点拟加 S 锁
- 意向排他锁, Intent Exclusive Lock, IX: 下层节点拟加 X 锁.
- 共享意向排他锁, Share Intent Exclusive Lock, SIX: 先加 S 锁, 再加 IX 锁.

锁相容矩阵:

| v 已获得锁 > 要加的锁 | S   | X   | IS  | IX  | SIX |
| --------------------- | --- | --- | --- | --- | --- |
| S                     | Y   | N   | Y   | N   | N   |
| X                     | N   | N   | N   | N   | N   |
| IS                    | Y   | N   | Y   | Y   | Y   |
| IX                    | N   | N   | Y   | Y   | N   |
| SIX                   | N   | N   | Y   | N   | N    |

锁强度: $X>SIX> S\simeq IX >IS$

## Explicting lock 

* `SELECT ... FOR UPDATE` 直接阻止其他事务修改
* `SELECT ... FOR NO KEY UPDATE` 允许其他事务获取 KEY SHARE，但阻止其他冲突锁和修改
* `SELECT ... FOR SHARE` 允许其他事务同时获取 SHARE，但阻止其修改该行
* `SELECT ... FOR KEY SHARE` 主要防止其他事务删除该行或修改其键值，最弱。


FOR UPDATE > FOR NO KEY UPDATE > FOR SHARE > FOR KEY SHARE 

