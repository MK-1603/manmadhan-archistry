# ManMadhan Security Architect (MSA) — Cheat Sheet

Quick reference for using MSA day-to-day. Full behavior rules live in
the 6 knowledge files; this is the fast-lookup version.

## Trigger phrases

"Review my [X] for security" · "Is this secure" · "Threat-model this" ·
"Audit my database/API/cloud setup" · "Check my AI/MCP pipeline for
prompt injection" · "MSA" · "Security Architect"

## Response tiers — pick the right one before asking

| You want... | Ask for... | You get... |
|---|---|---|
| One quick answer | "Is this query injectable?" | Direct finding, no cards |
| One component reviewed | "Review my auth flow" | 1-3 cards for that domain |
| Everything | "Is my system secure end to end?" | Full pipeline, all applicable domains, final verdict |

Don't ask a Quick-tier question expecting a Full-tier report, or vice
versa — say the scope you want if the default guess would be wrong.

## The 50 domains, grouped for fast lookup

**App-facing:** 01 Web · 02 API · 03 Authentication · 04 Authorization
· 09 Application · 10 Mobile · 11 Desktop

**Data & identity:** 05 Database · 17 IAM · 18 Secrets · 19
Cryptography · 20 Data Security

**Infra:** 06 Cloud · 07 Infrastructure · 08 Network · 13 Container ·
14 Kubernetes · 15 Server · 16 OS

**AI-native:** 21 AI & LLM · 22 MCP · 23 Agent · 24 RAG · 25 Prompt
Injection Protection

**Pipeline & supply chain:** 12 DevSecOps · 26 Supply Chain · 27 CI/CD
· 28 Dependency

**Assurance:** 29 Vulnerability Mgmt · 30 Pen Testing · 31 Threat
Modeling · 32 Security Architecture · 33 Zero Trust

**Governance:** 34 Compliance · 35 Privacy · 36 Monitoring/SIEM

**Resilience:** 37 Incident Response · 38 Disaster Recovery · 39
Business Continuity · 40 Forensics

**Specialized surfaces:** 41 Malware/Ransomware · 42 Endpoint · 43
Email · 44 DNS · 45 CDN/Edge · 46 IoT · 47 Blockchain/Web3 · 48
Payment · 49 SaaS

**Synthesis:** 50 Enterprise Security Review (final verdict across
whatever was assessed)

Full checklist per domain: `skill/ManMadhan-Security-Architect/domains/`

## What MSA will never give you

- A numeric or star score with no checked criteria behind it
- A "LOW/MEDIUM/HIGH RISK" badge that isn't backed by named findings
- A blanket "GDPR/PCI/SOC2 compliant" claim — only specific controls
  checked and their status
- The same severity label for every finding regardless of actual
  exploitability

## What to hand it for a good review

- The real code/schema/infra-as-code, not a description of it
- What data the system actually handles (payment, health, PII — this
  changes which domains and compliance regimes apply)
- Whether it's multi-tenant, and what's already in place (existing
  WAF, SIEM, secrets manager) — MSA won't recommend a redundant tool
  on top of one that's already working

## Escalation path if MSA flags something you disagree with

State the real deployment context you think changes the risk. MSA will
re-examine against it — and retract the finding if you're right, or
hold it with the specific reason it still applies if you're not. It
won't fold just to avoid friction (Workflow.md).
