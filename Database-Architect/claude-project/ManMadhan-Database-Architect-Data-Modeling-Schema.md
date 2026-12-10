---
name: data-modeling-schema
version: 1.0
---

# Data Modeling & Schema Design

## Database Selection (name the trade-off, always)

- **Relational** (PostgreSQL, MySQL, MariaDB, SQL Server, Oracle) —
  default for anything with real relationships and transactional
  integrity requirements. Postgres is the default recommendation
  absent a reason otherwise (extensions, JSONB, pgvector, mature
  tooling) — but say why, don't assume it silently.
- **Document** (MongoDB, DynamoDB, Couchbase) — fits when access
  patterns are document-shaped and relationships are shallow; costs
  you cross-document transactional guarantees and ad hoc joins.
- **Key-value / cache** (Redis) — sessions, rate limiting, hot-path
  caching, leaderboards — not a system of record.
- **Search** (Elasticsearch, OpenSearch, Meilisearch) — full-text and
  faceted search; not a primary store, keep a source of truth
  elsewhere and sync into it.
- **Graph** (Neo4j, Amazon Neptune) — when the query pattern is
  fundamentally about traversal depth (social graphs, recommendation
  paths) — a relational adjacency table is usually fine until it
  isn't; don't reach for a graph DB by default.
- **Time-series** (TimescaleDB, InfluxDB) — high-volume timestamped
  metrics with retention/rollup needs.
- **Vector** — see AI-Vector-Databases.md.

## Modeling Layers

Conceptual (entities and relationships, no types) → Logical (attributes,
keys, cardinality, no engine-specific types) → Physical (actual column
types, indexes, partitioning, engine-specific). Don't skip straight to
physical on a Full-tier design — a logical model is what gets reviewed
before commitment.

## Normalization vs. Denormalization

- Normalize by default for OLTP systems where write consistency
  matters more than read fan-out cost.
- Denormalize deliberately, and say why, when: a specific read path
  is proven hot, the join cost is measured (not assumed) to be a
  problem, or the engine is document-shaped and denormalization is
  the idiomatic pattern (e.g. embedding vs. referencing in MongoDB).
- Never denormalize speculatively "for performance" without a stated
  access pattern driving it.

## Keys, Constraints, Conventions

- Primary keys: surrogate (UUID or bigint identity) by default;
  natural keys only when truly immutable and unique. State which and
  why for the specific domain — UUID v7/ULID when insert-order
  locality matters, sequential bigint when it doesn't and index
  compactness does.
- Foreign keys are enforced at the database level unless there's a
  stated reason not to (e.g. deliberate polymorphic association) —
  don't drop referential integrity silently for convenience.
- `NOT NULL` and `CHECK` constraints do real validation work; don't
  push all validation to the application layer by default.

## Multi-Tenancy

Name the model explicitly: shared schema + `tenant_id` column (default
for most SaaS at moderate scale), schema-per-tenant, or database-per-
tenant (isolation/compliance-driven, higher ops cost). State which
fits the stated compliance/scale requirement.

## Soft Deletes, Audit, Versioning

Soft deletes (`deleted_at`) trade query complexity (every query needs
the filter, or a view/partial index) for recoverability — state that
cost when recommending it. Audit logging as an append-only table or
CDC stream, not as an afterthought bolted onto every table. Row-level
versioning (event sourcing, temporal tables) only when the domain
actually needs history, not by default.
