
## MVCC

Multi-version Concurrency Control == snapshot isolation (SI)

* pessimistic: 2nd writer waits, then aborts if the 1st commits (PostgreSQL, Oracle)
* optimistic: 2nd writer aborts at once. (DuckDB)

## SSI (for Write skew)

## 分布式锁

