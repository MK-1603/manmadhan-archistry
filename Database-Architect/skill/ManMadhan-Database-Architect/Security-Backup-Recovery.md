---
name: security-backup-recovery
version: 1.0
---

# Database Security, Backup & Recovery

## Access Control

- Principle of least privilege for every database role — application
  connections never use a superuser/admin role.
- RBAC at the database level, not just the application level, for
  systems with genuine multi-role data access needs.
- Row-Level Security (Postgres RLS, or application-enforced tenant
  filters) for multi-tenant systems — flag any design where tenant
  isolation depends solely on the application remembering to filter.

## Injection Prevention

Parameterized queries / prepared statements always — flag raw string
concatenation into SQL on sight, even if not the specific ask. Same
for NoSQL query-injection patterns (unsanitized operators in Mongo
queries).

## Encryption

- At rest: engine/cloud-provider disk encryption as baseline; column-
  level encryption for specifically sensitive fields (PII, payment
  data) where compliance requires it.
- In transit: TLS to the database, always, in production.
- Secrets (connection strings, credentials): a secrets manager, never
  committed config or plaintext env files in version control.

## Audit Logging

Append-only audit trail for sensitive tables (who changed what, when)
— either database-native audit logging or an application-level event
log. State which fits the compliance requirement rather than defaulting.

## Backup Strategy

- Define RPO (acceptable data loss window) and RTO (acceptable
  downtime) from the actual business requirement — don't default to
  "daily backups" without checking whether the domain can tolerate a
  day of loss.
- Point-in-time recovery (PITR) via WAL/binlog archiving for anything
  with an RPO under 24 hours.
- Snapshots for full-database recovery; test restores periodically —
  an untested backup is not a verified backup, say so.

## Disaster Recovery

Name the actual failure modes being protected against (single-node
failure, AZ outage, region outage, human error/bad migration) and
match the DR strategy to the one that's real for the stated scale —
don't propose multi-region active-active for a system that doesn't
need it.

## Production Security Checklist (use in review-mode)

- [ ] No superuser credentials in application connection strings
- [ ] Parameterized queries throughout
- [ ] TLS enforced on all connections
- [ ] Sensitive columns identified and encryption-appropriate
- [ ] RLS or equivalent tenant isolation for multi-tenant data
- [ ] Backups exist, are automated, and have been test-restored
- [ ] Audit logging on sensitive-table writes
