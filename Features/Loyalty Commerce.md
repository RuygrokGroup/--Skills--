# Loyalty Commerce

```yaml
feature_id: loyalty-commerce
feature_title: Loyalty Commerce
status: draft
requires: []
conditional_requires:
  - id: product-catalog
    when: Paid or reward lines are drawn from a published catalogue and stock must be allocated
    capabilities: [sellable-unit-identity, catalogue-with-stock]
  - id: outbound-customer-notification
    when: Order, payment-failure, stock-conflict, or loyalty emails are sent
provides:
  - spendable-reward-points
  - rolling-loyalty-points
  - tier-evaluation
  - shared-price-reward-catalogue
  - cart-session
  - checkout-draft
  - payment-processor-adapter
  - order-result-receipt
  - post-purchase-loyalty-panel
  - order-addon-window
  - tier-agnostic-spend-unlock
```

**Version:** 3.3  
**Document type:** Platform-agnostic product, behaviour, and implementation specification  
**Intended audience:** Software engineering teams and AI coding agents  
**Portability:** Any commerce, booking, subscription, marketplace, or service platform  
**Status:** Draft universal blueprint. Loyalty rules are the program contract. Commerce behaviour is a portable checkout flow with reference defaults taken from an inspected storefront and stripped of that storefront's vertical, geography, and delivery catalogue.  
**Source profile:** Hybrid. Loyalty policy is the existing specification. Cart, customer details, checkout availability, and post-purchase behaviour were inspected in a client storefront on 2026-10-13 and generalised. Logical names below are the contract. Source routes, brands, and delivery products are adapter examples, not requirements.

---

## 0. Implementation directive for an AI coding agent

Implement this feature **inside the destination project**, using its existing data store, authentication, ordering, payment, notification, routing, and UI patterns. Do not introduce a second stack solely to mirror a source project.

1. **Audit before modifying.** Report prerequisite status (`SATISFIED`, `MISSING`, `NOT APPLICABLE`, with evidence). Locate customer accounts, catalogue and stock, cart, checkout, payment processor (if any), refunds, rewards, ledgers, permissions, email, and admin screens. Identify reuse, gaps, and conflicts.
2. **Reuse and migrate safely.** Preserve existing point balances and eligible history. Extend an existing rewards or order system. Do not install a parallel ledger the storefront also trusts.
3. **Separate point concepts.** Reward Points are spendable and do not expire by age. Loyalty Points measure recent eligible activity and roll off after the rolling window. Do not treat them as the same balance.
4. **One reward price.** Each reward item has a single Reward Point price. Tier changes which items a member may redeem (`minimumTier`). It does not change that price.
5. **Centralise calculations.** Every UI, checkout, admin action, scheduled task, and email uses the same server-side policy service. Never trust a client-submitted point cost, tier, shipping fee, or order total.
6. **Keep commercial parameters configurable.** Thresholds, earning rates, the shared reward price, retention ratio, the optional spend-unlock amount, and email timing are versioned configuration, not scattered literals. Do not add complimentary tier-gift campaigns.
7. **Payments stay an adapter.** Do not require a named payment processor. If none is configured, checkout shows **Checkout unavailable** and does not pretend to capture funds. If one is already configured, keep that processor's capture, webhooks, and refunds fully working and wire this flow through it.
8. **Delivery stays an adapter.** Discover what the destination business actually offers. Do not install a fixed set of shipping products from any source project.
9. **Ask before inventing commercial choices.** Before enabling an order-value unlock, ask the owner for the threshold amount and the benefit. Do not derive either from a loyalty tier. Present the optional loyalty UX menu in §9 and implement only what is selected. The commerce path in §8 and the receipt result page are in scope for this specification.
10. **Classify requirements.** `CORE`, `REFERENCE DEFAULT`, `OPTIONAL`, `PROJECT-DEPENDENT`, `OPEN DECISION`. Conflict order is in §23.

### What this system is

A three-tier loyalty program plus the purchase path that feeds it:

- spendable, non-age-expiring Reward Points;
- rolling-window Loyalty Points that decide membership;
- tier-specific earning rates and reward **access**, with one shared Reward Point price per item;
- a lower retention threshold after a tier is earned;
- retention forecasts, warnings, and protection;
- cart, customer and delivery details, a payment-agnostic checkout, and a single order-result page.

### What this system is not

It is not a fixed product catalogue, a named payment provider, a fixed delivery menu, a calendar-month points program, a subscription product, or a licence to restyle unrelated pages. It does not price the same reward differently by tier. It does not unlock checkout benefits at different order values for different tiers. Subscription tenure is an optional eligibility signal for retention automation, not a prerequisite for participation.

---

## 1. Feature prerequisites and dependencies

| Kind | ID | Reason | Minimum definition of done |
|---|---|---|---|
| Hard | None — standalone feature | Points, tiers, and rewards can exist without another library specification. The commerce path can attach to whatever sellable units the destination already has. | — |
| Conditional | `product-catalog` (`sellable-unit-identity`, `catalogue-with-stock`) | Required only when paid or reward lines come from that catalogue and stock must be checked or allocated. If the destination already has an equivalent catalogue, use that and mark this library feature `NOT APPLICABLE`. | A line can name a stable sellable unit and a server-owned stock count. |
| Conditional | Outbound customer notification | Required to send order, payment-failure, stock-conflict, and loyalty emails. If no channel exists, do not fake delivery; report the gap and still persist the outbox intent. | A server-side send can address one recipient with an order or membership summary. |
| Optional enabler | Authenticated customer session | Signed-in identity for points, reward checkout, and the loyalty panel. Guests may still hold a paid cart where the host allows it. | A signed-in user exposes a stable id. |
| Optional enabler | `social-proof-popups` | Not required. Do not copy its toast or allocation rules into this feature. | — |

**Provided capabilities**

| Capability | Consumers may rely on |
|---|---|
| `spendable-reward-points` | A non-age-expiring point balance that decreases only by redemption, reversal, or an audited correction. |
| `rolling-loyalty-points` | A 720-hour qualification balance derived from ledger cohorts, not a second wallet. |
| `tier-evaluation` | Earned tier, effective tier, retention hysteresis, and protection, from one state machine. |
| `shared-price-reward-catalogue` | Each reward has one `rewardPointPrice` and a `minimumTier`. Locked items are not claimable. |
| `cart-session` | A durable client cart of sellable lines, quantities, and applied coupons, with server-priced totals. |
| `checkout-draft` | Contact, delivery method, and address captured before payment and restored after refresh. |
| `payment-processor-adapter` | `isConfigured`, start, confirm or webhook, idempotency, and refund. Unconfigured means checkout unavailable. |
| `order-result-receipt` | One result surface with processing, printing, and complete stages, dynamic success, payment-failure, or stock-conflict content, and a Reward Points won or missed-out confirmation on successful paid orders. |
| `post-purchase-loyalty-panel` | After a successful paid order for a signed-in member, either an at-risk retention panel or an upgrade-path panel, using post-order points. Guests see the miss-out confirmation on the receipt instead. |
| `order-addon-window` | A server-enforced window to add paid lines to that order without a second shipping charge. |
| `tier-agnostic-spend-unlock` | Optional. One order-value threshold and one benefit set for every cart, independent of tier. |

Library IDs above are portable capability names. They are not filenames. `product-catalog` is a library reference when that file is present; the capability names still apply if another catalogue satisfies them.

---

## 2. Terms and invariant concepts

| Term | Definition |
|---|---|
| **Reward Points (RP)** | Spendable customer currency earned from qualifying activity or explicit grants. Earned RP do not expire because time passed. Refunds and fraud reversals may still remove or offset RP that should not have been earned. |
| **Loyalty Points (LP)** | Non-spendable qualification units from eligible activity inside the rolling window. LP are calculated from ledger events, not a second cash wallet. |
| **Rolling window** | At instant `t`, qualifying activity in `(t - 720 hours, t]`. Not calendar months. The half-open rule in §25 is authoritative. |
| **Bronze / Silver / Gold** | Ordered membership tiers. Bronze is the default. |
| **Entry threshold** | LP required to newly qualify for a tier. |
| **Retention threshold** | Reduced LP required to keep a tier already earned. Reference default is 65% of that tier's entry threshold, rounded with `ceil`. |
| **Earn rate** | How much qualifying purchase value earns 1 RP at the tier in force before that purchase. |
| **Reward entitlement** | Permission to claim an item because the effective tier meets `minimumTier`, the item is available, and the member can pay the single RP price. |
| **Shared reward price** | The one RP cost of an item. It does not vary by tier. |
| **Effective tier** | Tier used for access and RP earning after earned tier and valid protection. |
| **Earned tier** | Tier justified only by rolling LP and maintenance policy, excluding time-limited overrides. |
| **Grace / protection period** | Temporary preservation of a previous effective tier after an otherwise qualifying downgrade, with a clear expiry. |
| **Checkout draft** | Server-or-client persisted contact and delivery choices for the cart that is about to be paid. |
| **Payment processor adapter** | The destination's existing way to take, confirm, and refund money. This feature does not name the vendor. |
| **Order-result receipt** | The single post-submit page. Its printed content depends on payment and stock outcome. |
| **Spend unlock** | Optional cart benefit that turns on when eligible merchandise reaches one configured amount. The amount and the benefit are the same for every tier. |

**Non-negotiable distinction:** RP do not age out with the rolling window. LP do. A customer can keep RP after falling to Bronze. Spending RP never reduces LP. LP are never redeemable as currency. Two tiers never see two prices for the same reward.

---

## 3. Configurable reference policy

Operators can change these values. They are the starting policy when the destination has no conflicting rule.

| Parameter | Bronze | Silver | Gold |
|---|---:|---:|---:|
| Entry LP threshold | 0 | **350** | **750** |
| Retention LP factor | N/A | **65%** | **65%** |
| Retention LP threshold | 0 | **228** | **488** |
| RP earning rule | 1.00 currency unit spent = 1 RP | 0.90 spent = 1 RP | 0.80 spent = 1 RP |
| Example RP per 90 eligible units | 90 | 100 | 112 after `floor` |
| Reward catalogue access | Items with `minimumTier` Bronze | Bronze and Silver items | All items the member's tier unlocks |
| Reward price | One shared RP price | Same price | Same price |

Retention uses `ceil(entryThreshold × 0.65)`. Currency symbols in examples are illustrative. Use the project's currency and minor units.

**Reference defaults:** LP earning is 1 LP per 1 full unit of eligible net spend, independent of tier. RP rate depends on the pre-purchase effective tier. Window is 720 hours. Forecast horizon is 7 days. Tenure grace is 7 days. Risk lead time is 7 days, then optionally 3 and 1. Tier checks run on events and once daily. Order add-on window is 10 minutes. Stock-conflict customer decision window is 1 hour. Apology credit, if the business uses one, is a configured amount, not a fixed currency figure from any source shop.

**Spend unlock is not in this table.** It is optional, one amount for every order, and is not calculated from Silver or Gold. See §8.6.

**Why LP and RP rates differ:** If a higher tier also earned more LP for the same spend, membership would compound its own qualifying power. An operator may change that only through explicit configuration and tested projections.

---

## 4. Earning Reward Points and Loyalty Points

### 4.1 Eligible activity

Maintain an earning-source registry. Typical sources include paid product orders, completed bookings, qualifying subscriptions, company-operated events, and approved manual adjustments. Third-party or excluded categories do not earn unless enabled.

For each source define `sourceType`, `eligibleForRewardPoints`, `eligibleForLoyaltyPoints`, `qualificationBasis`, `recognitionTrigger`, `refundBehaviour`, exclusions, and caps. Recognition is one authoritative moment: captured payment, fulfilled order, completed service, or the host's existing equivalent. Never award twice for capture and for fulfilment.

Exclude tax, shipping, gratuity, stored-value purchases, refunds, cancelled items, discounts, and restricted categories as configured. Never infer the monetary basis from a UI total alone.

### 4.2 Point calculations

For eligible value `V` in minor units:

- `LP_awarded = lpEarnFunction(V, sourcePolicy)`. Default: one LP per full unit of eligible net spend, using `floor`.
- `RP_awarded = rpEarnFunction(V, tierAtAward, sourcePolicy)`. Default: `floor(eligibleSpend / spendPerRewardPoint[tier])`.
- `tierAtAward` is the effective tier **before** this purchase's new LP is applied. Then award both currencies and re-evaluate tier. The purchase that crosses a boundary does not earn at the new rate.
- Store policy version, basis, rate, tier at award, source reference, idempotency key, and timestamps.

Example: 90 eligible units for an already-qualified Gold member awards 90 LP and `floor(90 / 0.80) = 112` RP. A member who becomes Gold on this purchase earns the previous tier's RP rate on it.

### 4.3 Credits, bonuses, and overrides

Admin-issued RP are `reward_only` by default and do not inflate LP. Qualifying LP adjustments need a reason, signed amount, issuer, timestamp, and expiry semantics. Do not grant a temporary complimentary tier; tier changes come from LP, maintenance, or protection only.

### 4.4 Refunds, cancellations, chargebacks, and corrections

Reverse previously awarded RP and LP from the original transaction, including partial refunds. Do not generate a second reversal for the same refund. Attribute reversing LP to the **original earn cohort** so a refund of an old purchase cannot subtract LP from the current window. Recompute balances and tier afterward.

If RP already spent are clawed back, record a recoverable RP deficit. Do not silently cap the correction at zero. Block new redemptions until net available RP is positive. The displayed balance may stay at zero while the offset is tracked separately.

Where the business allows both, staff cancellation must distinguish **cancel without refund** and **cancel with refund**. The refund path calls the payment adapter's refund when money was captured, reverses points, and recalculates status. Cancel without refund follows the configured qualification policy and does not automatically remove points unless the earn trigger requires it.

### 4.5 Posting and event timing

Authoritative posting uses immutable ledger entries. Compensating entries replace mutation or deletion. Deduplicate webhook retries, job retries, and admin retries. The qualification clock uses confirmed earn-effective time. Backdated corrections adjust their original cohort.

---

## 5. Tier qualification with 65% retention

### 5.1 Entry and maintenance

Bronze is the default and needs zero LP. A member must reach 100% of a higher tier's entry threshold to enter or re-enter it. After earning it, they keep it while LP stays at or above 65% of that entry threshold.

Reference policy:

- Bronze to Silver needs 350 LP. Bronze to Gold needs 750 LP.
- Silver stays Silver at 228 LP or more, until 750 LP upgrades it to Gold.
- Gold stays Gold at 488 LP or more, even below 750.
- Gold at 487 LP loses Gold. Default fallback: Silver if LP is at least 228, otherwise Bronze. This uses maintenance thresholds only for tiers previously earned in the current unbroken status chain.
- Gold to Bronze in one evaluation is allowed when LP falls below 228.
- After a fall to Bronze, Silver again needs 350 and Gold needs 750. After a fall to Silver, Gold again needs 750.
- Tiers may be skipped in both directions.

### 5.2 Earned-tier history

A new Bronze customer with 240 LP is not Silver just because 240 exceeds Silver's 228 retention threshold. Keep `earnedTier`, `earnedTierSince`, `lastEvaluatedAt`, and `highestEarnedTier` (analytics only). Grace does not set `earnedTier`.

```text
function evaluateEarnedTier(currentEarnedTier, rollingLP, policy):
    if rollingLP >= Gold.entry: return GOLD
    if rollingLP >= Silver.entry and currentEarnedTier == BRONZE: return SILVER

    if currentEarnedTier == GOLD:
        if rollingLP >= Gold.retain: return GOLD
        if rollingLP >= Silver.retain: return SILVER
        return BRONZE

    if currentEarnedTier == SILVER:
        if rollingLP >= Silver.retain: return SILVER
        return BRONZE

    return BRONZE
```

Generalise this to ordered tier configuration. Do not hard-code three tiers in application logic if the operator adds or renames tiers, but the reference program is these three. A direct Gold-to-Silver maintenance fallback is a documented reference policy. An operator may instead require full Silver entry; that choice must be explicit.

### 5.3 Effective tier precedence

1. Compute earned tier from LP and earned-tier state.
2. Apply valid grace if it is higher than the earned tier.
3. `effectiveTier = max(earnedTier, activeProtectedTier)`.
4. Grace never lowers an organically earned tier.

Privilege checks use the effective tier. Labels must say whether status is earned or protected, and until when. There is no gifted or complimentary promotional tier in this feature.

### 5.4 Transitions

One transition function serves purchases, refunds, nightly jobs, and grace start and end. Persist previous and new earned and effective tiers. Send a status message when the customer's effective experience changes, not on every evaluator run.

Protection does not silently renew maintenance rights. At expiry, organic LP governs.

---

## 6. Seven-day rolling forecast

### 6.1 Scope

Expose a read-only projection of LP and effective tier for the next 7 days from cohort expiry. Assume no further purchases, refunds, or admin actions, and say so. Include known ends of active protection.

For each checkpoint: rolling LP by cohort, LP leaving the window, projected LP, projected earned and effective tier, and LP needed to retain versus LP needed to requalify. Those are different numbers. If LP maps to spend, an extra-spend figure is an estimate only.

### 6.2 Time

Expire cohorts in chronological order and recompute tier after each event. Do not score each future day from today's tier alone. Calculate with timestamps. Group into local dates only for display. Use `t - 720h`, not local-calendar subtraction.

### 6.3 Illustrative forecast

| Time | Projected LP | Projected status | Customer explanation |
|---|---:|---|---|
| Today | 520 | Gold (earned) | Above the 488 LP Gold maintenance threshold. |
| In 2 days | 492 | Gold (earned) | 28 LP roll off. Gold remains under maintenance rules. |
| In 4 days | 470 | Silver (earned) | Gold falls below 488 LP. |
| In 7 days | 210 | Bronze | Silver falls below 228 LP. |

These figures are an example cohort schedule. Recompute on the server when transactions or policy change.

### 6.4 Messaging

Show balances, retention targets, re-entry targets, and “your tier may change in N days” only when the forecast supports them. Never say Reward Points expire when Loyalty Points are what roll off. Show the next cutoff and the local timezone.

---

## 7. Reward catalogue and shared pricing

### 7.1 One price, tier gates access

Each reward item has a unique id, title, description, image, state, channels, optional inventory, claim limits, `minimumTier`, and one positive integer `rewardPointPrice`.

- Bronze, Silver, and Gold pay that same price when their effective tier is allowed to claim the item.
- There is no price-by-tier map, no Silver or Gold discount formula, and no comparative “Bronze 125 / Silver 105 / Gold 90” display.
- A Silver-minimum item is locked for Bronze. A Gold-minimum item is locked below Gold. Do not invent a price for a tier that cannot buy the item.
- Do not invent a fixed list of reward products. The live catalogue decides what exists.

### 7.2 Browsing locked items

Customers may preview the catalogue, including higher-tier items, unless a legal or commercial rule forbids preview. Locked items are disabled with text such as “Silver access required” or “Gold access required”, a non-colour-only indicator, and an explanation of how to qualify. A locked control never starts redemption. Show the shared price only as the price the member would pay once eligible, or hide the price until eligible if the operator configures preview-without-price. Never show a second price.

### 7.3 Secure claims

The server checks authenticated identity, effective tier at claim time, `minimumTier`, item status, inventory and limits, RP balance after deficits and reservations, and the server-configured `rewardPointPrice`. It deducts that price atomically and writes a claim. It rejects races and duplicate submissions. A completed claim remains honoured if the member is later downgraded, unless fulfilment rules say otherwise. The client cannot supply the price or the tier.

Admin fulfilment uses the same validation, with permissioned, audited overrides. Reversing a claim restores RP and does not add LP.

---

## 8. Commerce flow

This section is in scope. It is the portable cart, details, checkout, and result experience. It is not optional window dressing. Loyalty account modules in §9 remain a selection menu.

The integrating agent reuses the destination's existing cart and checkout if they already match this contract, and extends them where they do not. It does not create a second cart.

```mermaid
flowchart LR
  cart[Cart] --> details[CustomerDetails]
  details --> pay[Checkout]
  pay --> result[OrderResultReceipt]
```

Stepper labels, reference copy:

1. Shopping cart, or Loyalty shop when the cart is a reward redemption.
2. Customer details and delivery.
3. Payment. If no processor is configured, this step is present but unavailable.

### 8.1 Cart

**Empty state.** A clear heading that the cart is empty, one short line of guidance, and one action back to the shop or catalogue. Do not invent a product category name.

**Populated state.**

- Header with the cart title and a clear-cart action.
- Each line shows name, image or a neutral placeholder, line total, quantity, unit price, and any quantity-break saving the catalogue already defines. Quantity controls cannot exceed live stock. At the cap, the increase control is disabled and says that maximum stock is reached.
- Remove offers a short undo, reference default 4 seconds, then the line is gone. Undo restores that line if stock still allows it.
- Order summary: merchandise subtotal, applied coupons, optional spend-unlock progress from §8.6, and total of merchandise after coupons. Shipping is not final on the cart unless the destination already prices it there; the reference default prices delivery on the details step.
- Reward Points projection banner, specified below. It does not change prices or unlock eligibility.
- Primary action continues to customer details.
- Continue browsing returns to the catalogue.

**Reward Points projection banner.** CORE on a destination that takes paid orders. Show it on this cart, again on customer details (§8.2), and after a successful paid order on the order-result receipt (§8.4). The figure is Reward Points only. Do not show Loyalty Points in this banner. Cart and details use a projection. The receipt uses the posted award when the customer is signed in, or the missed-out projection when they are not.

- Compute `N` with the same server earn function as §4.2: `floor(eligibleSpend / spendPerRewardPoint[tier])` on the eligible merchandise basis. Tax, shipping, and the other exclusions in §4.1 stay out. Recalculate when lines, coupons, or that basis change. Do not trust a client-submitted `N`.
- The banner is a projection until points post after a successful payment. Do not say the points are already awarded.
- **Signed in:** use the pre-purchase effective tier. Copy states that the customer is earning **N Reward Points** with this order (for example, “earning 42 Reward Points”). An optional tier label may sit beside it. The RP figure in this banner is the projection that matters.
- **Not signed in:** use the Bronze rate so a number still exists. Copy states that the customer is not signed in and is missing out on **N Reward Points** (for example, “missing out on 42 Reward Points”), with a sign-in action. Do not invent a tier label for a guest.
- Hide the banner when the paid cart is empty. Omit it on a reward-redemption cart. It is not a claim about points being spent.
- The signed-in versus miss-out state and the number `N` are available as text, not by colour alone.

**Persistence.** Cart lines and coupons survive refresh in durable client storage. Marketing “hold” timers, if the destination already has them, are OPTIONAL and must not claim that warehouse stock is reserved unless a real reservation exists.

**Coupons.** Validate on the server: active, not expired, under redemption limit, minimum spend met. Show a specific error. An unmet minimum may remain visible as not yet applied. Percentage and fixed discounts cannot reduce merchandise below zero. A free-delivery coupon waives only the delivery component it names, not every method, unless the operator configured it that way. Stacking follows the destination's existing coupon rules; do not invent stacking if the host forbids it.

**Frequently bought together** and similar merchandising blocks are OPTIONAL. Use them only when the destination already has that module or the owner selects it.

### 8.2 Customer details and delivery

If the paid cart is empty, return to the cart. If this is reward checkout, the customer must be signed in and the reward cart must be non-empty; otherwise return to sign-in or the loyalty shop.

**Contact, required:** full name, email, phone.

**Address, required when the chosen method delivers:** street, locality, region, postal code, and country or market. The field set follows the destination's markets. Do not lock the country to one nation from a source project.

**Signed-in prefill.** When a profile exists, fill empty contact and address fields from it and show that the account was used. Do not overwrite fields the customer has edited in this draft.

**Delivery methods are PROJECT-DEPENDENT.** The agent inspects what the business offers and configures only those methods. The contract is an adapter, not a menu:

| Field | Meaning |
|---|---|
| `methodId` | Stable id. |
| `label` | Customer-facing name. |
| `feeQuote` | Server-calculated fee in minor units, or an explicit free result. |
| `requiresAddress` | Whether postal fields show. |
| `requiresHub` | Whether the customer must pick a collection point the business actually operates. |
| `eligibility` | Rules that enable, disable, or replace the method, with a customer-readable reason. |

Quote failures, incomplete addresses, and methods that do not serve the address disable that method and explain why. If a quoted method becomes unavailable, fall back to another configured method only when one exists, and say so. Do not add same-hour couriers, named carriers, hub addresses, or regional restrictions from a source shop.

**Draft persistence.** Contact, address, method, hub, and quoted fee are stored with the checkout draft for both paid and reward carts so a refresh does not drop them.

**Summary.** Line list, coupons on the paid path, delivery line once a method is chosen, merchandise or points subtotal, and amount due. Reward checkout shows points for the goods and money due only for delivery or other cash fees.

**Reward Points projection banner.** On a paid cart, show the same banner from §8.1 in this summary, visible without leaving the page. Signed-in copy is that the customer is earning **N Reward Points** with this order. Guest copy is that the customer is not signed in and is missing out on **N Reward Points**, with a sign-in action. `N` and the rate rules are those in §8.1, including Bronze for guests and the pre-purchase effective tier when signed in. Omit the banner on reward checkout and when the paid cart is empty.

**Validation before continue.** Incomplete contact, missing hub when required, or an ineligible delivery method blocks continue and names the gap.

### 8.3 Checkout and payment adapter

Define a `PaymentProcessorAdapter` with:

- `isConfigured` — true only when the destination can actually capture or record payment for this order type.
- `startPayment` — begins payment for a server-priced order.
- `confirm` or webhook handler — idempotent confirmation. Retries do not double-charge or double-award points.
- `refund` — used by cancellation, stock-conflict resolution, and admin refunds.

**Not configured.** The checkout step shows **Checkout unavailable**. Copy states that online payment is not available yet, the customer can keep browsing and edit the cart, and an order cannot be placed. Provide a way back to the cart. Do not fake a successful charge. Do not block the rest of the specification's loyalty engine on the absence of a processor. Reward redemption that still needs a cash delivery fee uses the same rule: if money is due and no processor exists, that placement is unavailable.

**Configured.** Keep the existing processor, its client, webhooks, and refunds. This feature supplies the order, the idempotency key, the amount the server calculated, and the return to the result page. It must not replace a working processor with a different vendor, and it must not drop webhook verification the project already has.

**Placement.** `placeOrder` is idempotent. Reference default: placing an order requires an authenticated customer if the host already requires accounts for orders. If the host already supports guest orders, preserve that. On submit, go to the order-result page in the processing stage. Do not navigate to a separate stock-problem page.

Outcomes the server may return:

- success, with order id and public order number;
- payment failure, with a customer-safe reason;
- stock conflict, with the lines that could not be allocated and a token that authorises the customer's choice on that order.

### 8.4 Order result — receipt printer

One page handles every outcome. Motion is a behavioural contract. The destination may implement it with its existing animation library. It does not have to adopt a particular icon set, CSS framework, or sample component tree.

**Stages:** `processing`, then `printing`, then `complete`.

| Stage | Status text | Motion |
|---|---|---|
| `processing` | Processing your order | Working indicator. The receipt is not yet fed out. |
| `printing` | Printing your receipt | The receipt feeds out. Reference motion is stepped. Continuous feed is an acceptable equivalent. |
| `complete` | Order complete, or a failure label when the outcome is not success | Receipt is fully visible. Working indicator becomes a completed indicator. |

Respect reduced motion: if the customer prefers reduced motion, show the final state of each stage without the feed animation. Status changes are announced to assistive technology.

**Brand.** Logo, colours, and receipt copy come from the destination. Do not ship another company's name, sample plan names, or sample prices.

**Email indicator.** Whenever this page sends a customer email, show a small grey loading indicator while the send is in progress. Turn it green only after the provider accepts the message. If the send fails, show a failure state and keep the outbox retrying. Do not turn it green before that acceptance.

**Payment failure.**

- The printed receipt explains that payment did not complete and does not claim the order was paid.
- A prominent **Return to cart** action lets the customer try payment again. The cart is still there.
- Send an email that the payment did not complete, with a link back to the cart or checkout. The email indicator follows the rule above.
- Do not award RP or LP for a charge that did not succeed.

**Payment success.**

- The receipt confirms the order number, lines, totals, delivery summary, and amount paid.
- Send the order confirmation email. The email indicator follows the rule above.
- Show the Reward Points confirmation banner below (same currency rules as §8.1: Reward Points only, no Loyalty Points in this banner).
- Then show the loyalty panel in §8.5 when the customer is signed in and points for this order have been posted, and, for paid catalogue orders, the add-on window.

**Reward Points confirmation banner.** CORE on successful paid catalogue (or other eligible paid) orders. Omit on payment failure, on reward-redemption-only placements, and when the outcome is not a successful payment.

- **Signed in:** After this order's Reward Points have been posted, state that the customer **won** (or earned) **N Reward Points** with this order, where `N` is the ledger amount awarded for this order, not a second client-side guess. Example copy: “You won 42 Reward Points with this order.”
- **Not signed in (guest):** Points are not awarded. State that the customer **missed out on N Reward Points** with this order, where `N` is the Bronze-rate projection on the same eligible basis used in §8.1 / §4.2. Example copy: “You missed out on 42 Reward Points with this order.” Include a control that takes them to the destination's dedicated create-account or join-the-program page: a button, or an inline text link, or both. Do not invent a tier label. Do not claim the missed points were stored for later unless the host already has a verified claim-after-signup flow.
- The signed-in versus miss-out state, the number `N`, and the join action (when shown) are available as text and keyboard-reachable controls, not by colour alone.
- The join or create-account destination URL and whether that page also enrols the loyalty program are PROJECT-DEPENDENT. Use the host's existing account or loyalty join route; do not invent a second account product.

**Stock conflict, same page.**

Do not route to another screen. Print a conflict receipt:

- Which lines are short, and by how many units.
- The customer can cancel and refund the shortfall. They can also choose to refund additional units of a conflicted line, or cancel and refund the whole order.
- A preview states the refund that will be recorded. Delivery charges stay unless the whole order is cancelled, unless the destination's existing policy says otherwise.
- Actions call the same refund adapter and stock resolver the server uses for abandoned conflicts.
- If the customer does not choose within the decision window, reference default **1 hour**, a scheduled job applies the default: cancel and refund only the shortfall quantities, and email the result.
- If the business uses an apology credit, the amount, the code rules, and whether it is one-time are configured. Do not hard-code a currency amount. The email and the receipt both show the code when one is issued.
- The email indicator covers the conflict or apology email as well.

While payment or stock allocation is still unknown, remain on `processing`. Move to `printing` only when the outcome is known, and print the receipt that matches that outcome.

### 8.5 Post-purchase loyalty panel

Show this only after a **successful** paid order for a **signed-in** member, after this order's RP and LP have been posted. Guests see the miss-out confirmation banner in §8.4 instead of this panel; they do not get an at-risk or next-tier forecast that pretends they have a membership. Use the forecast service. Two mutually exclusive presentations:

**At risk.** The member's earned tier is above Bronze and, after this order, rolling LP is still below that tier's retention threshold, or the forecast shows the earned tier dropping inside the horizon. Show current LP, the retention threshold, the day the tier is projected to drop, and the benefits that would be lost. If they already meet retention, do not use this panel.

**On track toward the next tier.** Rolling LP meets current retention, or the member is Bronze. Show LP still needed to enter the next tier, the benefits of that tier, and when current LP cohorts start to roll off so the gap can widen. State that once they enter, they keep the tier at the retention threshold, not at the full entry threshold.

If there is no higher tier and retention is safe, say that status is held and do not invent an upgrade.

Copy must match §6.4. Do not promise a tier change the forecast does not support.

**Add to this order.** For a successful paid catalogue order, offer 10 minutes, starting at the server's order-accept time, to add items to **this** order without paying delivery again. Show a countdown that fits the receipt page. The server rejects adds after the window, after the order leaves an amendable state, or when added units are out of stock. Added lines are priced by the server, charged through the same payment adapter when extra merchandise is due, and earn points under the same pre-purchase tier rule as the original order unless the operator configures a later earn moment. When the window ends, remove the call to action.

### 8.6 Spend unlock

OPTIONAL. This is not a loyalty tier and not a VIP tier.

- One threshold `T` in the project's currency applies to every cart: guest, Bronze, Silver, and Gold.
- Do not set `T` from a tier entry or retention threshold.
- Before enabling it, the agent asks the owner two things: the order value, and the benefit or benefits that unlock. It does not invent either.
- Eligible subtotal is the configured merchandise basis after coupons, unless the owner chooses another basis. Shipping is excluded unless the owner says otherwise.
- Below `T`, show progress toward the single threshold. At `T`, apply the configured benefits. Benefits might be a delivery credit, a fee waiver, or a packaging extra the business actually sells. Names and amounts come from configuration.
- The loyalty chip does not change `T`.

If the owner declines a spend unlock, omit the progress UI.

### 8.7 Order emails and status

Transactional email, in addition to loyalty mail in §16:

| Trigger | Customer content |
|---|---|
| Order accepted | Order number, lines, totals, delivery summary. |
| Payment failed | Payment did not complete, cart still available, link to retry. |
| Stock conflict or resolution | What was short, what was refunded, any configured apology code. |
| Handed to delivery | Carrier or method, and tracking when the business has it. |
| Ready for collection | Where and when to collect, using the hub the business configured. |
| Fulfilled or cancelled | The resulting status in plain language. |

Status pipeline is PROJECT-DEPENDENT in its labels, with this minimum: placed, processing, out for delivery or ready to collect, fulfilled, and cancelled. Reward orders are marked as such. Reorder of a non-reward order is OPTIONAL and copies lines only when those units still exist.

Account order history, if the destination has an account, lists these orders. Do not invent an account product when the host has none; the receipt page still works.

---

## 9. Customer experience — optional loyalty modules

The loyalty engine, entitlement checks, and disclosures are CORE. The commerce flow in §8 is CORE for a destination that takes orders. The extra loyalty screens below are OPTIONAL. Before adding them, ask which modules to implement. Do not redesign account navigation for an unselected module.

### 9.1 Modules

| ID | Module | Outcome | Status |
|---|---|---|---|
| UX-01 | Membership status summary | Effective tier, and whether it is earned or protected, with expiry | Ask |
| UX-02 | Dual balances | RP versus LP, with the correct expiry story | Ask for account screens. Cart and customer-details Reward Points projection is already required by §8; do not ask again whether to show it, and do not add Loyalty Points to that banner |
| UX-03 | Upgrade and retention progress | LP to the next entry threshold, and LP to keep the current tier | Ask |
| UX-04 | Seven-day outlook | Forecast of roll-offs and likely changes | Ask |
| UX-05 | Purchase-to-protect estimator | Extra LP or spend to hold a tier until a chosen time | Ask |
| UX-06 | Tier comparison | Benefits, earning rates, entry and retention. Not reward prices | Ask |
| UX-07 | Shared reward price | The one RP price on items the member may buy. Locked items explain the tier gate and do not show a second price | Ask |
| UX-08 | Locked reward previews | Higher-tier items visible, not purchasable, with an explanation | Ask |
| UX-09 | History | RP activity separate from LP cohorts | Ask |
| UX-10 | Post-purchase loyalty panel | The panel in §8.5, plus the Reward Points won / missed-out confirmation banner in §8.4. Implement both with the receipt page even if other modules are declined | Selected with §8 |
| UX-11 | Protection explanation | Labels for grace / protected status | Ask |
| UX-12 | Downgrade-risk notice | Dismissible warning on a later visit | Ask |
| UX-13 | Help | Two currencies, qualification, maintenance, rewards, expiry | Ask |
| UX-14 | Responsive layout | The selected modules work on small screens | Ask |

Suggested question: “Which of UX-01 through UX-14 should I add beyond the cart and checkout flow? Recommended minimum for the account area: UX-01, UX-02, UX-03, UX-08, UX-13. Should tier-change alerts be email only, or also in the product?”

If the product already shows one ambiguous points balance, correct the wording even when other modules are deferred.

### 9.2 Data the UI may read

`rewardPointsAvailable`, `rollingLP`, `earnedTier`, `effectiveTier`, `statusReason`, `statusEndsAt`, `nextTierEntryShortfall`, `currentTierRetentionShortfall`, `forecast[]`, `tierBenefits[]`, `rewardPointPrice`, `minimumTier`. Do not expose `rewardTierPrices`. Forecasts say they assume no further activity. Locked rewards cannot be bought by forging a request.

### 9.3 Accessibility

Selected interactive modules support keyboard use, visible focus, text alternatives to colour and hover, loading and error states, and the project's currency and timezone. No popup is required unless that channel was selected.

---

## 10. Complimentary tier promotions — not in this feature

Complimentary or gifted tier promotions are **out of scope**. Do not implement:

- time-limited higher-tier gifts for quiet or below-target members;
- daily promotion-selection jobs, campaign budgets, or promotional cooldowns;
- gift-to-earned conversion at a fraction of entry LP;
- gift or complimentary-tier emails.

Tier changes come from rolling LP and maintenance (§5), or from seven-day protection (§11). Effective tier never includes a promotional grant overlay.

---

## 11. Seven-day protection for established members

### 11.1 Qualification

Protect eligible long-tenure customers who would otherwise lose a tier. Subscription history is one configurable route: two completed paid renewal periods, excluding failed, reversed, trial-only, or cancelled payments. If the product has no subscriptions, use a configured repeat-purchase rule or disable this path. The operator can turn subscription criteria off.

### 11.2 Trigger and limits

When earned tier would fall and the member qualifies, and this status event has not already used protection, grant 7 days at the **former** effective tier. Earned tier may already be lower. Do not promote Silver protection into Gold. During protection, perks and RP earning follow the effective tier.

Apply protection automatically, before the downgrade is shown as final. One message explains the buffer, the end timestamp, and how to requalify. Do not stack extensions. Reference cooldown is 90 days. A real earn can restore status before grace ends.

At expiry, recompute. If they have not requalified, one downgrade notice is sent. During grace, organically reclaiming the higher tier requires the full entry threshold once earned status has already dropped.

### 11.3 Collisions

A second drop during the same protection does not start another period. Grace does not invent a higher tier than the one being protected. Expiry follows timestamps, not a midnight-only job.

---

## 12. Downgrade forecasts, warnings, and notifications

Warn only when the forecast shows a loss of **effective** tier or the end of an override. Falling below an entry threshold while retention still holds is not a downgrade.

Reference sequence:

- First forecasted risk inside seven days: one email and, if that channel was selected, one in-app notice.
- Optional reminders at three days and one day if the risk remains and caps allow.
- One upgrade or downgrade notice per meaningful transition.
- Protection replaces a contradictory immediate downgrade warning.

The warning includes current status, forecasted tier and time, LP expected to expire, the maintenance or re-entry target, the shortfall, benefits at risk, and a link to membership status. Say that the forecast assumes no further purchases or adjustments.

Idempotency key shape: `customerId + eventType + projectedEventAt + forecastVersion`. Cancel queued warnings when a later event removes the risk. Separate service messages from marketing for consent.

---

## 13. Administration and financial control

### 13.1 Program settings

Authorised admins configure tier names and order, entry thresholds, retention ratio and rounding, earning sources, RP rates, each reward's `minimumTier` and single `rewardPointPrice`, forecast horizon, jobs, warnings, grace, the optional spend-unlock threshold and benefits, delivery-method adapters already chosen for the business, apology-credit rules, and timezone. Do not offer complimentary tier-gift campaign settings.

Validation: Bronze entry is 0; higher entries strictly increase; retention factor default 0.65; retention LP is less than or equal to entry LP; RP divisors and reward prices are positive. Version every change with the actor and effective time.

### 13.2 Member view

Show effective tier, earned tier, LP, available RP, upcoming roll-off, grace, claims, and emails. Staff can see the cohorts behind a tier. Adjustments need a reason and permission and go through the ledger. Failed notifications can be retried without awarding points again.

### 13.3 Catalogue administration

Edit `minimumTier`, the single RP price, stock, and claim caps. Do not offer a per-tier price prefill. Preview locked and unlocked rendering. Import by stable id. Do not duplicate by title.

### 13.4 Sustainability

Maintenance at 65% and a richer Gold earn rate cost money. The operator model takes margin, order size, redemption probability, breakage, fulfilment cost, spend lift, tier mix, refunds, and outstanding RP. It does not assume a tier price discount, because reward prices are shared. Do not claim 1 RP equals a cash amount unless redemption economics say so. The operator validates earn rates and thresholds against their own margin before launch.

---

## 14. Logical data model

Conceptual records, not required table names.

### 14.1 `LoyaltyProgramConfig`

`version`, `activeFrom`, `timezone`, `rollingWindowHours` (720), `pointPrecision`, `roundingMode`, `baseLPEarnRate`, `qualifyingSources`, `tiers[]` of `{id, order, entryLP, retentionRatio, spendPerRP, benefits}`, `notificationPolicy`, `protectionPolicy`, `forecastDays`, `addonWindowMinutes` (10), `stockConflictDecisionWindowMinutes` (60), `spendUnlock` nullable `{thresholdMinor, eligibleBasis, benefits[]}`, `updatedBy`, `updatedAt`.

### 14.2 `MemberLoyaltyState`

`customerId`, `earnedTier`, `earnedTierSince`, `effectiveTier`, `effectiveTierReason`, `effectiveTierUntil`, `availableRewardPoints`, `rewardPointOffsetOrDebt`, `rollingLoyaltyPointsSnapshot`, `snapshotAsOf`, `stateVersion`, `lastEvaluatedAt`, `nextProjectedRiskAt`, `lastStatusChangeId`.

Snapshots must reconcile to the ledger.

### 14.3 `PointLedgerEntry`

`id`, `customerId`, `currencyType` (`REWARD` or `LOYALTY`), `eventType`, `signedAmount`, `effectiveAt`, `createdAt`, `sourceType`, `sourceId`, `sourceLineId`, `linkedOriginalEntryId`, `idempotencyKey`, `policyVersion`, `tierAtAward`, `eligibleValueMinorUnits`, `reason`, `actorId`, `metadata`.

RP redemption does not create LP. Reversals point at the original cohort.

### 14.4 Tier records

`TierProtection`: id, customer, protected tier, trigger transition, start, end, evidence, status, policy version.

`TierTransition`: previous and new earned and effective tiers, reason, evaluated at, policy version, source event, notification status.

### 14.5 Rewards, orders, and mail

`RewardItem`: id, active, `minTier`, `rewardPointPrice`, stock, claim rules, channels, presentation. No per-tier cost map.

`RewardClaim`: id, customer, item, tier at claim, `rpCharged` (the shared price), state, timestamps, idempotency key, reversal link.

`Cart`: lines `{sellableUnitId, quantity}`, coupons, optional hold display expiry. Server recomputes prices.

`CheckoutDraft`: contact, address, `methodId`, hub id, quoted fee, mode (`paid` or `rewards`), updated at.

`CustomerOrder`: id, public number, customer, mode, lines, merchandise minor units, discount, delivery fee, amount due, payment state, stock allocation state, amendable until, status history.

`NotificationOutbox`: id, customer, event type, dedupe key, payload, status, attempts, not before, sent at, provider id, error.

Optional: `CustomerActivityMetrics`, `ProgramAuditEvent`, `AdminOverride`, `OfferExperiment`, `SubscriptionTenureEvidence`.

---

## 15. Service contracts

Logical capabilities, not required function names.

| Capability | Trigger | Responsibility |
|---|---|---|
| `awardPointsForEligibleActivity` | Confirmed eligible activity | Ledger RP and LP. Use the pre-activity tier earn rate. Dedupe. |
| `reversePointsForActivity` | Refund or correction | Reverse original cohorts. Maintain RP offsets. Dedupe. |
| `calculateRollingLP` | Read or evaluation | Sum cohorts inside the window. |
| `evaluateMemberTier` | Earn, reversal, adjustment, admin | Entry, retention, and effective-tier precedence. |
| `forecastMemberTier` | Panel, warnings, daily job | Replay cohort expiries and protection ends for 7 days. |
| `redeemRewardItem` | Claim | Tier gate and the single RP price. Atomic spend. |
| `quoteCart` | Cart and checkout reads | Server prices, coupons, stock caps, spend unlock. |
| `placeOrder` | Checkout submit | Idempotent order. Payment adapter if money is due. Stock allocation. |
| `resolveStockConflict` | Customer choice or deadline | Refund through the adapter. Default shortfall cancel if abandoned. |
| `amendOrderWithinWindow` | Add-on action | Accept lines only inside the 10-minute window and while amendable. |
| `runDailyTierReconciliation` | Daily | Repair stale snapshots. Do not be the only expiry path. |
| `applyTierProtection` | Eligible downgrade | One 7-day grace. No stacking. |
| `runRiskNotificationPlanner` | Daily and on forecast change | Queue or suppress risk and tier messages. |
| `expireTimedBenefits` | Schedule or request time | End protection, then recompute. |
| `dispatchNotificationOutbox` | Worker | Deliver and retry without a second award or status change. |
| `reconcileLedgerAndBalances` | Schedule or admin | Find drift and correct it with an audit trail. |

Store timestamps in UTC. Choose a daily hour in the platform timezone for batch work. Entitlements are also checked at request time. Jobs are resumable, paginated, retryable, and observable.

Award, tier state, and outbox intents commit together, or through a transactional outbox. Payment webhooks retry without a second award. Member state uses optimistic concurrency or a row lock across purchase, claim, and refund.

Forecast replay starts from the current **earned** tier. It does not forget hysteresis. Protection is an overlay. Policy effective dates inside the horizon are included.

---

## 16. Loyalty message templates

Brand and sender come from the host.

| Trigger | Intent | Required content |
|---|---|---|
| Earned upgrade | You've reached {tier} | Benefits and a link to progress. |
| Earned downgrade | Membership is now {tier} | LP window, lost benefits, re-entry target. |
| Protection applied | {tier} held for 7 more days | End timestamp and the re-entry target. |
| Tier-risk warning | {tier} may change on {date} | Expiring LP, shortfall, benefits at risk. |

Do not say status was lost while protection still preserves effective access. The account or receipt panel is the current view. An older email can be stale after a purchase.

Order and payment emails are specified in §8.7. They are separate templates.

---

## 17. Rollout and migration

1. Inventory rewards, earning channels, balances, refunds, cart, checkout, payment, and jobs.
2. Version the policy. Preserve spendable balances. Say whether history can rebuild LP cohorts.
3. If history cannot be trusted, do not invent LP. Choose backfill, go-live-only LP, or a transitional grant, and say which.
4. Default missing members to Bronze. Do not downgrade an existing assigned tier without a migration decision.
5. Map rewards to `minimumTier` and one `rewardPointPrice`. If a legacy catalogue stored a price per tier, the migration rule is: keep the price previously charged to the item's `minimumTier`, unless the owner names a different single price. Do not keep charging different prices after cutover.
6. Shadow-evaluate. Reconcile legacy RP to the ledger.
7. Ship the commerce path in §8 with the destination's real delivery methods and payment adapter. Ship only the §9 modules the owner selects. UX-10 ships with the receipt page.
8. Test time boundaries, including daylight-saving labels.
9. Confirm webhook dedupe, refunds, and the conflict deadline job.
10. Enable in stages. Config rollback must not erase the ledger.

---

## 18. Acceptance tests

### 18.1 Earn, redeem, and refund

- A new customer starts Bronze with 0 LP and 0 RP, except preserved RP on migrated accounts.
- One purchase writes two currencies. RP follows the pre-purchase tier. LP uses the base rate.
- The tier reached after the purchase does not change RP on that purchase.
- Redemption reduces RP only.
- Old RP stay spendable unless redeemed or corrected.
- Partial refunds reverse the original awards, including after the LP cohort has left the window.
- Duplicate webhooks do not double-post.
- Clawback of spent RP creates an offset, not a silent waiver.

### 18.2 Tier hysteresis

- 349 LP stays Bronze. 350 becomes Silver. 750 becomes Gold from Bronze.
- Silver at 228 stays. Silver at 227 becomes Bronze.
- Gold at 488 stays. Gold at 487 becomes Silver under the reference fallback. Gold at 227 becomes Bronze.
- A former Gold member now Bronze with 300 LP needs 350 to re-enter Silver.
- Silver at 749 stays Silver. 750 becomes Gold.
- A temporary complimentary Gold grant is not available and must not be implemented.

### 18.3 Forecast

- An LP cohort leaves at 720 hours. RP does not.
- A multi-day drop is computed in order, not from today's tier alone.
- A new purchase clears a stale warning.
- Protection ends are effective-tier events distinct from organic LP drop.
- Maintenance deficit and re-entry deficit are labelled differently.

### 18.4 Catalogue

- Locked items are visible when preview is allowed and cannot be claimed.
- Eligible members see one RP price. No second tier price is rendered or stored.
- A tampered client price is ignored.
- Claim and stock move atomically.
- An admin price change does not require a deploy. Import is idempotent.

### 18.5 Commerce

- An empty cart explains itself and links back to the catalogue.
- Quantity cannot exceed stock. Remove can be undone inside the undo window.
- Guest and every tier see the same spend-unlock threshold when that option is on. No tier changes `T`.
- On a populated paid cart, a signed-in customer sees that they are earning N Reward Points with this order. N uses the pre-purchase effective tier and the §4.2 earn function. Loyalty Points are not shown in that banner.
- A guest on the same cart sees that they are not signed in and are missing out on N Reward Points, where N uses the Bronze rate, plus a sign-in action. No guest tier label is shown.
- Customer details shows the same earn or miss-out banner, and N matches the cart for the same cart and identity.
- Changing lines or coupons recalculates N. An empty paid cart hides the banner. A reward-redemption cart omits it.
- Refresh restores the checkout draft.
- With no payment processor, checkout shows Checkout unavailable and places no paid order.
- With a processor already configured, a successful pay still completes through that processor and reaches the receipt page.
- Payment failure prints the failure receipt, keeps the cart, sends the failure email, and awards no points.
- Stock conflict prints on the same page. The customer can refund the shortfall or the whole order. Silence until the deadline cancels only the shortfall.
- Success prints the paid receipt, sends confirmation, and shows the Reward Points confirmation banner: signed-in members see that they won N Reward Points matching the ledger award for that order; guests see that they missed out on N Reward Points at the Bronze rate, with a button or inline link to the create-account or join-program page.
- For a signed-in success, after points post, show either the at-risk panel or the next-tier panel, not both. Guests do not receive that panel.
- An add inside 10 minutes attaches to the same order without a second delivery charge. An add after 10 minutes is rejected.
- The email indicator stays pending until send succeeds.

### 18.6 Retention automation

- No complimentary tier-gift job or promotional conversion path exists.
- Eligible protection is one 7-day period and does not stack.
- The code does not assume subscription tables exist.
- Notifications send once per meaningful event.

### 18.7 Security and quality

- Clients cannot set their own tier, points, price, or paid total.
- Admin changes are authorised and audited.
- Jobs resume after failure.
- Verification uses the destination's real test commands.

---

## 19. Edge cases

1. Map an existing wallet to RP only when it is actually spendable. Never turn it into expiring LP by silence.
2. Missing history does not justify fabricated LP.
3. The window is 720 elapsed hours.
4. Reference rounding is `floor` at the qualifying transaction.
5. Tax, delivery, coupons, and points-paid value are excluded from earn basis unless configured in.
6. Partial refunds apportion to the original award, with a documented remainder rule.
7. RP rate uses the pre-purchase tier, then the tier is recalculated.
8. After earned status drops, organic re-entry uses the full entry threshold during grace.
9. Gold to Bronze and Bronze to Gold may happen in one evaluation.
10. Threshold edits are versioned. Say whether they apply immediately or later.
11. Do not delete contractual benefits or valid claims without a decision.
12. Two paid periods means two completed paid periods, not a trial.
13. Separate operational mail from marketing consent.
14. Outstanding RP is a liability to reconcile, not a licence to delete rows.
15. Multi-currency stores the original currency and the rate used at earn time.
16. The shared RP price and tier are fixed at atomic claim time.
17. Refund loops, duplicate accounts, and rapid checkout retries are limited and monitored.
18. Closed or banned accounts follow existing eligibility law and policy.
19. Public terms cover the LP window, RP non-expiry, exclusions, retention, and overrides.
20. Spend unlock, if absent, is omitted. If present, one threshold serves every tier.
21. No processor means checkout unavailable, not a simulated payment.
22. Stock conflict never depends on a second route.
23. Complimentary tier gifts and gift-to-earned conversion are not offered.

---

## 20. Definition of done

- An audit of what was reused and what was added.
- A decision register: reference defaults kept, owner overrides, and blockers.
- Migration that preserves RP and records how LP history was handled.
- Ledger, tier machine, forecast, shared-price redemption, and refunds.
- Cart, draft, delivery adapter filled with the business's real methods, payment adapter, and the receipt page with all three outcomes.
- Loyalty panel (signed-in) and 10-minute add-on window on successful paid orders, plus the Reward Points won / missed-out confirmation banner (with join or create-account action when the customer missed out).
- Only the §9 modules the owner selected, plus UX-10 because the receipt page includes it.
- Admin configuration, daily jobs, protection, and the outbox. No complimentary tier-gift campaign.
- Tests in §18 actually run, with the commands and results reported.
- Spend unlock left off unless the owner supplied both the amount and the benefit.

The work is not done if it only adds a tier badge.

---

## 21. Plain language for customers

> Membership uses two kinds of points. Reward Points are what you spend on rewards. They do not expire just because time passes. Loyalty Points measure qualifying activity over the last 30 days and decide your tier. A purchase can earn both. When older activity leaves that window, Loyalty Points change. Saved Reward Points stay.
>
> Everyone starts at Bronze. Silver and Gold take more Loyalty Points. Higher tiers earn Reward Points faster and can redeem rewards that lower tiers cannot. The point price of a reward is the same for everyone allowed to redeem it. After you earn Silver or Gold, you keep it at 65% of the usual entry amount. If you drop, getting it back normally takes the full entry amount.
>
> After you pay, you see how many Reward Points you won with that order, or, if you were not signed in, how many you missed out on and a way to create an account or join the program. Signed-in members can also see whether their tier is safe or what they still need for the next one. For a short time you can add to that order without paying delivery again.

---

## 22. Guardrails

- No hard-coded business name, product vertical, country, carrier, or hub from a source project.
- No forced framework or payment vendor.
- One ledger and one policy engine for UI, jobs, admin, and mail.
- RP do not age-expire. LP roll off after 720 hours.
- One RP price per reward. Locked tiers are not given a fake cheaper or dearer price.
- No spend unlock that changes by tier, and none at all until the owner sets the amount and the benefit.
- No complimentary tier promotions. Grace does not stack.
- Checkout does not invent a processor. A configured processor stays intact.
- Stock trouble stays on the receipt page.
- Unselected §9 modules are not built. §8 still is, where the destination takes orders.

---

## 23. Requirement classes and precedence

| Class | Meaning | Examples | Agent behaviour |
|---|---|---|---|
| **CORE** | Correctness invariants | Separate RP and LP; shared reward price; `minimumTier` enforcement; idempotent ledger; receipt outcomes; checkout unavailable when no processor; one spend threshold if unlocks exist; Reward Points earn / miss-out banner on cart, customer details, and successful order confirmation (with join or create-account action when the customer missed out); no complimentary tier gifts | Implement, or stop and report a conflict |
| **REFERENCE DEFAULT** | Starting numbers | Silver 350, Gold 750, retain 65%, 720 hours, 10-minute add-on, 1-hour conflict window, 4-second undo | Use unless the owner overrides |
| **OPTIONAL** | Off until selected | §9 modules other than the receipt loyalty panel, frequently-bought-together, marketing hold timer, spend unlock until configured | Ask. Leave off |
| **PROJECT-DEPENDENT** | Host-specific | Delivery methods, payment vendor, currency, earn moment, guest checkout, apology credit amount, account pages | Audit and map. Ask when the choice is commercial |
| **OPEN DECISION** | Owner must answer | Spend-unlock amount and benefits, which §9 modules, subscription protection on or off | Do not guess |

Conflict order: law and contract, then customer funds and data, then CORE, then an explicit owner decision, then versioned project policy, then reference defaults, then optional ideas.

Questions to bundle once: which §9 modules; which activities earn, and at what moment; whether reference rates apply; whether protection uses subscriptions; whether balances must migrate; whether a spend unlock exists and, if so, the amount and the benefit; which delivery methods the business offers. Do not re-ask answered questions. Do not take irreversible production writes on guesses.

---

## 24. Tier transition engine

### 24.1 Evaluation order

At event time `t`, stored in UTC:

```text
function reconcileMember(member, t, triggeringEvent):
    policy = configurationVersionEffectiveAt(t)
    ledger = loadRelevantNetQualifyingCohorts(member, t)
    LP = computeRollingLP(ledger, (t - window, t])

    earned = evaluateNormalEarnedTier(member.earnedTier, LP, policy)
    protection = createOrLoadQualifyingProtection(member, earned, t)
    effective = maxTier(earned, validProtectionTier(protection, t))

    atomicallyPersistIfChanged(member, LP, earned, effective, transitionsAndOutbox, expectedVersion)
    return effective
```

Do not load promotional grants or run gift-to-earned conversion. Reversing an earlier purchase removes that cohort. Do not publish status from a stale snapshot. The RP rate on a purchase stays the pre-purchase effective tier.

### 24.2 Truth table

| Previous earned | LP | Expected earned | Effective tier (no grace) |
|---|---:|---|---|
| Bronze | 349 | Bronze | Bronze |
| Bronze | 350 | Silver | Silver |
| Bronze | 488 | Silver | Silver |
| Bronze | 750 | Gold | Gold |
| Silver | 228 | Silver | Silver |
| Silver | 227 | Bronze | Bronze |
| Gold | 488 | Gold | Gold |
| Gold | 487 | Silver | Silver |
| Gold | 227 | Bronze | Bronze |

When grace is active, effective tier may sit above earned tier. Test that separately. There is no gifted-tier column.

---

## 25. Forecast algorithm

```text
forecast(member, now, horizon = 7 days, hypotheticalEarns = []):
    state = loadCurrentEarnedTierAndOverrides(member, now)
    events = sortedUnique(
        each LP cohort expiry at earnAt + 720 hours,
        grace ends,
        policy effective dates inside the horizon,
        hypothetical earns
    )
    for eventInstant in events where now < eventInstant <= horizonEnd:
        LP = calculateNetLPAt(eventInstant)
        state = replayTransitionEngine(state, LP, eventInstant)
        snapshot(eventInstant, LP, state.earned, state.effective, reasons)
    group snapshots by local date for display only
```

Reference window: `(t - 720h, t]`. A cohort stops counting when `t >= earnAt + 720h`. Reversals keep the original expiry. Local time affects labels only.

To hold tier `T` until deadline `D`, find the smallest extra LP earned at time `A` such that effective tier never falls below `T` on `[A, D]`. If status is already lost before `A`, call the figure re-entry, not maintenance. If spend cannot be mapped cleanly to LP, show the LP shortfall only.

---

## 26. Commercial controls

Inputs need a source, currency, date, and policy version. Use ranges, not a fake universal safe margin.

Let `V` be eligible spend, `RP(V, t)` the points earned at tier `t`, and `c_i / rewardPointPrice` a cost-per-point sensitivity for item `i`. Do not add full outstanding RP and 100% redemption cost as two expenses. This is not accounting advice.

There is no tier discount factor in the reward price. Tier mix still changes cost because higher tiers earn RP faster and can redeem more of the catalogue. Do not model complimentary tier-gift campaign cost; that mechanism is out of scope.

The economics check is CORE as a validation the operator can run. A graphical simulator is OPTIONAL.

---

## 27. Verification matrix and gates

| Test | Assertion |
|---|---|
| Duplicate purchase | One RP award and one LP cohort |
| Parallel redeem and refund | No double spend and no lost clawback |
| Earn rates | 90 eligible units: Bronze 90 RP, Silver 100, Gold 112; LP 90 |
| Thresholds | 349/350, 227/228, 487/488, 749/750 |
| Shared price | Silver and Gold are charged the same RP as Bronze on a Bronze-minimum item |
| Locked reward | Below `minimumTier`, the server rejects the claim |
| Checkout unavailable | No processor: no capture, cart retained |
| Wired processor | Existing capture and refund still succeed |
| Payment failure email | One failure email; indicator confirms only after accept |
| Stock conflict | Resolved on the receipt page; deadline cancels shortfall only |
| Loyalty panel | Signed-in only. At-risk copy only below retention; otherwise next-tier copy |
| Add-on window | Accepted before 10 minutes; rejected after |
| Spend unlock | Same `T` for Bronze and Gold; omitted when not configured |
| RP projection banner | Cart and details: signed-in earning N at the effective tier; guest missing out on N at the Bronze rate. Same N on both surfaces. Hidden when the paid cart is empty. Omitted on reward checkout. No Loyalty Points in the banner |
| RP confirmation banner | Successful paid order: signed-in won N matching the ledger award; guest missed out on N at the Bronze rate with a button or inline link to create an account or join the program. Omitted on payment failure and reward-only placements. Guests do not get the §8.5 forecast panel |
| No complimentary gifts | No promotional grant, conversion, or gift email path |
| Protection | One 7-day grant; no stack |
| Forecast | Replay matches the live evaluator |
| Optional UX | Unselected §9 modules are absent |

### Gates

1. Audit, with evidence for each prerequisite.
2. Invariants: RP do not age-expire; LP rolls off; one reward price; receipt outcomes.
3. Owner approval of earn rates, thresholds, and any spend-unlock amount and benefit.
4. Migration rehearsal and a rollback that keeps the ledger.
5. Payment and refund dedupe, delivery methods taken from the business, admin permissions.
6. Mail consent split; UI limited to §8 plus selected §9 modules.
7. Flag, pilot, and alerts for over-issue and wrong-tier claims.

### Handoff

Report the audit, the decision table, files changed, tests run and their results, configured values, migrated counts, selected UX modules, jobs enabled, and anything still blocked. Do not call an unselected module an unfinished requirement. Do not claim a test passed if it was not run.

---

## Appendix. Quality and coverage

| Check | Result |
|---|---|
| Requirement coverage | 18/18 mapped below |
| Dependency links | Hard predecessors: none. Conditional `product-catalog` and outbound notification documented. No hard-edge cycle. |
| Library alignment | `VERIFIED` against `FEATURE_DEPENDENCIES.md`, `Product-Catalog.md`, and `Social-Proof Popups.md` as read on 2026-10-13. Neighbour specs were not rewritten. |
| Unresolved high-impact decisions | Spend-unlock amount and benefits, if the owner wants the unlock. Delivery method list. Which §9 modules. Apology credit amount. |
| Tests specified | Commerce, pricing, ledger, and tier rules in §18 and §27 have assertions. Execution is for the implementing agent, not this document. |

| ID | Requirement | Where tested |
|---|---|---|
| REQ-001 | Skill metadata, directive, and prerequisite tables | Document structure; gate 1 |
| REQ-002 | RP and LP stay distinct | §18.1, §18.3 |
| REQ-003 | One RP price; `minimumTier` still locks items | §18.4, §27 shared price and locked reward |
| REQ-004 | 65% retention hysteresis | §18.2 |
| REQ-005 | Stateful 7-day forecast | §18.3, §25 |
| REQ-006 | Cart lines, stock cap, undo, summary, RP earn / miss-out banner | §18.5 |
| REQ-007 | Contact, delivery adapter, persisted draft, same RP banner on customer details | §18.5 |
| REQ-008 | Checkout unavailable, or existing processor left working | §18.5, §27 |
| REQ-009 | Receipt stages and three outcomes on one page; RP won / missed-out confirmation banner | §18.5, §27 |
| REQ-010 | Payment failure: cart retry, email, send indicator | §18.5 |
| REQ-011 | Stock conflict actions, refund preview, deadline default | §18.5 |
| REQ-012 | Signed-in at-risk versus next-tier panel after points post; guests get miss-out banner with join link instead | §18.5 |
| REQ-013 | 10-minute add-on without a second delivery charge | §18.5 |
| REQ-014 | Optional spend unlock, one threshold for every tier | §18.5, §8.6 |
| REQ-015 | Order and failure emails; status pipeline | §8.7, §18.5 |
| REQ-016 | No complimentary tier gifts; protection and risk mail | §10, §18.6 |
| REQ-017 | Idempotent ledger, refunds, concurrency | §18.1, §18.7 |
| REQ-018 | No source-shop vertical, region, or carrier as a requirement | §22; review of §8 |

Changed files for version 3.3: `Loyalty Commerce.md` only (complimentary / gifted tier promotions removed from scope; effective tier is earned plus protection only). `FEATURE_DEPENDENCIES.md` and neighbour specs were not changed.
