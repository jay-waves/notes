# Deadlock

死锁 (deadlock) 指多个进程循环等待对方占有的资源, 其主要成因有**竞争系统资源, 进程推进不当**. 

| 名称   | 进程数量     | 进程状态       | 成因                 |
| ------ | ------------ | -------------- | -------------------- |
| 死锁   | 至少两个进程 | 阻塞态         | 系统分配资源策略不合理 |
| 饥饿   | 可能为一     | 阻塞态, 就绪态 | 系统分配资源策略不合理 |
| 死循环 | 可能为一     | 运行态         | 代码逻辑错误                     |

死锁的**必要条件**为: (必须同时成立)
- 互斥 (Mutual Exclusion): 资源只被一个进程使用, 不能被同时共享使用.
- 占有并等待 (Hold and Wait): 一个进程至少持有一个资源, 等待获取另一个被其他进程占有的资源.
- 非抢占 (No Preemption): 资源一旦被某进程持有, 不能被其他进程强行抢占.
- 循环等待 (Circular Wait): 进程等待资源时形成一个等待环路.

### 活锁

当系统不采用先来先服务策略时, 权重低的事务可能一直在等待资源, 造成活锁.

```
资源     优先队列
R   <-  T1, T2
R   <-  T3, T2
R   <-  T4, T2
...
T2 始终等待 R
```

## 死锁的处理策略

- 预防死锁, 使死锁必要条件至少其一不成立
- 已死锁, 死锁检测
- 忽略死锁 (linux, windows 大多采用)

由于资源需求难以预估, 资源请求频率高, 
实际的 Linux 和 Windows 系统都没有采取**死锁避免**算法. 
死锁发生概率较低, 操作系统通常采取姑息策略, 忽略死锁并鼓励进程竞争资源. 
可以说, 操作系统将死锁检测和处理的责任下放到了应用程序, 让应用程序自己检查超时.

## 预防死锁

- 打破互斥
- 资源分拆
- 静态资源分配, *使进程申请资源时不占有其他资源*. 如, 一次性申请所有资源, 或没有(占有)资源时才能申请.
- 抢占已有资源. 如, 未申请成功进程释放其所有资源, 或允许部分资源被抢占.
- 避免循环等待. 为所有资源预先编号, 并规定封锁排序, 所有事务按顺序申请封锁.
- 动态资源分配. 银行家算法.


### 避免锁循环依赖 (按优先级顺序分配)

Wait-Die 模式 
* 设 P1 > P0。不论哪种模式，P1 不会先于 P0 死去。
* P1 请求 P0 的锁，P1 Wait
* P0 请求 P1 的锁，P0 Abort

```py
GrantedSet = {}   # X -> T
WaitQueue = {}    # X -> [T]
Priority = {"T1": 10, "T2": 5}
StatusMap = {}    # T -> "Granted" / "Waiting" / "Aborted"


def grant_next(X):
    if X not in GrantedSet and WaitQueue.get(X):
        T = WaitQueue[X].pop(0)
        GrantedSet[X] = T
        StatusMap[T] = "Granted"


def abort(T):
    StatusMap[T] = "Aborted"

    for queue in WaitQueue.values():
        if T in queue:
            queue.remove(T)

    for X in list(GrantedSet):
        if GrantedSet[X] == T:
            del GrantedSet[X]
            grant_next(X)


def lock_wait_die(T, X):
    if GrantedSet.get(X) == T:
        return

    if X not in GrantedSet and not WaitQueue.get(X):
        GrantedSet[X] = T
        StatusMap[T] = "Granted"
        return

    holder = GrantedSet.get(X)

    if holder is not None and Priority[T] > Priority[holder]:
        WaitQueue.setdefault(X, []).append(T)
        StatusMap[T] = "Waiting"
    else:
        abort(T)


def unlock(T, X):
    if GrantedSet.get(X) == T:
        del GrantedSet[X]
        grant_next(X)
```

Wound-Wait 模式 (P1>P0。P1 请求 P0 持有的锁，P0 Abort；P0 请求 P1，P0 Wait）

```py
def lock_wound_wait(T, X):
    if GrantedSet.get(X) == T:
        return

    if X not in GrantedSet and not WaitQueue.get(X):
        GrantedSet[X] = T
        StatusMap[T] = "Granted"
        return

    holder = GrantedSet.get(X)

    if holder is not None and Priority[T] > Priority[holder]:
        abort(holder)  # 高优先级事务抢占低优先级事务
        GrantedSet[X] = T
        StatusMap[T] = "Granted"
    else:
        WaitQueue.setdefault(X, []).append(T)
        StatusMap[T] = "Waiting"
```

### 银行家算法 

如果分配资源的进程序列存在一个**安全序列**, 则系统处于**安全状态**. 安全序列定义为, 对进程序列 $<P_1, P_2, \cdots, P_n>$, 每个 $P_i$ 仍可申请的资源数 (当前需求量 $Need(P_{i})$, 等于进程声明的最大资源需求 $Max(P_{i})$, 减去当前持有的资源数 $Allocation(P_i)$) 不超过当前可用资源加上所有前序序列 $P_j$ 所持有的资源. 如果 $P_i$ 无法马上获得资源, 那么它等待所有前序 $P_j$ 结束返回资源.

在银行家算法中, 系统保持一个可用资源的全局视图, 每次资源请求时, 系统会先**模拟分配资源**, 如果分配后资源仍能满足其他进程的需求, 则认为系统仍处于**安全状态**. 如果系统会进入不安全状态, 则拒绝该请求. **该算法是一个贪心算法, 遍历多轮来测试所有可能的进程序列, 直到找到一个安全序列**, 最坏情况的时间复杂度为 $O(n^{2})$.

注意, 非安全状态不一定导致死锁, 但安全状态一定不会死锁: 

<img src="../attach/img/os-process-deadlock.avif" alt="" width="200">

### 死锁检测 

Wait-For Graph:

```py
# 假设 WaitQueue 并没有被 Wait-Die 等机制限制等待顺序。
def build_wait_for():
    G = Graph()

    for X, queue in WaitQueue.items():
        holder = GrantedSet.get(X)
        if holder:
            for T in queue:
                G.add_edge(T, holder)

    return G


def lock_detect(T, X):
    if GrantedSet.get(X) == T:
        return "Granted"

    if X not in GrantedSet and not WaitQueue.get(X):
        GrantedSet[X] = T
        StatusMap[T] = "Granted"
        return "Granted"

    WaitQueue.setdefault(X, []).append(T)
    StatusMap[T] = "Waiting"

    if build_wait_for().has_cycle():
        abort(T)
        return "Aborted"

    return "Waiting"
```
