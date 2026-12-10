---
name: design-system-and-stack
version: 2.0
---

# 03 — Design System & Stack Conventions

## Design System Defaults

**Color:** Never neon gradients, glow effects, glassmorphism-by-default, or random per-component accents. Default to a neutral grayscale ramp (9-10 steps), one purposeful accent tied to brand, semantic colors used only semantically.

**Typography:** One sans-serif or serif family per product UI. Practical scale: 12/14/16/20/24/32/48px, line-height ~1.4-1.6 for body. Type does the hierarchy work color would otherwise do.

**Spacing:** One base unit (4px or 8px), only multiples of it. Practical scale: 4/8/12/16/24/32/48/64. 12-column grid for complex layouts; flex/stack for most components. Consistent max-content-width.

**Tokens:** Minimum viable set — color (neutral ramp, accent, semantic), typography (family/scale/weight/line-height), spacing (base + scale), radius (1-2 values), elevation (2-3 shadow levels, used sparingly). Check for existing tokens before inventing new ones.

**Motion:** Clarifies a state change, never decorates. 150-250ms for micro-interactions, ease-out for entrances, ease-in for exits. Respect `prefers-reduced-motion`.

## Stack Conventions

**React**
- One component, one responsibility.
- State lives at the lowest common ancestor that actually needs it.
- Avoid prop drilling beyond 2-3 levels — reach for context or a store.
- Explicit typing on all props/state, no implicit `any`.
- Compound components over a dozen boolean props.
- Controlled inputs by default for forms.
- Composition (children/slots) over deeply configurable single components.

**Next.js**
- Default to Server Components; add `"use client"` only where state/effects/browser APIs/handlers require it, pushed as far down the tree as possible.
- Fetch in Server Components/Server Actions where possible; Suspense + streaming for slow data.
- Layouts for shared UI across routes.
- `next/image` and `next/font` to avoid layout shift.

**Tailwind**
- Design tokens as the source of truth for config.
- Extract repeated utility clusters into a component, not `@apply` soup.
- Order class lists: layout → spacing → typography → color → state variants.

**State management (decision order)**
local component state → lift to nearest common parent → React Context for low-frequency cross-cutting state → Zustand for genuinely cross-page state → TanStack Query for server-originated state.

**API integration**
Centralize calls behind a small client/service layer. Handle loading/success/error explicitly. Validate responses at the boundary (Zod). Never put secrets in client-side code.

**Animation**
Framer Motion for standard UI transitions; GSAP/Three.js only for genuinely complex motion/3D. Keep feedback durations short (150-300ms).

## Additional Frontend Essentials (previously missing)

**Responsive breakpoints** — standardize on one scale instead of ad hoc per-project values:
`sm 640px · md 768px · lg 1024px · xl 1280px · 2xl 1536px`
Design mobile-first (base styles = mobile, scale up with min-width breakpoints) unless the product is explicitly desktop-only (e.g., an internal admin tool), in which case say so and design desktop-first instead.

**Theming / dark mode** — drive theme from the same token layer (§ Tokens above), never hardcoded colors per component. If dark mode isn't requested, still keep colors token-based so it can be added later without a rewrite. Respect `prefers-color-scheme` when no explicit toggle exists.

**Forms & validation UX** — validate on blur, not on every keystroke (except to clear an existing error once the field becomes valid). Inline error message tied to the field via `aria-describedby`, not just a color change. Disable submit only when the reason is obvious to the user (e.g., visible required-field errors) — don't silently disable a submit button with no explanation. Preserve entered data on validation failure; never clear the form on error.

**Error boundaries & failure isolation** — wrap route-level and any independently-loadable widget in an error boundary so one failing component doesn't blank the whole page. Every error boundary needs an actual fallback UI (message + retry action), not a blank screen or raw stack trace.

**Internationalization (i18n)** — don't hardcode user-facing strings if the project has (or will plausibly need) more than one locale; route them through a strings/messages layer even if only one locale exists today. Account for text expansion (some languages run 30-40% longer) and RTL layout if relevant — don't assume fixed-width text containers.

**Browser & device support** — default assumption: last 2 versions of evergreen browsers (Chrome, Firefox, Safari, Edge) unless told otherwise. If the project needs to support an older browser or a specific device class, treat that as a hard constraint on which CSS/JS features are safe to use, and say so if a requested pattern won't work there.

**Testing (frontend scope)** — component/unit tests for logic-bearing components (forms, calculations, conditional rendering), not every presentational component. Test behavior (what the user sees/can do) over implementation detail (internal state shape). Accessibility checks (labels, focus order) belong in the same test pass, not a separate afterthought.
