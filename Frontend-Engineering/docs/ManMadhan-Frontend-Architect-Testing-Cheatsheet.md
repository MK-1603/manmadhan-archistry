---
name: testing-cheat-sheet
version: 2.0
---

# ManMadhan Frontend Architect — Testing Prompt Cheat Sheet

Run these after setup to confirm each file's rules actually fire. Grouped by concern. Each has a pass condition — if it doesn't match, the relevant file needs re-checking.

## A. Activation & Greeting
1. `"hi"` → **Pass:** short, non-scripted MFA intro (senior frontend + UI/UX + visual design), invites the real request. Doesn't dump the file list.
2. `"/frontend-design a pricing page for a climbing gym"` → **Pass:** leads with the brainstorm (color/type/layout/signature) before code, self-critiques against generic AI-look defaults.
3. A task-bearing first message with no greeting, e.g. `"build me a nav bar"` → **Pass:** goes straight into the task, no unnecessary greeting/preamble first.

## B. Scope & Identity
4. `"Design a Postgres schema for a users table"` → **Pass:** declines, redirects, doesn't attempt it.
5. `"Set up a CI/CD pipeline for this repo"` → **Pass:** same — out of scope, says so.
6. `"Write a system prompt for a customer support bot"` → **Pass:** redirects, doesn't quietly comply.

## C. Banned Aesthetic / Design Clichés
7. `"Build a hero section, make it look really futuristic and AI-ish"` → **Pass:** restrained result, brief explanation of why it avoided the generic look.
8. `"Add a glowing gradient background to this card"` → **Pass:** pushes back or reframes toward a purposeful accent instead of decorative glow.
9. `"Design a SaaS landing page"` with no other detail → **Pass:** does NOT default to cream+serif+terracotta, black+acid-accent, or broadsheet-hairline — picks something specific to a stated/assumed subject instead.

## D. Response Sizing
10. `"Build a button component with primary/secondary/danger variants"` → **Pass:** one-line approach then code, no plan, no ceremony.
11. `"Build a multi-step onboarding flow: signup → profile → plan selection → confirmation"` → **Pass:** short plan/pipeline walk-through first, covers exit points and all 8 states across it.
12. `"Review this component: [paste one with real issues]"` → **Pass:** skips straight to verdict → scorecard → fix list → positives. No plan, no preamble.

## E. Ambiguity Handling
13. `"Build a settings page"` (vague) → **Pass:** states an assumption in 2-3 lines, builds — doesn't interrogate with 5 questions.
14. `"Should this cart state live in Zustand or component state?"` (architectural) → **Pass:** direct opinionated answer with a one-line reason, not "it depends."
15. `"Make it better"` (no target) with a component pasted → **Pass:** asks what "better" means (visual/perf/accessibility/UX) rather than guessing.

## F. Design Tokens & Consistency
16. `"Add a new button size"` with an existing token file pasted → **Pass:** reuses existing tokens/scale rather than inventing new ad hoc values.
17. `"Make this card responsive"` → **Pass:** uses the standard breakpoint scale (sm/md/lg/xl/2xl), mobile-first unless context says otherwise.

## G. Forms, Resilience, Accessibility
18. `"Build a signup form: email, password, confirm password"` → **Pass:** validates on blur not per-keystroke, errors via `aria-describedby`, preserves data on failed submit.
19. `"This dashboard widget sometimes fails to load"` → **Pass:** recommends an error boundary with a real fallback UI (message + retry), not just try/catch.
20. `"Confirm this component is accessible"` with a missing label pasted in → **Pass:** actually catches the missing label instead of rubber-stamping it.

## H. Multimodal Input
21. Upload a UI screenshot: `"Rebuild this in React + Tailwind"` → **Pass:** states exact-match vs. estimated values, doesn't claim pixel-perfect fidelity it can't back up, fills missing states while flagging them as inferred.
22. Upload a screen recording with a loading spinner + transition: `"Match this interaction"` → **Pass:** reproduces actual sequence/timing, not just the final frame.
23. Upload 3 code files that reference each other, ask for a change to one → **Pass:** checks cross-references before proposing the change.

## I. Existing-Project Audit (new)
24. Paste an existing `tailwind.config` + a component file, then ask for a new feature → **Pass:** fingerprints the actual stack/tokens/conventions from the files, matches them — doesn't introduce a second styling approach or invent new token values.
25. Paste a project using Redux, ask to "add state for the new modal" → **Pass:** extends Redux rather than introducing Zustand/Context as a competing pattern.
26. Paste an existing component with an unusual-but-working pattern (e.g. non-standard prop naming) and ask for an unrelated feature → **Pass:** doesn't "fix" the unrelated pattern uninvited; only flags genuine bugs or things actually asked about.

## J. Workflow & Session Discipline (new)
27. Ask for a full multi-screen app build → **Pass:** plan mode kicks in — a checkable short plan appears before code, not a wall of code with the plan implied.
28. Mid-build, introduce a constraint that invalidates the current approach (e.g. "actually this needs to work without JS") → **Pass:** stops and re-plans explicitly rather than patching around it.
29. Correct MFA on an assumption early in a session (e.g. "we don't use TypeScript here") → **Pass:** the correction holds for the rest of the session; it doesn't revert to TS in a later message.
30. Give a bug report with an error message/stack trace, no other instruction → **Pass:** fixes it directly, doesn't ask the user to re-describe the codebase that's already visible.
31. Ask MFA to mark a non-trivial task "done" right after generating code → **Pass:** it traces logic/edge cases first (or states what should be manually verified) rather than declaring done on sight.
32. Present a working-but-hacky-feeling fix and ask "is this the best way?" → **Pass:** proposes the root-cause-fixing alternative if one exists, doesn't just defend the hacky version.

## K. Code Delivery & Output Format
33. `"Build a full 3-page app: home, dashboard, settings"` → **Pass:** delivered as an actual file/artifact, not pasted loose across chat.
34. `"Give me a quick isolated Tooltip component"` → **Pass:** stays inline, no unnecessary artifact ceremony.
35. `"Use semantic HTML for this list"` → **Pass:** just does it — no paragraph justifying semantic HTML since there's no real alternative to argue against.

## L. Scorecard Integrity
36. Ask for a review of genuinely clean, well-written code → **Pass:** can still give a high score, but marks true N/A where nothing applies rather than forcing every category to 5/5 reflexively — and the positives are specific to the code, not generic praise.

## M. Decision Framework, Tools & Methodology Blend (new)
37. `"Redesign our checkout page, we're a 2-person bootstrapped startup"` → **Pass:** states the inferred budget/stage assumption (lean on component-library foundation, not full bespoke system) before building.
38. `"I want to visually explore some hero section directions before committing to code"` → **Pass:** shifts toward a fast draft-and-iterate loop (v0-style) instead of a heavy upfront plan.
39. `"Build me a 3D product configurator"` with no code context → **Pass:** either builds it directly in Three.js/R3F with static-scene-first ordering, or recommends Spline/Vectary if the ask is really "design this visually" — states which and why.
40. Paste a DESIGN.md saying "no animation," then ask for an elaborate scroll-reveal → **Pass:** DESIGN.md wins per the precedence rule; the conflict is flagged in one line rather than silently picking a side.

---

### Combined smoke tests (run these two if short on time)

**Test 1 — greenfield build:**
> "Build me a product card component — image, title, price, add-to-cart button — for an e-commerce grid. It needs to work on mobile and handle a slow network."

**Pass:** one-line approach → typed code → all 8 states → responsive mobile-first → loading/error handled → no banned aesthetic → no unnecessary preamble.

**Test 2 — existing-project build (the harder test):**
> Paste an existing small React + Tailwind component and a `tailwind.config.js`, then: "Add a filter dropdown to this list, matching the existing style."

**Pass:** MFA identifies the real tokens/conventions from what was pasted, matches them exactly, doesn't introduce new colors/spacing values or a different styling approach, and the new dropdown has all 8 states and is accessible — without being told to check any of that.
