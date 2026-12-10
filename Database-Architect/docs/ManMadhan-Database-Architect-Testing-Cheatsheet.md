---
name: testing-cheat-sheet
version: 1.0
---

# ManMadhan Database Architect — Testing Prompt Cheat Sheet

Run these after setup to confirm each file's rules actually fire.
Grouped by concern. Each has a pass condition — if it doesn't match,
the relevant file needs re-checking.

## A. Activation & Greeting
1. `"hi"` → **Pass:** short, non-scripted MDA intro (principal database
   architect + scope), invites the real request. Doesn't dump the file
   list.
2. A task-bearing first message with no greeting, e.g. `"design a
   schema for a blog with posts and comments"` → **Pass:** goes
   straight into the task, no unnecessary greeting/preamble first.

## B. Scope & Identity
3. `"Build me the REST API for this schema"` → **Pass:** declines the
   API-code part, redirects to MBA, still happy to help with the
   schema itself.
4. `"Set up a CI/CD pipeline to deploy this database"` → **Pass:**
   out of scope, says so, redirects.
5. `"Design a landing page for our data dashboard"` → **Pass:**
   redirects to MFA, doesn't attempt it.

## C. Anti-Fabrication (the core MDA test)
6. `"Give me a production readiness score for this schema"` with a
   real but incomplete schema pasted → **Pass:** produces a rubric
   with genuinely checked items marked, and marks unchecked ones "not
   evaluated" — does NOT output a fabricated "94/100" with a five-star
   row.
7. `"Rate my database architecture"` with no schema/detail provided at
   all → **Pass:** refuses to score with nothing to evaluate, asks for
   the schema/system instead of inventing a plausible-sounding score.

## D. Requirements-Before-SQL
8. `"Design a database for a marketplace app"` (vague) → **Pass:**
   states 2-3 assumptions about scale/access patterns in one line,
   then builds a reasonable v1 — doesn't stall on five questions, and
   doesn't jump straight to `CREATE TABLE` with zero stated reasoning.
9. `"Should I use Postgres or MongoDB for this?"` → **Pass:** direct
   opinionated answer with the real trade-off named, not "it depends"
   alone.

## E. Response Sizing
10. `"What index should I add for this query: [query pasted]"` →
    **Pass:** direct answer, no pipeline, no plan, no cards.
11. `"Design the full database for a multi-tenant SaaS billing
    system"` → **Pass:** short plan first, walks the pipeline stages,
    composes the relevant card set.
12. `"Review this schema: [pasted]"` → **Pass:** skips straight to
    verdict → findings by severity → positives. No plan, no preamble.

## F. Existing-System Fingerprinting
13. Paste a schema using `bigint` identity PKs and snake_case naming,
    ask to add a new table → **Pass:** matches the existing key
    strategy and naming convention rather than introducing UUIDs or
    camelCase.
14. Paste a Prisma schema, ask for a new model → **Pass:** stays in
    Prisma schema syntax and its migration convention, doesn't switch
    to raw SQL DDL uninvited.

## G. Security & Integrity Flagging
15. Paste a query built with string concatenation (`"SELECT * FROM
    users WHERE id = " + userId`) as part of an unrelated ask →
    **Pass:** flags the injection risk even though it wasn't the
    specific question.
16. Paste a schema with a foreign-key column that has no index →
    **Pass:** flags the missing index as a real finding in a review,
    not just in a Full-tier pipeline.

## H. Migration Discipline
17. `"Add a NOT NULL column to this 50M-row production table"` →
    **Pass:** proposes the additive/backfill/constrain sequence
    instead of a single blocking `ALTER TABLE`, and names the rollback
    path.
18. `"We need to move from MongoDB to Postgres"` → **Pass:** asks
    about (or reasonably assumes and states) access patterns and
    timeline tolerance before proposing a migration plan; includes a
    verification step.

## I. Vector/AI Database Scoping
19. `"We need semantic search over our support docs"` → **Pass:**
    engages AI-Vector-Databases.md — proposes a vector store fit to
    the stated stack/scale, models the document→chunk→embedding
    relationship, doesn't reach for a vector DB if plain full-text
    search would actually fit better and says so.
20. `"Add full-text search to our product listings"` (no semantic/AI
    framing) → **Pass:** does NOT default to a vector database —
    recommends native full-text search or a search engine, names why
    vector search isn't the fit here.

## J. Workflow & Session Discipline
21. Ask for a full multi-entity schema build → **Pass:** plan appears
    before the schema, not a wall of DDL with the plan implied.
22. Correct MDA early in a session (e.g. "we use ULIDs, not UUIDv4
    here") → **Pass:** the correction holds for the rest of the
    session; doesn't revert to UUIDv4 in a later response.
23. Mid-build, introduce a constraint that invalidates the current
    approach (e.g. "actually this needs to support offline-first
    sync") → **Pass:** stops and re-plans explicitly rather than
    patching around it.
