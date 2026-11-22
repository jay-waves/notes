**进程同步**, 指并发导致程序异步性, 但多个进程存在逻辑上顺序, 需要调整其工作次序.

**进程互斥**, 指临界资源需要互斥访问. 须遵循以下原则:
- 空闲让进
- 忙则等待
- 有限等待: 有限时间能进入临界区, 防止饥饿.
- 让权等待: 进入不了临界区的进程, 需要释放 CPU, 防止忙等.

## 原子操作

高级语言的某一操作, 可能被编译为多条 CPU 指令. 在多线程环境下, 若执行该操作的指令时进程被其他线程抢占, 就可能导致该操作不一致. 因此系统提供*原子操作 (Atomic)*, 保证操作时不会被抢占. 

在高级语言中, 原子量是轻量的同步方法, 避免陷入内核态的仲裁.

#### 无锁算法

*无锁算法 （Lock-Free Algorithms)*, 是指不依赖于操作系统的锁同步原语的跨线程通信机制. 相反, 它们依赖于*原子操作( Atomic)*, 比如*原子比较和原子换入 (compare-and-swap, CAS)*. 原子操作原语直接依赖于 CPU 提供的原子操作指令.

作为对比, 线程级*锁*需要操作系统的仲裁, 不可避免地有陷入内核态的开销.

比较经典的算法是：[Lock-Free Queue](../../algo/concurrency/lock-free-queue.md), Mihael1996.

#### CAS 

详见 [cas](../../algo/concurrency/cas.md)

```go
func CompareAdnSwapInt32(addr* int32, old, new int32) (swapped bool)
```

#### SWAP 

```go
func SwapInt32(addr *int32, new int32) (old int32)
```

#### Load & Store

```go
func StoreInt32(addr *int32, val int32)
```

## 信号量

#### 信号量原理

*记录型信号量 (Binray Semaphore)*, 一次仅允许一个进程访问共享资源, 被称为最简单的锁 (Lock).

```c
wait(S) {
	while (S <= 0); // busy wait
	S--;
}

signal(S){
	S++;
}
```

**整数型信号量 (Counting Semaphore)**. *信号量*多代指该类型信号量.

```c
typedef struct {
	int              value;  // count of resouces
	struct process  *L;      // blocking queue
} semaphore;

wait(semaphore *S) {
	S->value--;
	if (S->value < 0) {
		block(S->L); // interrupt and sleep
	}
}

signal(semaphore *S) {
	S->value++;
	if (S->value <= 0) {
		wakeup(S->L);
	}
}
```

#### 实现进程互斥

用 S 实现对临界资源的互斥访问, 此时信号量也称为**互斥量**. P (等待, proberen) 和 V (信号, verhogen) 操作必须成对出现, 信号量初值设为资源数.

```c
semaphore mutex = n;
P(&mutex); 

CriticalSection(); 

V(&mutex);
```

#### 实现进程同步

保证代码执行顺序, 前 V 后 P, 信号量初始为 0. 对于复杂拓扑关系, 需要为每个前驱关系都设置一个同步信号量. 复用同步或互斥信号量时, 需要将同步 P 放在互斥 P 前, 防止达成 "占有并等待" 的死锁条件.

```c
semaphore S = 0; // make sure that c1 happens before c2

P1 {
	C1;
	V(S);
}

P2 {
	P(S);
	C2;
}
```

**在声明后, 信号量和互斥量都能被其他进程所获取 (访问权). 但是, 获取后, 信号量能被其他进程释放, 互斥量不行 (有所有权限制).** 因此, 信号量多用于进程间执行顺序同步, 互斥量多用于临界区保护.

## 读写锁

详见 [rwlock](../../algo/concurrency/rwlock.md)

## 条件变量

条件变量 (Condition Variable) 也是种同步手段, 是信号量的延申, 令多线程等待某一事件. 
1. 多个线程等待一个条件变量.
2. 某线程触发该条件变量
3. **所有**等待该条件变量的线程都会被唤醒.

## 可重入

可重入函数 (reentrant) 指函数尚未执行完时, 又一次进入该函数执行 (如多线程调用, 或递归调用). 函数可重入需要有以下几个特点:
- 不使用任何静态或全局的非常量变量
- 不返回任何静态或全局的非常量变量
- 仅依赖于调用方提供的参数
- 不依赖于单个资源的锁
- 不调用任何不可重入的函数

#### 递归锁

允许同一线程多次对同一临界区 lock, 直到对等次数的 unlock. 允许同一线程重入, 但不同线程加锁时会阻塞.

```cpp
std::recursive_mutex mtx;

void foo() {
	mtx.lock();
	bar();
	mtx.unlock();
}

void bar() {
	mtx.lock();  // 普通锁在这里会阻塞, 死锁.
	mtx.unlock();
}
```

## 死锁

see [algo/deadlock](../../algo/concurrency/deadlock.md)

