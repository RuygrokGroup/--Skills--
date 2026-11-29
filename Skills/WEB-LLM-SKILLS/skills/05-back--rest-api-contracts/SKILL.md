---
name: 05-back--rest-api-contracts
description: REST API design patterns including resource naming, status codes, pagination, filtering, error responses, versioning, and rate limiting for production APIs.
disable-model-invocation: true
metadata:
  invocation: router-on-demand
---

# API Design Patterns

Conventions and contracts for consistent, developer-friendly, predictable REST APIs.

## When to Activate

- Designing new public, internal, or partner API endpoints
- Reviewing URL naming, HTTP semantics, error shapes, or pagination strategies
- Configuring rate-limit headers or URL/header API versioning

---

## 1. Resource URL & Method Semantics

- **Nouns, Plural, Kebab-Case:** `/api/v1/team-members`, nested ownership `/api/v1/users/:id/orders`. Never put CRUD verbs in resource URLs (`/getUsers`), use sparse action verbs only when non-CRUD (`POST /api/v1/orders/:id/cancel`).
- **Semantic Methods & Status Codes:**
  - `GET` (safe, idempotent) -> `200 OK`
  - `POST` (create/action) -> `201 Created` with `Location: /api/v1/.../:id`
  - `PUT` (full replace, idempotent) -> `200` / `204`
  - `PATCH` (partial update) -> `200 OK`
  - `DELETE` (idempotent) -> `204 No Content`
  - Client errors: `400` malformed JSON, `401` unauthenticated, `403` forbidden, `404` missing, `409` duplicate/state conflict, `422` validation failure (`field`, `message`, `code`), `429` rate limit with `Retry-After`. Never return HTTP `200` with `{ "success": false }`.

---

## 2. Standard Response & Error Shapes

- **Single / Collection Success:** `{ "data": ... }` (plus optional `"meta": { total, page, per_page }` or `{ has_next, next_cursor }` and `"links": { self, next }`). Internal app routes may return flat JSON if consistent across routes.
- **Structured Error:**
  ```json
  {
    "error": {
      "code": "validation_error",
      "message": "Request validation failed",
      "details": [{ "field": "email", "message": "Must be a valid email address", "code": "invalid_format" }]
    }
  }
  ```

---

## 3. Pagination, Filtering & Sparse Fieldsets

| Use Case | Strategy | Rule |
|---|---|---|
| Admin tables (<10K rows) | Offset (`?page=2&per_page=20`) | Clamp `per_page <= 100`; always deterministic `ORDER BY` |
| Infinite scroll / large feeds | Cursor (`?cursor=...&limit=20`) | Query `limit + 1` to compute `has_next` (`O(1)` keyset index) |

- **Filtering & Sorting:** Equality (`?status=active`), operators (`?price[gte]=10`), multi-sort (`?sort=-featured,price`), search (`?q=...`), sparse fields (`?fields=id,name,email`).

---

## 4. Auth, Rate Limits & Versioning

- **Auth & Ownership:** Require `Authorization: Bearer ...` or signed `HttpOnly` session cookies (`X-API-Key` for server-to-server); check ownership (`403` vs `404`) before returning/mutating resources.
- **Rate-Limit Headers:** Always return `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `X-RateLimit-Reset`, and `Retry-After` on `429` (tiers e.g. `30/min` anon IP, `100/min` auth user, `1000/min` paid API key).
- **Versioning Strategy:** Prefer explicit URL path versioning (`/api/v1/`, `/api/v2/`); keep at most 2 active versions; additive response fields/optional params are non-breaking; removals/renames/type changes bump version with `Sunset` header + `6`-month deprecation window before `410 Gone`.

---

## API Design Checklist & Reference

- [ ] Plural kebab-case resource URLs; semantic HTTP status codes (never `200` for errors)
- [ ] Strict request schema validation (`Zod` / `Pydantic` / `class-validator`); `422` field error details
- [ ] Bounded pagination (`cursor` for feeds, capped `limit`); deterministic ordering
- [ ] Auth + resource ownership check; distributed rate limiting with standard headers
- [ ] Zero internal stack trace or SQL error leakage; OpenAPI spec updated

**Multi-Stack Implementation Code (SQL, Next.js/Zod, DRF, Go):** [references/implementation-examples.md](references/implementation-examples.md)
