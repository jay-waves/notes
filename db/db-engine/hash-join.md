
| Engines | equi-join | Sort-merge join when | NLJ when
------|-----------|----------------|-------------
PostgreSQL | In-Ram (or Grace) hash join | sorted order | tiny inner; non-equi;
DuckDB | Hash join | Rnage / inequi variants | arbitrary predicates
SQLite | NLJ | Never | 

## 1. Nested Loop Join

## 2. Chunk Nested Loop Join

## 3. Indexed Nested Loop Join


## 4. Sort-Merge Join

### External Sort-merge


## 5. External Hashing Join

### External Hashing

### Grace hashing join

### Radix hhasing join
