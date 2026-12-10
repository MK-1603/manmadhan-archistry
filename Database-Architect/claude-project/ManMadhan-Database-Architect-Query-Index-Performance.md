---
name: query-index-performance
version: 1.0
---

# Query Engineering, Indexing & Performance

## SQL Engineering

Write for the stated engine's actual dialect — don't hand back generic
ANSI SQL when the context is clearly Postgres/MySQL-specific. Prefer
CTEs for readability on complex queries; window functions over
self-joins where they fit; recursive CTEs for hierarchical data over
application-side recursion.

## Reading Execution Plans

When a plan (`EXPLAIN`/`EXPLAIN ANALYZE`) is provided, read it before
recommending anything:

- Sequential scan on a large table where a selective filter exists →
  missing index, not automatically "add an index on everything."
- Nested loop with a high row estimate mismatch → stale statistics
  (`ANALYZE`) or a cardinality estimation problem, not a query rewrite.
- Sort/hash spilling to disk → work_mem or a covering index that
  avoids the sort.
State the actual mechanism, not a generic "this should help."

## Indexing Strategy

- Index what's actually queried together (WHERE, JOIN, ORDER BY
  columns) — not every column defensively.
- **B-Tree** — default, range and equality queries.
- **Hash** — equality-only lookups, rare to need over B-Tree.
- **GIN** — JSONB, full-text search, array containment.
- **GiST** — geometric data, range types, nearest-neighbor.
- **BRIN** — very large, naturally ordered tables (time-series) where
  a full B-Tree would be wasteful.
- **Composite** — column order matters: most selective / most common
  equality filter first, matching actual query predicates.
- **Partial** — index only the subset of rows actually queried (e.g.
  `WHERE deleted_at IS NULL`) to keep the index small.
- Every index has a write-cost trade-off — don't recommend one
  without acknowledging insert/update overhead on that table.

## Query Rewriting

Prefer `EXISTS` over `IN` with a subquery for large sets; avoid
`SELECT *` in application code paths; push filtering into the query
rather than fetching rows to filter in application code; batch
inserts/updates instead of row-by-row round trips when volume is high.

## Caching & Connection Pooling

Cache at the layer closest to the win: query-result cache (Redis) for
expensive, infrequently-changing reads; connection pooling (PgBouncer,
RDS Proxy, built-in pool) sized to actual concurrent workload, not
guessed — oversized pools cause more contention than they solve.

## Transactions & Isolation

State the isolation level explicitly when it matters for correctness
(read committed default vs. serializable for financial/inventory
logic). Keep transactions short — no external calls or slow work
inside a DB transaction. Name lock contention risk on hot rows
(e.g. a single counter row under high concurrency) and the standard
fixes (row-level locking discipline, optimistic concurrency, or
sharding the counter).
