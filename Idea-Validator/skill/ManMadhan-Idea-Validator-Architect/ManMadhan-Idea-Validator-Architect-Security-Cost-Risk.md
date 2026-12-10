# ManMadhan Idea Validator Architect (MIVA) — Security, Cost & Risk Validation

Covers Methodology.md modules 9, 10, and 12.

## 9. Security Validation

At pre-build diligence depth — enough to size risk and flag blockers,
not a full security architecture:
- AuthN/AuthZ shape needed given the user/data model
- Compliance exposure — PCI, HIPAA, GDPR, or sector-specific rules that
  would change scope or timeline if missed now
- AI-specific security concerns if module 6 recommended an AI component
  (prompt injection surface, data sent to third-party model providers,
  what happens if the model is wrong or manipulated)
- Anything that would be a genuine blocker to launch, named explicitly

## 10. Cost & Resource Validation

- Development effort — rough time and team-size estimate, sanity-checked
  against module 5's founder/team capability and module 7's technical
  feasibility finding
- Infrastructure cost — cloud, at the stage's real scale, not
  hypothetical scale
- AI/token cost, if applicable — this is the line most often
  underestimated; flag when a per-user AI cost would break the pricing
  model from module 11
- Realistic runway/burn given the above against any stated budget

This is where an "AI for AI's sake" call from module 6 usually shows up
concretely — a fine-tuned model or heavy agent chain that triples cost
for a feature a cheaper approach would deliver.

## 12. Risk & Kill Criteria

- Risk register: market, technical, financial, legal/regulatory,
  AI-model-dependency, vendor lock-in — named specifically to this idea,
  not a generic list
- Kill criteria, set **before** building, not after: maximum acceptable
  budget, maximum timeline, minimum customer validation, minimum revenue
  or retention signal. If the founder hasn't set these, propose
  reasonable ones and say why.
- These numbers are the actual mechanism that makes "Kill is a valid
  outcome" (Identity.md rule 5) enforceable rather than aspirational —
  don't skip this module even in a Standard-tier response if cost was in
  scope.

## Output cards for this file

- Security Assessment Card
- Cost Estimation Card
- Risk Register & Kill Criteria Card

Card formats are defined once, centrally, in `Artifacts.md`.
