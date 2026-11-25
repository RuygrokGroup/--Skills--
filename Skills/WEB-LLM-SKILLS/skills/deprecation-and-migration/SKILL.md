---
name: deprecation-and-migration
description: "Deprecation and migration: systematic lifecycle for sunsetting endpoints/schemas, HTTP Deprecation/Sunset headers, and zero-downtime Expand/Migrate/Contract database and API transitions."
metadata:
  invocation: proactive-model
---

# Deprecation & Zero-Downtime Migration Protocol

Safely retire obsolete code, evolve Drizzle/Postgres schemas without downtime, and migrate consumers predictably.

## 1. Core Principles
- **Code Is Ongoing Liability:** Unused compatibility shims and dead endpoints add cognitive load and security surface; retire them cleanly once safe.
- **Proven Replacement First:** Never deprecate an API, SDK method, or table column until its replacement is live, tested, and documented in production.
- **Hyrum's Law Awareness:** Any observable behavior (JSON field order, status codes, timing quirks) will be depended on by callers—audit logs/telemetry before breaking contracts.

## 2. Expand / Migrate / Contract (Database & Schema Safety)

Use 3 separate deploys rather than destructive in-place column renames/drops (`ALTER TABLE RENAME` breaks running pods):

1. **Phase 1 — Expand:** Add new nullable column/table (`drizzle-kit generate`) alongside legacy column; deploy app code that **dual-writes** both columns while continuing to read legacy if new is `NULL`.
2. **Phase 2 — Migrate & Verify:** Backfill historical rows in bounded batches (using cursor + throttled `SLEEP`/transactions to avoid lock storms), add `NOT NULL`/constraints `NOT VALID` -> `VALIDATE CONSTRAINT`, then switch reads to the new column while still dual-writing during rollback window.
3. **Phase 3 — Contract:** Confirm zero reads hit the legacy column via query telemetry/`pg_stat_statements`; drop dual-writes in app code first, then drop the legacy column in a clean final migration.

## 3. HTTP / API Deprecation Contract

- **Headers on Legacy Endpoints:** Emit RFC 8594 / Sunset headers:
  ```http
  Deprecation: @1735689600
  Sunset: Wed, 31 Dec 2026 23:59:59 GMT
  Link: <https://docs.example.com/migrations/v2>; rel="deprecation"
  ```
- **Advisory Before Compulsory:** Give external consumers clear migration windows + request telemetry warnings; enforce immediate hard removal only for active security flaws or corrupted state risks.
- **Verification Gate:** Verify zero regression on active callers, confirm rollback path exists prior to Phase 3 deletion, and verify via `verification-loop`.
