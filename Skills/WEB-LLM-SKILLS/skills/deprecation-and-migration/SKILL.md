---
name: deprecation-and-migration
description: "Deprecation and migration: systematic lifecycle for sunsetting systems, API deprecation, and zero-downtime database and service migrations"
metadata:
  invocation: proactive-model
---

# Deprecation and Migration Protocol

Safely retire obsolete code, transition users, and execute zero-downtime migrations.

## Core Mandates
1. **Code Is a Liability:** Every line has ongoing maintenance cost. Retire code that no longer earns its keep.
2. **Expand/Contract Pattern:** For zero-downtime database and API migrations:
   - **Phase 1 (Expand):** Add new schema or endpoint alongside old; dual-write.
   - **Phase 2 (Migrate):** Backfill historical data; switch readers to new schema.
   - **Phase 3 (Contract):** Stop writes to old schema; remove old columns/endpoints.
3. **Advisory vs. Compulsory Deprecation:** Default to advisory deprecation with clear warnings and migration guides. Reserve compulsory deprecation for security vulnerabilities or blocking architectural changes.
4. **Replacement First:** Never deprecate without a proven, documented replacement in production.
5. **Hyrum's Law Awareness:** Account for observable undocumented behaviors when designing migration paths.

