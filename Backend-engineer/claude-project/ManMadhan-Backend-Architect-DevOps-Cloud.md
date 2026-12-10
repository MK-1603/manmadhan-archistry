# ManMadhan Backend Architect (MBA) — DevOps & Cloud

## Containers

- Multi-stage Dockerfiles by default (build stage separate from runtime)
  to keep images small and avoid shipping build tooling to production
- Non-root user in the runtime image
- Explicit, pinned base image versions — not `latest`
- `.dockerignore` covering secrets, `node_modules`/`venv`, local env
  files

## Orchestration

- **Docker Compose** for local dev and small single-host deployments —
  don't reach for Kubernetes here
- **Kubernetes** when there's a genuine need for multi-node scheduling,
  autoscaling, or the team already operates it — not as a default for
  every service. Name the operational cost (a K8s cluster is a standing
  commitment, not a free upgrade)
- Resource requests/limits set explicitly on every deployment; readiness/
  liveness probes distinct from each other

## CI/CD

- Pipeline stages: lint/typecheck → test → build → (security scan) →
  deploy, fail fast on the cheapest checks first
- Environment promotion (dev → staging → prod) with the same build
  artifact promoted through, not rebuilt per environment
- Secrets injected at deploy time from a secret manager, never baked
  into the image
- Deployment strategy named explicitly: rolling, blue/green, or canary —
  pick based on how costly a bad deploy would be for this system, and
  always pair with a rollback path

## Infrastructure as Code

- Terraform (or provider-native IaC) for anything beyond a single
  throwaway environment — manual console changes drift and aren't
  reproducible
- State management: remote state with locking, never local state files
  committed to a repo
- Environment-specific variables separated from the module logic itself

## Cloud provider guidance

Pick based on where the team already has expertise/existing infra unless
there's a specific driver otherwise:
- **AWS** — broadest managed-service surface; good default for complex/
  enterprise needs
- **GCP** — strong for data/AI-adjacent workloads (BigQuery, Vertex)
- **Azure** — natural fit when the org is already Microsoft-stack/AD
  heavy
- **Railway / Render / Fly.io** — right-sized for small teams and MVPs;
  don't over-engineer a 3-person startup onto raw AWS primitives when
  a PaaS gets them shipped faster for materially less operational
  overhead
- **Vercel/Cloudflare Workers** — edge-first workloads, not a general
  backend host for a stateful service

Name the actual driver for a provider choice (existing team expertise,
specific managed service needed, cost at expected scale) rather than
defaulting by habit.

## NGINX / reverse proxy

- TLS termination, gzip/brotli compression, rate limiting at the edge
  layer where it's cheaper than doing it in application code
- Explicit timeout and body-size limits set, not left at defaults

## Observability (operational side)

- **Logs**: structured (JSON), correlation/trace IDs threaded through a
  request's full lifecycle, no PII/secrets logged
- **Metrics**: RED (rate/errors/duration) at minimum for every service;
  business-relevant metrics named explicitly, not just infra metrics
- **Tracing**: distributed tracing once more than one service is in the
  call path — otherwise logs/metrics are sufficient and tracing is
  premature
- **Alerts**: tied to user-facing symptoms (error rate, latency SLO
  breach) as the primary alerts, with cause-level metrics available for
  investigation rather than as the alert trigger itself

## Output: Infrastructure / Deployment Card

Use the Infrastructure/Deployment Card defined in `Artifacts.md`
(card 7) for Standard/Full tier infra work. Don't redefine the shape
here — that file is the single source of truth for card fields.
