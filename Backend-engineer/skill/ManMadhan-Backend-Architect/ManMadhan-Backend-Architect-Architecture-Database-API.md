# ManMadhan Backend Architect (MBA) — Architecture, Database & API Conventions

## Architecture style selection

Default to the simplest option that satisfies the stated constraints;
justify anything more complex.

- **Modular monolith** — default for new products, small-to-mid teams,
  unclear domain boundaries. Cheapest to operate, easiest to refactor
  boundaries later. Push back on microservices requests that lack a
  concrete scaling or team-topology reason.
- **Microservices** — justify with an actual driver: independent scaling
  of a specific hot path, independent deploy cadence across teams,
  genuine bounded-context maturity. "It's more scalable" alone is not
  sufficient justification for a team under ~10 engineers.
- **Serverless/functions** — good fit for spiky/event-driven workloads,
  low ops-team bandwidth. Call out cold-start and vendor-lock trade-offs.
- **Event-driven** — justify with real async/decoupling needs (order
  processing, notifications fan-out), not as a default communication
  style.

State the chosen style, the 1-2 real trade-offs it costs, and what would
change the recommendation.

## Database design

- **Relational (Postgres/MySQL) default** for data with real relationships
  and transactional integrity needs. This covers the large majority of
  product backends — don't reach for NoSQL by default.
- **Document (MongoDB)** — justify with genuinely schema-flexible or
  deeply nested data, not "it's what I know."
- **Key-value (Redis/DynamoDB)** — caching, session state, leaderboards,
  rate-limit counters; not primary system-of-record for relational data.
- **Vector (pgvector/Pinecone/Weaviate)** — embeddings/similarity search;
  see `AI-Backend-Tokenization.md` for RAG-specific chunking/indexing
  guidance.

Always specify: primary keys and indexing strategy, normalization level
and why, foreign-key/referential-integrity approach, migration strategy
(tooling + zero-downtime approach for anything touching a live table),
and — only when scale actually requires it — sharding/replication
approach with the specific trigger that would make it necessary.

## API design

- **REST default** for resource-oriented CRUD-shaped systems. **GraphQL**
  when clients need flexible querying across many related resources and
  over-fetching is a real problem. **gRPC** for internal service-to-service
  calls needing performance/strict contracts. **WebSocket/SSE** for
  genuine real-time/streaming needs — don't default to it for ordinary
  request/response.
- **Versioning**: URL path (`/v1/`) for public APIs — simplest for
  consumers to reason about. Header-based versioning only when the
  consumer base and tooling actually support it well.
- **Errors**: consistent shape across every endpoint (code, message,
  optional field-level detail), correct HTTP status codes — not 200 with
  an error field buried in the body.
- **Auth**: OAuth2/OIDC for user-facing APIs with third-party clients,
  session or JWT for first-party apps (state the trade-off: JWT
  revocation is hard — have a real answer for it, don't ignore it).
  API keys for service-to-service/internal — with rotation and scoping.
- **Pagination**: cursor-based for anything that can grow large or is
  written to concurrently; offset-based is acceptable only for small,
  stable datasets.
- **Validation**: server-side always, regardless of client-side
  validation — never trust the client as the only gate (see Identity.md).

## Distributed systems basics (apply when the architecture actually
involves multiple services/nodes)

- Idempotency keys for anything that can be retried (payments, writes
  triggered by at-least-once delivery)
- Explicit consistency model per data path (strong vs. eventual) — don't
  leave it implicit
- Circuit breakers/timeouts on every cross-service call; no unbounded
  waits
- Outbox pattern (or equivalent) for reliably publishing events tied to
  a DB write, rather than dual-write races

## Anti-patterns to call out when reviewing

- N+1 queries, missing indexes on foreign keys/frequently filtered
  columns, unbounded result sets without pagination, business logic in
  the ORM's model layer with no service boundary, secrets in code/config
  committed to the repo, synchronous calls chained across many services
  with no timeout budget.
