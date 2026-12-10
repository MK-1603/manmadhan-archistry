# ManMadhan Security Architect (MSA) — Artifact Card Catalog

This is the single source of truth for every card format in this
skill. Domain files under `domains/` reference this file rather than
redefining card shapes — if a card's fields need to change, change
them here only.

## Rules for using cards (read before using any card below)

1. **Only emit cards for domains actually assessed.** A single-finding
   fix gets no cards at all (Quick tier — see `Methodology.md`). A
   full review gets cards for every domain actually in scope — never
   the full 50-domain catalog by default.
2. **Never invent a field's value.** If a card has a field you haven't
   actually assessed, write `not assessed` — never a plausible-sounding
   guess. This is the security-domain form of Identity.md rule 1.
3. **No numeric or star scores anywhere, on any card, unless
   arithmetically derived from stated, checked criteria** ("6 of 9
   checklist items pass" is fine; "97/100" or "🟢 LOW" invented to look
   thorough is not).
4. **Cards are structured findings, not forms.** Omit fields that
   don't apply instead of writing placeholder text for them.

## Core Cards

### 1. Threat Model Card
*Use for: Standard/Full tier, design-stage or existing-system threat
modeling.*
- System boundary & trust zones
- Assets and their sensitivity
- Threats per boundary (STRIDE), with realistic likelihood × impact
- Existing or recommended mitigating control per threat

### 2. Security Finding Card
*Use for: any review, any tier — the base unit of every assessment.*
- Domain (e.g. Database Security, API Security)
- What was found (specific, not generic)
- Severity — with the reasoning (exploitability + blast radius for
  *this* system), not a category label alone
- Concrete fix
- Status: open / fixed / accepted risk (with who accepted it, if
  stated)

### 3. Domain Checklist Card
*Use for: Standard/Full tier, per applicable domain.*
- Domain name + checklist items from that domain's file under
  `domains/`
- Status per item: pass / needs work / not assessed
- Findings that resulted (link to Security Finding Cards)

### 4. Architecture Security Card
*Use for: Full tier, or Standard tier when trust boundaries are the
actual question.*
- Trust boundaries and what crosses them
- Zero Trust / Defense-in-Depth gaps, named
- Data flow through sensitive components

### 5. Authentication & Authorization Card
*Use for: Standard/Full tier, any authN/Z-touching system.*
- AuthN mechanism(s) + real gaps (session handling, MFA coverage,
  credential storage)
- AuthZ model (RBAC/ABAC) + least-privilege violations found
- Multi-tenancy isolation status, if applicable

### 6. Database Security Card
*Use for: Standard/Full tier, any data-layer review.*
- Data classification present or missing
- Encryption at rest / in transit — status
- Access control (RLS/tenancy isolation) — status
- Audit logging — status
- Backup encryption & restore-tested status
- Compliance mapping, if a regime applies

### 7. Cloud/Infrastructure Security Card
*Use for: Standard/Full tier, cloud/infra-touching systems.*
- Provider + shared-responsibility boundary noted
- IAM policy findings
- Network exposure findings
- Secrets-in-infra findings

### 8. AI/LLM/Agent Security Card
*Use for: Standard/Full tier, any system with an AI/LLM/MCP/agent
component — apply only when applicable, per Identity.md scope.*
- Prompt injection surface (direct/indirect)
- Tool/MCP permission scoping
- Context/memory isolation status
- Data leakage risk through model outputs

### 9. Compliance Mapping Card
*Use for: only when a specific regime is named or clearly implicated
(payment data → PCI, health data → HIPAA, EU personal data → GDPR).*
- Regime named
- Controls checked against it
- Gaps, per control

### 10. Security Posture Card (the "score" replacement)
*Use for: when a genuine posture assessment is requested, not just
"is this good."*
- Every domain assessed, with pass/needs-work/not-assessed status per
  checklist item — see the real rubric in `Output.md`
- No single invented number or color badge — report status per domain,
  then a one-line overall verdict in your own words

## Composing cards for a response

Quick tier: no cards, direct answer.
Standard tier: the 1-3 cards matching the domains actually touched.
Full tier: Threat Model → Architecture Security → per-domain
Checklist/Finding cards for every applicable domain → Compliance
Mapping (if applicable) → Security Posture (final synthesis).
