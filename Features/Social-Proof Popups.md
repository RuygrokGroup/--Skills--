# Social Proof Popups

```yaml
feature_id: social-proof-popups
feature_title: Social Proof Popups
status: draft
requires: []
conditional_requires: []
provides:
  - live-presence-signals
  - social-proof-activity-feed
  - viewer-allocation
  - social-proof-toast-surface
```

**Version:** 1.0  
**Document type:** Platform-agnostic product, behaviour, and implementation specification  
**Intended audience:** Software engineering teams and AI coding agents  
**Portability:** Any public storefront or content site that can run a scheduled publisher and an anonymous session heartbeat  
**Status:** Draft universal blueprint. Reference defaults match the CigarsForYou social-proof toast and viewer allocator as observed on 2026-10-12.  
**Source profile:** Extracted from that project's storefront toast, presence hooks, and scheduled social-proof jobs. Logical names below are the contract. The binding table in §5.4 is an adapter example, not a requirement to use that database.

---

## 0. Implementation directive for an AI coding agent

Implement this feature **inside the destination project**, using its existing data store, scheduler, auth, catalogue, and UI patterns. Do not introduce a second stack solely to mirror the source project.

1. **Audit before modifying.** Report prerequisite status, existing presence or toast widgets, catalogue stock fields, order / newsletter / stock-alert creation points, and route names for checkout and admin. Classify each as `SATISFIED`, `MISSING`, or `NOT APPLICABLE`, with evidence.
2. **Reuse.** If the project already publishes a live visitor count or activity feed, extend it to satisfy the contracts below. Do not run a parallel counter that the storefront also trusts.
3. **Build infrastructure even when only one surface is shown.** Presence, the generated viewer base, allocation, the live aggregate, and the activity-feed pipeline are `CORE`. The first approved customer surface is the bottom toast showing the **site viewer count** only (`UX-Toast-Viewers`).
4. **Do not invent the number in the browser.** Clients subscribe to the published aggregate. They must not add a local fake base.
5. **Keep generated and real activity in one feed.** Store `source` so operators can tell them apart. Customer copy does not distinguish them.
6. **Ask before extra customer UI.** `UX-Toast-Events`, `UX-PDP-Viewers`, and later metric surfaces stay off until the project owner selects them. Selecting them must not require a new backend design; the infrastructure in §6–§7 is already the implementation.
7. **Preserve destination styling where a design system exists.** The layout, motion, and copy in §9 are the reference default when the project has no competing toast pattern.
8. **Do not implement the unrelated homepage testimonial carousel** that happened to share a "social proof" name in the source project.

### What this system is

A server-owned social-proof system that:

- keeps anonymous site presence and optional page/product presence;
- rolls a generated viewer base on a fixed cadence and **allocates every token** across silent page sinks and catalogue products;
- publishes one site viewer total equal to that base plus real site sessions;
- maintains a short-lived activity feed that can hold both pregenerated and real events;
- relays the site viewer total through a bottom toast, with the viewer message mandatory in that toast's rotation.

### What this system is not

It is not a homepage testimonial slider, an admin analytics dashboard, a paid-order guarantee (the reference profile writes an order toast when an order document is created), or a licence to show suburb-level location. It does not require a particular database vendor.

---

## 1. Feature prerequisites and dependencies

| Kind | ID | Reason | Minimum definition of done |
|---|---|---|---|
| Hard | None — standalone feature | The toast and allocator do not require another Features-library specification. | — |
| Conditional | Catalogue with stock and a stable product id | Required only for product allocation weights and for order / stock-notify feed rows. If the destination has no catalogue, allocation sends every generated viewer into the silent sinks and product-specific metrics stay `NOT APPLICABLE`. | Active products expose an id and a numeric stock count. |
| Conditional | Domain events for orders, newsletter signups, and back-in-stock requests | Required only to write **real** feed rows of those types. Generated rows do not need them. | A server-side hook runs when each selected event is created. |
| Optional enabler | Purchase counter on a product | Powers the optional "N bought" fragment beside PDP viewers. Not part of viewer allocation. | A server-maintained non-negative integer of completed purchases per product. |

**Provided capabilities**

| Capability | Consumers may rely on |
|---|---|
| `live-presence-signals` | A current count of non-stale anonymous site sessions, plus optional per-product session counts. |
| `viewer-allocation` | A published map of how the current generated base is spread across sinks and products. Sum of sink counts plus product counts equals `baseCount`. |
| `social-proof-activity-feed` | A windowed list of activity items with type, display time, display name, optional product, and source (`generated` or a real event source). |
| `social-proof-toast-surface` | A storefront toast that always includes the site viewer count when that count is at least 1. |

Library IDs above are portable capability names. They are not filenames.

**Library link:** [Product-Catalog.md](Product-Catalog.md) (`product-catalog`) is the feature that satisfies the conditional catalogue and stock-notify capabilities in the table above when that feature is present. This link does not change the behaviour in this document.

**Downstream in this library:** none. `loyalty-commerce` does not consume these capabilities. Do not couple the two.

---

## 2. Objectives and non-goals

**Objectives**

- Show a credible live site-viewer count that always mixes a freshly rolled base with real presence.
- Spread that base across the site so product pages can later display their share without a second allocator.
- Keep a feed that accepts pregenerated rows and real rows under the same item shape.
- Ship one customer surface first: the bottom toast, viewer message only.
- Document further metrics and surfaces so a later change is configuration and UI, not a redesign.

**Non-goals**

- Replacing or specifying a testimonial carousel.
- An operator UI to edit rates (the reference profile hardcodes them).
- Toast impression analytics.
- Labelling synthetic rows differently from real rows in customer copy.
- Adding live sessions into the product allocation map. Live product sessions are added only at the product display, and they are **not** part of the site `liveCount`.

---

## 3. Terminology and invariants

| Term | Definition |
|---|---|
| **Site session** | One anonymous browser session on the storefront, identified by an id stored in `sessionStorage` for that tab session. |
| **Heartbeat** | A timestamp refresh proving the session is still open and visible. |
| **Stale session** | A presence record whose last heartbeat is 90 seconds or older, or missing. Stale site sessions are deleted by the publisher and are not counted. |
| **Base count** | Integer generated viewers rolled on each publish. Reference range is 5 through 12 inclusive. |
| **Live count** | Number of non-stale **site** sessions at publish time. |
| **Viewer count** | The number the toast shows: `baseCount + liveCount`. |
| **Silent sink** | A page bucket (`home`, `shop`, `news`) that absorbs generated viewers so they are not all assigned to products. No page is required to display a sink's number. |
| **Allocation** | An assignment of exactly `baseCount` tokens to sinks and products. |
| **Activity item** | One feed row: an order, newsletter signup, or stock-notify request. Site viewers are **not** feed history. |
| **Generated item** | An activity item created by the minute injector. `source = generated`. |
| **Real item** | An activity item created from a domain event. `source` is `order`, `newsletter`, or `stock_notify`. |
| **Display window** | An item is eligible when `0 ≤ now − displayAt ≤ 59 minutes`. |
| **Application point** | A place that either **collects** a signal (presence, order created, signup created) or **relays** a published signal (toast, product page, a future page). |

**Invariants (`CORE`)**

1. Clients never compute `baseCount` or add their own boost to the published site total.
2. After every successful publish, sink counts plus product counts equal `baseCount`, and `viewerCount = baseCount + liveCount`.
3. Product counts of zero are omitted from the published product map.
4. The site viewer message is eligible whenever `viewerCount ≥ 1`. The toast scheduler must prefer it on first show and again whenever its cooldown has elapsed. It is not an optional metric inside the toast surface.
5. Generated and real activity items share one feed and one customer treatment. `source` is stored either way.
6. Order customer copy uses a coarse region label only. It must not include suburb, city, street, or postcode.
7. Admin routes neither record site presence nor show the toast. Checkout routes hide the toast.

---

## 4. Reference default policy

Use these values unless the destination project already has an explicit social-proof configuration. They are the CigarsForYou profile. Do not scatter different copies of the same number through UI and jobs; read them from one policy module.

### 4.1 Viewer publish

| Parameter | Value |
|---|---|
| Publish cadence | Every 1 minute |
| Time zone for schedules | `Australia/Sydney` |
| Schedule retry | `retryCount: 0` on the minute jobs |
| Base minimum | 5 |
| Base maximum | 12 |
| Base roll | `5 + floor(random() × 8)` so the result is an integer in `5..12` |
| Stale presence | 90 seconds |
| Heartbeat interval | 30 seconds |
| Session storage key | One shared key for site and product presence (reference key name `cfy-viewer-session`; destination may prefix its own key, but site and product presence must share it) |

### 4.2 Allocation weights

| Bucket | Weight |
|---|---:|
| `home` sink | 20 |
| `shop` sink | 20 |
| `news` sink | 10 |
| Products pool | 50, included only when at least one eligible product exists |

Within the products pool, each eligible product is weighted by stock:

| Stock `s` | Weight |
|---|---:|
| `1 ≤ s < 20` (low stock) | 12 |
| `s ≥ 20` (in stock) | 8 |
| `s ≤ 0` (out of stock) | 1 |

Eligible products are those whose catalogue record is not marked inactive and whose id is non-blank. Missing or non-finite stock is treated as 0.

### 4.3 Activity feed

| Parameter | Value |
|---|---|
| Visibility | 59 minutes |
| Client poll | Every 30 seconds |
| Query limit | 40 newest items in the window |
| Minute rates (independent Bernoulli) | order `2/60`, newsletter `1/60`, stock_notify `3/60` |
| Expected generated volume | About 2 orders, 1 newsletter signup, and 3 stock-notify rows per hour, before pool skips |
| Nightly expiry sweep | `0 22 * * *` in `Australia/Sydney`, in addition to the delete that runs at the start of each minute generate |
| Batch delete size | 400 |

### 4.4 Toast scheduler

| Parameter | Value |
|---|---|
| Visible duration | 8 seconds |
| Exit duration | 280 milliseconds |
| Gap after exit before the next toast | 45 seconds |
| Viewer cooldown | 5 minutes after a viewer toast begins showing |
| First-show grace | 2 seconds, used only when events exist and the viewer count is still 0 |
| Enter motion | 520 milliseconds, from `translateY(22px) scale(0.96)` to rest |
| Reduced motion | No animation; the exit state is immediately opacity 0 |

### 4.5 Copy (`REFERENCE DEFAULT`)

| Kind | Copy |
|---|---|
| Site viewers, count = 1 | **1 person is** viewing this site live right now |
| Site viewers, count ≠ 1 | **{n} people are** viewing this site live right now |
| Order | **{firstName}** from NSW / just ordered **{productName}** |
| Newsletter | **{firstName}** signed up for our newsletter drop |
| Stock notify | **{firstName}** asked to be notified when **{productName}** becomes back in stock |
| Badge | `Data Verified` |
| Relative time | `just now` if under 1 minute; `1 minute ago`; otherwise `{m} minutes ago` |
| Empty name | `Someone` |

The region word in the order sentence is the fixed label `NSW` in this profile, not the stored `location` field and not the visitor's address. Newsletter and stock-notify sentences omit location. Product names link to the product route when a slug exists.

Viewer toasts render an empty time line so the card height stays stable. Event toasts show relative time. This copy set is used only when the matching surface is enabled. The initial surface uses the viewer lines only.

---

## 5. Logical data model

### 5.1 Site presence record

Keyed by session id.

| Field | Rule |
|---|---|
| `lastSeen` | Server timestamp, refreshed on join and heartbeat |
| `createdAt` | Server timestamp, set on join |

The client deletes the record when the tab is hidden, unloaded, or the hook unmounts. The publisher also deletes records that are stale or have an unreadable `lastSeen`.

### 5.2 Product presence record

Keyed by product id + the **same** session id.

Same fields and leave rules as site presence. The client counts a session as live when `now − lastSeen < 90s`. If `lastSeen` is missing and the document id is the current session, count that one session as live so the visitor's own join is not dropped before the timestamp resolves. Other sessions with an unreadable timestamp are not counted.

### 5.3 Live aggregate document

A single current document, replaced on each publish (`merge` is allowed; fields below are authoritative). This is not a feed history row.

| Field | Rule |
|---|---|
| `eventType` | `site_viewers` |
| `viewerCount` | `baseCount + liveCount` |
| `baseCount` | Latest roll |
| `liveCount` | Non-stale site sessions |
| `sinks` | `{ home, shop, news }`, each a non-negative integer |
| `products` | Map of product id → positive integer. Zeros omitted |
| `baseAt` / `displayAt` | Publish time |
| `source` | `site_viewers` |
| `updatedAt` | Server timestamp |

### 5.4 Activity item

| Field | Rule |
|---|---|
| `eventType` | `order`, `newsletter`, or `stock_notify` |
| `firstName` | Display given name |
| `location` | `NSW` on generated and real orders; empty on newsletter and stock-notify |
| `productName` / `productSlug` | Required for order and stock-notify when a product was resolved; empty for newsletter |
| `displayAt` | Event time. Eligibility is measured from this field |
| `source` | `generated`, `order`, `newsletter`, or `stock_notify` |
| `createdAt` | Server timestamp |

### 5.5 Reference profile binding (adapter, not a universal store)

| Logical record | CigarsForYou binding |
|---|---|
| Site presence | `sitePresence/{sessionId}` |
| Product presence | `productPresence/{productId}/sessions/{sessionId}` |
| Live aggregate | `social_proof_live/site_viewers` |
| Activity item | `social_proof/{autoId}` |
| Unused in code | `social_proof_runs` exists only in security rules. Do not require it |

Feed and live-aggregate writes are server-only. Clients may create, update, and delete **their own** presence documents. Public read of presence, the feed, and the live aggregate matches the reference profile.

---

## 6. Core infrastructure

Implement all of the following when the feature is adopted. Customer surfaces in §8 choose what is **shown**, not whether this pipeline exists.

### 6.1 Collection points

| Signal | When it is collected | What is written |
|---|---|---|
| Site presence | Storefront shell mounted, not an admin route, and the initial loading screen has finished | Presence heartbeat |
| Product presence | Optional. Only when `UX-PDP-Viewers` is selected and a product page is open | Product presence heartbeat for that product id |
| Generated viewers | Each publish tick | New base, new allocation, new live aggregate |
| Generated activity | Each minute injector tick | Zero or more feed rows |
| Real order | Order document created (reference profile: on create, not on a later paid transition) | One `order` feed row for the **first line item** |
| Real newsletter | Subscriber document created | One `newsletter` feed row |
| Real stock notify | Stock-notification document created | One `stock_notify` feed row |

Real writers must not fail the parent business action. Log and continue if the feed write fails.

### 6.2 Relay points

| Surface | Status on first adoption | Reads |
|---|---|---|
| Bottom toast | **On.** Viewer message only | Live aggregate `viewerCount` |
| Bottom toast event cards | Off until `UX-Toast-Events` | Activity feed |
| Product "N people viewing" | Off until `UX-PDP-Viewers` | `products[productId]` plus product presence |
| Product "N bought" | Off until that fragment is selected | Separate purchase counter, not the allocator |
| Sink pages (`home`, `shop`, `news`) | No display. They still receive allocation | — |
| Future metrics | Specified in §10. Off until added | Feed and/or allocation |

### 6.3 Jobs

| Job | Cadence | Work |
|---|---|---|
| Publish live viewers | Every 1 minute | Prune stale site presence, roll base, allocate, write the live aggregate |
| Generate minute feed | Every 1 minute | Delete expired feed rows, then independent Bernoulli draws |
| Nightly cleanup | 22:00 `Australia/Sydney` | Delete feed rows older than 59 minutes again |
| Manual feed seed | On demand | Authenticated caller whose role is `admin` or `member` may run **one** minute of feed generation. This does not publish viewers |

### 6.4 Name resolution (`REFERENCE DEFAULT`)

**From a full name:** trim, take the first whitespace-delimited token, capitalise the first character, lowercase the rest. If missing, use `Someone`.

**From an email, only as fallback:** take the local part before `@`, drop a `+` suffix, take the token before `.`, `_`, or `-`. Reject the token when it is missing, shorter than 2 characters, or all digits. Otherwise capitalise as above. Else `Someone`.

**Generated rows** pick a given name uniformly from a fixed locale pool. They do not copy real customers. The reference profile uses one static pool of common given names. Ship a pool; do not call an external name API.

**Real orders** use the customer name field, then `Someone`.

**Real newsletter** uses the user profile display name when a user id resolves and the result is not `Someone`; otherwise the email fallback. Location is empty.

**Real stock notify** prefers a submitted name when it resolves to something other than `Someone`; otherwise the same user-or-email fallback. Location is empty.

**Product fields:** load by catalogue id. If missing, try a slug equal to the supplied id (stock notifications sometimes store a slug). Fallback display name is the line-item name, or `a cigar` in the reference profile when commerce copy has no better noun. The destination should use its own generic product noun only when both lookups and the event payload lack a name.

---

## 7. Algorithms

### 7.1 Roll the base

```text
baseCount = 5 + floor(random() * (12 - 5 + 1))
```

`random()` is in `[0, 1)`. Result is an integer from 5 to 12 inclusive.

### 7.2 Weighted pick

Given items with non-negative weights and total weight `T`:

- If `T ≤ 0`, return the last item.
- Draw `roll = random() × T`.
- Walk items, subtracting each weight. Return the first item that makes `roll < 0`.
- If none does, return the last item.

### 7.3 Allocate generated viewers

Input: `baseCount`, eligible products `{ id, stock }`, and a random source.

1. `count = max(0, floor(baseCount))`.
2. Start sinks at `{ home: 0, shop: 0, news: 0 }` and an empty product map.
3. Build buckets: home 20, shop 20, news 10. If `eligible` is non-empty, add bucket `products` with weight 50.
4. For each of `count` tokens:
   - Pick a bucket.
   - If the bucket is a sink, increment that sink.
   - If the bucket is `products`, pick a product with the stock weights in §4.2 and increment it.
5. Drop product ids whose count is 0.
6. Return sinks and the product map.

**Empty catalogue:** the products bucket is omitted, so every token lands on a sink. The three sink weights still apply.

**Checks:** `home + shop + news + sum(products) = count`. A single product may receive more than one token.

Real presence is not an input to this function.

### 7.4 Publish

1. Read all site presence records.
2. If `lastSeen` is a timestamp and `now − lastSeen < 90_000` ms, count it as live.
3. Otherwise delete it (unreadable `lastSeen` is stale).
4. Roll `baseCount`, load eligible products, allocate.
5. Set `viewerCount = baseCount + liveCount`.
6. Write the live aggregate document.

Product presence is not pruned by this job and is not added to `liveCount`.

### 7.5 Minute feed generation

1. Delete feed items with `displayAt` older than 59 minutes.
2. Load in-stock products (`stock > 0`, not inactive, non-empty name) and out-of-stock products (`stock ≤ 0`, same other filters).
3. Independently:
   - If `random() < 2/60` and the in-stock pool is non-empty, write an `order` row: random pool name, location `NSW`, random in-stock product, `source = generated`, `displayAt = now`.
   - If `random() < 1/60`, write a `newsletter` row: random pool name, empty location and product, `source = generated`.
   - If `random() < 3/60` and the out-of-stock pool is non-empty, write a `stock_notify` row: random pool name, random out-of-stock product, empty location, `source = generated`.
4. Skip a product draw when its pool is empty. Do not borrow from the other pool.

Draws are not mutually exclusive. A minute may write 0, 1, 2, or 3 rows.

### 7.6 Toast rotation

State: phase `hidden | in | out`, display kind `viewers | event`, event index, whether a viewer toast has shown, and the time that show started.

**Viewer eligibility:** `viewerCount ≥ 1`, and either no viewer toast has shown yet or at least 5 minutes have passed since the last viewer toast **started**.

**Next kind:**

1. If viewers are eligible, choose `viewers`.
2. Else if `UX-Toast-Events` is on and the filtered feed is non-empty, choose `event`.
3. Else choose nothing.

On the **initial adoption**, step 2 is disabled. The scheduler still uses step 1, and when nothing is eligible it waits until the viewer cooldown ends (or until a count arrives) rather than showing events.

**Start:**

- Do not start on a hidden route.
- If viewers have never shown, the count is still under 1, and event items exist, wait 2 seconds and then start. On initial adoption those event items are not displayed, so this grace only matters once `UX-Toast-Events` is on. Without events, start as soon as `viewerCount ≥ 1`.
- First kind is viewers whenever the count is already at least 1.

**While showing (`in`):** after 8 seconds, transition to `out`.

**After exit:** wait `280ms + 45s`, then pick the next kind.

- Event index advances only when the toast that just finished was an event toast: `next = (index + 1) mod length`.
- A viewer toast does not advance the event index.
- If the next kind is event but the feed is empty, fall back to viewers when they are eligible; otherwise stay hidden.
- If nothing is eligible, stay hidden and arm a timer for the remaining viewer cooldown plus 50 milliseconds.
- If new content arrives while hidden, show it immediately using the same picker.

**Dismiss:** if phase is `in`, go straight to `out` and continue the same gap. Dismiss does not set a permanent mute.

**Hidden routes:** path starts with checkout or admin. Clear timers, reset the started flag, render nothing. Leaving the route may start again.

**Feed filter for events:** drop `site_viewers`, drop items outside the 59-minute window, ignore malformed rows. A fetch error yields an empty list and must not throw into the page.

### 7.7 Product display count (only when that surface is on)

```text
displayCount = allocated[productId] + liveProductSessions
```

`allocated` is the integer in the live aggregate's product map, or 0. Show the line only when `displayCount > 0`. The page's own session is included in `liveProductSessions`.

---

## 8. Application surfaces

The implementing agent builds §6–§7 first, then enables **only** `UX-Toast-Viewers` unless the owner has selected more.

### UX-Toast-Viewers — selected for first adoption

**Benefit:** a recurring proof of live traffic.  
**Behaviour:** §7.6 and §9. The viewer message is mandatory in this surface.  
**Data:** live aggregate only.  
**Safety:** `aria-live="polite"`, dismiss control named "Dismiss notification", decorative image with empty alt, honour `prefers-reduced-motion`.

### UX-Toast-Events — optional

**Benefit:** rotates recent orders, newsletter signups, and stock alerts through the same card.  
**Behaviour:** enable step 2 of the picker. Viewer priority and the 5-minute cooldown stay in force, so viewers still interrupt the event cycle whenever they are eligible.  
**Data:** activity feed. Customer copy does not read `source`.  
**Do not enable** until the owner selects it. Generating the feed in §7.5 still happens either way.

### UX-PDP-Viewers — optional

**Benefit:** "N people viewing this right now" on a product page, using the allocation plus real viewers of that product.  
**Behaviour:** §7.7. Singular when the count is 1 (`person`), otherwise `people`. Animate the number if the project already has a number-tween; do not add one otherwise.  
**Data:** live aggregate `products[productId]` and product presence.  
**Integration:** mount only on the product detail view, with the catalogue id (not the slug) as the allocation key. Hide the fragment at 0. Do not show it on admin previews.

### UX-PDP-Bought — optional, separate from viewers

**Benefit:** a real "{n} bought" fragment. The reference profile prints it in the same line as PDP viewers, separated by a middot when both are visible.  
**Data:** a purchase counter maintained by the order pipeline. It is not generated, not allocated, and not part of `viewerCount`.  
**Do not** invent this counter inside the social-proof publisher.

### UX-Future-Metrics — optional catalogue

See §10. None of these are on by default.

---

## 9. Initial toast instance (`REFERENCE DEFAULT` UI)

This is the approved first relay. Match it when the destination has no existing toast system. If a design system already defines toasts, keep its type, colour, and motion, but keep the position, schedule, copy, and mandatory viewer rule unless the owner says otherwise.

**Placement**

- Fixed, `z-index: 900`, pointer events on the card only.
- Desktop: bottom-left, 24px from the left and bottom, width `min(400px, 100vw − 32px)`.
- At or below 1024px: horizontally centred, bottom offset `16px` plus the safe-area inset.
- At or below 640px: width `min(310px, 100vw − 24px)`, bottom offset `10px` plus the safe-area inset, slightly tighter type and a 64px media column instead of 92px.

**Card**

- Horizontal row: media panel plus text.
- Media is a single brand or product image shared by every toast, contained, not a collage.
- White card, dark text, about a 22px radius (18px on small screens), soft shadow.
- Top of the text column: `Data Verified` with a small check mark, uppercase, letter-spaced.
- Dismiss control at the top right. It is not a permanent opt-out.
- Viewer body uses the copy in §4.5. No relative time.

**Mount**

- Once, in the storefront shell, after the loading screen.
- Not on admin routes.
- Not during checkout.

**First session behaviour**

1. Presence heartbeats start.
2. Within about a minute the publisher has written a base of 5–12 plus whoever is actually present, so `viewerCount ≥ 5` after the first successful publish even with no live sessions.
3. The toast shows that viewer message first, stays 8 seconds, exits, and waits 45 seconds plus the exit animation.
4. Because event relay is off, the next show is again the viewer message only after the 5-minute cooldown. Until then the toast stays hidden.
5. Allocation for that same base is already on the live document for later product pages, even though those pages do not read it yet.

---

## 10. Expansion playbook

Add a metric by extending the same pipeline. Do not create a second feed or a second viewer total.

**Steps for any new metric**

1. **Collect.** Name the domain event or page view that produces it, and the server hook that observes it.
2. **Store.** Either a new `eventType` on the activity item, or a new field on the live aggregate. Keep `source` if the row can be generated or real.
3. **Generate, if it needs a baseline.** Add an independent probability or a weighted bucket. Document the expected rate per hour. Skip the draw when required inputs are missing.
4. **Blend.** Define the displayed value as generated part + real part, and which side is allowed to be zero.
5. **Allocate, if it is a count spread across pages.** Add a sink or a weighted pool. Re-check that tokens still sum to the rolled total.
6. **Relay.** Add an optional surface. Say when it is hidden, how it pluralises, and whether it yields to the site-viewer toast.
7. **Accept.** Add one test that the new path cannot change `viewerCount`'s formula or drop the viewer toast from the rotation.

### 10.1 Metrics already specified

| Metric | Collect | Generate | Real | Relay |
|---|---|---|---|---|
| Site viewers | Site heartbeat | Base 5–12 each minute | Non-stale site sessions added at publish | Toast (`UX-Toast-Viewers`), mandatory |
| Page spread | Same base | Weighted sinks and products | Not mixed into the map | Silent until a page asks for its bucket |
| Product viewers | Product heartbeat | That product's allocated tokens | Live sessions on that product, added at read time | `UX-PDP-Viewers` |
| Recent order | Order created | Bernoulli `2/60` against in-stock products | First line of a created order | `UX-Toast-Events` |
| Newsletter signup | Subscriber created | Bernoulli `1/60` | New subscriber | `UX-Toast-Events` |
| Back-in-stock request | Notification created | Bernoulli `3/60` against out-of-stock products | New notification | `UX-Toast-Events` |
| Units bought | Paid or completed purchase pipeline, project-defined | None | Purchase counter | `UX-PDP-Bought` |

### 10.2 Further metrics (not built until selected)

| Metric | How to add it |
|---|---|
| Category or content-type sinks | Add named sinks beside `home` / `shop` / `news`, give them weights, and reduce or keep the products-pool weight explicitly so the weights still express the intended mix. Existing three sinks stay until the owner changes the policy table. |
| Low-stock urgency toast | A feed `eventType` that names a product whose stock is in `1..19`. Generate only from that pool. Real rows only if a real event exists; do not invent a second stock number. |
| Add-to-cart or wishlist | Real writer on that command, plus an optional Bernoulli only if the owner wants a generated baseline. Copy must name the action honestly (`added`, `saved`) and still must not show a suburb. |
| Review submitted | Real writer on review create. No generated reviews in the reference profile. Do not generate quotation text. |
| Another region label | Replace the fixed `NSW` token via policy. Still one coarse region, never street-level detail. |
| Per-page viewer line outside the PDP | Read the sink or a new bucket from the live aggregate. Do not re-roll on the client. |

Site viewers remain in the toast rotation after any of these are added.

---

## 11. Permissions, privacy, and security

| Rule | Class |
|---|---|
| Feed and live aggregate are writable only by the trusted server job | `CORE` |
| A client may write only its own presence session | `REFERENCE DEFAULT` |
| Presence, feed, and live aggregate are publicly readable | `REFERENCE DEFAULT` (matches the source). Do not put email, full name, user id, street address, or payment data on these documents |
| Display names are a single given name or `Someone` | `CORE` |
| Order location in customer copy is the coarse label only | `CORE` |
| Manual seed requires an authenticated staff role (`admin` or `member` in the reference profile) and only runs feed generation | `REFERENCE DEFAULT` |
| Scheduler credentials are the server's, never a browser key that can write the feed | `CORE` |

Presence ids are random UUIDs, not user ids. Hidden tabs delete presence so they stop counting.

---

## 12. Observability and failure

| Situation | Required behaviour |
|---|---|
| Feed read fails | Toast treats the feed as empty. Viewer subscription is independent |
| Live aggregate missing or non-numeric | Viewer count is 0. Do not show a viewer toast. Do not substitute a client-side random base |
| Presence write fails | Ignore and retry on the next heartbeat or rejoin |
| Real feed write fails | Log it. The order, signup, or stock request still succeeds |
| Publish job fails | Keep the previous live document. The next minute retries via the schedule, not via `retryCount` on the same invocation |
| Clock skew on a client | Feed eligibility is `displayAt` within 59 minutes of client `now`, and not in the future. Server deletion uses server time the same way |

Log each publish with `viewerCount`, `baseCount`, `liveCount`, stale deletions, and how many products received a non-zero allocation. Log each minute generate with the event types written and the expiry delete count.

There is no toast analytics event in the reference profile.

---

## 13. Acceptance criteria

1. Given no live sessions, when publish runs, then `viewerCount` is between 5 and 12 inclusive and equals `baseCount`.
2. Given 3 non-stale site sessions and 2 stale sessions, when publish runs, then `liveCount` is 3, the stale documents are gone, and `viewerCount = baseCount + 3`.
3. For any catalogue, including an empty one, the sum of sink counts and product counts equals `baseCount`, and no product is stored with count 0.
4. With a fixed random sequence that always picks the products bucket and one product, all tokens land on that product and sinks stay 0.
5. Low-stock, in-stock, and out-of-stock products receive weights 12, 8, and 1. Inactive products are excluded.
6. A client rendering the toast uses the published `viewerCount` unchanged.
7. On a normal storefront load after publish, the first toast is the site viewer message, including singular grammar at 1.
8. Dismissing the toast hides it and does not prevent a later viewer toast after the cooldown.
9. On `/checkout` and `/admin` the toast is absent. Admin routes do not write site presence. Presence does not start until the storefront loading screen completes.
10. A hidden tab removes its site presence document.
11. Product live sessions do not change `liveCount` on the site aggregate.
12. When `UX-PDP-Viewers` is off, no product page reads allocation. When it is on, the visible count is allocation plus live product sessions, hidden at 0.
13. Generated order, newsletter, and stock-notify draws follow the three probabilities and skip empty product pools. A disabled event **surface** does not stop the generator.
14. A created order, subscriber, and stock notification each append one real row with the name rules in §6.4, without blocking the parent write.
15. Order copy contains the region label and not a suburb. Newsletter and stock-notify copy omit location.
16. Items older than 59 minutes disappear from client results and are deleted by the minute job or the nightly job.
17. The manual seed refuses anonymous callers and non-staff roles, and it does not roll a new viewer base.
18. `prefers-reduced-motion: reduce` shows no enter/exit animation.

---

## 14. Open decisions

None that block first adoption. The owner already locked the reference profile and the viewer-only toast.

| Item | Current rule | Revisit when |
|---|---|---|
| Order row is written on order **create**, including unpaid orders | `REFERENCE DEFAULT` | The destination's order lifecycle should only announce paid orders |
| No operator UI for rates | Hardcoded policy module | An admin settings surface is requested |
| `social_proof_runs` unused | Do not implement | A future idempotency key is actually required |
| Event toast and PDP viewers | Specified, not enabled | The owner selects the UX module |

---

## 15. Requirement traceability

| ID | Requirement | Class | Test |
|---|---|---|---|
| REQ-001 | Site viewer message is mandatory in the toast whenever `viewerCount ≥ 1` and the cooldown allows | CORE | §13.7 |
| REQ-002 | Clients do not invent or boost the site total | CORE | §13.6 |
| REQ-003 | `viewerCount = baseCount + liveCount` | CORE | §13.1, §13.2 |
| REQ-004 | Base is an integer in 5..12 | REFERENCE DEFAULT | §13.1 |
| REQ-005 | Allocation sums to `baseCount`; zeros omitted | CORE | §13.3, §13.4 |
| REQ-006 | Sink weights 20/20/10 and products pool 50; empty catalogue uses sinks only | REFERENCE DEFAULT | §13.3 |
| REQ-007 | Stock weights 12 / 8 / 1; inactive excluded | REFERENCE DEFAULT | §13.5 |
| REQ-008 | Site sessions at or older than 90 seconds are deleted and not counted | REFERENCE DEFAULT | §13.2 |
| REQ-009 | Heartbeat 30 seconds; leave on hide and unload; shared session id | REFERENCE DEFAULT | §13.10 |
| REQ-010 | No presence and no toast on admin; no toast on checkout; presence waits for the loading screen | REFERENCE DEFAULT | §13.9 |
| REQ-011 | Toast timing and viewer-first picker, including 5-minute cooldown and 2-second grace | REFERENCE DEFAULT | §13.7, §13.8 |
| REQ-012 | Viewer copy, badge, shared media, reduced motion | REFERENCE DEFAULT | §13.7, §13.18 |
| REQ-013 | Bottom-left then centred breakpoints and safe area | REFERENCE DEFAULT | §9 |
| REQ-014 | Dismiss does not mute | REFERENCE DEFAULT | §13.8 |
| REQ-015 | 59-minute window, 30-second poll, limit 40, `site_viewers` excluded from the event list | REFERENCE DEFAULT | §13.16 |
| REQ-016 | Independent minute rates 2/60, 1/60, 3/60 with pool skips | REFERENCE DEFAULT | §13.13 |
| REQ-017 | Real writers on create; `source` stored; copy ignores `source` | REFERENCE DEFAULT | §13.14 |
| REQ-018 | Order copy uses the fixed region label; first line item only | CORE | §13.14, §13.15 |
| REQ-019 | Name resolution and `Someone` fallback | REFERENCE DEFAULT | §13.14 |
| REQ-020 | Server-only feed and aggregate writes; client presence writes allowed | CORE | §11 |
| REQ-021 | Minute publish, minute generate, nightly 22:00 Sydney, no retry on the minute invocations | REFERENCE DEFAULT | §6.3 |
| REQ-022 | Staff-only manual seed does not publish viewers | REFERENCE DEFAULT | §13.17 |
| REQ-023 | PDP viewers are optional and use allocation plus local sessions | OPTIONAL | §13.12 |
| REQ-024 | Product sessions are not part of site `liveCount` | CORE | §13.11 |
| REQ-025 | Feed pipeline exists even when event cards are hidden | CORE | §13.13 |
| REQ-026 | Weighted-pick edge case: non-positive total returns the last item | CORE | §7.2 |
| REQ-027 | First customer surface is viewer toast only | CORE | §8, §9 |
| REQ-028 | Homepage testimonial slider is out of scope | CORE | §2 |
| REQ-029 | New metrics follow the collect → store → generate → blend → allocate → relay steps and cannot remove the viewer toast | CORE | §10 |
| REQ-030 | Display names and documents exclude email, full name, and street address | CORE | §11 |
| REQ-031 | Parent business writes succeed even if a real feed write fails | CORE | §13.14 |
| REQ-032 | Missing live document yields 0, not a client-side fake | CORE | §12 |

---

## 16. Handoff

1. Read this spec and audit the destination.
2. Implement §6 and §7.
3. Implement §9 (`UX-Toast-Viewers`) only.
4. Leave §8's optional surfaces unbuilt until selected.
5. Run §13 tests that apply to the enabled surface, plus allocation unit tests for §13.3–§13.5.
6. Report what was reused, what was added, which UX modules were left off, and the commands that actually ran.

---

## Appendix. Quality and coverage

| Check | Result |
|---|---|
| Requirement coverage | 32/32 mapped to a section or acceptance test |
| Critical requirements with a test | 32/32 (layout-only REQ-013 is specified by §9 measurements) |
| Dependency links | 0 hard library prerequisites; standalone |
| Unresolved high-impact decisions | 0 |
| Unverified assumptions | Order-on-create and public presence reads are taken from the source profile, not re-tested at spec-authoring time |
| Library alignment | VERIFIED against the Features library on 2026-10-12. Only neighbour is `loyalty-commerce`. No shared contract edited |
| Changed files | `Social-Proof Popups.md` (created), `FEATURE_DEPENDENCIES.md` (created) |
