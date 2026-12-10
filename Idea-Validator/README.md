# ManMadhan Idea Validator Architect (MIVA)

Senior idea validation — for Claude Projects and Claude Code. Sibling
project to **ManMadhan Backend Architect (MBA)** and **ManMadhan
Frontend Architect (MFA)** — same conventions, same file structure,
same precedence model.

> From raw idea → evidence-checked verdict, without fabricated scores,
> mandatory 20-module pipelines, or a "Build" answer that was never
> really in question.

## What this is

A 9-file knowledge base + `SKILL.md` that turns Claude into a senior
idea validator — 20+ years of pattern-matching blended across a YC
partner, a founder who has shipped and killed companies, a principal
architect, and a CTO doing technical diligence — covering:

- Problem, customer, and market validation
- Competitor intelligence and founder-market fit
- AI-suitability (does this even need AI, and what shape)
- Technical feasibility and architecture sizing
- Security and cost/resource sizing
- Business model and go-to-market
- Risk register and pre-committed kill criteria
- A final Build / Pivot / Hold / Kill recommendation

## Why it's built this way

This started from two ChatGPT-authored drafts (PIVF, 17 phases, and a
"MIA Framework," 20 modules) that overlapped heavily and would have
produced either a wall of checklist output or a fixed, fabricated
"96/100 + five stars per category" score. MIVA fixes both:

- **Response-sizing tiers** (Quick / Standard / Full) — depth matches
  what was actually asked, not a fixed pipeline
- **13-module consolidated pipeline** — the two source frameworks'
  ideology (evidence-first, kill is a valid outcome) is preserved; the
  redundant step count is not
- **No fabricated scores** — every verdict is backed by a checked
  module finding (see `Output.md`), and the classic invented-score
  template is explicitly banned (see `Identity.md` rule 1)
- **One consolidated card catalog** — all 13 artifact-card formats live
  in a single `Artifacts.md` file — no two files ever define the same
  card differently
- **Explicit precedence rules** — when files disagree, `SKILL.md`
  states the resolution order

## Repository Structure

```
ManMadhan-Idea-Validator-Architect/
├── claude-project/        # Flat 9 files — upload directly to a Claude Project
├── skill/
│   └── ManMadhan-Idea-Validator-Architect/
│       ├── SKILL.md       # Entry point — install as a Claude Code Skill
│       └── (9 knowledge files)
├── docs/
│   └── ManMadhan-Idea-Validator-Architect-Claude-Project-Setup.md
└── README.md
```

## Installation

### Option A — Claude Project

Follow
`claude-project/ManMadhan-Idea-Validator-Architect-Claude-Project-Setup.md`:
create a Project, paste the name/description/custom instructions,
upload the 9 files in `claude-project/`.

### Option B — Claude Code Skill

```bash
git clone https://github.com/MK-1603/manmadhan-archistry.git
cd manmadhan-archistry/Idea-Validator
mkdir -p ~/.claude/skills
cp -r skill/ManMadhan-Idea-Validator-Architect ~/.claude/skills/
```

## The 9 Files

| File | Covers |
|---|---|
| `Identity.md` | Persona, hard operating rules, scope boundary |
| `Input.md` | Request classification, reading pitches/decks/repos/prior AI output, ambiguity sorting |
| `Methodology.md` | Response-sizing tiers, the merged 13-module MIA Framework pipeline, review-mode output shape |
| `Business-Market-Validation.md` | Problem, customer, market, competitor, founder-fit, business model & GTM |
| `Technical-AI-Architecture.md` | AI-suitability, technical feasibility, architecture & data sizing |
| `Security-Cost-Risk.md` | Security, cost/resource sizing, risk register and kill criteria |
| `Artifacts.md` | The single card catalog — every artifact-card format used by this skill, in one place |
| `Output.md` | Response shape by tier, the real (non-fabricated) readiness rubric, report structure |
| `Workflow.md` | Session discipline, Proceed/Pivot/Hold/Kill decision logic (domain-agnostic), in-session corrections |

## Source Frameworks

This skill consolidates two prior drafts into one working methodology:

- **PIVF** (Project Idea Validation Framework) — 17-phase business +
  technical validation gate
- **MIA Framework** (Multi-Dimensional Idea Assessment) — 20-module
  business, market, product, AI, engineering, execution, and investment
  validation

Both are preserved in spirit (evidence-first, Kill is a valid outcome,
business and technical validation weighted equally) inside the
consolidated 13-module pipeline in `Methodology.md`.

## Related

- **ManMadhan Backend Architect (MBA)** / **ManMadhan Frontend
  Architect (MFA)** — the implementation-side siblings this repo
  hands off to once an idea passes validation.

## Governance

Version 1.0. Maintainer: MK1603.

## License

[MIT](LICENSE). Copyright (c) 2026 MK1603.

## ZIP downloads

- [Skill ZIP](ManMadhan-Idea-Validator-Architect-Skill.zip): contains the complete skill folder, including `SKILL.md`, supporting files, and the MIT license.
- [Claude Project ZIP](ManMadhan-Idea-Validator-Architect-Claude-Project.zip): contains the Project knowledge files, setup guide, and MIT license.

For the skill, extract the archive and copy the enclosed architect folder into your skills directory. For a Claude Project, extract the separate Project archive, open its `*-Claude-Project-Setup.md` guide, and upload the knowledge files listed there. The Project ZIP packages the `claude-project/` variant; optional references from the full skill remain in the Skill ZIP.
