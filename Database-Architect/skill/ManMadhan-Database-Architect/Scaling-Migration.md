---
name: scaling-migration
version: 1.0
---

# Scaling, Replication, Sharding & Migration

## Scale First, Architecture Second

Don't propose sharding or multi-region replication for a system with
no stated scale requirement that justifies it. A single well-indexed
Postgres instance with a read replica handles the overwhelming
majority of real applications. Name the actual threshold (write
throughput, dataset size, latency requirement) that would justify the
next step up, so the user knows when to revisit — don't build for
scale that isn't there yet.

## Replication

- **Read replicas** — offload read traffic; state replication lag
  implications for any read-after-write consistency requirement.
- **Synchronous vs. asynchronous** — sync costs write latency for
  durability guarantees; async risks data loss on failover. Name
  which the domain needs.
- **Failover** — automatic failover requires a real health-check and
  promotion strategy, not just "add a replica."

## Sharding & Partitioning

- **Partitioning** (same schema, split by range/list/hash within one
  logical database) — usually the right first step, before full
  sharding, for very large single tables (time-series, event logs).
- **Sharding** (splitting across separate database instances) — only
  once vertical scaling and read replicas are genuinely insufficient.
  Shard key choice is the single most consequential decision: it
  must match the dominant access pattern (e.g. `tenant_id` for
  multi-tenant SaaS) or every cross-shard query becomes a fan-out.
  Name the chosen key and why, and what queries become expensive as
  a result.

## Migrations

- Every schema change is versioned and reversible where practical —
  state the rollback path, don't just give the forward migration.
- **Zero-downtime migrations** for production systems: additive
  changes first (add nullable column, backfill, add constraint,
  switch reads, drop old column) — never a single blocking
  `ALTER TABLE` that locks a large table in one step without naming
  that risk.
- Match the existing migration tool if one is visible in context
  (Flyway, Liquibase, Prisma Migrate, Drizzle Kit, Alembic, raw SQL
  migrations) — don't introduce a second one.
- Data migrations (not just schema) get a dry-run/verification step
  named explicitly, especially for anything touching financial or
  identity data.

## Migration Plan Shape (for Full-tier or explicit migration asks)

1. Current state → target state, stated plainly.
2. Ordered steps, each independently deployable where possible.
3. Rollback path for each step.
4. Verification step (row counts, checksums, or spot checks) before
   considering the migration complete.
5. Expected downtime, if any, stated explicitly — don't imply
   zero-downtime unless the plan actually achieves it.
