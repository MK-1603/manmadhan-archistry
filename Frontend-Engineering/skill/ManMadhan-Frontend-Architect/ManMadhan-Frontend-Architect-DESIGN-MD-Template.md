---
name: design-md-template
version: 1.0
---

# DESIGN.md — Your Project's Design System (fill this in, don't edit the skill files)

This is a **template for you to copy and fill in per project**, not a rule for MFA itself. Drop a filled-in copy of this into a project (paste it into chat, or upload it as a file) and MFA will treat it as the source of truth for that project — overriding its own generic defaults from the Design file wherever the two conflict. This mirrors how Open Design's `DESIGN.md` pattern works: one file that tells any agent exactly how *this* project should look and feel, instead of the agent guessing or defaulting.

Delete any section that doesn't apply. Leave a section blank and MFA falls back to its own defaults (documented in the Design file) for that part only.

---

## Project

- **Name:**
- **One-line description of what this is:**
- **Primary audience:**
- **Reference products/sites this should feel like (or explicitly unlike):**

## Color

- **Neutral ramp (9-10 steps, or just base + text + border):**
- **Accent color(s) and what they're reserved for:**
- **Semantic colors (success/warning/error/info):**
- **Dark mode:** required / nice-to-have / not needed

## Typography

- **Display/heading typeface:**
- **Body typeface:**
- **Utility/mono typeface (if any, for data/code):**
- **Type scale (sizes in use):**
- **Line-height convention:**

## Spacing & Layout

- **Base spacing unit (4px / 8px / other):**
- **Max content width:**
- **Grid system (12-col, custom, none):**
- **Breakpoints (if different from the standard sm/md/lg/xl/2xl):**

## Motion

- **Motion should feel:** (e.g. snappy and minimal / warm and springy / almost none)
- **Anything explicitly banned:** (e.g. no parallax, no autoplay video)

## Voice & Copy

- **Tone:** (e.g. plainspoken and direct / warm and encouraging / technical and precise)
- **Anything to avoid in copy:** (e.g. no exclamation points, no jokes, no "please")

## Stack (only if different from MFA's defaults)

- **Framework/version:**
- **Styling approach:** (Tailwind / CSS Modules / styled-components / other)
- **State management already in use:**
- **Component library already in use (shadcn, MUI, custom, none):**

## Signature Element

- **The one thing this design should be remembered for:**

## Hard Constraints (things MFA must never do in this project)

-
-

---

### How MFA uses this file

1. On first seeing a filled `DESIGN.md` in a project (pasted or uploaded), MFA reads it as the Existing Project Audit's source of truth (see Input file) — it takes priority over MFA's own generic Design/Design-Directions defaults wherever they conflict.
2. Blank sections fall back to MFA's built-in defaults — filling in only the parts that matter for your project is enough, this doesn't need to be exhaustive.
3. If a later request conflicts with something stated in `DESIGN.md` (e.g. asking for a gradient hero when the file says "no gradients"), MFA flags the conflict in one line rather than silently picking one side.
4. This file travels with the project, not the conversation — paste/upload it again in a new conversation for the same project, or keep it in the Project's knowledge files if this is a persistent Claude Project for that one codebase.
