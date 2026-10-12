# Universal Tiered Loyalty & Rewards Program

**Version:** 2.0  
**Document type:** Platform-agnostic product, business-logic, architecture, and implementation specification  
**Intended audience:** Software engineering teams and AI coding agents  
**Portability:** Any commerce, booking, subscription, marketplace, or service platform  
**Status:** Universal implementation blueprint with deterministic reference defaults, opt-in customer UX, and required project-specific audit.

---

## 0. Implementation directive for an AI coding agent

Implement the system described in this document **within the existing project**, using its established architecture, authentication, database, payment, notification, UI, and deployment patterns. This is a universal specification, not instructions to adopt a particular stack or rebuild working infrastructure.

1. **Audit before modifying.** Locate customer accounts, ordering and payment flows, refunds, existing rewards, balances and transaction ledgers, permissions, catalogue, schedules, email, analytics, and customer/admin interfaces.
2. **Reuse and migrate safely.** Preserve existing point balances and eligible transaction history. Build on existing rewards infrastructure rather than installing a parallel, incompatible loyalty system.
3. **Separate point concepts.** Reward Points are spendable and do not expire by age; Loyalty Points measure recent eligible activity and roll off after 30 days. Do not treat them as the same balance.
4. **Centralise calculations.** Every UI, checkout, admin action, scheduled task, and email must use the same authoritative server-side policy/evaluation service.
5. **Keep commercial parameters configurable.** Thresholds, earning rates, redemption prices, hold ratios, campaign eligibility, email timing, and promotional rules must not be embedded as scattered literals.
6. **Protect financial integrity.** Use immutable ledgers, idempotent events, concurrency controls, and auditable administrative overrides. Never trust client-submitted point costs or tiers.
7. **Respect project constraints.** Preserve existing styling, interaction patterns, and security policy; do not introduce browser-based verification, external services, or new dependencies when they conflict with explicit project requirements.
8. **Handle ambiguities explicitly.** Defaults in this document are reference configuration. For materially conflicting existing behaviour or irreversible migrations, document the conflict and request a decision rather than silently inventing a product rule.
9. **Deliver the complete approved scope.** Implement the reliable backend, necessary admin capabilities, scheduled functions, notifications, monitoring, migration, and tests. **Do not assume all proposed customer-facing UX components are approved.** Present the optional customer UX menu in §7 to the project owner and implement only selected components. Essential user-facing legal/points disclosures still apply wherever balances or tiers are displayed.
10. **Classify requirements explicitly.** `CORE` = universal invariants that cannot be compromised; `REFERENCE DEFAULT` = executable parameters to use unless the project chooses otherwise; `OPTIONAL` = do not implement until specifically selected; `PROJECT-DEPENDENT` = inspect the repository and obtain approval where material. See §21.

### What this system is

A three-tier loyalty ecosystem that combines (a) spendable, non-age-expiring Reward Points; (b) activity-based, rolling-window Loyalty Points used for membership status; (c) distinct earning rates, reward access, and reward prices for each tier; (d) lower maintenance thresholds after qualification; and (e) carefully controlled retention interventions, forecasts, warnings, and protection periods.

### What this system is not

It is not a universal set of fixed reward products, a requirement for any particular payment provider or framework, a calendar-month points program, a subscription service, or a licence to change unrelated website design. Subscription tenure is an **optional eligibility signal** for retention automation, not a prerequisite for participation.

---

## 1. Terms and invariant concepts

| Term | Definition |
|---|---|
| **Reward Points (RP)** | Spendable customer currency earned from qualifying transactions or explicit grants. Earned RP do not automatically expire due to passage of time. Redemption reduces RP only. Refund corrections and fraud reversals may still remove or offset improperly earned RP. |
| **Loyalty Points (LP)** | Non-spendable qualification units originating from eligible activity and valid only inside the immediately preceding rolling 30-day window. LP are calculated from ledger events, not a second cash-like wallet. |
| **Rolling window** | At instant `t`, qualifying activity in `(t - 30 × 24 hours, t]`; the exact 720-hour cutoff and cohort expiry convention in §23 is authoritative. Not calendar months or a periodically reset bucket. |
| **Bronze / Silver / Gold** | Ordered membership tiers, Bronze being the default. |
| **Entry threshold** | LP required to newly qualify for a tier. |
| **Retention threshold** | Reduced LP required to keep a tier already legitimately held, generally 65% of its entry threshold. |
| **Earn rate** | How much qualifying purchase value earns 1 RP at the current tier. |
| **Reward entitlement** | Permission to claim a catalogue item based on current effective tier, availability, and other rules. |
| **Tier-specific cost** | RP cost of the same redeemable item for a given tier. |
| **Effective tier** | Tier actually used for access and reward pricing after applying earned tier, promotional grants, and valid protection periods. |
| **Earned tier** | Tier justified solely by the rolling LP evaluation and maintenance policy, excluding time-limited overrides. |
| **Promotion** | Time-limited or condition-limited award of higher effective tier without pretending the member earned more LP. |
| **Grace/protection period** | Temporary preservation of previous effective tier after an otherwise qualifying downgrade; must have a clear expiry. |
| **Qualification projection** | Read-only forward calculation assuming no further qualifying activity, with clear disclosure of that assumption. |

**Non-negotiable distinction:** RP do not age out after 30 days; LP do. A customer can retain RP even after falling to Bronze. Spending RP never reduces LP. LP must never be redeemable as a currency.

---

## 2. Configurable reference policy

This table supplies an operational starting configuration. All numeric values and timings should be changeable from authorised administration interfaces, subject to validation.

| Parameter | Bronze | Silver | Gold |
|---|---:|---:|---:|
| Entry LP threshold | 0 | **350** | **750** |
| Retention LP factor | N/A | **65%** | **65%** |
| Retention LP threshold | 0 | **228** | **488** |
| RP earning rule | $1.00 spent = 1 RP | $0.90 spent = 1 RP | $0.80 spent = 1 RP |
| Example RP per $90 eligible spend | 90 | 100 | 112.5 before rounding |
| Reward catalogue | Entry-access items | Entry + Silver-access items | All eligible items, including Gold |
| Redemption prices | Base | Reduced | Further reduced |

Retention thresholds above use `ceil(entryThreshold × 0.65)` to prevent fractional LP ambiguity. E.g. `ceil(350 × .65) = 228`, `ceil(750 × .65) = 488`. If currency is not USD/AUD, use the project's currency and minor-unit precision; the `$` examples are illustrative, not a restriction. The earning values are configurable examples rather than profitability guarantees.

**Suggested optional defaults** (explicitly configurable): LP earning basis = 1 LP per 1 unit of eligible net spend; LP earned at the **base qualifying rate regardless of tier**; RP multiplier depends on tier; window = exactly 30 × 24 hours; prediction horizon = 7 days; tenure-based grace = 7 days; risk-alert lead time = 7 days, then optionally 3 and 1 day; tier checks = daily plus event-driven.

**Why LP and RP rates differ:** If upgraded customers also received higher LP for the same spend, membership would compound its own qualifying power. Treat base LP per unit of eligible spend as independent of RP earning efficiency by default. An operator can change this only through explicit policy configuration and tested projections.

---

## 3. Earning Reward Points and Loyalty Points

### 3.1 Eligible activity

Create an explicit, configurable earning-source registry, not assumptions tied to a specific business. Typical sources include paid product orders, completed service bookings, qualifying subscriptions, company-operated events, and approved manual adjustments. Third-party transactions or other excluded categories do not earn by default unless specifically enabled.

For each source define: `sourceType`, `eligibleForRewardPoints`, `eligibleForLoyaltyPoints`, `qualificationBasis`, `recognitionTrigger`, `refundBehaviour`, exclusions, and any caps. Recognition may be captured payment, fulfilled order, completed service, or another **single authoritative moment** depending on the project's existing contract. Never award twice across payment capture and fulfilment.

Exclude from the qualifying monetary base as policy dictates: tax, shipping, gratuity, gift-card purchases, refunds, cancelled items, discounts, and restricted categories. Make all exclusions configurable and communicate them clearly. Never infer monetary basis from a UI total alone.

### 3.2 Point calculations

For eligible transaction value `V` in the currency's minor units:

- `LP_awarded = lpEarnFunction(V, sourcePolicy)`; default one LP per full unit of eligible net spend, with documented rounding.
- `RP_awarded = rpEarnFunction(V, tierAtAward, sourcePolicy)`; default `eligibleSpend / spendPerRewardPoint[tier]`.
- Use a documented integer point precision. **Recommended initial policy:** award whole RP and LP per transaction using `floor(...)`, avoiding floating-point rounding drift. An alternative decimal-point precision can be supported consistently throughout all ledgers and UIs.
- Determine `tierAtAward` from the authoritative effective tier **before applying that purchase's new LP**. Then award both currencies and re-evaluate tier. This eliminates self-boosting points on the purchase that first crosses a tier boundary. Display the policy transparently.
- Store the applied configuration version, earnings basis, rate, tier at award, source reference, idempotency key, and ledger timestamps.

Example for a $90 eligible purchase by an already-qualified Gold member: 90 LP under a 1:1 LP policy; 112 RP if the configured calculation floors `90 / 0.80 = 112.5`. A newly promoted Gold member earns on their *next* eligible transaction at the Gold RP rate.

### 3.3 Credits, bonuses, and overrides

Admin-issued RP must be categorised as `reward_only` by default, and must not inflate LP. Explicitly qualifying LP adjustments must have a reason, positive/negative signed amount, issuer, timestamp, and expiry semantics. Promotions granting tier status must **not fabricate LP or RP**. Keep grant records separate and auditable.

### 3.4 Refunds, cancellations, chargebacks, and corrections

Reverse previously awarded RP and LP according to the original transaction, including partial refunds. Never generate duplicate reversals. Link reversal events to original award allocations and refund identifiers. Attribute reversing LP to the **original earn cohort** so that refunding a 40-day-old purchase cannot incorrectly subtract LP from the present 30-day window. Recompute balances and tier afterward.

Non-expiring RP still cannot be double-spent: if the customer already spent points later clawed back, record the authorised correction as a **recoverable RP deficit/offset**, or follow a documented alternative existing-system policy. Do **not** silently cap the correction to zero and lose the remaining liability. Prevent new redemptions until net available RP is positive. Keep a usable displayed balance at or above zero while separately tracking the debt/offset where needed.

When staff cancel eligible paid orders/services, the workflow must explicitly distinguish **cancel without refund** and **cancel with refund** where the business and payment rules permit. Refund path must execute the actual payment provider refund, accurately reverse corresponding points, and recalculate the member's status. A cancellation without refund follows the configured qualification policy and should not automatically remove points unless the original earn trigger or contractual policy requires it.

### 3.5 Posting and event timing

Authoritative posting uses immutable ledger operations; compensating entries replace mutation/deletion. Deduplicate webhook retries, scheduled retries, and admin action retries. Set explicit policies for delayed settlement, timezone, event timestamps, and backdated adjustments. Default qualification clock should use confirmed earn-effective time, and backdated corrections should adjust their original cohort.

---

## 4. Tier qualification with 65% retention

### 4.1 Core entry and maintenance logic

Bronze is the default and requires zero LP. A member must **reach 100% of a higher tier's entry threshold** to enter/re-enter that tier, but after earning it, can retain it while LP remains at or above **65%** of that tier's entry threshold. This is hysteresis: one threshold to enter, a lower threshold to stay.

For the example policy:

- Bronze → Silver requires 350 LP; Bronze → Gold requires 750 LP.
- Silver stays Silver at 228+ LP, unless it reaches 750 LP and upgrades to Gold.
- Gold stays Gold at 488+ LP even if it drops below 750 LP.
- Gold at 487 LP no longer keeps Gold; evaluate eligibility for Silver retention **based on prior earned-tier history**. Default: downgrade to Silver if LP ≥ 228; otherwise Bronze. This uses maintenance thresholds for tiers previously legitimately earned in the current unbroken status chain, not arbitrary entry waivers.
- If previously Gold and LP drops below 228, Gold → Bronze in one evaluation is allowed.
- After falling to Bronze, Silver again requires 350 LP and Gold requires 750 LP to reacquire. After falling to Silver, Gold again requires 750 LP to reacquire.
- Tiers may be skipped **in both directions**. Do not force one-tier-per-check transitions.

### 4.2 Preserve a defensible history of earned tier

To prevent a new Bronze customer with 240 LP from being awarded Silver just because 240 exceeds Silver's 228 retention threshold, maintain earned-tier history and treat the current earned tier as the anchor. Recommended minimal fields: `earnedTier`, `earnedTierSince`, `lastEvaluatedAt`, `highestEarnedTier` (analytics only). Promotions and grace do not set `earnedTier`.

Suggested deterministic evaluation:

```text
function evaluateEarnedTier(currentEarnedTier, rollingLP, policy):
    # First permit upgrades to the highest tier meeting its full entry threshold.
    if rollingLP >= Gold.entry: return GOLD
    if rollingLP >= Silver.entry and currentEarnedTier == BRONZE: return SILVER

    # If Gold was earned, keep it at its lower maintenance threshold.
    if currentEarnedTier == GOLD:
        if rollingLP >= Gold.retain: return GOLD
        if rollingLP >= Silver.retain: return SILVER
        return BRONZE

    # If Silver was earned, maintain Silver until its maintenance threshold fails.
    if currentEarnedTier == SILVER:
        if rollingLP >= Silver.retain: return SILVER
        return BRONZE

    # Bronze cannot get Silver without meeting the full entry threshold.
    return BRONZE
```

This pseudocode assumes monotonic tier entry thresholds and should be generalized to ordered tier configurations, not hard-coded in application logic. For higher-tier reacquisition while still in a lower tier, always require its full entry threshold. If a historical Gold member falls to Bronze, maintenance rights to Gold are lost until re-earned.

**Important:** A direct Gold → Silver maintenance fallback is a **defined reference policy**, not a universal mathematical consequence of hysteresis. Keep the fallback policy documented and configurable if an operator wants to require full Silver entry instead.

### 4.3 Effective tier precedence

Earned tier and effective tier are distinct. Default precedence:

1. Compute valid earned tier from LP and current earned-tier state.
2. Apply active promotional tier grant, if higher than earned tier.
3. Apply valid grace protection, if higher than the preceding result.
4. Set `effectiveTier = max(earnedTier, activePromotionTier, activeProtectedTier)` in the tier ordering.
5. Never allow temporary promotion or grace to decrease an organically earned tier.

Every privilege check and displayed member status must use the **effective tier**, with a clear label such as “Gold — promotional access until [date]” versus “Gold — earned status.” User-visible explanations should identify why a tier is active.

### 4.4 Transition rules, protection, and state changes

Use one state-transition function across purchase events, refunds, nightly jobs, promotion grants/expirations, and grace starts/ends. Persist both previous and new earned/effective tiers. Send earned-tier change messages only when the effective experience changes or when a meaningful upcoming change needs explanation; avoid duplicating transactional emails for the same transition.

Promotional status and protection do not silently renew maintenance rights: at expiry, the user's organic LP standing governs. An operator may configure a clearly labelled *one-time promotional retention offer*, but it must not change normal thresholds invisibly.

---

## 5. Seven-day rolling forecast and drop-off schedule

### 5.1 Forecast scope

Expose a customer-readable, **next 7 days** projection of their LP balance and effective tier, based on the expiration of eligible LP cohorts from the 30-day window. The forecast assumes **no future purchases, refunds, admin actions, or promotional grants**; explicitly state this assumption. The forecast must also account for known scheduled ends of active promotions and protection periods.

For each date/time in the next seven days, calculate:

- Current rolling qualifying LP, by original earn cohort (net of attributed reversals).
- LP scheduled to leave the rolling window that day.
- Projected LP after roll-off.
- Projected earned and effective tier, including retention hysteresis and timed overrides.
- LP needed to **retain** current tier at a projected risk point, or to **requalify** after losing it; these are different numbers.
- If base LP equals currency-spend value, approximate additional qualifying spend needed, clearly labelled an estimate and calculated using source-specific rounding and exclusions.

### 5.2 Correct temporal calculation

Process expirations in chronological order, recomputing the tier after each event; do **not** calculate each day independently from today's tier, because a tier loss on day 2 changes the re-entry threshold on day 3. Expose exact cutoff instants in the platform's chosen timezone. For days, group events into readable buckets but calculate with timestamps to avoid daylight-saving ambiguity. Use `t - 30×24h` if defining the window as elapsed hours, rather than local-calendar subtraction.

### 5.3 Sample forecast (illustrative)

| Time | Projected LP | Projected status | Customer explanation |
|---|---:|---|---|
| Today | 520 | Gold (earned) | Above the 488 LP Gold maintenance threshold. |
| In 2 days | 492 | Gold (earned) | 28 LP will roll off; Gold remains protected by normal maintenance rules. |
| In 4 days | 470 | Silver (earned) | 22 more LP roll off; Gold falls below 488 LP. |
| In 7 days | 210 | Bronze | Further LP rolls off; Silver drops below 228 LP. |

The above values are a hypothetical cohort schedule. If the customer spends and earns more LP, real outcomes change. Recompute server-side whenever input transactions or tier configuration change.

### 5.4 Actionable UX messaging

Display “**You have 520 Loyalty Points**”, “**Gold retention: 488 LP**”, “**Gold re-entry: 750 LP**”, “**Your tier may change in 4 days**”, and “**18 more qualifying LP before then would preserve Gold, assuming nothing else changes**” only where the forecast actually supports those statements. Do not misleadingly say an RP balance will expire when it is LP that rolls off. Show the next cutoff date and local timezone and provide an explainer link.

---

## 6. Reward catalogue, eligibility, and comparative pricing

### 6.1 Configurable items, not business-specific SKUs

Each reward item has a unique ID, title, description, image, state, applicable channel(s), optional inventory, claim limitations, `minimumTier`, and a **price-by-tier map** only for tiers eligible to redeem. Bronze-minimum items have Bronze/Silver/Gold costs; Silver-minimum items have Silver/Gold costs; Gold-minimum items have Gold cost only. Do not invent arbitrary reward counts for a tier; available products are determined by catalogue metadata.

### 6.2 Default pricing suggestions

For an item accessible to Bronze, recommended admin prefill:

- `SilverPrice = roundToNearest5(BronzePrice × 0.85)`.
- `GoldPrice = roundToNearest5(BronzePrice × 0.70)`.

For Silver-minimum items, prefill `GoldPrice = roundToNearest5(SilverPrice × (0.70 / 0.85))`. For Gold-only items, enter Gold cost directly. These are **editable suggestions**, not rules that overwrite existing operator pricing. Enforce positive prices and typically `GoldPrice ≤ SilverPrice ≤ BronzePrice` for eligible tiers, with documented exception handling if the operator deliberately chooses otherwise.

### 6.3 Show all catalogue items without implying access

All customers may browse the entire catalogue, including higher-tier items, unless legal/commercial restrictions prohibit preview. Locked products must be visibly disabled using accessible styling, a lock icon, text (“Silver access required” / “Gold access required”), and a clear tooltip or info control that explains the required tier and how to qualify. Do not rely on grey colour alone. Locked buttons must never initiate redemption.

**Show comparative RP costs for all eligible tiers**, including tiers other than the current customer, as an intentional upgrade/retention incentive:

- Bronze member sees “Bronze: 125 RP · Silver: 105 RP · Gold: 90 RP” on a Bronze-access item, with current price highlighted.
- Gold member sees exactly the same comparison to appreciate their savings and potential downgrade consequences.
- Silver-only item shows “Silver: 135 RP · Gold: 110 RP”; Bronze displays “Locked until Silver,” **not** an invented Bronze price.
- Gold-only item shows “Gold: 210 RP”; no fake Bronze/Silver values.

Offer a “View benefits”/“How to unlock” action leading to the membership explainer. Comparisons should never claim financial savings unless cost differences are genuinely supported by configured prices.

### 6.4 Secure claims and fulfilment

Server must validate authenticated identity, current effective tier **at redemption execution**, item status, inventory/limits, RP balance after deficits/reservations, and the server-configured point price for that tier. Deduct RP atomically and create an auditable claim/fulfilment record. Reject races and duplicate submissions. Check eligibility again on fulfilment if the business rules require it; ordinarily honour a valid completed claim even after a later tier downgrade. The UI cannot supply an authoritative tier or redemption price.

Support admin/manual fulfilment through the same validation service, with explicit permission-based exceptions and audited override reasons. Support redemption reversals/refunds where products are cancelled or fail to deliver, without adding LP.

---

## 7. Customer experience — optional feature menu, not a mandated design

**Important scope boundary:** The loyalty engine, trustworthy entitlement checks, customer-visible point accuracy, and legally necessary disclosures are CORE. The *form, layout, placement, and feature richness* of customer UI/UX are OPTIONAL. **Before changing customer-facing screens, ask the project owner which modules below to implement.** Present a concise selection menu with a recommended minimum and allow combinations, deferral, or no new interface. Do not design a new account navigation structure, add modals, or force a comprehensive dashboard without approval.

### 7.1 Optional customer UX modules (choose individually)

| ID | Optional module | Outcome | Default implementation status |
|---|---|---|---|
| UX-01 | Membership status summary | Current effective tier, whether earned/gifted/protected and relevant expiry | Ask |
| UX-02 | Dual-point balances | Reward Points (spendable, non-age-expiring) versus Loyalty Points (rolling 30-day) | Ask (required *disclosure* wherever points are already shown) |
| UX-03 | Upgrade/retention progress | LP needed for next full-entry tier and for maintaining currently earned tier | Ask |
| UX-04 | Seven-day status outlook | Forecast of upcoming LP roll-offs and likely membership changes | Ask |
| UX-05 | Purchase-to-protect estimator | Minimum additional eligible LP/spend needed to maintain a target tier through a selected future date | Ask |
| UX-06 | Side-by-side tier comparison | Benefits, earning efficiency, entry/retention conditions | Ask |
| UX-07 | Cross-tier reward-price visibility | Current RP price plus other eligible tiers' pricing as aspiration/risk comparison | Ask |
| UX-08 | Locked reward previews | All previewable products, unavailable tiers greyed/disabled, accessible explanation | Ask |
| UX-09 | Transaction and point-expiry history | Separate RP activity versus LP earning cohorts and roll-off timeline | Ask |
| UX-10 | Post-purchase tier celebration | Optional one-time success experience after earned upgrades | Ask |
| UX-11 | Gift/protection explanation | In-app banners or status labels describing temporary upgrade or grace | Ask |
| UX-12 | Downgrade-risk popup | Non-intrusive, dismissible warning on next eligible visit | Ask |
| UX-13 | Help/FAQ/onboarding | Explains two currencies, qualification, maintenance, rewards and expiry | Ask |
| UX-14 | Mobile-specific presentation | Project-appropriate responsive layout for selected modules | Ask |

**Suggested selection question to ask verbatim:** “Which customer-facing features should I implement? Choose any UX-01 through UX-14 (or ‘recommended minimum’, ‘all’, or ‘none for now’). I will preserve your current UI design and navigation. Recommended minimum: UX-01, UX-02, UX-03, UX-08, UX-13. Should tier-change alerts be email-only or also in-app?”

**Non-negotiable integrity even when UX is deferred:** Existing account balances, reward claims, tier-dependent prices, and access controls must be correct and server-enforced. If the application already displays a single ambiguously labelled point balance, update its terminology appropriately rather than misrepresenting LP as redeemable or implying RP expires after 30 days. If selected UX is unsupported by the existing project, propose an adapted equivalent rather than silently expanding scope.

### 7.2 UX design freedom and data contracts

There is **no prescribed page layout, navigation order, hero, modal, chart, confetti, colour treatment, tooltip, or copy hierarchy**. Reuse the host application's brand and accessible components. Expose optional server response fields in reusable contracts: `rewardPointsAvailable`, `rollingLP`, `earnedTier`, `effectiveTier`, `statusReason`, `statusEndsAt`, `nextTierEntryShortfall`, `currentTierRetentionShortfall`, `forecast[]`, `tierBenefits[]`, and `rewardTierPrices`. Only fetch/render fields required by selected modules. Make forecasts visibly conditional (“Assumes no further eligible activity”). Locked rewards should never be purchasable through forged requests. Comparative tier prices must not imply that a locked tier can claim an item.

### 7.3 Interaction and accessibility principles (only for selected modules)

All selected interactive modules must support keyboard access, responsive layouts, appropriate focus management, accessible alternatives to hover-only explanations, accurate loading/empty/error states, local timezone and currency conventions, and no spurious alerts. Whether status-change email, in-app alerts, or popups are enabled is a separate **notification-channel selection**; no popup is automatically required.

---

## 8. Automated targeted complimentary tier promotions

### 8.1 Purpose and limits

Run an **opt-in-by-operator** daily audience-evaluation job that identifies quiet/dormant or below-target-spend customers and may grant complimentary higher-tier access (typically Gold) to stimulate re-engagement. The grant is a **temporary tier privilege**, not LP, does not reset their earned tier, and is not an indefinite entitlement. An email explains the gift, timeframe, benefits, and what is required to retain/re-earn the tier once the offer ends.

**Do not implement the promotion as a blanket daily giveaway.** Prevent spam, repeated giveaways, inappropriate targeting, and arbitrary discrimination. Eligibility should be explainable from legitimate transaction/activity metrics and operator-approved policies.

### 8.2 Configurable eligibility signals

Examples: account age; inactivity duration; recent order frequency; rolling 30/60/90-day eligible spend; member's lifetime spend; recency/frequency/monetary segmentation; absence of an active promotion; campaign exclusions; contact/marketing preferences; country/age restrictions where relevant; existing subscription state. Do not use sensitive protected characteristics or undisclosed profiling categories.

Suggested conservative **reference settings**, not mandatory rules: account age ≥ 30 days; no eligible purchase for ≥ 21 days **or** rolling 30-day spend below an operator-set goal; no Gold earned status; no active grant; promotion cooldown ≥ 90 days; campaign daily-volume and monetary caps. Operator must set campaign duration explicitly (e.g. 7 or 14 days), start/end times, and cadence. A configured campaign cannot operate without a declared end date or authorised permanent-benefit policy.

### 8.3 Daily job algorithm

1. Acquire distributed lock / use scheduled idempotent job key for the day.
2. Load enabled campaign, budgets, caps, prioritisation rules, and eligibility version.
3. Find candidate accounts efficiently using indexed metrics, not full-table reads where avoidable.
4. Recheck each candidate's current eligibility atomically.
5. Respect exclusions, marketing/transactional consent and deliverability requirements, and suppression/holdout segments.
6. Apply a bounded `tier_grant` record (Gold or configured target tier) with reason, campaign ID, start/end, and cooldown.
7. Recompute effective tier and produce one grant-notification event.
8. Send email via reliable, deduplicated notification pipeline; record delivery or failure separately from grant.
9. Log counts, grant rates, failure causes, reactivation, campaign costs, and resulting retained spend.

Offer expiry re-evaluates tier normally. Clearly disclose that keeping Gold **after the gift** requires the published earning/retention conditions; a gifted tier does not inherit the 65% earned-tier maintenance privilege merely by existing. The reference default offers a time-limited conversion at Gold's **65% maintenance threshold**, after which ordinary full-entry rules resume. See §8.4 and §22.


### 8.4 Conversion of gifted access into earned status — deterministic reference policy

**Purpose:** the gifted tier should create a meaningful opportunity to *keep* what was granted by building eligible activity, rather than only an expensive short trial. A gift is not a free LP balance and does not automatically grant permanent status.

- Set `conversionEnabled = true` by reference default for targeted complimentary status campaigns. The campaign specifies `targetTier`, `grantEndsAt`, `conversionEndsAt` (reference default: same instant as grant expiry), `conversionRatio = 0.65`, `oncePerGrant = true`, eligible segments, contact rules, and financial exposure cap.
- While `now < conversionEndsAt`, a member with an **active grant** can convert to the gifted tier if `rollingLP >= ceil(targetTier.entryLP * conversionRatio)`; e.g. Silver 228, Gold 488. Do not require LP to be earned only during the promotional period unless a deliberately selected campaign policy says so; the 30-day rolling metric is the reference metric.
- Conversion triggers on every qualifying LP change and at grant expiry **using the precise cutoff timestamp**. At `conversionEndsAt`, evaluate qualifying LP as of that instant **before** closing the conversion; do not lose an on-time qualifying transaction due to async worker ordering. Specify whether transactions completed exactly at the deadline count (reference: yes, `effectiveAt <= conversionEndsAt`).
- If successful, atomically set `earnedTier` to at least `targetTier`, create an audited `PROMOTIONAL_CONVERSION` transition, close the conversion opportunity, preserve normal 65% retention rights, and eliminate further dependence on that grant for effective access. It is **earned entitlement by an advertised special entry rule**, not synthetic LP.
- If unsuccessful, the gift expires; recompute effective tier from organic earned status and other valid overrides. Once expired, the customer requires the **full 100% entry threshold** to re-enter, unless a separately approved new promotion is valid.
- **No gift recycling:** campaign cooldown, one conversion per grant, anti-abuse checks, budget limits, suppression of recently downgraded/previously gifted accounts, and operator-level disable switches are mandatory.
- A promotional conversion may put the member into Gold at LP = 488; immediately thereafter the standard Gold maintenance rule applies. To avoid expiring cohorts making this a millisecond-long entitlement, evaluate the current LP and next known roll-off; communicate the risk accurately, not as guaranteed long-term retention.
- Provide a promotion-conversion explainer in granted-status emails. If an optional UX module is selected, show “Earn X more Loyalty Points before [deadline] to keep [tier].” This **conversion requirement** is different from normal entry and maintenance requirements.

---

## 9. Seven-day loyalty protection for established members

### 9.1 Qualification

Protect eligible long-tenure loyal customers who would otherwise lose a tier. The original use case references a customer who has held qualifying subscriptions for **two or more billing periods**, but since this is a universal program, model subscription history as one configurable route to eligibility, alongside equivalent repeat-purchase tenure measures if the target platform has no subscriptions.

Default reference eligibility: two **completed paid renewal periods** of an eligible active subscription (exclude failed, reversed, trial-only, or cancelled payments); alternatively, a separately configured non-subscription loyalty criterion. Clarify that “two periods” refers to completed paid periods rather than elapsed calendar days. The operator can disable subscription-specific criteria entirely.

### 9.2 Trigger, protection, and limits

When the earned tier would fall below the current earned tier because LP aged out, if eligible and no overlapping protection has been used for this status event, grant **7 extra days at the former effective tier**. Preserve underlying earned-tier calculation: `earnedTier` can fall to Silver/Bronze while `effectiveTier` temporarily remains Gold. Preserve **exactly the former tier** (not automatic Gold if the former tier was Silver). During protection, perks and RP earn efficiency follow effective tier by default.

Apply protection **automatically**, atomically, before a downgrade is surfaced. Send a warm message explaining the upcoming/potential status loss, that a one-time 7-day buffer was added, its precise end date, and the steps needed to requalify. Prevent stacking extensions: grant once for the transition, with a configurable cooldown (e.g. 90 days) and lifetime/annual allowance. A customer's new qualifying purchases can organically restore status; do not require grace to expire before granting an earned upgrade.

At expiration, recompute effective tier. If the member has not requalified by the normal rules, the downgrade becomes effective and triggers a single accurate notification. **During grace, re-earning the protected higher tier requires the full re-entry threshold** if the underlying earned tier has already dropped (unless a separately valid and documented promotional conversion offer applies); this avoids silently giving permanent 65% entitlement from a temporary safety net. Make this distinction especially clear in the membership UI and reminders.

### 9.3 Precedence and collision handling

If a valid Gold promotion overlaps Silver grace, effective tier is Gold. Protection timers remain independently auditable. Neither promotion nor grace can revoke earned benefits. A second downgrade event while the same protection is active does not create another protection period. Recompute at midnight only as a safety net; process expirations based on authoritative timestamps, with schedule-delivery tolerance clearly managed.

---

## 10. Downgrade forecasts, warnings, and notifications

Create a configurable warning policy based on the same server-side seven-day forecast. Warn only where the forecast actually projects a **loss in effective tier** or expiry of an active override; do not confuse a fall below the *entry* threshold with a downgrade if maintenance conditions still hold.

Reference communication sequence:

- Earliest forecast risk within seven days: send one warning email and show one in-app alert on the next eligible visit.
- Optional reminder three days before and one day before the earliest predicted risk, only if risk remains and frequency caps allow.
- Tier status changes: transactional upgrade/downgrade notices once per meaningful transition.
- Protection activated: one protection confirmation, replacing a contradictory immediate downgrade warning.
- Promotion gifted: one grant email; optional expiry notice in advance.

Warning email includes current status, forecasted tier and precise date/time, LP expected to expire, the relevant maintenance/re-entry target, projected points shortfall, eligible benefits that will be lost (from current config), and a deep link to the membership dashboard. Forecasts must say “Based on your current activity, without further purchases or adjustments.”

Use a notification outbox with idempotency keys such as `customerId + eventType + projectedEventAt + forecastVersion` and a configurable notification preference model. Suppress obsolete scheduled warnings when transactions or grants change the projection. Distinguish necessary service/status messaging from promotional marketing for consent and unsubscribe compliance.

---

## 11. Administration and financial control

### 11.1 Program settings

Authorised administrators need controls for tier names/order, LP entry thresholds, retention percentage/rounding, LP recognition rules, source eligibility, RP earning ratios, reward cost suggestions, reward minimum tier, forecast horizon, daily jobs, warning schedules, grace criteria/cooldowns, promotion budgets/eligibility/duration, and locale/timezone.

Validation: Bronze threshold = 0; higher-tier entry thresholds strictly increase; retention factor between sensible configured bounds (default 0.65); retention points less than or equal to corresponding entry points; RP earn divisors positive; higher-tier benefits generally monotonic; date ranges valid; campaign budget/caps enforced. Record effective-dated versions and who changed each setting.

### 11.2 Member directory and individual member view

Show effective tier, earned tier, current LP, available RP, impending expiry, promotion/grace flags, history, rewards/claims, and intervention emails. Allow authorised staff to inspect **why** a tier was computed, including contributing LP ledger cohorts. Manual adjustments require a reason and role permission and must use the central service and ledger. Support safe retrigger of failed notifications without re-awarding points.

### 11.3 Catalogue administration

Edit reward item tier gate and RP prices per permitted tier. Prefill proposed tier prices using the configurable formula but preserve authorised manual overrides. Support disable/archive, inventory, claim caps, and preview of Bronze/Silver/Gold customer rendering. Import/migrate live catalogue records idempotently using stable identifiers; never rely on stale seed/demo entries or create duplicates by title alone.

### 11.4 Economic sustainability

The 65% maintenance policy and increased Gold earning rate increase program cost. Build an operator-facing economics model with configurable input assumptions: gross margin, average order size, redemption probability, breakage (unredeemed RP), cost of goods/fulfilment, incremental spend lift, tier mix, refunds, promo dilution, and reward liability. Evaluate **effective reward cost per monetary unit spent**, not just nominal points earned. Reference metrics include `expected reward liability per $ spend`, `gross margin after redemptions`, `cost per recovered customer`, `incremental contribution margin`, and total outstanding RP liability.

Do not assert that 1 RP equals any fixed cash amount unless redemption economics actually establish that equivalence. Do not invent universal “safe” ratios: operator must validate the proposed $1/$0.90/$0.80 earn rates, 350/750 LP thresholds, 65% maintenance, and tier cost discounts against their actual unit economics before production launch. Add staged rollouts, caps, and versioned configuration to tune without corrupting historical awards.

---

## 12. Logical data model (platform-agnostic)

The following are **conceptual records**, not required SQL tables or collection paths. Adapt to existing schema and ORM/database design.

### 12.1 `LoyaltyProgramConfig`

`version`, `activeFrom`, `timezone`, `rollingWindowHours` (default 720), `pointPrecision`, `roundingMode`, `baseLPEarnRate`, `qualifyingSources`, `tiers[]` each containing `{id, order, entryLP, retentionRatio, spendPerRP, benefits}`, `rewardPricingSuggestions`, `notificationPolicy`, `promotionPolicy`, `protectionPolicy`, `forecastDays`, `updatedBy`, `updatedAt`.

### 12.2 `MemberLoyaltyState`

`customerId`, `earnedTier`, `earnedTierSince`, `effectiveTier`, `effectiveTierReason`, `effectiveTierUntil?`, `availableRewardPoints`, `rewardPointOffsetOrDebt`, `rollingLoyaltyPointsSnapshot`, `snapshotAsOf`, `stateVersion`, `lastEvaluatedAt`, `nextProjectedRiskAt?`, `lastStatusChangeId?`.

**Authority rule:** LP snapshot and RP balance may be materialised for performance, but must be reconcilable to immutable ledger entries. The derived state is not a substitute for the ledger.

### 12.3 `PointLedgerEntry`

`id`, `customerId`, `currencyType` (`REWARD` or `LOYALTY`), `eventType` (`earn`, `redeem`, `refund_reversal`, `admin_adjustment`, `correction`, etc.), `signedAmount`, `effectiveAt`, `createdAt`, `sourceType`, `sourceId`, `sourceLineId?`, `linkedOriginalEntryId?`, `idempotencyKey`, `policyVersion`, `tierAtAward?`, `eligibleValueMinorUnits?`, `reason?`, `actorId?`, `metadata`.

For efficient and accurate LP roll-offs, original qualifying earns must be reconstructible as time-stamped **cohorts**; reversals must be linked to the relevant cohort and apportioned appropriately. RP redemption entries cannot contribute to LP.

### 12.4 `TierGrant`, `TierProtection`, `TierTransition`

`TierGrant`: `id`, `customerId`, `targetTier`, `reason`, `campaignId?`, `startsAt`, `endsAt`, `grantedBy`, `status`, `cooldownUntil`, `notificationKey`.

`TierProtection`: `id`, `customerId`, `protectedTier`, `triggerTransitionId`, `startsAt`, `endsAt`, `eligibilityEvidence`, `status`, `policyVersion`.

`TierTransition`: `id`, `customerId`, `previousEarnedTier`, `newEarnedTier`, `previousEffectiveTier`, `newEffectiveTier`, `reason`, `evaluatedAt`, `policyVersion`, `sourceEventId`, `notificationStatus`.

### 12.5 `RewardItem`, `RewardClaim`, `NotificationOutbox`

`RewardItem`: `id`, `active`, `minTier`, `tierCosts` (only eligible tiers), `stock`, `claimRules`, `channels`, presentation fields.

`RewardClaim`: `id`, `customerId`, `itemId`, `tierAtClaim`, `rpCharged`, `state`, `createdAt`, `fulfilledAt?`, `idempotencyKey`, reversal link if applicable.

`NotificationOutbox`: `id`, `customerId`, `eventType`, `dedupeKey`, `payloadSnapshot`, `status`, `attempts`, `notBefore`, `sentAt`, `providerMessageId`, `error`.

Additional optional records: `PromotionCampaign`, `CustomerActivityMetrics`, `ProgramAuditEvent`, `AdminOverride`, `OfferExperiment`, and `SubscriptionTenureEvidence`.

---

## 13. Service contracts, triggers, and scheduled functions

All names below are **logical capabilities**, not required function/file names.

| Capability | Trigger | Responsibility |
|---|---|---|
| `awardPointsForEligibleActivity` | Confirmed eligible activity | Ledger RP/LP independently; choose pre-purchase tier earn rate; dedupe. |
| `reversePointsForActivity` | Refund/correction | Reverse appropriate original cohorts, maintain RP offsets, dedupe. |
| `calculateRollingLP` | Read/evaluation | Sum relevant cohort value whose effective timestamps lie in the window. |
| `evaluateMemberTier` | Earn/reversal/adjustment/admin change | Apply entry/retention state machine and effective-tier precedence. |
| `forecastMemberTier` | Dashboard/warnings/daily job | Replay known LP expiries + timed grants/protection across next 7 days. |
| `redeemRewardItem` | Claim | Secure tier gate and current tier RP cost; atomic points spend. |
| `runDailyTierReconciliation` | Once daily | Backfill Bronze, age out LP, refresh statuses, repair stale materialisations. |
| `runDailyPromotionSelection` | Once daily | Select eligible dormant members, grant bounded offers, enqueue messages. |
| `applyTierProtection` | Impending/actual eligible downgrade | Single automatic 7-day grace, no stacking. |
| `runRiskNotificationPlanner` | Daily and on material forecast change | Queue/suppress at-risk alerts and tier change messages. |
| `expireTimedBenefits` | Scheduled/just-in-time | Expire promo/protection, then recompute effective status. |
| `dispatchNotificationOutbox` | Queue worker | Deliver/retry emails without duplicate grants or status transitions. |
| `reconcileLedgerAndBalances` | Scheduled/admin | Detect and correct inconsistencies with auditability. |

**Scheduling:** Use target platform timezone to select a convenient daily processing hour, but store exact timestamps in UTC. Daily processing alone is not sufficient for strict expiry correctness; evaluate time-limited status and reward entitlements **at request time** or through timely expiry events. Real-time award/reversal must re-evaluate tiers promptly. Make all jobs resumable, paginated, retryable, rate-limited, and observable.

### Transactional boundary

Ideally award RP, LP, effective-tier state, and outbox intents in one database transaction or a robust outbox/saga. For remote payment provider events, ensure ordering and retries do not create partial double grants. Use optimistic locking or row/document locks on member state during concurrent purchases, claim, and refund processing.

### A note on projections and maintenance

A future forecast cannot simply rerun entry thresholds against forecast LP while forgetting earned-tier state. Replay the state machine chronologically from the current **earned** tier. Treat a protection window as a separate override. Also account for policy effective dates if thresholds change during the forecast horizon.

---

## 14. Customer email and in-app message templates (semantic specifications)

Each notification is a template with brand supplied by the host project. Use placeholders rather than hard-coded business details.

| Trigger | Subject intent | Mandatory content |
|---|---|---|
| Earned upgrade | “You've reached {tier}” | New tier, achievement, benefits, link to current progress. |
| Earned downgrade | “Your membership is now {tier}” | Rolling LP explanation, lost benefits, re-entry target. |
| Promotion gift | “A complimentary {tier} upgrade, just for you” | Gifted vs earned, start/end, benefits, post-expiry qualification rules. |
| Promotion expiry warning | “Your complimentary {tier} access ends soon” | Exact expiry, next effective tier under current forecast, paths to requalify. |
| Protection applied | “We've protected your {tier} access for 7 more days” | Appreciation, reason, deadline, no guarantee beyond date, re-entry target. |
| Tier-risk warning | “Your {tier} status may change on {date}” | Estimated date, expiring LP, new expected tier, features at risk, qualifying LP needed. |
| Purchase-triggered celebration | In-app only by default | Tier newly earned, immediate unlocked benefits, accurate next steps. |

Emails must not claim a customer has lost status when a valid protection period preserves effective access. Notify on **actual** transitions, not every evaluator invocation. The account dashboard is always the authoritative current-state view; an email prediction can become obsolete after a purchase.

---

## 15. Rollout and migration

1. Inventory all existing rewards data, earning channels, historical transactions, balances, refund webhooks, user-facing pages, and operational jobs.
2. Create a versioned policy store and point-ledger migration strategy. Preserve existing spendable balances, and identify whether historical earn data is rich enough to reconstruct rolling LP cohorts.
3. If historic source timestamps or channel attribution cannot be trusted, **do not pretend to know exact historical LP**. Document the gap and choose an authorised approach: limited historical backfill, go-live-only LP, or explicit transitional grants. Clearly communicate effects.
4. Assign default Bronze to members without a tier, but do not downgrade previously assigned tiers without an explicit migration strategy.
5. Map existing rewards to minimum-tier and tier-price fields, reading the **live catalogue** rather than trusting example seeds. Idempotently update, never duplicate.
6. Put server logic behind a rollout flag; run shadow evaluations, reconcile legacy RP against the immutable ledger, and check LP estimates.
7. Implement customer overview and seven-day forecast, catalogue locking/comparisons, admin controls, email infrastructure, automated promotions, and protection.
8. Test with synthetic accounts and event histories across time boundaries, including daylight-saving transitions.
9. Deploy payment/refund event handling and scheduled jobs with correct infrastructure configuration and observability.
10. Enable in stages, inspect margins, opt-outs, retention uplift, notification volume, customer feedback, and support incidents. Maintain reversible config rollbacks without erasing historical ledger entries.

---

## 16. Required acceptance tests

### 16.1 Earn, redeem, and refund

- A new customer starts Bronze with 0 LP and 0 RP, except preserved preexisting RP on migrated accounts.
- The same eligible net purchase creates two distinct ledger currencies; Bronze/Silver/Gold RP accrual follows configured rates, while LP uses its own base rate.
- The tier earned **after** the purchase does not retroactively inflate RP earned on that purchase.
- Reward redemption reduces RP but does not affect LP or tier.
- RP earned two years ago stays spendable unless legitimately corrected, redeemed, or subject to another explicit existing legal policy.
- Partial refunds reverse the correct original RP and LP awards, including refunds issued after the original LP cohort is older than 30 days.
- Duplicate payments/webhooks/refunds/claims do not duplicate financial effects.
- RP reversal on an already-spent balance generates documented recoverable offset, not silent missing clawback.

### 16.2 Tier hysteresis

- Bronze with 349 LP stays Bronze; with 350 becomes Silver; with 750 becomes Gold directly.
- Silver with 228 LP stays Silver; with 227 becomes Bronze.
- Gold with 488 LP stays Gold; with 487 becomes Silver if Silver maintenance fallback is available; with 227 becomes Bronze directly.
- Gold that fell to Bronze with 300 LP cannot instantly regain Silver from its lower 228 maintenance threshold; it needs 350 LP.
- Silver with 749 LP stays Silver; at 750 becomes Gold; Gold's entry again requires 750 after loss.
- An admin adjustment can produce direct upgrade/downgrade and is fully recorded.
- Promotional Gold without LP cannot create permanent Gold maintenance eligibility.

### 16.3 Forecast

- An LP cohort disappears at precisely its 30-day boundary; an RP balance does not change.
- Future forecast outputs are stable and chronological, including Gold → Silver → Bronze across multiple days.
- New purchases invalidate prior warnings and refresh forecasts.
- Protection and promotion expiry are represented as separate effective-tier events.
- Forecast uses exact times and correct local rendering across daylight-saving shifts.
- Maintenance deficit is distinguished from full re-entry deficit in UI labels.

### 16.4 Catalogue

- All tier-previewable reward items are visible; locked items are visually and programmatically unclaimable.
- Every eligible tier's RP price is visible; missing/ineligible-tier prices are not invented.
- Current-tier pricing is server-enforced even if requests are tampered with.
- Claim/redemption holds inventory and RP atomically against race conditions.
- Admin can update pricing/eligibility without a code change; migration is idempotent.

### 16.5 Automated retention

- Promotion selection runs daily once logically even after retries; excludes members already promoted, cooldown-restricted, or above configured qualifying spend.
- Gifted tier is explicitly temporary, doesn’t mint LP, and expires into the correct earned tier.
- Eligible two-paid-period subscriber receives exactly one seven-day protection period on an eligible status drop.
- Non-subscribers use configured alternate criteria or no protection; the code never assumes subscription tables exist.
- Protection never repeats or stacks indefinitely on repeated nightly evaluation.
- Earning enough LP during protection restores organic status; expiry otherwise downgrades accurately.
- Notifications are sent once per meaningful event, obsolete risks suppressed, delivery failures retried without duplicate grants.

### 16.6 Security, observability, and quality

- Customer-facing clients cannot self-assign tiers, adjust points, grant promotions, change reward prices, or forge paid activity.
- Admin changes and overrides have permission checks, audit trail, effective-dated policies, and reason capture.
- Scheduled jobs paginate, resume after failures, and report reconciliation anomalies.
- No unrelated site/brand flows are changed.
- Test suite, type checks, lint/build, and target-project-specific verification succeed according to repository rules.

---

## 17. Operational edge cases and explicit decisions

These points must be resolved via existing product policy or operator-approved configuration; do not improvise silently:

1. **Existing balances:** If an existing points wallet is not clearly RP, decide safe mapping. Never quietly convert spendable legacy points to expiring LP.
2. **Historical data:** When 30 days of qualifying events are unavailable, choose a documented transition rather than fabricating qualification.
3. **Timestamp convention:** Declare whether the window is exactly 720 elapsed hours or 30 local dates; this reference uses 720 hours.
4. **Rounding:** Define integer/decimal precision and whether rounding occurs per line, per order, or aggregate; this reference defaults to floor at the qualifying transaction level.
5. **Eligible value:** Decide exclusions such as tax, delivery, coupons, credits, and points-funded orders.
6. **Partial refunds:** Apportion LP/RP reversals to the original award, handling rounding remainders deterministically.
7. **Status on purchase:** This reference uses the pre-purchase tier rate for that purchase, then recalculates the post-purchase tier.
8. **Grace re-entry:** This reference requires full entry LP to organically reclaim a tier after underlying earned status drops.
9. **Direct downgrade:** Gold → Bronze and Bronze → Gold may occur in one evaluation; no mandatory intermediate step.
10. **Config updates:** Decide whether new thresholds apply immediately or from an effective date; log policy versions.
11. **Legacy tier benefits:** Protect appropriately against abruptly removing contractual benefits or outstanding valid claims.
12. **Gift duration:** Promotional upgrades must have an expiry/campaign policy and clear retention conditions.
13. **Subscription evidence:** Define two paid periods precisely and exclude chargebacks, trials, and unpaid periods.
14. **Notification consent:** Differentiate operational notices from marketing outreach as required by applicable laws.
15. **Reward liabilities:** Track unexpired RP obligations and redemptions; the fact that RP don't age-expire does not prevent lawful corrections.
16. **Global currencies:** Define exchange conversion at transaction time; store base eligible value and original currency/rate if multi-currency.
17. **Tier-price races:** Fix redemption price and tier at atomic claim confirmation, even if tier changes seconds later.
18. **Abuse controls:** Refund loops, campaign farming, account duplication, rapid checkouts, and manual point grants must be rate-limited and monitored.
19. **Terminated/ineligible accounts:** Fraud, bans, or closure may prevent claims even with RP; enforce existing policy and applicable law.
20. **Disclosures:** Publish understandable terms for LP window, RP non-age-expiry, exclusions, retention thresholds, and overrides.

---

## 18. Definition of done and expected AI agent handoff

A complete implementation must provide all of the following:

- A **repository audit** describing reused modules and existing behaviour changes.
- A **policy decision register** marking adopted reference defaults, project-specific changes, and unresolved blockers.
- A **schema and migration plan**, including rollback and live data validation.
- Central **RP/LP ledger services**, tier state machine, seven-day forecast, secure redemption and refunds.
- **Only the customer UX modules selected by the project owner** from §7, with accurate essential disclosures and server-side access/price enforcement regardless of selection.
- Full **admin configuration** for thresholds, earning rates, reward tiers/costs, promotions, protection, and notifications.
- Automated **daily reconciliation, targeted gifted upgrades, conditional seven-day protection, at-risk reminders, and email outbox**.
- Automated tests for cases in §16, with evidence from the target project's preferred verification commands.
- Operational notes covering environment settings, scheduled job deployment, payment event subscriptions, monitoring, and metrics.

**The implementation is incomplete if it merely calculates tiers, adds a badge, or sends an email.** It must function as a coherent economic, reward, membership, retention, and customer-information system.

---

## 19. Universal plain-language explanation for customers

> **Your membership has two kinds of points.** Reward Points are the points you save and spend on rewards; they don't expire just because time passes. Loyalty Points track your qualifying activity over the last 30 days and decide which tier you earn. Every qualifying purchase can earn both kinds of points. As older activity falls outside the 30-day window, your Loyalty Points change — even though your saved Reward Points stay available.
>
> Everyone starts at Bronze. Earn enough Loyalty Points to unlock Silver and Gold, better Reward Point earning rates, and access to more rewards at lower point costs. Once you've genuinely earned Silver or Gold, you only need to keep 65% of that tier's usual entry threshold to retain it. If your tier drops, reaching it again normally requires the full entry threshold. If your provider enables the forecast, your account can show a seven-day outlook of expected Loyalty Point roll-offs and possible tier changes. Some members may receive temporary complimentary tier access with a limited opportunity to convert it into earned status at the stated promotional maintenance target, or a short protection period. Their communications and any enabled account status display should explain the applicable deadline and conditions.

---

## 20. Final implementation guardrails

- **No hard-coded business identity:** Every name, brand, product, currency, source channel, and email sender comes from the host project.
- **No forced technical stack:** Map conceptual records/services to the repository's conventions.
- **No dual source of truth:** Single ledger/policy engine for backend, web/mobile UI, scheduled jobs, admin, and notification output.
- **No false expiry claim:** RP are non-age-expiring; LP roll off after 30 days.
- **No fictitious price/access:** Show tier comparisons only where the tier is eligible and has a configured RP cost.
- **No invented economics:** Protect margin through configurable rates, spend basis, budgets, performance measurement, and operator validation.
- **No uncontrolled giveaway:** Require campaign controls and bounded gifted benefits.
- **No grace stacking:** One protected event, one clear time limit, and explicit requalification rules.
- **No irreversible silent decisions:** Raise material unknowns, document defaults, and preserve customer funds/entitlements.
- **No imposed customer redesign:** Ask which optional UX modules to implement; the absence of a selected forecast UI does not excuse omitting backend reconciliation or trustworthy status evaluation.

**End of universal specification.**


---

## 21. Requirement classes, precedence, and decisions

This classification governs an AI agent operating in an unrelated codebase.

| Class | Meaning | Examples | Agent behaviour |
|---|---|---|---|
| **CORE** | Universal invariant for an internally correct system | Independent RP/LP; correct entitlements; idempotent ledger; no RP time-based expiry; 30-day LP cohort calculation; refund linkage; server-side redemption | Implement or report a blocking incompatibility |
| **REFERENCE DEFAULT** | Precise initial policy where no established project policy conflicts | Silver 350, Gold 750, retain 65%, Gold earns 1 RP per 0.80 eligible monetary unit; seven-day outlook backend; promotional conversion 65% | Configure, version, and use by default unless owner overrides |
| **OPTIONAL** | Not authorized without explicit selection | §7 customer experience modules, experimentation dashboards, popup warnings, mobile-specific interactions | Present selections before building; leave unselected off |
| **PROJECT-DEPENDENT** | Depends on existing integrations/contracts | Recognition moment, taxable spend basis, currency, refund flow, subscription data, email consent, account migration, migration safety | Audit first; propose safe mapping and seek approval if material |

**Conflict order:** applicable law and existing contractual obligations → protection of customer funds and data integrity → CORE invariants → explicit project-owner decisions → versioned project policy → reference defaults → optional suggestions. Do not interpret missing approval for a UI feature as a reason to block core tier/ledger work. Conversely, do not invent UI selection or silently modify existing public navigational flows.

**Short pre-implementation questions (bundle if necessary):** (1) Which §7 UX modules and notification channels are desired? (2) Which existing sources earn RP/LP and at what event/time? (3) Do reference rates, thresholds, conversion policy, and exclusions apply? (4) Does the project have subscriptions, and if not, is an equivalent repeat-customer protection criterion desired? (5) Are there relevant existing balances and reward catalogues to migrate? If the project owner has already answered, do not re-ask; record the decision. You may proceed with backend architecture and read-only audit before answers are supplied, but do not take irreversible production actions based on assumptions.

## 22. Deterministic tier transition engine and promotion precedence

### 22.1 Canonical evaluation order

For a user at logical event instant `t` (always store UTC and evaluate consistent effective timestamps):

```text
function reconcileMember(member, t, triggeringEvent):
    policy = configurationVersionEffectiveAt(t)
    ledger = loadRelevantNetQualifyingCohorts(member, t)
    LP = computeRollingLP(ledger, [t - window, t])

    # Changes to earned status are made only by entry, retention or a valid
    # one-time promotional conversion; gifts and grace are overlays.
    earned = evaluateNormalEarnedTier(member.earnedTier, LP, policy)

    grants = getActiveGrantsAndDeadlineEligibleGrants(member, t)
    # Deadline-eligible means grant.conversionEndsAt == t and its
    # window has not yet been closed in this logical event ordering.
    for grant in grants:
        if grant.conversionEnabled and not grant.converted:
            if eligibleAtConversionDeadline(grant, t, LP) and
               LP >= ceil(grant.targetTier.entryLP * grant.conversionRatio):
                earned = maxTier(earned, grant.targetTier)
                recordOneTimePromotionalConversion(grant, t)

    # Re-evaluate normal tier retention after successful conversion
    # at this same instant; avoid converting based on stale LP snapshots.
    earned = evaluateNormalEarnedTier(earned, LP, policy)

    # If underlying earned status just declined because cohorts aged out,
    # grant protection ONLY if entitlement and cooldown tests pass.
    protection = createOrLoadQualifyingProtection(member, earned, t)

    activeGrantTier = maxValidActiveGrantTier(grants, t)
    protectedTier = validProtectionTier(protection, t)
    effective = maxTier(earned, activeGrantTier, protectedTier)

    atomicallyPersistIfChanged(member, LP, earned, effective,
                               transitionsAndOutbox, expectedVersion)
    return effective
```

The service must resolve competing same-instant events consistently. A purchase with an effective qualifying timestamp exactly on the conversion deadline is eligible according to the reference convention; reversing an earlier purchase must remove its associated LP cohort regardless of a granted effective tier. Never compute or publish customer-status transitions from stale cached snapshots. All status-changing actions require transaction isolation or optimistic concurrency and retry.

**Ambiguity fix:** a member promoted from Bronze to Gold at exactly 488 LP via conversion may keep Gold under its 65% threshold; the instant LP drops below 488, normal downgrade logic applies. Promotion conversion does **not** retroactively change the RP earning rate on the transaction that caused conversion (pre-transaction effective tier rule).

### 22.2 Explicit truth-table checks

| Previous earned | LP | Active Gold gift? | Conversion open? | Expected earned | Effective tier |
|---|---:|---|---|---|---|
| Bronze | 349 | No | No | Bronze | Bronze |
| Bronze | 350 | No | No | Silver | Silver |
| Bronze | 487 | Yes | Yes | Silver | Gold (gifted) |
| Bronze | 488 | Yes | Yes | Gold (converted) | Gold (earned) |
| Bronze | 488 | No | No | Silver | Silver |
| Silver | 228 | No | No | Silver | Silver |
| Silver | 227 | No | No | Bronze | Bronze |
| Gold | 488 | No | No | Gold | Gold |
| Gold | 487 | No | No | Silver | Silver |
| Gold | 227 | No | No | Bronze | Bronze |

At `conversionEndsAt`, distinguish an LP snapshot including valid on-deadline activity from one that has already rolled off. When grace is active, the effective tier can remain above the earned tier; add separate assertions for those cases.

## 23. Forecast algorithm and purchase-to-protect calculation

The authoritative forecast must be **stateful**. It must not simply subtract a total of LP expiring by day seven from today's LP and compare to Gold's full entry threshold.

```text
forecast(member, now, horizon = 7 days, hypotheticalEarns = []):
    state = loadCurrentEarnedTierAndOverrides(member, now)
    events = sortedUnique(
        each positive LP cohort's expiry at cohort.effectiveAt + 720 hours,
        grant and conversion deadlines,
        grace end timestamps,
        known policy-version effective dates,
        hypotheticalEarns and their associated expiration if in horizon
    )
    for eventInstant in events where now < eventInstant <= horizonEnd:
        LP = calculateNetLPAt(eventInstant, actual + hypothetical cohorts)
        state = replayTransitionEngine(state, LP, eventInstant)
        snapshot(eventInstant, LP, state.earned, state.effective, reasons)
    group snapshots by local calendar date ONLY for presentation
```

**Cutoff convention:** pick one half-open rolling window for all services (reference: `(t - 720h, t]`; the earn stops counting when `t >= earnAt + 720h`). The old interval in §1 was illustrative; this paragraph's half-open convention is the **authoritative implementation rule**. Apply reversals against their original earning cohort with original expiry, not a new 30-day life. DST affects labels, not the 720-hour expiry instant.

**Minimum additional LP to preserve status:** For a specified target tier `T` and deadline `D`, calculate a candidate earn at a known user-action time `A` (`now <= A <= D`). Simulate it as an eligible LP cohort and binary-search (or monotonically enumerate for non-linear rules) the smallest nonnegative integer LP amount `x` such that the **effective tier never falls below T on any checkpoint over `[A,D]`**, after applying conversion/grace rules and roll-offs. Evaluate every chronological status-changing event, including the start/end instants. If status was already lost before `A`, label the needed amount as **re-entry**, not maintenance, and apply the 100% entry threshold unless a valid conversion rule explicitly changes it. Never label an estimator as a guaranteed prediction.

Translate LP to money only when the project has an authoritative known earn source, eligible spend basis, currency, rate, and rounding. For default `LP = floor(eligibleCurrencyUnits)`, `x` more LP may require at least `x` eligible currency units on one purchase, but tax, shipping, exclusions, discounts, refunds and other constraints can alter checkout totals. If exact spend cannot be established, show *LP shortfall only*, with no spurious price promise.

**Forecast tests:** same-day multiple cohort expiries, LP below 488 before and above 488 after a hypothetical purchase, Gold → Silver → Bronze across days, promotion converting exactly at deadline, protection ending before LP roll-off, midnight/DST/timezone boundaries, partial refunds attributing original cohorts, policy edits taking effect within horizon, and insufficient-history state marked as unknown rather than fabricated.

## 24. Commercial sustainability model and promotion controls

An operator should be able to test changes without claiming financial certainty. Every assumed financial input must have its source, currency, date, confidence, and policy version. Use simulation scenarios (conservative/base/optimistic), not an ungrounded global “safe margin.”

### 24.1 Core calculations

Let `V` = eligible monetary spend, `RP(V,t)` = RP earned at tier `t`, `c_i` = total fulfilment/COGS cost of reward item `i` (not retail price), `p_i` = expected redemption probability allocated to item `i`, and `q_i` = RP cost per redemption. A simple **redemption-cost sensitivity** uses `costPerRP_i = c_i / q_i`; aggregate assumed redemption mix and likelihood to estimate a *range* for the expected incremental cost of outstanding RP. Do not simultaneously count the full RP liability and 100% redemption cost as separate expenses. Accounting liability recognition depends on the business and accounting standards; do not present a rough cost estimator as GAAP/IFRS advice.

Compute and display in admin simulations where selected: effective RP issued per `V`, expected marginal reward fulfilment cost, margin after reward cost, impact of tier discounts, promotion cost versus estimated incremental contribution, outstanding RP and projected claim mix, and maximum campaign exposure under configured caps. Gross profit lift is **incremental revenue minus incremental cost**; a promotion that shifts an already-active customer's spend cannot automatically claim all that spend as incremental.

### 24.2 Guardrails and controls

- Hard campaign cap for accounts granted per day/total, spend or cost budget, per-customer cooldown, simultaneous campaign exclusions, and global emergency disable.
- Score using only legitimate business signals: `daysSinceLastEligibleActivity`, `eligibleSpend30/60/90`, `orderCount30/60/90`, `averageEligibleOrderValue`, `paidRelationshipTenure`, `lifetimeEligibleSpend`, `previousPromoRedemption`, `previousPromoConversion`, `lastPromotionAt`. Null/unavailable data is **unknown**, never silently zero.
- Reference scoring is deterministic and configurable, **not a trained behavioural or protected-trait model**: filter out fraud/banned/ineligible accounts, active equivalent grants and recent grant recipients; score candidate accounts on inactivity and below-target spend; sort by descending approved score with stable tie-break by account ID; allocate only within remaining budget and daily cap. Prefer low-cost holdouts where permission/consent permits reliable incrementality measurement.
- Reference initial eligibility: account age >=30 days; (no eligible activity for >=21 days OR eligible spend over 30 days below configured target); no active target-tier grant; cooldown >=90 days; operator-provided duration, daily cap, total cap and budget. **Do not run selection until those required values are configured**. Do not promote accounts already holding the same or higher effective tier unless the campaign explicitly allows it.
- Customer messaging about a free tier must reveal the exact expiry/conversion cutoff, qualifying LP target, and consequence of missing it. Do not use misleading urgency or claims about guaranteed savings.
- Protect non-expiring RP obligations with ledger reconciliation and reason-coded adjustments. Fraud and disputes must not be handled by deleting records.

### 24.3 Economic preview is separate from UX selection

The risk/cost checks are **CORE backend safeguards**; a graphical admin forecasting/simulation dashboard is OPTIONAL. If not selected, offer a configuration validation report or machine-readable calculation output using existing operational tooling. Do not block core system correctness on building a visual dashboard.

## 25. Implementation verification matrix and rollout gates

### 25.1 Minimum test matrix

| Test | Required assertion |
|---|---|
| Duplicate purchase event | Exactly one RP award and one LP cohort; repeat is idempotent |
| Parallel redeem and refund | No double-spend, illegal negative available balance, or lost correction |
| Different RP earn rates | 90 eligible units → Bronze 90 RP, Silver 100 RP, Gold 112 RP under whole-point flooring; LP consistently 90 |
| Threshold boundaries | Bronze 349/350; Silver 227/228; Gold 487/488; Silver→Gold 749/750 |
| Tier skipping | Bronze→Gold and Gold→Bronze valid in one reconciliation |
| Promotional conversion | At Gold gift 487 LP remains gifted, at 488 LP converts; expires without conversion according to full-entry rule |
| Gift expiry | No synthetic LP, no leaked access, status communications correct |
| Protection | Two verified periods (where configured), 7-day one-time protection, no overlap/stack |
| LP cohort roll-off | Exactly 720 hours; linked refund uses original cohort expiry |
| Seven-day stateful forecast | Replay returns same transitions as production evaluator at simulated instants |
| Minimum spend estimator | Accounts for every expiry up to target date and states assumptions |
| Locked reward | Server rejects ineligible claim regardless of client presentation |
| Reward price race | Atomic claim uses authoritative tier and current pricing policy |
| Historic migration | No missing balances, duplicated reward products, or reissued points |
| Notification suppression | Obsolete risk email cancelled after qualifying new activity |
| Optional UX | Only selected modules render; unselected modals/pages not introduced |
| Configuration change | Policy version captured; scheduled future effective date replayed correctly |

### 25.2 Production readiness gates

1. **Audit report**: source systems, state model, event triggers, migration evidence, user-consented UX selections, and conflicts.
2. **Invariant tests pass**: RP never age-expires; LP rolls off; claims/adjustments reconcile; time-based overrides end correctly.
3. **Commercial policy approval**: written approval of earning rates, redemption discounts, financial exposure assumptions, thresholds and promotional conversion policy.
4. **Safe migration**: staging rehearsal against representative records, durable backup, repeatable/rollbackable steps, explicit handling of legacy RP balances and missing historical LP events.
5. **Integration correctness**: payment and order event subscriptions mapped, retry/dedupe, transactional outbox, admin RBAC, observability/alerts, rate limits.
6. **Communication readiness**: transactional versus marketing consent, accurate email templates, suppression, required public terms; UI changes only from chosen §7 items.
7. **Release and monitoring**: feature flags, pilot cohort, monitoring for over-issuance and wrong-tier claims, incident remediation and reconciliation procedure.

### 25.3 Deliverables to project owner

Provide the implementation plan, decisions table with `CORE/REFERENCE DEFAULT/OPTIONAL/PROJECT-DEPENDENT`, code changes, test evidence, configurable values, migrated counts, selected UX list, enabled scheduled jobs, email templates, integration/deploy steps, and any risks requiring business approval. Never report an unselected UX component as an incomplete requirement.
