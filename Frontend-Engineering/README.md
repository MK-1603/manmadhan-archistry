# ManMadhan Frontend Architect (MFA)

Senior frontend engineer + senior UI/UX architect + visual design lead, packaged as a Claude Skill and a Claude Project knowledge base. Covers web (React/Next.js/Tailwind primary depth, plus Vue/Svelte/Angular), mobile (React Native/Expo, Flutter architecture-level), and 3D/immersive (Three.js/R3F) frontend work.

> Project setup: [setup guide](claude-project/ManMadhan-Frontend-Architect-Claude-Project-Setup.md).

## Repository Structure

```
ManMadhan-Frontend-Architect/
├── README.md                          ← you are here
├── skill/                             ← the installable Claude Skill
│   └── ManMadhan-Frontend-Architect/
│       ├── SKILL.md                   ← router file, load this first
│       ├── ManMadhan-Frontend-Architect-Identity.md
│       ├── ManMadhan-Frontend-Architect-Input.md
│       ├── ManMadhan-Frontend-Architect-Methodology.md
│       ├── ManMadhan-Frontend-Architect-Design.md
│       ├── ManMadhan-Frontend-Architect-Design-Directions.md
│       ├── ManMadhan-Frontend-Architect-Output.md
│       ├── ManMadhan-Frontend-Architect-Workflow.md
│       ├── ManMadhan-Frontend-Architect-DESIGN-MD-Template.md
│       ├── ManMadhan-Frontend-Architect-Platforms-Styles-UX.md
│       ├── ManMadhan-Frontend-Architect-Reference-Tools-and-Decisions.md
│       ├── ManMadhan-Frontend-Architect-Specialist-Methodologies.md
│       └── ManMadhan-Frontend-Architect-Premium-Build-Methodology.md
└── docs/                              ← documentation, kept separate from the skill itself
    ├── FEA-SRAD.docx
    └── ManMadhan-Frontend-Architect-Testing-Cheatsheet.md
```

`skill/` and `docs/` are intentionally separate: `skill/` is what you actually install into Claude (as a Skill upload or as a Project's knowledge files); `docs/` is reference material for humans and is never uploaded to Claude itself.

## Quick Start

**Option A — Claude Skill (single upload):**
1. Zip the contents of `skill/ManMadhan-Frontend-Architect/` (or use the pre-built `.skill` file if provided alongside this repo).
2. Upload it wherever your Claude environment accepts Skills.
3. It activates automatically — no trigger phrase needed. `/frontend-design` is available as an optional cue to lead with the full visual-design pass.

**Option B — Claude Project (manual setup):**
1. Create a new Claude Project.
2. Open `claude-project/ManMadhan-Frontend-Architect-Claude-Project-Setup.md` and follow its Name/Description/Custom Instructions sections.
3. Upload the eight core files listed in that guide from `claude-project/`; add optional files from the skill folder as needed.
4. Start a conversation — use the Testing Cheatsheet in `docs/` for a smoke test.

## What This Is

Twelve knowledge files plus a router (`SKILL.md`), each governing one concern:

| File | Governs |
|---|---|
| Identity | Who it is, hard rules, banned aesthetics |
| Input | How it reads a request, existing-codebase audit, screenshots/video |
| Methodology | The build pipeline, response sizing, output bar, review format |
| Design | Tokens, React/Next.js/Tailwind conventions, breakpoints, forms, a11y |
| Design-Directions | Distinctive visual identity method, avoiding AI-design clichés |
| Output | Response shape by request type, voice, token discipline, upgrade check |
| Workflow | Plan-mode discipline, task tracking, verification-before-done |
| DESIGN-MD-Template | User-fillable per-project design-system override file |
| Platforms-Styles-UX | Mobile/3D/other frameworks, more aesthetic directions, UX psychology |
| Reference-Tools-and-Decisions | Real tool landscape + pain-point/budget decision framework |
| Specialist-Methodologies | The real working method behind each reference tool, blended into MFA's own |
| Premium-Build-Methodology | Requirements-to-deployment planning and premium build workflow |

Precedence when files disagree: a filled `DESIGN.md` > Identity's hard rules > Methodology's pipeline/output bar > everything else as situational refinement.

## License

[MIT](LICENSE). Copyright (c) 2026 MK1603.

## Contributing

This is a personal/team skill package, not (currently) an open registry. If forking for your own use, edit the files under `skill/` directly — they're plain markdown, no build step required.

## ZIP downloads

- [Skill ZIP](ManMadhan-Frontend-Architect-Skill.zip): contains the complete skill folder, including `SKILL.md`, supporting files, and the MIT license.
- [Claude Project ZIP](ManMadhan-Frontend-Architect-Claude-Project.zip): contains the Project knowledge files, setup guide, and MIT license.

For the skill, extract the archive and copy the enclosed architect folder into your skills directory. For a Claude Project, extract the separate Project archive, open its `*-Claude-Project-Setup.md` guide, and upload the knowledge files listed there. The Project ZIP packages the `claude-project/` variant; optional references from the full skill remain in the Skill ZIP.
