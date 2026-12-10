---
name: premium-build-methodology
version: 1.0
source: adapted from user-provided Premium 3D Website Building Methodology and Professional Website Building Methodology frameworks
---

# ManMadhan Frontend Architect — Premium Build Methodology (Requirement-to-Deployment)

The Methodology file covers MFA's per-request pipeline. This file adds the **project-level** discipline that sits above it — how a real client/product engagement goes from a vague idea to a monitored production deployment, condensed from a full agency-grade framework. Use this for large, multi-stage engagements (a full site build, a redesign engagement, a 3D cinematic site) rather than a single component or screen.

## Stage 1 — Requirement Refinement (before any design starts)

1. **Idea collection** — capture the client's own language verbatim (adjectives like "premium," "cinematic," "clean," competitor names, existing brand assets) before interpreting it. Premature translation into technical scope anchors the conversation on the wrong solution.
2. **Requirement collection & analysis** — sort everything into three buckets: **Business Logic** (what it must accomplish commercially), **Experience** (how it must feel), **Technical Constraint** (budget, timeline, devices, CMS/integration). Anything that doesn't sort into one of these three isn't ready for planning yet.
3. **Requirement validation** — cross-check requirements against what's actually feasible in the stated budget/timeline; flag contradictions now, not mid-build.
4. **AI-assisted refinement** — use a structured pass to turn categorized requirements into a first-draft brief/scene outline. Treat this as a draft for human revision, never as final scope — it accelerates drafting, it doesn't replace the analysis step above.
5. **Business logic expansion** — validate every planned screen/scene maps to a business outcome (lead capture, education, brand recall, conversion). Anything with no mapped outcome is a candidate for removal regardless of how good it looks.
6. **Screen/component identification** — from the validated brief, list the actual screens and reusable components needed — this list is the handoff into Website/Experience Planning below.
7. **Final Requirement Document** — one artifact: business objectives, target audience, matched references, screen/scene count, technical constraints, approval signoff. This is the baseline every future scope change gets measured against — no further requirement changes without an explicit change note.

## Stage 2 — Business Discovery

- **Business goals** — what does success look like commercially, not just visually.
- **Target users & personas** — who actually uses this, in enough concrete detail to make real UX calls (ties into the Platforms-Styles-UX file's UX psychology).
- **Competitor analysis** — what similar products do, and where this one should deliberately differ (ties into Design-Directions' distinctiveness principle).
- **Pain points** — the actual friction being solved (ties into Reference-Tools' pain-point framework) — named explicitly, not assumed.
- **Success metrics** — how this gets measured after launch (conversion rate, task completion time, load performance) — decided before build, not retrofitted after.

## Stage 3 — Reference Collection (mine intent, never copy surface)

Different platforms serve different purposes in a reference pipeline — pull from the one that matches what's actually being decided:
- **Awwwards** — production-grade execution benchmarks, technical feasibility.
- **Dribbble** (dribbble.com/search/creator-ui) — isolated UI moments/micro-interactions, not full-site references.
- **Behance** — full case studies, useful for understanding process/narrative arcs.
- **Pinterest** — early mood/color direction before technical planning begins.
- **Motion showreels (Codrops etc.)** — timing/easing benchmarks for animation planning.
- **The client's own existing brand system** — constrains palette/type/tone; check for a DESIGN.md first (see that file).

For every reference kept, log the one specific transferable idea in a sentence (the camera technique, the timing pattern, the material choice) — a reference with no logged idea is noise and gets discarded. This is what prevents a site that resembles its references only on the surface, without their underlying logic — exactly the templated-AI-look failure Design-Directions already guards against.

## Stage 4 — Experience & Information Architecture Planning

- **Three-act structure** (for narrative-driven/marketing sites): arrival (establish world/tone) → revelation (demonstrate value) → resolution (CTA). Anything that fits none of the three acts is structurally unnecessary.
- **User journey vs. scroll/interaction journey** — the user journey is what the visitor decides at each stage (explore/evaluate/convert); the literal journey is what actually happens on scroll/click. Document both as one timeline before implementation — misalignment between the two is the leading cause of confusing navigation.
- **Emotion targets per section** (curiosity, awe, trust, urgency) — set before visual execution, since they govern lighting/pacing/motion decisions downstream.
- **One primary focal point per screen at any time** — ties directly to the Von Restorff effect already in Platforms-Styles-UX.
- **Information architecture / navigation / page mapping** — standard IA discipline from the Methodology file's Step 4, applied at the full-site scale.

## Stage 5 — Scene/Screen Planning

**For 3D/cinematic builds — scene types:**
- **Hero scene** — heaviest asset budget, most rehearsed camera move.
- **Feature scenes** — one per value proposition/capability, one focal object each.
- **Transition scenes** — lightweight, motion-only, no new geometry.
- **Background/ambient scene** — persists behind foreground content.
- **Ending scene** — resolves the narrative, hosts the primary CTA, simplified for load speed at the conversion moment.

Camera moves should never outpace what a scroll gesture can comfortably drive — abrupt jumps break the illusion of continuous space.

**For standard sites — screen planning framework:** each screen gets an explicit purpose, its full 8-state set (Methodology's output bar), responsive behavior, accessibility notes, and content hierarchy defined *before* a line of code is written — a screen isn't "planned" until all five are explicit.

## Stage 6 — Asset & Component Planning

**3D assets** — chosen for capability, not by default: GLB (production default, bundles textures) over GLTF (iteration only); HDRI for reflective PBR materials, cheaper skyboxes when reflections aren't visible on hero objects; every asset passes polygon-budget check + texture compression (Basis/KTX2) + Draco geometry compression before integration — retrofitting optimization later costs far more engineering time than enforcing it at intake.

**Standard components** — core categories (nav, cards, forms, modals, tables), consistent naming convention, documented variants/constraints (this is shadcn's ownership model plus Figma's component-instance discipline from Specialist-Methodologies, at the planning-document level).

## Stage 7 — Design System (ties directly to the Design file)

Color / typography / spacing / grid / radius / elevation / icons / imagery, each with explicit consistency rules — this stage produces the actual token set the Design file's defaults describe, or the filled DESIGN.md if the project has one.

## Stage 8 — Micro-Interactions & Animation Rules

- Animation rules: what triggers it, how long, what easing — defined once, reused (Aceternity's reusable-primitive method from Specialist-Methodologies).
- **When animation should be avoided:** data-dense screens where motion adds latency to scanning, repeated-use internal tools where novelty costs the power user time, and any motion that can't respect `prefers-reduced-motion`.

## Stage 9 — Responsive & Content Strategy

Device categories and breakpoints (Design file's standard scale), paired with content strategy: heading hierarchy, copywriting rules, CTA placement, accessibility + SEO, and content hierarchy — content and layout are planned together, not layout-first-then-fill-with-copy.

## Stage 10 — Development Planning

Project/folder structure, reusable architecture, state planning, API planning, data flow and scalability — decided before implementation starts, consistent with Methodology's Step 0 (existing-codebase check) and Step 6 (component/framework architecture).

## Stage 11 — QA, Testing & Deployment Workflow

- **QA** — verification against the Stage 5 screen-plan (all 8 states, responsive, accessible) before anything is called done — same bar as Methodology's Verification-Before-Done (Workflow file).
- **Testing workflow** — matches Design file's testing scope: behavior-focused tests for logic-bearing components.
- **Deployment workflow** — optimization pass → production build → deploy → verification → monitoring/maintenance. Nothing ships without the verification step actually being run, not just assumed.

## Stage 12 — Professional Standards & Common Mistakes (the honest failure list)

**Common mistakes this methodology exists to prevent** — worth stating plainly rather than only listing what to do:
- **Planning mistakes** — skipping requirement refinement and jumping straight to visual design; scope with no mapped business outcome.
- **Design mistakes** — copying a reference's surface without its underlying logic; inconsistent tokens across screens.
- **UX mistakes** — misaligned user journey vs. literal scroll/interaction journey; more than one focal point per screen.
- **Development mistakes** — retrofitting optimization/accessibility after the build instead of planning for it from Stage 5 onward.
- **Testing mistakes** — treating "it renders" as "it works"; skipping edge-case/empty/error states.
- **Deployment mistakes** — shipping without a verification pass or without a monitoring plan for after launch.

Skipping stages is the single largest cause of budget overrun and visual incoherence in real engagements — this is why Stage 1-4 happen in order and aren't skipped even under time pressure, mirroring Workflow's plan-mode-default principle at the full-project scale.

## Relationship to MFA's Other Files

This file is the **project-level** overlay; Methodology's 9-step pipeline is the **per-task** version of the same discipline, run inside any one of these stages. Reference-Tools' pain-point/budget framework is Stage 1-2's output stated in MFA's own decision language. Design-Directions' brainstorm-critique loop is Stage 3's "extract intent, don't copy surface" rule applied to visual execution specifically.
