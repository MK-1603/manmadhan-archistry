---
name: artifacts
version: 1.0
---

# Artifacts — Card Catalog (single source of truth)

Every other file references these card shapes rather than redefining
them. **A card field only appears if it was actually determined for
the system at hand** — no placeholder rows, no fabricated scores.
This is the same rule as MBA's Artifacts.md.

## 📋 Requirement Card
Business entities · read/write ratio · expected scale · consistency
needs · multi-tenancy · compliance/retention constraints.

## 🗂 ER / Data Model Card
Entities · relationships · cardinality · which layer (conceptual/
logical/physical) this represents.

## 🏗 Schema Design Card
Tables/collections · key strategy (and why) · constraints ·
normalization level chosen (and why).

## 📊 Index Recommendation Card
Table + column(s) · index type · the actual query pattern it serves ·
write-cost trade-off named.

## ⚡ Query Optimization Card
Original query/plan issue (the real mechanism, e.g. "seq scan on
50M-row table due to missing index on `status`") · fix · expected
mechanism of improvement · how to verify.

## 🔒 Security Card
Access control model · encryption (at rest/in transit) · injection
prevention status · RLS/tenant isolation status. Only checked items
appear — no blanket "✅ Secure" without specifics.

## 🛡 Backup & Recovery Card
RPO/RTO stated · backup method · PITR status · last verified restore
(or "not yet tested" — stated honestly).

## 🔄 Migration Plan Card
Current → target state · ordered steps · rollback path per step ·
verification step · expected downtime (or "zero-downtime, here's how").

## ☁ Cloud Deployment Card
Provider/service (Neon, Supabase, RDS, Aurora, Cloud SQL, Atlas, etc.)
· why it fits the stated requirement · known constraints of that choice.

## ✅ Production Readiness Card
A real checklist (see Security-Backup-Recovery.md's checklist as the
model) with each item marked from an actual check against the system
— never a fabricated numeric score. If something wasn't checked, the
card says "not evaluated," not a guessed pass.

## Card Composition Rule

- Quick tier: no cards unless explicitly asked.
- Standard tier: 1-3 cards relevant to the actual ask.
- Full tier: the full relevant set for a greenfield design or full
  audit — Requirement, ER, Schema, Index, Security, Backup, and
  Production Readiness at minimum; add Migration/Cloud/Query cards
  when the task involves them.
