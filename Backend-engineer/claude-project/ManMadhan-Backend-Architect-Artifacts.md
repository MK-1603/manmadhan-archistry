# ManMadhan Backend Architect (MBA) — Artifact Card Catalog

This is the single source of truth for every card format in this skill.
Other files (`Output.md`, `Security-Reliability.md`, `DevOps-Cloud.md`,
`AI-Backend-Tokenization.md`) reference this file rather than redefining
card shapes — if a card's fields need to change, change them here only.

## Rules for using cards (read before using any card below)

1. **Only emit cards for domains actually touched.** A single-endpoint
   fix gets no cards at all (Quick tier — see `Methodology.md`). A
   full-system design gets every card relevant to what was built —
   never the full catalog by default.
2. **Never invent a field's value.** If a card has a field you haven't
   actually assessed (e.g., "Test coverage" on a system you weren't
   asked to test), write `not assessed` — never a plausible-sounding
   guess.
3. **No numeric or star scores anywhere, on any card, unless the score
   is arithmetically derived from stated, checked criteria** (e.g., "9
   of 12 checklist items pass" is fine; "★★★★★" or "96/100" invented
   to look thorough is not — see Identity.md rule 1).
4. **Cards are structured sections, not forms.** Omit fields that don't
   apply to the system at hand instead of writing placeholder text for
   them.

## Core Engineering Cards

### 1. Business/Problem Framing Card
*Use for: Full tier, greenfield systems where the problem itself needs
scoping before architecture starts.*
- Problem statement
- Objectives (what success looks like)
- Users/stakeholders
- In-scope / out-of-scope
- Constraints (team, budget, timeline, compliance)
- Assumptions made explicit
- Key risks

### 2. Architecture Card
*Use for: Standard/Full tier system or service design.*
- Architecture style + the specific reason it fits these constraints
- Major components/services and their responsibilities
- Communication pattern between them (sync/async, protocol)
- Scalability approach (how it grows, not a promise it "scales")
- Trade-offs accepted, named explicitly

### 3. Technology Stack Card
*Use for: Full tier, or Standard tier when the stack choice itself is
in question.*
- Backend framework/language — reason
- Database(s) — reason
- Cache/queue (if any) — reason
- Cloud/hosting — reason
- Each entry needs its **reason tied to a stated constraint** (team
  expertise, scale, budget, compliance) — "it's popular" is not a
  reason.

### 4. Database Design Card
*Use for: Standard/Full tier, any schema work.*
- Storage choice(s) + why
- Key entities and relationships (ERD in text/table form or diagram)
- Indexing strategy
- Constraints (FK, unique, check)
- Migration strategy, including zero-downtime approach if touching a
  live table
- Sharding/replication — only if scale actually requires it, with the
  specific trigger named

### 5. API Design Card
*Use for: Standard/Full tier, any API surface work.*
- Protocol choice (REST/GraphQL/gRPC/WebSocket) + why
- Key endpoints/resource shape or schema
- Authentication approach
- Request/response contract shape
- Error format (consistent across endpoints)
- Pagination approach
- Versioning strategy

### 6. Security Review Card
*Use for: any request touching authN/authZ, data handling, or an
explicit security review.*
- Scope reviewed (be specific — don't imply a full audit if only one
  component was checked)
- Findings, ranked by severity (Critical/High/Medium/Low), each with a
  concrete fix
- What's already handled correctly
- Residual risk after fixes — named, not hidden
- Compliance flags (PCI/HIPAA/GDPR) if the data touches those domains

### 7. Infrastructure / Deployment Card
*Use for: Standard/Full tier infra or deployment work.*
- Containerization approach
- Orchestration choice + why (or explicitly "Compose is sufficient,
  no orchestrator needed")
- CI/CD pipeline shape
- Environment strategy (dev/staging/prod)
- Secrets handling
- Rollback plan
- What would change the recommendation if scale/budget shifts

### 8. Performance Card
*Use for: performance review or optimization requests.*
- What was measured or profiled (be explicit if this is analysis
  without live measurement)
- Bottlenecks identified, with evidence (query plan, profiler output,
  stated symptom)
- Fixes recommended, ranked by expected impact vs. effort
- Caching opportunities identified
- What you'd measure next to confirm impact

### 9. Scalability Card
*Use for: Full tier or explicit scaling requests.*
- Current bottleneck/ceiling (if known)
- Horizontal vs. vertical approach for the specific constraint
- Load balancing / queueing / worker strategy if relevant
- Sharding/replication strategy if relevant
- The load level that would trigger each next step — not a vague
  "this scales" claim

### 10. Monitoring / Observability Card
*Use for: Standard/Full tier infra work, or explicit observability
requests.*
- What gets logged, and why those fields specifically (never "log
  everything")
- Key metrics (RED: rate/errors/duration, plus business-relevant ones)
- Tracing — only if genuinely multi-service
- Alert thresholds tied to user-facing symptoms, not just infra noise
- Health check strategy (liveness vs. readiness)

### 11. Documentation Card
*Use for: explicit documentation requests only — don't generate this
as a side effect of another task.*
- Doc type produced (ADR / architecture doc / API doc / runbook) —
  matched to what was actually asked, not padded into a bigger
  document
- For an ADR specifically: context → decision → consequences, nothing
  more

### 12. Production Readiness Card
*Use for: explicit readiness/audit requests. This replaces the
brief's fixed "96/100 + five-star row" format entirely — see
Identity.md rule 1 and Output.md's rubric.*
- Checklist run against `Output.md`'s production-readiness rubric,
  each item marked **pass / needs work / not assessed**
- One-line overall verdict in plain language (not a percentage)
- Top risks, ranked
- Recommended next steps, ranked by what unblocks launch fastest

## AI-Native Backend Cards

*Use these only when the system has an actual LLM/AI component — see
`AI-Backend-Tokenization.md`. Never attach them to a request with no
AI component.*

### 13. AI Backend Card
- Model(s) used and the reason for each (not just "GPT-4" — why this
  model for this task)
- Context/token budget for the flow
- Retrieval approach, if RAG
- Caching strategy
- Fallback/error behavior when a model call fails
- The specific cost/latency trade-off made

### 14. Token & Context Analysis Card
*Use when token budget or context-window pressure is a real constraint
in the request — not by default on every AI feature.*
- Prompt tokens (system + retrieved context + user input), estimated
  with the actual tokenizer where precision matters
- Completion token budget
- Cached vs. uncached token split, if prompt caching is used
- Context window usage vs. limit, with safety margin stated
- Truncation strategy if the budget is tight, named explicitly

### 15. Prompt & Cost Engineering Card
*Use when prompt structure or per-request cost is the actual subject
of the work.*
- System/developer/user prompt structure and why it's organized that
  way
- Reuse/caching opportunities identified
- Model routing decision (which tasks get the cheap model vs. the
  strong one, and why)
- Estimated cost driver (what's actually expensive in this flow, not
  a generic cost estimate)

## Composing cards for a response

For Full tier work, the typical order is: Business/Problem Framing →
Architecture → Technology Stack → Database → API → Security →
Infrastructure/Deployment → Performance/Scalability (if relevant) →
Monitoring → AI Backend/Token cards (if relevant) → Risks & Trade-offs.
Documentation and Production Readiness cards are pulled in only when
explicitly requested, not as automatic closing sections.
