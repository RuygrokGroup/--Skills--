# Planning Reference: PRD Artifacts, Feature Discovery & Worked Example

Complements [SKILL.md](../SKILL.md) with specialized planning modes, refactor phasing, red flags, and a full worked example.

---

## 1. PRD Artifact & Interactive Planning Modes

| Mode / Input | Behavior |
| :--- | :--- |
| `path/to/name.prd.md` | Read the PRD, pick the next pending delivery milestone, and write `docs/plans/YYYY-MM-DD-{name}.md`. Update only that milestone row from `pending` to `in-progress` and set its `Plan` cell. |
| Exploratory feature request | Run `07-ops--codebase-execution-tracing` (entry points, execution chains, layers) and `05-back--system-architecture` (system topology & domain boundaries) before drafting tasks. |
| Deep user discovery needed | Hand off to `02-disc--intent-elicitation` or `02-disc--solution-design-discovery` first when core requirements (<70% confidence) remain unclear. |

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

## Implementation Phases

### Phase 1: Database & Webhook Backend
1. **Create subscription migration** (`migrations/004_subscriptions.sql`)
   - Action: `subscriptions` table (`user_id`, `stripe_customer_id`, `stripe_subscription_id`, `status`, `tier`) with tenant/user RLS
   - Verification: Migration applies cleanly up/down
2. **Create Stripe webhook handler** (`src/app/api/webhooks/stripe/route.ts`)
   - Action: Verify webhook signature; handle `checkout.session.completed`, `customer.subscription.updated`, `customer.subscription.deleted` idempotently
   - Risk: High — missing signature check or out-of-order timestamps

### Phase 2: Checkout Flow
3. **Create checkout API route** (`src/app/api/checkout/route.ts`)
   - Action: Authenticate caller; create Stripe Checkout session server-side from allowlisted `price_id`
4. **Build pricing UI** (`src/components/PricingTable.tsx`)
   - Action: Render tiers, loading/error states, upgrade actions

### Phase 3: Tier Enforcement
5. **Add server-side tier guard** (`src/middleware/tier.ts`)
   - Action: Gate protected endpoints by active subscription tier; handle `past_due`/`canceled` edge states

## Testing Strategy
- Unit: Event parsing, idempotent state transitions, tier checks
- Integration: Checkout session creation, webhook signature rejection + event persistence
- E2E: Full test-mode checkout flow
```
