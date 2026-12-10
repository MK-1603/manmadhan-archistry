# ManMadhan Idea Validator Architect (MIVA) — Artifact Card Catalog

This is the single source of truth for every card format in this skill.
Other files (`Business-Market-Validation.md`, `Technical-AI-
Architecture.md`, `Security-Cost-Risk.md`, `Output.md`) reference this
file rather than redefining card shapes — if a card's fields need to
change, change them here only.

## Rules for using cards (read before using any card below)

1. **Only emit cards for modules actually run.** A Quick-tier answer
   gets at most one card. A Full validation gets every card for a module
   that was actually assessed — never the full catalog by default.
2. **Never invent a field's value.** If a card has a field you haven't
   actually assessed, write `not assessed` — never a plausible-sounding
   guess dressed up as a finding.
3. **No numeric or star scores anywhere unless arithmetically derived
   from stated, checked criteria** (e.g., "4 of 6 kill-criteria
   thresholds already met" is fine; "★★★★★" or "94/100" invented to
   look thorough is not — see Identity.md rule 1).
4. **Cards are structured findings, not forms.** Omit fields that don't
   apply instead of writing placeholder text for them.

## Business & Market Cards

### 1. Problem Validation Card
- Problem statement, in the words of the person who has it
- Frequency / pain level, with the evidence behind that read
- Current alternatives / workarounds
- Verdict: real problem, nice-to-have, or already solved

### 2. Customer Validation Card
- ICP / persona
- Current workflow around the problem
- Switching cost
- Willingness-to-pay evidence (or explicit absence of it)

### 3. Market Opportunity Card
- TAM / SAM / SOM (sourced where possible; flagged clearly if estimated)
- Growth trend
- Timing read (too early / too late / right now), with reasoning

### 4. Competitor Matrix
- Direct competitors
- Indirect competitors
- AI-native / open-source alternatives
- Genuine gap vs. unclaimed-but-low-value space

### 5. Founder Readiness Card
- Domain expertise
- Distribution advantage
- Technical capability vs. what the idea requires
- Honest fit verdict

### 6. Business Model & GTM Card
- Revenue model + fit to buyer behavior
- Pricing sanity-check
- First-100-users channel, named concretely
- Launch sequencing

## Technical & AI Cards

### 7. AI Readiness Card
- AI-necessity verdict (AI needed / automation sufficient)
- Recommended shape (assistant / agent / multi-agent / RAG / fine-tune /
  MCP) + why
- Explicit flag if "AI for AI's sake" risk is present

### 8. Technical Feasibility Card
- Backend/frontend/infra/mobile complexity, sized against team
- Integration dependencies and their fragility
- Genuinely-hard vs. unfamiliar-but-tractable, called out separately

### 9. Architecture & Data Card
- Architecture style + reason tied to stage/team/scale
- Database/API strategy at sizing level
- What breaks first at scale, and roughly when

## Security, Cost & Risk Cards

### 10. Security Assessment Card
- AuthN/AuthZ shape needed
- Compliance exposure
- AI-specific security concerns (if applicable)
- Launch-blocking issues, named explicitly

### 11. Cost Estimation Card
- Dev effort estimate
- Infra cost at real (not hypothetical) scale
- AI/token cost, if applicable, and its effect on unit economics
- Runway/burn vs. stated budget

### 12. Risk Register & Kill Criteria Card
- Risk register (market/technical/financial/legal/AI-dependency/vendor
  lock-in), specific to this idea
- Kill criteria: max budget, max timeline, minimum validation signal,
  minimum revenue/retention signal

## Plan/Proceed Check Card

### 13. Plan Soundness Card
*Use for: any domain, whenever a concrete plan (not just an idea) is
part of what's given. Independent of whether the idea itself validated.*
- Sequencing check (right order, or a step-out-of-order flagged)
- Dependencies (what each step actually needs to start, and its status)
- Timeline realism, checked against the Cost/Resource finding
- First concrete next action
- One-way-door steps flagged for extra scrutiny before taking them
- Verdict: sound / sound with one fix / not yet sound — with the
  specific fix if applicable

## Final Decision Card

### 14. Validation Report
*Use for: Full validation tier only. Assembles findings from every card
actually produced — never fabricated independently of them. Works for
any domain (business, technical, personal, policy, creative).*
- Detected domain and which modules were run vs. skipped, and why
- Per-track summary (Stage B tracks actually run)
- Plan Soundness summary (Stage C — reported separately from the idea
  verdict, even when both are strong)
- Top strengths (2-3, specific)
- Critical weaknesses (ranked by how much they change the outcome)
- Kill-criteria status (met / not yet met / not set)
- **Recommendation:** Proceed / Proceed-with-changes / Pivot / Hold /
  Kill — with the one or two findings that drove the call named
  explicitly, and the plan-soundness read stated even if it didn't
  change the call
- Next actions
