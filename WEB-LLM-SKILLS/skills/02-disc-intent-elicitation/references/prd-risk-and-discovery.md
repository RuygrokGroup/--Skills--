# Planning Reference: PRD Artifacts, Feature Discovery & Worked Example

Complements [SKILL.md](../SKILL.md) with specialized planning modes, refactor phasing, red flags, and a full worked example.

---

## 1. PRD Artifact & Interactive Planning Modes

| Mode / Input | Behavior |
| :--- | :--- |
| `path/to/name.prd.md` | Read the PRD, pick the next pending delivery milestone, and write `docs/plans/YYYY-MM-DD-{name}.md`. Update only that milestone row from `pending` to `in-progress` and set its `Plan` cell. |
| Exploratory feature request | Run `07-ops-codebase-execution-tracing` (entry points, execution chains, layers) and `05-back-system-architecture` (system topology & domain boundaries) before drafting tasks. |
| Deep user discovery needed | Hand off to `02-disc-solution-design-discovery` or `02-disc-specification-authoring` first when architecture choices or formal specs remain unresolved. |

---

## 2. Planning Refactors & Large Features

When planning multi-phase refactors or large initiatives:
1. Identify code smells, coupling, and existing behavior contracts first.
2. Preserve backwards compatibility across intermediate steps (every phase must build and pass tests independently).
3. Structure incremental phases so value ships without big-bang risk:
   - **Phase 1:** Minimum viable slice (core contract + schema)
   - **Phase 2:** Core happy path
   - **Phase 3:** Edge cases, error paths, polish
   - **Phase 4:** Optimization, telemetry, observability

### Plan Red Flags to Reject
- Steps lacking concrete file paths or verification commands
- Functions >50 lines or nesting >4 levels designed inline
- No testing strategy across happy path, error paths, and edge cases
- Phases that cannot compile or be reviewed independently

---

## 3. Worked Example: Stripe Subscription Billing Plan

```markdown
# Implementation Plan: Stripe Subscription Billing

## Overview
Add subscription billing with Free/Pro/Enterprise tiers. Users upgrade via Stripe Checkout, and webhooks keep subscription status synced.

## Requirements
- Three tiers: Free (default), Pro ($29/mo), Enterprise ($99/mo)
- Stripe Checkout for server-side session creation
- Signed webhook handler for subscription lifecycle events
- Server-side tier enforcement middleware

## Implementation Tasks

### Task 1: Create Subscription Migration
- Files: `migrations/004_subscriptions.sql`
- Interfaces: Produces `subscriptions` table (`user_id`, `stripe_customer_id`, `stripe_subscription_id`, `status`, `tier`) with tenant/user RLS.
- Action: Add idempotent up/down SQL migration and index `stripe_subscription_id`.
- Expected: Migration applies cleanly up/down and `psql` / migration check exits 0.

### Task 2: Create Stripe Webhook Handler
- Files: `src/app/api/webhooks/stripe/route.ts`, `src/app/api/webhooks/stripe/route.test.ts`
- Interfaces: Consumes `subscriptions` table from Task 1; exports `POST` webhook route.
- Action: Verify webhook signature; handle `checkout.session.completed`, `customer.subscription.updated`, and `customer.subscription.deleted` idempotently.
- Risk: High -- missing signature check or out-of-order timestamps.
- Expected: Invalid signatures return `400`; duplicate webhook deliveries pass idempotency test.

### Task 3: Create Checkout API Route
- Files: `src/app/api/checkout/route.ts`, `src/app/api/checkout/route.test.ts`
- Interfaces: Consumes `subscriptions` table from Task 1; produces `{ data: { url } }` checkout redirect payload.
- Action: Authenticate caller; create Stripe Checkout session server-side from allowlisted `price_id`.
- Expected: Unauthenticated requests return `401`; invalid tier returns `422`; valid tier returns `201`.

### Task 4: Build Pricing UI
- Files: `src/components/PricingTable.tsx`, `src/components/PricingTable.test.tsx`
- Interfaces: Consumes `POST /api/checkout` contract from Task 3.
- Action: Render Free/Pro/Enterprise tiers, loading/error states, and upgrade actions.
- Expected: Component tests pass across loading, error, and redirect states.

### Task 5: Add Server-Side Tier Guard
- Files: `src/middleware/tier.ts`, `src/middleware/tier.test.ts`
- Interfaces: Consumes `subscriptions.tier` and `subscriptions.status` updated in Task 2.
- Action: Gate protected endpoints by active subscription tier; handle `past_due`/`canceled` edge states.
- Expected: Protected route tests return `403` for insufficient tier and `200` for active Pro/Enterprise.

## Testing Strategy
- Unit: Event parsing, idempotent state transitions, tier checks
- Integration: Checkout session creation, webhook signature rejection + event persistence
- E2E: Full test-mode checkout flow
```
