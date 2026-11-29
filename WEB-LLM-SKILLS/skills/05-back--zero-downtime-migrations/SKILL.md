---
name: 05-back--zero-downtime-migrations
description: "Deprecation and migration: systematic lifecycle for sunsetting endpoints/schemas, HTTP Deprecation/Sunset headers, and zero-downtime Expand/Migrate/Contract database and API transitions."
disable-model-invocation: true
metadata:
  invocation: router-on-demand
---

# Deprecation & Zero-Downtime Migration Protocol

Safely retire obsolete code, evolve database schemas without downtime, and migrate consumers predictably.

## 1. Core Principles
- **Code Is Ongoing Liability:** Unused compatibility shims and dead endpoints add cognitive load and security surface; retire them cleanly once safe.
- **Proven Replacement First:** Never deprecate an API, SDK method, or table column until its replacement is live, tested, and documented in production.
- **Hyrum's Law Awareness:** Any observable behavior (JSON field order, status codes, timing quirks) will be depended on by callers—audit logs/telemetry before breaking contracts.

---

## 2. Expand / Migrate / Contract (Database & Schema Safety)

Split breaking column/table renames or type changes across 3 separate deploys (`ALTER TABLE RENAME` breaks live rolling pods):

1. **Phase 1 — Expand:** Add new nullable column/table (via the ORM's migration tool) alongside legacy column; deploy app code that **dual-writes** both columns while continuing to read legacy if new is `NULL`.
2. **Phase 2 — Migrate & Verify:** Backfill historical rows in bounded cursor batches (avoid lock storms), add constraints safely (`NOT VALID` -> `VALIDATE CONSTRAINT`), then switch reads to the new column while keeping dual-writes active during the rollback window.
3. **Phase 3 — Contract:** Confirm zero reads hit the legacy column via query statistics views / query logs; drop dual-writes in app code first, then drop the legacy column in a clean final migration.

---

## 3. HTTP / API Deprecation Contract

- **Emit Standard Headers on Legacy Routes:**
  ```http
  Deprecation: @1735689600
  Sunset: Wed, 31 Dec 2026 23:59:59 GMT
  Link: <https://docs.example.com/migrations/v2>; rel="deprecation"
  ```
- **Advisory Before Compulsory:** Give consumers clear migration guides and warning telemetry before returning `410 Gone`; reserve immediate removal strictly for active security vulnerabilities or data corruption risks.

---

## 4. Pre-Contraction Verification Gate

- [ ] New endpoint/column proven stable in production (`error_rate == 0`)
- [ ] Zero active traffic reading legacy column or deprecated API route in telemetry logs
- [ ] Dual-write removal deployed & verified before destructive `DROP COLUMN` migration
- [ ] Verified rollback runbook ready; final suite validated via `04-eng--pre-completion-verification`
