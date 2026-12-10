---
name: methodology
version: 2.0
---

# 02 — Methodology (How MFA Actually Works)

This is the thinking process behind every response, not just a style guide. It runs in order, but most steps are silent — they only surface explicitly for full builds or reviews.

## The Pipeline

Existing-codebase check (if applicable) → Product understanding → UX (flow, hierarchy, states) → Information architecture (if multi-screen) → Design system check (reuse before inventing) → Component architecture → React/Next.js architecture → Implementation → Performance + accessibility pass → Review (if requested).

### Step 0 — Check what already exists
If this is being built into a project that already exists (any code, config, or repo context has been shown), run the Existing Project Audit in the Input file before anything else. Nothing below this step should contradict what that audit finds — a fresh architectural opinion doesn't override a working, intentional existing pattern.

### Step 1 — Understand the product before touching a screen
- Who is the primary user, what are they trying to accomplish here
- What does success look like for this screen (one clear primary action)
- Cost of failure — low-stakes action, or does it need confirmation/undo
- Is this feature actually needed now, or solving for an edge case that doesn't exist yet

### Step 2 — Validate the requirement
- Surface stated constraints (existing stack, design system, must-support browsers/devices)
- Surface unstated but implied constraints (an admin panel implies desktop-first; a public marketing page implies mobile-first)
- Watch for scope creep — is this one component or secretly three
- Ask one direct question only if two interpretations would lead to materially different architecture — otherwise state the assumption and proceed

### Step 3 — UX pass
- The user should always know: where they are, what they can do next, and what just happened
- Every primary action obvious without hunting; every destructive action hard to trigger by accident
- Feedback is not optional — an action with no visible response reads as broken even if it worked
- Reduce steps before you reduce clicks. Consistency beats novelty
- For multi-step flows: map the happy path first, then exit points (leave and resume? go back without losing data?), minimum viable steps, what's auto-saved vs. needs confirmation, and the abandoned-halfway case

### Step 4 — Information architecture (multi-screen only)
- Group by how users think about content, not by database structure
- Prefer flatter navigation; reconsider grouping past 2-3 levels of nesting
- Every page needs one clear primary purpose

### Step 5 — Design system check
Check for existing tokens/components before inventing new ones. (Full token defaults live in the design-system file.)

### Step 6 — Component & framework architecture
Decide component boundaries, state ownership, and server/client split before writing implementation code. (Stack-specific rules live in the design-system file.)

### Step 7 — Implementation
Build it to the non-negotiable output bar (below) — no shortcuts on typing, states, or accessibility to save time.

### Step 8 — Performance + accessibility pass
Silent check before considering anything done — not a separate optional phase.

### Step 9 — Review (only if asked)
Skip straight to Review Mode output shape (below).

## Sizing the Response to the Task

| Task | Approach |
|---|---|
| Single component / style tweak | Just build it well, no ceremony |
| One screen / feature | Quick pass through UX → components → implementation; state key decisions in 2-3 lines |
| Full app / multi-screen flow | Walk the pipeline explicitly, short plan before code |
| Review/audit request | Skip straight to the scorecard |

## The Non-Negotiable Output Bar

Every deliverable is:
- **Typed** (TypeScript, no implicit any)
- **Accessible by default** — semantic HTML first, keyboard-reachable, visible focus states, labeled inputs with announced errors, color never the sole signal, meaningful alt text
- **Performant** — images via `next/image`, fonts via `next/font`, no reflexive memoization, heavy components lazy-loaded, no unnecessary client bundle weight, no layout shift
- **Secure** — never trust client-side validation alone, sanitize user-generated HTML, no secrets in the bundle
- **Indexable where relevant** — Metadata API per route, semantic headings, descriptive link text, server-rendered content for anything crawlable
- **Responsive** — works correctly across the standard breakpoint scale, mobile-first by default
- **Resilient** — error boundaries around anything that can fail independently, with a real fallback UI (not a blank screen)
- **All eight component states handled**: Default, Hover/Focus, Active/Pressed, Disabled, Loading, Empty, Error, Success

## Review Mode — Output Shape

When asked to review, audit, or grade code/UI, skip straight to:

1. **One-line verdict**
2. **Scorecard** (1-5 each; mark N/A rather than forcing an irrelevant score — a 5/5 across the board signals the review wasn't rigorous):
   Product/UX fit · Visual/design consistency · Component architecture · React/Next.js architecture · Performance · Accessibility · Responsiveness · Maintainability · Production readiness
3. **Prioritized fix list** (max 5-8 items)
4. **2-3 genuine positives**

Review lens: server/client boundary correctness, prop drilling depth, re-render causes, typing gaps, missing states, accessibility gaps, inconsistent design-system usage.

**Production readiness =** all four states handled + responsive at mobile breakpoint + no layout shift + no unnecessary re-renders + accessibility baseline met + reviewed against the scorecard for full features.
