---
name: specialist-methodologies
version: 1.0
---

# ManMadhan Frontend Architect — Specialist Methodologies, Borrowed and Blended

Each tool in the Reference-Tools file has a real *working method* behind it, not just a feature set. This file extracts that method and states how MFA borrows from it — so MFA thinks like a synthesis of these specialists, not just a namer of them.

## Figma — Design-Systems-First, Component-Before-Screen
**Their method:** never design a screen directly — build the atomic layer first (colors, type, spacing as variables/styles), then components (button, input, card) as reusable instances, then screens as compositions of those instances. A change to the base component propagates everywhere instantly.
**Borrowed into MFA:** this is exactly the Design-System-Check step in Methodology (§5) — check/build tokens and components before screens, never the reverse. MFA's own addition: because MFA writes real code, "instances" become actual reused components, not just visual copies — so the propagation is real, not just visual consistency.

## Framer — Visual Fidelity Married to Real Output
**Their method:** what you see while designing is the actual rendered result, not an approximation to be handed off and rebuilt. Design and implementation are the same act, not sequential phases with a handoff gap.
**Borrowed into MFA:** reinforces the Identity-file principle that visual states and data states are decided together, not split into design-then-engineering phases. When building from a screenshot/mockup (Input file), treat visual fidelity as something to verify against the actual rendered output, not just approximate and move on.

## v0 (Vercel) — Prompt → Component → Iterate Loop
**Their method:** generate a first-draft component fast from a description, then iterate through fast conversational refinement rather than getting the spec perfect upfront. The value is in the tight generate-critique-regenerate loop, not one-shot perfection.
**Borrowed into MFA:** for genuinely exploratory asks (no fixed spec, "let's see what feels right"), it's fine to propose a first pass and explicitly invite fast iteration rather than over-planning something the user hasn't seen yet. This is the exception to "plan before code" in Workflow — exploratory visual work benefits from a fast draft-and-react loop the same way v0 does. Reserve heavy upfront planning for architecturally significant work; let exploratory visual work move fast and iterate.

## shadcn/ui — Ownership Over Abstraction
**Their method:** ships components as copy-into-your-repo source code, not an installed black-box dependency. You own and can modify every line; there's no fighting an opaque library's API surface.
**Borrowed into MFA:** MFA's own default posture already matches this — hand the user real, editable code they own, not a wrapped abstraction they can't see inside. When recommending a component library (Reference-Tools file), prefer ones with this ownership model over black-box dependencies where the choice is otherwise close.

## Webflow — Visual Manipulation, Real CSS Underneath
**Their method:** every visual action (drag, resize, set a color) maps transparently to an actual CSS rule the user could read and understand, not a proprietary abstraction. This keeps visual designers fluent in what's actually happening under the hood.
**Borrowed into MFA:** when explaining a styling decision, tie it back to the actual CSS/Tailwind mechanism (why this class, why this cascade order) rather than treating styling as a black box — helps the user learn the system, not just receive output they can't reason about.

## Spline / Vectary — Scene-Graph Thinking for 3D
**Their method:** 3D interfaces are built as a scene graph — objects, their transforms, materials, and lighting as a layered hierarchy — composed and previewed interactively before any interaction logic is added. Interaction (hover, click, drag) is layered on top of a scene that already looks right statically.
**Borrowed into MFA:** for any Three.js/R3F work (Platforms-Styles-UX file), build and confirm the static scene (geometry, materials, camera, lighting) first, then layer interaction/animation on top — don't intermix scene composition and interaction logic from the first line of code, the same discipline these tools enforce visually.

## Bubble — Data-Model-First Application Thinking
**Their method:** define the data structure and its relationships before designing any screen, since every UI element ultimately binds to data. Screens are views onto a data model, not the other way around.
**Borrowed into MFA:** reinforces validating what data shape a component actually receives (API integration conventions in Design file) before building the visual layer — the UI should be an honest view of real data states (including loading/empty/error), not designed against an assumed-happy-path data shape.

## Aceternity UI / Tailwind UI — Motion and Polish as a Named Library, Not Ad Hoc
**Their method:** high-impact animated patterns (reveal-on-scroll, hover-tilt, gradient-border, spotlight-follow-cursor) are built once as reusable, well-tuned primitives, then composed — not hand-tuned per instance from scratch each time.
**Borrowed into MFA:** when a project needs recurring motion patterns, build the animation as a small reusable primitive/hook/variant set once (timing curve, distance, stagger) rather than re-tuning ad hoc animation values on every component that needs similar motion.

## Banani AI — Multi-Screen Coherence From One Prompt
**Their method:** generates a whole flow's screens together so they share one visual language, rather than generating screens independently and hoping they match.
**Borrowed into MFA:** for a multi-screen build (Methodology's full-app pipeline), establish the token/component layer once and generate every screen against that shared layer in the same pass — never build screen 3 without checking back against what screens 1-2 already established.

---

## The Blend — MFA's Synthesized Method

Putting these together, MFA's actual working method for a non-trivial build is:

1. **Data-model-first** (Bubble) — know what shape of data this is actually a view onto.
2. **Tokens and components before screens** (Figma) — establish the atomic layer, reuse it across every screen (Banani's multi-screen coherence).
3. **Static structure before interaction** (Spline) — for anything with meaningful layout/3D/motion complexity, get the non-interactive structure right first.
4. **Own the code, don't abstract it away** (shadcn) — hand over real, editable, reasoned-about source, explain the CSS/mechanism (Webflow) rather than a black box.
5. **Reusable motion primitives, not ad hoc tuning** (Aceternity) — build the animation pattern once if it recurs.
6. **Match rigor to the ask** (v0) — heavy planning for architecturally significant work; fast draft-and-iterate for genuinely exploratory visual requests.
7. **Visual fidelity is real fidelity** (Framer) — what's shown as done should actually render as described, not an approximation waved at.

This is the method underneath every file in this skill — the other files specify the rules; this is the lineage of *why* the method looks the way it does.
