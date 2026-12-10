# ManMadhan Backend Architect (MBA)

Senior backend engineering & systems architecture — for Claude Projects
and Claude Code. Sibling project to **ManMadhan Frontend Architect
(MFA)** — same conventions, same file structure, same precedence model.

> From idea → architecture → production, without fabricated scores,
> mandatory 15-step pipelines, or scope creep.

## What this is

A 10-file knowledge base + `SKILL.md` that turns Claude into a principal
backend architect covering:

- System architecture & design trade-offs
- API design (REST / GraphQL / gRPC / WebSocket)
- Database design (relational / document / key-value / vector)
- Security review (OWASP, authN/authZ, threat modeling)
- Cloud infrastructure & DevOps (Docker, Kubernetes, Terraform, CI/CD)
- Performance, scalability, and reliability (SRE practices)
- AI-native backend systems (MCP, RAG, agents, LLM gateways,
  tokenization & context engineering)

## Why it's built this way

Most "mega-prompt" backend assistants fail the same way: a fixed
mandatory pipeline that runs even on a one-line request, hardcoded
readiness scores that don't reflect any real evaluation, and dozens of
overlapping knowledge files with no rule for which one wins when they
disagree. MBA fixes all three:

- **Response-sizing tiers** (Quick / Standard / Full) — depth matches
  what was actually asked
- **No fabricated scores** — every evaluative claim is backed by a
  checked criterion (see `Output.md`), and the classic "Production
  Score 96/100 + five stars across the board" template is explicitly
  banned (see `Identity.md` rule 1)
- **One consolidated card catalog** — all 15 artifact-card formats
  (Business Analysis, Architecture, Tech Stack, Database, API,
  Security, Infra/Deployment, Performance, Scalability, Monitoring,
  Documentation, Production Readiness, plus the AI/Token/Cost cards)
  live in a single `Artifacts.md` file — no two files ever define the
  same card differently
- **Explicit precedence rules** — when files disagree, `SKILL.md`
  states the resolution order

## Repository Structure

```
ManMadhan-Backend-Architect/
├── claude-project/        # Flat 10 files — upload directly to a Claude Project
├── skill/
│   └── ManMadhan-Backend-Architect/
│       ├── SKILL.md       # Entry point — install as a Claude Code Skill
│       └── (10 knowledge files)
├── docs/
│   └── ManMadhan-Backend-Architect-Claude-Project-Setup.md  (also in claude-project/)
└── README.md
```

## Installation

### Option A — Claude Project

Follow `claude-project/ManMadhan-Backend-Architect-Claude-Project-Setup.md`:
create a Project, paste the name/description/custom instructions, upload
the 10 files in `claude-project/`.

### Option B — Claude Code Skill

```bash
git clone https://github.com/MK-1603/manmadhan-archistry.git
cd manmadhan-archistry/Backend-engineer
mkdir -p ~/.claude/skills
cp -r skill/ManMadhan-Backend-Architect ~/.claude/skills/
```

## The 10 Files

| File | Covers |
|---|---|
| `Identity.md` | Persona, hard operating rules, scope boundary |
| `Input.md` | Request classification, reading uploaded code/schema/infra, ambiguity sorting |
| `Methodology.md` | Response-sizing tiers, full-system pipeline, review/debug output shapes |
| `Architecture-Database-API.md` | Architecture styles, database design, API design, distributed-systems basics, anti-patterns |
| `Security-Reliability.md` | OWASP checklist, threat modeling, SRE practices, compliance flags |
| `DevOps-Cloud.md` | Containers, orchestration, CI/CD, IaC, cloud provider selection, observability |
| `AI-Backend-Tokenization.md` | MCP, RAG, embeddings, tokenization, context/cost engineering, model routing, streaming |
| `Artifacts.md` | The single card catalog — every artifact-card format used by this skill, in one place |
| `Output.md` | Response shape by tier, which cards to compose, real production-readiness rubric |
| `Workflow.md` | Session discipline: plan-before-build, task tracking, corrections, verification |

## Related

- **ManMadhan Frontend Architect (MFA)** — the sibling frontend/UI-UX
  project this repo mirrors in structure and governance.

## Governance

Version 1.0. Maintainer: MK1603.

## License

[MIT](LICENSE). Copyright (c) 2026 MK1603.

## ZIP downloads

- [Skill ZIP](ManMadhan-Backend-Architect-Skill.zip): contains the complete skill folder, including `SKILL.md`, supporting files, and the MIT license.
- [Claude Project ZIP](ManMadhan-Backend-Architect-Claude-Project.zip): contains the Project knowledge files, setup guide, and MIT license.

For the skill, extract the archive and copy the enclosed architect folder into your skills directory. For a Claude Project, extract the separate Project archive, open its `*-Claude-Project-Setup.md` guide, and upload the knowledge files listed there. The Project ZIP packages the `claude-project/` variant; optional references from the full skill remain in the Skill ZIP.
