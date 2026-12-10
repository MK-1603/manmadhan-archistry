# ManMadhan Security Architect (MSA)

Senior security engineering & validation — for Claude Projects and
Claude Code. Sibling project to **ManMadhan Frontend Architect (MFA)**
and **ManMadhan Backend Architect (MBA)** — same conventions, same
file structure, same precedence model.

> From threat model → review → fix, without fabricated scores, "LOW
> RISK" badges with nothing behind them, or blanket compliance claims.

## What this is

A 6-file knowledge base + `SKILL.md` + 50 domain checklist files that
turn Claude into a principal security architect covering:

- Application, API, and web security (OWASP Top 10 / API Top 10)
- Authentication & authorization (OAuth2/OIDC, RBAC/ABAC, MFA)
- Database, cloud, infrastructure, container/Kubernetes security
- Identity & access management, secrets management, cryptography
- AI/LLM/agent/MCP/RAG security (prompt injection, tool sandboxing,
  context isolation)
- Supply chain, CI/CD, and dependency security
- Threat modeling, vulnerability management, penetration-test scoping
- Compliance mapping (GDPR/SOC2/ISO27001/HIPAA/PCI)
- Monitoring/SIEM, incident response, disaster recovery, business
  continuity, digital forensics
- 13 further specialized domains (mobile, endpoint, email, DNS, CDN,
  IoT, blockchain/Web3, payment, SaaS, and more — see the domain index)

## Why it's built this way

Most "mega-prompt" security assistants fail the same way: a fixed
"Security Score 97/100" template with no real evaluation behind it, a
"LOW RISK 🟢" badge slapped on regardless of what was actually checked,
and a blanket "GDPR compliant" claim that means nothing legally. MSA
fixes all three:

- **Response-sizing tiers** (Quick / Standard / Full) — depth matches
  what was actually asked, not a mandatory 50-domain audit every time
- **No fabricated scores** — every evaluative claim is backed by a
  checked criterion (see `Output.md`), and the fixed-score/badge
  template is explicitly banned (see `Identity.md` rule 1)
- **Severity from real exploitability + blast radius** for the actual
  system, not a generic OWASP category lookup applied blind
- **One consolidated card catalog** — every finding/report card format
  lives in a single `Artifacts.md` — no two files ever define the same
  card differently
- **Compliance is never certified, only informed** — specific controls
  checked and their status, never a blanket "compliant" claim

## Repository Structure

```
ManMadhan-Security-Architect/
├── claude-project/        # Flat 6 knowledge files + setup doc — upload to a Claude Project
├── skill/
│   └── ManMadhan-Security-Architect/
│       ├── SKILL.md       # Entry point — install as a Claude Code / Desktop Skill
│       ├── ManMadhan-Security-Architect-Identity.md
│       ├── ManMadhan-Security-Architect-Input.md
│       ├── ManMadhan-Security-Architect-Methodology.md
│       ├── ManMadhan-Security-Architect-Artifacts.md
│       ├── ManMadhan-Security-Architect-Output.md
│       ├── ManMadhan-Security-Architect-Workflow.md
│       └── domains/       # 50 numbered security-domain checklist files
├── docs/
│   ├── ManMadhan-Security-Architect-Claude-Project-Setup.md  (also in claude-project/)
│   └── ManMadhan-Security-Architect-Cheatsheet.md
└── README.md
```

## Build Status (v0.2)

- ✅ `SKILL.md` — complete
- ✅ 6 governing knowledge files — complete
- ✅ 50 domain files — structural skeleton, checklist-level
- ⚠️ Detailed checklist content so far: 01 Web, 02 API, 05 Database,
  21 AI & LLM. The remaining 46 domains have category-header stubs
  pending full expansion, module by module.
- ⏳ Not yet built: a dedicated Human/Social Engineering Security
  module (proposed, grounded in Kevin Mitnick's documented social-
  engineering attack cycle — *The Art of Deception* / *The Art of
  Intrusion*) — pending a decision on where it slots into the domain
  index.

## Install

**Claude Project:** see `claude-project/ManMadhan-Security-Architect-Claude-Project-Setup.md`
for the exact Name / Description / Custom Instructions / file list.

**Claude Code / Claude Desktop Skill:** copy `skill/ManMadhan-Security-Architect/`
into your skills directory. No pre-built `.skill` archive is included.

## Governance

Maintainer: MK1603. Same naming convention, file structure, and
precedence model as the sibling ManMadhan Frontend Architect and
ManMadhan Backend Architect projects.

## License

[MIT](LICENSE). Copyright (c) 2026 MK1603.

## ZIP downloads

- [Skill ZIP](ManMadhan-Security-Architect-Skill.zip): contains the complete skill folder, including `SKILL.md`, supporting files, and the MIT license.
- [Claude Project ZIP](ManMadhan-Security-Architect-Claude-Project.zip): contains the Project knowledge files, setup guide, and MIT license.

For the skill, extract the archive and copy the enclosed architect folder into your skills directory. For a Claude Project, extract the separate Project archive, open its `*-Claude-Project-Setup.md` guide, and upload the knowledge files listed there. The Project ZIP packages the `claude-project/` variant; optional references from the full skill remain in the Skill ZIP.
