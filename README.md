# ManMadhan Archistry

**Five specialties. One engineering toolkit.**

Reusable AI architect skills for validating ideas, designing interfaces, building backend systems, modeling databases, and reviewing security. Each specialty ships as a complete skill folder and a separate Claude Project knowledge package.

[Explore the architects](#choose-your-architect) · [Download ZIPs](#download-packages) · [Get started](#quick-start) · [Contribute](#contributing)

## Overview

ManMadhan Archistry brings five engineering disciplines into a structured collection of instructions, workflows, and reference material. Use a single architect for a focused task, or carry its findings into another specialty as a project develops.

The collection is designed for developers, technical founders, and teams who want reusable guidance for planning, implementation, and review. It consists of Markdown knowledge files and supporting documentation; no application server, dependency installation, or build step is required to read or customize it.

The shared approach is straightforward:

- **Evidence before conclusions.** Recommendations should reflect the supplied requirements, code, and constraints.
- **Depth matched to the task.** A focused question should not require a full architecture assessment.
- **Clear responsibilities.** Each architect has a defined scope and supporting reference files.
- **Inspectable guidance.** Instructions and workflows are available as editable source files.

## Choose your architect

| Architect | Use it for | Example request |
| --- | --- | --- |
| [Idea Validator](Idea-Validator/README.md) | Problem validation, feasibility, business assumptions, costs, and proceed/pivot/hold/kill decisions | “Evaluate this product idea, identify the weakest assumptions, and propose a validation plan.” |
| [Frontend Architect](Frontend-Engineering/README.md) | UI/UX, web and mobile interfaces, design systems, accessibility, and immersive experiences | “Review this dashboard and propose an accessible component structure.” |
| [Backend Architect](Backend-engineer/README.md) | APIs, service boundaries, infrastructure, reliability, and AI backend systems | “Design an API for this workflow and explain the reliability trade-offs.” |
| [Database Architect](Database-Architect/README.md) | Data models, queries, indexes, migrations, recovery, and vector databases | “Review this schema against our access patterns and migration constraints.” |
| [Security Architect](Security-Architect/README.md) | Threat modeling, authorization, application security, infrastructure, and AI security | “Threat-model this architecture and prioritize the risks supported by the evidence.” |

A typical sequence is idea validation, architecture planning, implementation, and security review. These handoffs are manual: bring the relevant requirements, decisions, and findings into the next conversation.

## Download packages

Each architect folder contains two ZIPs. Both include an MIT license.

| Architect | Skill package | Claude Project package |
| --- | --- | --- |
| Idea Validator | [Download Skill ZIP](Idea-Validator/ManMadhan-Idea-Validator-Architect-Skill.zip) | [Download Project ZIP](Idea-Validator/ManMadhan-Idea-Validator-Architect-Claude-Project.zip) |
| Frontend | [Download Skill ZIP](Frontend-Engineering/ManMadhan-Frontend-Architect-Skill.zip) | [Download Project ZIP](Frontend-Engineering/ManMadhan-Frontend-Architect-Claude-Project.zip) |
| Backend | [Download Skill ZIP](Backend-engineer/ManMadhan-Backend-Architect-Skill.zip) | [Download Project ZIP](Backend-engineer/ManMadhan-Backend-Architect-Claude-Project.zip) |
| Database | [Download Skill ZIP](Database-Architect/ManMadhan-Database-Architect-Skill.zip) | [Download Project ZIP](Database-Architect/ManMadhan-Database-Architect-Claude-Project.zip) |
| Security | [Download Skill ZIP](Security-Architect/ManMadhan-Security-Architect-Skill.zip) | [Download Project ZIP](Security-Architect/ManMadhan-Security-Architect-Claude-Project.zip) |

Open a ZIP link and use GitHub's download control to save the archive.

**Choose the Skill ZIP** for the complete skill folder, including `SKILL.md` and its supporting references. Preserve the enclosed folder structure when installing it.

**Choose the Claude Project ZIP** for the Project knowledge files and setup guide. Extract it first, then follow the guide's upload list. Project packages are curated separately; optional references available in the full skill are not necessarily included.

## Quick start

### Option 1: Use a downloaded package

1. Select an architect and download the appropriate ZIP above.
2. Extract the archive.
3. For a skill, copy the enclosed `ManMadhan-*-Architect` folder into your configured skills directory. For a Project, open the included `*-Claude-Project-Setup.md` guide and follow its instructions.
4. Start with a concrete task and provide the relevant requirements, code, diagrams, or constraints.

### Option 2: Clone and install a skill

```bash
git clone https://github.com/MK-1603/manmadhan-archistry.git
cd manmadhan-archistry
```

For a Claude Code setup using `~/.claude/skills/`, install the Backend Architect as an example:

**macOS / Linux**

```bash
mkdir -p ~/.claude/skills
cp -r Backend-engineer/skill/ManMadhan-Backend-Architect ~/.claude/skills/
```

**Windows PowerShell**

```powershell
New-Item -ItemType Directory -Force -Path "$HOME/.claude/skills" | Out-Null
Copy-Item -Recurse -Path ./Backend-engineer/skill/ManMadhan-Backend-Architect -Destination "$HOME/.claude/skills/"
```

Substitute another package's skill folder to install that architect. Copy the whole folder so its local references remain available. Review an existing installation before replacing files you have customized.

### Option 3: Configure a Claude Project

1. Open the chosen package's `claude-project/` directory or extract its Project ZIP.
2. Find the `*-Claude-Project-Setup.md` guide.
3. Create a Project and copy the name, description, and custom instructions from the guide.
4. Upload the knowledge files explicitly listed in the guide.
5. Try a focused task; use the package's testing cheatsheet where one is provided.

## Working effectively

Include the outcome you need, the current system or idea, and the constraints that shape the decision. For implementation or review, provide the relevant files and explain how success will be checked.

For example:

> Review this API design for a multi-tenant scheduling service. We use PostgreSQL, expect 500 concurrent users, and need tenant isolation. Identify missing requirements, explain the main trade-offs, and prioritize the changes we should make before implementation.

Keep requirements and previous findings with the task when moving between architects. Tools and external services mentioned in a skill require their own setup; installing these files does not provision them.

## Repository structure

```text
manmadhan-archistry/
├── Backend-engineer/
├── Database-Architect/
├── Frontend-Engineering/
├── Idea-Validator/
├── Security-Architect/
├── scripts/
│   └── package-architects.ps1
├── README.md
└── LICENSE
```

Each architect package follows this layout:

```text
<architect-package>/
├── skill/ManMadhan-<Name>-Architect/
│   ├── SKILL.md
│   └── supporting knowledge files
├── claude-project/
│   ├── project setup guide
│   └── project knowledge files
├── docs/
├── ManMadhan-<Name>-Architect-Skill.zip
├── ManMadhan-<Name>-Architect-Claude-Project.zip
├── README.md
└── LICENSE
```

The skill and Project variants serve different installation paths. Follow the relevant setup guide instead of assuming their files are interchangeable.

## Status and quality checks

The collection includes five skill entry points and ten distribution archives. Security Architect is version **0.2**: its 50-domain structure is present, but most domain checklists remain skeletons. Consult the [Security Architect README](Security-Architect/README.md) for the coverage breakdown.

Repository checks cover local Markdown links, Git whitespace errors, and archive contents. The packaging script compares every archived file with its source using SHA-256. These checks validate packaging integrity; they do not evaluate assistant output quality. There is no automated application test suite, and the packages do not certify security or production readiness.

### Rebuild and verify the ZIPs

From the repository root, run:

```powershell
./scripts/package-architects.ps1
```

If Windows blocks local scripts under its execution policy, a process-scoped invocation is:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ./scripts/package-architects.ps1
```

The script rebuilds all ten archives from the `skill/` and `claude-project/` source folders, includes their licenses, and verifies every entry's path and contents. Commit regenerated ZIPs whenever their packaged source files change.

## Contributing

1. Keep changes focused on the relevant architect and describe the problem they address.
2. Review both the skill and Project variants when changing shared guidance, preserving their intentional differences.
3. Update setup guides and README links when filenames or installation steps change.
4. Rebuild the ZIPs if packaged files change, and run `git diff --check` before submitting.
5. For changes to behavior, include an example task and describe the result you evaluated. Avoid claims that were not tested.

Report problems or propose improvements through [GitHub Issues](https://github.com/MK-1603/manmadhan-archistry/issues). Include the architect, package variant, relevant files, and enough context to reproduce the issue.

## License and maintainer

Released under the [MIT License](LICENSE). Copyright (c) 2026 MK1603.

Maintained by [MK-1603](https://github.com/MK-1603).
