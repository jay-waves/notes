

RCU, Read-Copy Update (Paul McKenney, 2001). 用于**读非常频繁, 写相对少**的场景, 支持无锁的并发读取.

RCU 数据结构, 在 *读 (Read)* 时实际不需要加锁; 写时, 先 *复制 (Copy)* 一份副本, 修改副本而不修改正在被读取的对象; 修改彻底完成后, 再用指针替换的方式原子地 *更新 (Update)* 数据. 老版本数据, 在所有读引用计数清空后, 被释放.

对于老版本数据, 当所有在写时已经开始的读操作皆结束, 就释放. 这段过程被称为 *宽限期 (Grace Period)*. 在内核中,宽限期的追踪原理是: 每个 CPU 都经历过一次上下文切换, 就认为读临界区结束; 在用户态 RCU 中, 可能需要为每个线程维护计数 + 内存屏障.

```c
// 读
rcu_read_lock();
p = rcu_dereference(global_ptr);
...
rcu_read_unlock();

// 写
p = kmalloc(...);
...
rcu_assign_pointer(global_ptr, p); // 交换新指针
synchronize_rcu();                 // 等待所有读完成
kfree(old_p);                      // 安全释放

// 写, 另一种异步方式
call_rcu(&old_p->rcu_head, free_func);
```
