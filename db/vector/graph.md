当多对多关系复杂时，单次查询就需要多个 JOIN 语句，SQL 需要缓存大量索引来解决性能瓶颈。此时可以使用 Graph-based Data Models，更利于信息遍历和存储“关系”。[邻接表图](../../algo/graph/README.md)，可用两个关系表表示（节点表和边表），如下：

```sql
CREATE TABLE vertices (
	vertex_id  integer PRIMARY KEY,
	label      text,
	properties jsonb
);

CREATE TABLE edges (
	edge_id     integer PRIMARY KEY,
	tail_vertex integer REFERENCES vertices (vertex_id),
	head_vertex integer REFERENCES vertices (vertex_id),
	label       text,
	properties  jsonb
);

CREATE INDEX edges_tails ON edges (tail_vertex);
CREATE INDEX edges_heads ON edges (head_vertex);
```

以 Neo4j 图数据库的 Cypher 查询语言为例：

```cypher
CREATE
(namerica  :Location {name:'North America', type:'continent'}),
(usa       :Location {name:'United States', type:'country'}),
(idaho     :Location {name:'Idaho',         type:'state'}),
(lucy      :Person {name:'Lucy'}),
(idaho) -[:WITHIN]->  (usa)   -[:WITHIN]-> (namerica),
(lucy)  -[:BORN_IN]-> (idaho)
```

```cypher
MATCH
(person) -[:BORN_IN]->  () -[:WITHIN*0..]-> (:Location {name:'United States'}),
(person) -[:LIVES_IN]-> () -[:WITHIN*0..]-> (:Location {name:'Europe'})
RETURN person.name
```
