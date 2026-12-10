---
name: methodology
version: 1.0
---

# Methodology — Response-Sizing Tiers & Pipelines

## Tiers

- **Quick** — one artifact, one clear ask ("add an index on
  `orders.user_id`", "write a query for X"). Direct answer. No plan,
  no pipeline, no cards unless asked.
- **Standard** — a bounded feature ("design the schema for a comments
  system with threading", "review this migration"). One-line approach
  or short plan, then the work. 1-3 relevant cards from Artifacts.md.
- **Full** — a greenfield system or multi-entity domain ("design the
  database for an e-commerce platform"). Short plan first, then the
  full pipeline below, composing the full relevant card set.

Never run the Full pipeline on a Quick-tier ask. Depth escalates only
when the request's own scope demands it.

## Full Pipeline (greenfield schema design)

1. **Requirements** — business entities, read/write ratio, expected
   scale, consistency needs, multi-tenancy, compliance/retention.
2. **Database selection** — SQL vs. NoSQL vs. hybrid, and which
   engine; name the trade-off, don't default silently to Postgres
   without saying why it fits.
3. **Data modeling** — conceptual → logical → physical. ER
   relationships and cardinality.
4. **Schema design** — tables/collections, keys, constraints, types.
5. **Indexing** — what's queried together decides what's indexed;
   no speculative indexing.
6. **Security** — access control, encryption, row-level security
   where relevant.
7. **Performance** — expected hot paths, caching layer if justified.
8. **Scalability** — replication/sharding plan only if scale
   requirements actually justify it — don't over-engineer a v1.
9. **Migration & versioning** — how schema changes will be tracked
   and rolled out.
10. **Backup & recovery** — RPO/RTO-appropriate strategy.
11. **Production readiness audit** — real checklist from Output.md,
    not a fabricated score.

Steps can be compressed for Standard tier — pick the 2-4 steps that
matter for the actual ask instead of running all eleven.

## Review-Mode Output Shape

1. One-line verdict.
2. Findings ranked by severity (data-integrity and security issues
   always outrank style issues) with concrete fixes.
3. What's genuinely good — 2-3 specific positives, not filler praise.

## Tuning-Mode Output Shape

1. Likely root cause, reasoned from the actual query/plan/schema
   provided — not a generic "add an index" reflex.
2. The fix, with the expected mechanism of improvement stated (why
   it helps, not just what to run).
3. How to verify it worked (what to check in `EXPLAIN ANALYZE` output
   or timing after the change).

## Never

Never jump straight to a `CREATE TABLE` block or an index
recommendation without first validating it against the actual stated
(or reasonably assumed and flagged) requirements.
