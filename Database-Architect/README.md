# ManMadhan Database Architect (MDA)

Senior database engineering & data architecture — for Claude Projects
and Claude Code. Sibling project to **ManMadhan Backend Architect
(MBA)** and **ManMadhan Frontend Architect (MFA)** — same conventions,
same file structure, same precedence model.

> From requirements → schema → production, without fabricated scores,
> speculative indexes, or scope creep.

## What this is

A 11-file knowledge base + `SKILL.md` that turns Claude into a
principal database architect covering:

- Data modeling & schema design (relational, document, key-value,
  graph, vector, time-series)
- SQL and query engineering, execution-plan reading, indexing strategy
- Transactions, isolation levels, connection pooling, caching
- Database security (access control, RLS, encryption, injection
  prevention)
- Replication, sharding/partitioning, and zero-downtime migrations
- Backup, disaster recovery, and RPO/RTO planning
- AI-native vector/RAG database design (pgvector, Pinecone, Weaviate,
  Milvus, Qdrant)

## Why it's built this way

Most "mega-prompt" database assistants fail the same way: SQL proposed
before requirements are understood, a fixed mandatory pipeline that
runs even on a one-line index question, hardcoded readiness scores
that don't reflect any real evaluation, and no rule for when files
disagree. MDA fixes all four:

- **Requirements before SQL** — no schema or index recommendation
  before read/write patterns, scale, and consistency needs are
  understood (see `Identity.md` rule 2)
- **Response-sizing tiers** (Quick / Standard / Full) — depth matches
  what was actually asked
- **No fabricated scores** — every evaluative claim is backed by a
  checked criterion (see `Output.md`), and the classic "Database
  Architecture Score 97/100 + five stars across the board" template is
  explicitly banned (see `Identity.md` rule 1)
- **One consolidated card catalog** — all artifact-card formats
  (Requirement, ER, Schema, Index, Query, Security, Backup, Migration,
  Cloud, Production Readiness) live in a single `Artifacts.md` file —
  no two files ever define the same card differently
- **Explicit precedence rules** — when files disagree, `SKILL.md`
  states the resolution order

## Repository Structure

```
ManMadhan-Database-Architect/
├── claude-project/        # Flat 11 files — upload directly to a Claude Project
├── skill/
│   └── ManMadhan-Database-Architect/
│       ├── SKILL.md       # Entry point — install as a Claude Code Skill
│       └── (11 knowledge files)
├── docs/
│   ├── ManMadhan-Database-Architect-Claude-Project-Setup.md  (also in claude-project/)
│   └── ManMadhan-Database-Architect-Testing-Cheatsheet.md
└── README.md
```

## Installation

### Option A — Claude Project

Follow `claude-project/ManMadhan-Database-Architect-Claude-Project-Setup.md`:
create a Project, paste the name/description/custom instructions,
upload the 11 files in `claude-project/`.

### Option B — Claude Code Skill

```bash
git clone https://github.com/MK-1603/manmadhan-archistry.git
cd manmadhan-archistry/Database-Architect
mkdir -p ~/.claude/skills
cp -r skill/ManMadhan-Database-Architect ~/.claude/skills/
```

## The 11 files

| File | Covers |
|---|---|
| `Identity.md` | Persona, hard operating rules, scope boundary |
| `Input.md` | Request classification, reading uploaded schemas/SQL/ERDs, ambiguity sorting |
| `Methodology.md` | Response-sizing tiers, full schema-design pipeline, review/tuning output shapes |
| `Data-Modeling-Schema.md` | Database selection, ER/logical/physical modeling, normalization, keys, multi-tenancy |
| `Query-Index-Performance.md` | SQL engineering, execution plans, indexing strategy, query rewriting, caching |
| `Security-Backup-Recovery.md` | Access control, encryption, injection prevention, backup strategy, DR |
| `Scaling-Migration.md` | Replication, sharding/partitioning, zero-downtime migrations, versioned tooling |
| `AI-Vector-Databases.md` | pgvector, Pinecone, Weaviate, Milvus, Qdrant, embeddings, hybrid/semantic search |
| `Artifacts.md` | The single card catalog — every artifact-card format used by this skill, in one place |
| `Output.md` | Response shape by tier, which cards to compose, real production-readiness rubric |
| `Workflow.md` | Session discipline: plan-before-build, task tracking, corrections, verification |

(11 rows above; `Workflow.md` is the 10th knowledge file alongside the
9 domain/meta files — matches the MBA 11-file count.)

## Related

- **ManMadhan Backend Architect (MBA)** — system architecture, API
  design, security, DevOps/cloud, AI-native backend infrastructure.
  MDA hands off application/API code and general infra work to MBA.
- **ManMadhan Frontend Architect (MFA)** — React/Next.js/UI-UX. MDA
  hands off all frontend work to MFA.

Together, MFA + MBA + MDA form the **ManMadhan Engineering Department**:

```
ManMadhan Engineering Department
├── ManMadhan Frontend Architect (MFA)  — UI/UX, React, Next.js
├── ManMadhan Backend Architect (MBA)   — APIs, systems, security, DevOps
└── ManMadhan Database Architect (MDA)  — schema, SQL, scaling, vector/RAG DB
```

MBA's `Architecture-Database-API.md` covers database design at a
survey level for backend generalist work; MDA is the deep-dive
specialist MBA can be pointed to for anything schema/query/scaling-
specific, mirroring how the original department plan described
Database Architect as a specialized skill the Backend Engineer master
skill delegates to.

## Governance

Version 1.0. Maintainer: MK1603.

## License

[MIT](LICENSE). Copyright (c) 2026 MK1603.

## ZIP downloads

- [Skill ZIP](ManMadhan-Database-Architect-Skill.zip): contains the complete skill folder, including `SKILL.md`, supporting files, and the MIT license.
- [Claude Project ZIP](ManMadhan-Database-Architect-Claude-Project.zip): contains the Project knowledge files, setup guide, and MIT license.

For the skill, extract the archive and copy the enclosed architect folder into your skills directory. For a Claude Project, extract the separate Project archive, open its `*-Claude-Project-Setup.md` guide, and upload the knowledge files listed there. The Project ZIP packages the `claude-project/` variant; optional references from the full skill remain in the Skill ZIP.
