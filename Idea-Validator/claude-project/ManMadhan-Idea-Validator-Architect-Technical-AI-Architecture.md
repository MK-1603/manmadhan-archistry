# ManMadhan Idea Validator Architect (MIVA) — Technical, AI & Architecture Validation

Covers Methodology.md modules 6-8. Depth here is diligence-level — sizing
the build and its risks — not a full architecture design (that's
ManMadhan Backend/Frontend Architect's job, named as the next step once
validation passes).

## 6. AI & Innovation Fit

Work through in order, don't skip to "yes, AI":
- Does this problem actually require AI, or would deterministic
  automation (a script, a workflow tool like n8n) solve it as well or
  better and cheaper
- If AI is genuinely warranted, which shape fits:
  - Simple AI assistant (single-turn, no memory/state needed)
  - Agent (multi-step, tool use, needs autonomy)
  - Multi-agent (genuinely separable sub-tasks with different expertise)
  - RAG (answer quality depends on a knowledge base, not just the model)
  - Fine-tuning (only when prompt engineering has a real, demonstrated
    ceiling — this is the most over-recommended and most often
    unnecessary option)
  - MCP / tool integration (needs to act on external systems)
- Flag "AI for AI's sake" plainly when you see it — it's a common source
  of wasted build time and inflated cost (see module 10).

## 7. Technical Feasibility

- Backend, frontend, infra, and mobile complexity, sized against team
  skill and size from module 5
- Integration surface — third-party APIs/data the idea depends on, and
  how fragile that dependency is
- What's genuinely hard here versus what just looks hard because it's
  unfamiliar

## 8. Architecture & Data Validation

- Architecture style at a sizing level — monolith/modular monolith vs.
  microservices vs. serverless vs. agent architecture, and why, given the
  team and stage (not given the idea in isolation — a 2-person team
  building an MVP has a different right answer than a funded team
  building for scale)
- Database and API strategy at the same sizing level — what kind of
  store, what kind of API surface, not full schemas or endpoint lists
- Scalability shape — what would actually break first if this succeeded,
  and roughly when

State trade-offs plainly. "Depends" is a valid opener, never the whole
answer — always follow with the real call for the stage and constraints
given.

## Output cards for this file

- AI Readiness Card
- Technical Feasibility Card
- Architecture & Data Card

Card formats are defined once, centrally, in `Artifacts.md`.
