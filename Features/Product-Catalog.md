# Product Catalog, Categories & Product Pages

```yaml
feature_id: product-catalog
feature_title: Product Catalog, Categories & Product Pages
status: draft
requires: []
conditional_requires: []
provides:
  - catalogue-with-stock
  - product-categories
  - product-detail-surface
  - stock-notify-subscriptions
  - purchase-count
  - sellable-unit-identity
```

**Version:** 1.0  
**Document type:** Platform-agnostic product, behaviour, and implementation specification  
**Intended audience:** Software engineering teams and AI coding agents  
**Portability:** Any commerce storefront with a public catalog and an authenticated admin portal  
**Status:** Draft universal blueprint. Reference defaults match observed CigarsForYou catalog, product, category, quantity-break, and notify-me behaviour, and observed StandardBiolabs variant price / stock / image behaviour, as inspected on 2026-10-12. Logical names below are the contract. Source field names and routes are adapter examples, not requirements.  
**Source profile:** Hybrid. Extracted from those two storefronts and generalised. Do not copy cigar, peptide, or brand-specific attributes into a destination that does not already use them.

**Linked feature:** [Social-Proof Popups.md](Social-Proof%20Popups.md) (`social-proof-popups`). This catalog supplies the catalogue, stock, purchase counter, and stock-notify events that feature consumes when it is present. Social Proof algorithms, rates, toast copy, and allocation stay in that document. Do not redefine them here.

---

## 0. Implementation directive for an AI coding agent

Implement this feature **inside the destination project**, using its existing data store, auth, email, routing, and UI patterns. Do not introduce a second stack solely to mirror a source project.

1. **Audit before modifying.** Report prerequisite status, existing products, categories, catalog pages, product pages, admin product screens, cart line identity, and email sending. Classify each as `SATISFIED`, `MISSING`, or `NOT APPLICABLE`, with evidence.
2. **Reuse.** If the project already has a product record, category list, or stock field, extend it to this contract. Do not run a parallel catalogue the storefront also trusts.
3. **Ask the owner before coding relation modes and optional UX.** Present the decision checklist in §4. Do not assume every destination wants both Simple and Variants, quantity breaks, Frequently Bought Together, navbar search, or a price filter.
4. **Per product, not per project.** When both modes are approved, each product has its own `relationMode`. A mixed catalogue is valid. Do not force every product into variants, and do not invent a second product type for a one-option variant list.
5. **Money and stock are server-owned.** Clients may display prices and stock. They must not be the authority for unit price, quantity-break multipliers, variant price, or whether a unit is in stock.
6. **Notify-me is core, not optional.** Subscribing, automatic customer notification on restock, and the admin send / schedule backup are all required. Optional modules in §11 do not include turning notify-me off.
7. **Preserve destination styling** where a design system exists. Layout notes in §9 and §10 are the reference default when the project has no competing catalog pattern.
8. **Do not implement cart, checkout, payments, or product bundles** as part of this feature. Expose sellable-unit identity so those features can attach later.
9. **Do not copy Social Proof behaviour into this feature.** If `social-proof-popups` is absent, skip its surfaces. If it is present, satisfy the hooks in §12 and leave its rules in that spec.

### What this system is

A catalog that:

- organises published products into flat categories and shows them on a shop page with search, sort, and filters;
- presents one product page whose purchase controls follow that product's relation mode;
- lets operators create categories and manage products under an Operations section of the admin portal;
- records back-in-stock requests and notifies those people when the sellable unit has stock again, automatically, with a manual send and schedule backup.

### What this system is not

It is not a checkout, a payment system, a bundle builder, a nested taxonomy, or a social-proof allocator. It does not require cigar specifications, peptide benefits, or any other vertical attribute set.

---

## 1. Feature prerequisites and dependencies

| Kind | ID | Reason | Minimum definition of done |
|---|---|---|---|
| Hard | None — standalone feature | A catalog can ship without another Features-library specification. | — |
| Conditional | Outbound email (or equivalent customer notification channel) | Required to deliver restock messages. If the destination has no mailer, do not fake delivery; report the gap and block notify fulfilment until a channel exists. | A server-side send can address one recipient with a product name and a link to the product page. |
| Conditional | `social-proof-popups` | Required only for PDP viewer counts, the "N bought" fragment beside them, and real `stock_notify` rows in that feature's activity feed. Catalog stock and notify still work without it. | That spec's capabilities `viewer-allocation`, `live-presence-signals`, and `social-proof-activity-feed` are implemented, and the owner has selected the surfaces that read them. |
| Optional enabler | Authenticated customer session | Prefills the notify form and attaches `customerId`. Guests can still subscribe with name and email. | A signed-in user exposes a stable id and email. |
| Optional enabler | Cart that accepts an external line | Lets Add to cart and Buy now hand off a sellable unit. Absence does not block catalog, PDP display, or notify. | Cart can store `productId`, optional `variantId`, quantity, and a server-resolved unit price. |

**Provided capabilities**

| Capability | Consumers may rely on |
|---|---|
| `catalogue-with-stock` | Published products expose a stable id, a display name, a slug, and a numeric stock count for each sellable unit. Inactive products are excluded from public allocation and listing. |
| `product-categories` | A flat list of categories with id, name, slug, and sort order, each attached to zero or more products. |
| `product-detail-surface` | A public product route keyed by slug that can host price, stock, media, and optional social-proof fragments. |
| `stock-notify-subscriptions` | A pending request exists when a person asks to be told that a specific sellable unit is available. Creating one is a domain event. Restock moves pending requests to notified or failed. |
| `purchase-count` | A server-maintained non-negative integer of completed purchase units on the product. This catalog stores the field. Another feature increments it when an order completes. |
| `sellable-unit-identity` | A line is `productId` for Simple products, or `productId` + `variantId` for Variant products, plus quantity. |

Library IDs above are portable capability names. They are not filenames.

**Downstream in this library:** `social-proof-popups` may consume `catalogue-with-stock`, `purchase-count`, and `stock-notify-subscriptions`. That consumption is conditional. It is not a hard prerequisite of Social Proof, and this catalog does not require Social Proof. `loyalty-commerce` does not consume these capabilities.

---

## 2. Objectives and non-goals

**Objectives**

- Let a shopper browse, search, sort, and filter a published catalog, then open a product page that matches how that product is sold.
- Let an operator create categories and products under Operations, including which relation mode a product uses.
- Capture "notify me when available" and deliver that notice when stock returns, with an operator backup that cannot send while the unit is still out of stock.
- Keep field names usable across businesses.
- Hand Social Proof a real catalog, a real stock signal, a purchase counter, and a real stock-notify event without restating that feature.

**Non-goals**

- Cart persistence, checkout, tax, shipping, or payment capture.
- Multi-product bundles or fixed stacks.
- Nested categories, facets beyond the filters in §9, or a page builder.
- Rewriting Social Proof rates, copy, or allocation.
- Vertical product specifications as core fields.

---

## 3. Terminology and invariants

| Term | Definition |
|---|---|
| **Product** | One catalog record. It has exactly one `relationMode`: `simple` or `variants`. |
| **Sellable unit** | The thing a shopper buys and the thing stock and notify attach to. For `simple`, the product itself. For `variants`, one variant. |
| **Simple product** | One price and one stock count on the product. Optional quantity-break tiers change the unit price by quantity. There is no variant id. |
| **Variant product** | A flat list of options. Each variant has its own label, price, stock, and image. There are no separate option axes (no Size × Colour matrix) in this version. |
| **Quantity-break tier** | A minimum quantity and a unit-price multiplier on a Simple product. Example: quantity 10 at multiplier 0.95 means 5% off the base unit price. |
| **Category** | A flat grouping with a name and slug. A product has one category. |
| **Catalogue partition** | An optional storefront grouping of categories (a shop section such as a department). REFERENCE DEFAULT is one partition. Extra partitions are `PROJECT-DEPENDENT`. |
| **Published** | `published = true`. Unpublished products are hidden from the public catalog, search, and product page index. |
| **In stock** | Sellable unit `stock > 0`. |
| **Out of stock** | Sellable unit `stock ≤ 0`. |
| **Notify request** | A person's request to be told when a sellable unit is back in stock. |
| **Restock transition** | A save or adjustment where that unit's stock moves from `≤ 0` to `> 0`. |
| **FBT** | Frequently Bought Together. Optional companions shown on the product page, with an optional statistic line. |

**Invariants (`CORE`)**

1. A product is either Simple or Variant-based. It is never both. A Variant product does not also apply quantity-break tiers.
2. Public catalog and product pages list only `published = true` products. Admin can see unpublished products.
3. Displayed unit price for a Simple product is `roundToMinor(basePrice × multiplier)` where `multiplier` is the best eligible quantity-break tier at the chosen quantity, or `1` when quantity breaks are off or no tier matches. Rounding is half away from zero to the currency minor unit (cents for decimal currencies).
4. Displayed price, image, and stock for a Variant product come from the selected variant, not from a product-level price.
5. A shopper cannot add or buy a sellable unit whose stock is `≤ 0`. The primary actions become Notify me.
6. Quantity accepted for purchase is an integer from 1 through the sellable unit's stock inclusive.
7. A notify request is unique per sellable unit + normalised email while it is still `pending`. A repeat submit does not create a second pending row.
8. Automatic customer notification runs only on a restock transition, only for `pending` requests for that sellable unit, and only once per request until it is no longer pending.
9. Admin Send now and Schedule send stay disabled while that sellable unit's stock is `≤ 0`. They enable only when stock is `> 0`.
10. Deleting a category that still has products is rejected.
11. Clients do not decide stock, price, or whether a notification was sent.

---

## 4. Decisions the implementing agent must ask

Ask these before changing the destination. Recommend the reference default. Record the owner's answers.

| ID | Question | Reference default if the owner defers |
|---|---|---|
| D-1 | Which relation modes are in scope? | Both. Each new product starts as `simple` until an operator chooses `variants`. |
| D-2 | Enable optional quantity-break pricing on Simple products? | Yes, operator-editable per product. Empty tier list means no discount. |
| D-3 | Enable Frequently Bought Together? | Ask. Do not ship until selected. |
| D-4 | Enable "More from this category"? | Ask. Do not ship until selected. |
| D-5 | Enable navbar live search? | Ask. Catalog search on the shop page is core. |
| D-6 | Enable price-range filter? | No. Category, search, sort, and in-stock are core. |
| D-7 | One catalogue partition or several department routes? | One shop route. Add partitions only if the destination already has them. |
| D-8 | Currency and tax label? | Destination's existing currency. If none, `PROJECT-DEPENDENT`; do not invent a tax claim. |
| D-9 | Restock customer template and sender? | Use the destination's transactional email layout. Subject and body must name the product (and variant label when present) and link to the product page. |
| D-10 | Where should Stock Notifications sit in admin nav? | Operations, next to Products & Stock. |
| D-11 | Mount Social Proof PDP viewers and "N bought"? | Only if `social-proof-popups` exists and the owner selects `UX-PDP-Viewers` and the bought fragment in that spec. |

---

## 5. Reference default policy

Use one policy module. Do not scatter copies of these numbers.

### 5.1 Catalog listing

| Parameter | Value |
|---|---|
| Default sort | `featured` |
| Featured order | Server list order (operator sort order, then title) |
| Other sorts | `price-asc`, `price-desc`, `name` (title, case-insensitive) |
| Search | Query parameter `search`. Trimmed. All words must match (AND). |
| Search fields | Title, short description, long description, category name, and custom attribute values marked searchable |
| In-stock filter | Local UI state unless the destination already puts filters in the URL. Unchecked by default. |
| Sort control | Local UI state unless the destination already puts sort in the URL. |
| Category | Path segment on the shop route (`/shop/{categorySlug}`) or the destination's equivalent. Legacy query `category` redirects to that path. |
| Page size | None. Render the filtered list. Pagination is optional and off unless the list is large enough that the destination already paginates. |
| Low-stock threshold | Show a remaining count when `0 < stock < 20`. |
| Admin low-stock badge | Stock greater than 0 and less than 10. |
| Card price for variants | Single amount when every visible variant shares one price; otherwise "From {min visible price}". |
| Empty catalog | If the published set for the partition is empty, show a coming-soon state instead of an empty filter message. |
| Empty filter | "No products match your criteria" and a control that clears search, in-stock, and category. |

### 5.2 Quantity breaks (only when D-2 is on, Simple products only)

| Parameter | Value |
|---|---|
| Tier shape | `{ id, minQuantity, unitPriceMultiplier }` |
| Default when an operator enables breaks and does not set tiers | None. Do not invent 5% / 7% unless the owner asks for a starter set. |
| Illustrative starter (not applied automatically) | Quantity 10 at 0.95; quantity 25 at 0.93 |
| Eligibility | Highest `minQuantity` that is `≤` chosen quantity and `≤` stock. Multiplier must be in `(0, 1]`. |
| UI | Chips labelled as buying more to save more. Choosing a chip sets quantity to that `minQuantity`. Disable a chip when stock is below that minimum. |

### 5.3 Variants

| Parameter | Value |
|---|---|
| Minimum | One visible variant or the product cannot be published. |
| Hidden variant | `visible = false` is omitted from the storefront and from "From" pricing. |
| Default selection | `defaultVariantId` if that variant is visible. Else the variant with `isDefault`. Else the first visible variant. If that variant is out of stock and another visible variant is in stock, select the in-stock one first. |
| Single visible variant | Show the label as text, not as a choice that can be changed. |
| Several visible variants | A selector listing each visible variant's label, price, and stock note. Out-of-stock options stay selectable so the shopper can notify on that option. |
| Selector label | "Options" unless the destination already names the choice (the reference storefronts used "Size"). |

### 5.4 Notify

| Parameter | Value |
|---|---|
| Who can subscribe | Anyone on an out-of-stock sellable unit. In-stock units do not show the form. |
| Identity | Normalised email (trim, lowercase) plus sellable unit. Optional display name, `customerId`. |
| Status | `pending`, `scheduled`, `notified`, `failed`, `cancelled`. |
| Auto send | On restock transition, every `pending` request for that unit is sent. Success → `notified` with `notifiedAt`. Failure → `failed` with `lastError`, left available for admin retry. |
| Staff alert | On create, email operators that a request arrived. This does not notify the customer. |
| Manual send | Enabled only when unit stock `> 0`. Acts on the selected `pending`, `scheduled`, or `failed` rows. |
| Schedule | Enabled only when unit stock `> 0`. Sets `scheduledFor` and status `scheduled`. A scheduler sends when `scheduledFor ≤ now` and stock is still `> 0`. If stock is `≤ 0` at the scheduled time, do not send; return the row to `pending` and record why. |
| Idempotency | One successful customer send per request. A second auto pass must not email a `notified` row. |

### 5.5 Frequently Bought Together (only when D-3 is on)

| Parameter | Value |
|---|---|
| Companions | Up to 3 other published product ids. |
| Statistic | Optional integer `companionStatPercent` from 0 through 100. |
| Line | When the statistic is set and at least one companion is shown: "Based on our data, {companionStatPercent}% of customers also buy one or more of the items in Frequently Bought Together." |
| Heading | "Frequently Bought Together". |
| Bundle action | Shopper can include checked companions. Each companion is added at quantity 1. The main product uses the chosen quantity and, for variants, the selected variant. |
| Unpublished companion | Drop it from the storefront list. |

---

## 6. Entities and source of truth

Logical records. Bind them to the destination's database. The server is the source of truth.

### 6.1 Category

| Field | Rule |
|---|---|
| `id` | Stable. |
| `name` | Required, shown to shoppers. |
| `slug` | Unique within the partition. Generated from `name` on create. Editable only if the destination already supports slug edits; otherwise keep the generated slug. |
| `sortOrder` | Integer. Lower comes first. New category appends at the end. |
| `partition` | Optional. Omit when D-7 is a single shop. |

### 6.2 Product

| Field | Rule |
|---|---|
| `id` | Stable. Allocation and notify use this, not the slug. |
| `title` | Required. |
| `slug` | Unique. REFERENCE DEFAULT: generate from category name + title on each save. |
| `categoryId` | Required. |
| `relationMode` | `simple` or `variants`. |
| `shortDescription` | Optional short line on cards. |
| `longDescription` | Required to publish. |
| `imageUrl` | Primary image. Variant products also have per-variant images. |
| `published` | Boolean. Not a draft/published enum. |
| `basePrice` | Required minor-or-major number for `simple`. Ignored for pricing when `relationMode = variants`. |
| `stock` | Integer ≥ 0 for `simple`. Ignored for availability when `relationMode = variants` (availability is the sum of visible variant stock for badges that need a product-level figure). |
| `currency` | Destination currency code. |
| `quantityBreakTiers` | Only for `simple`, and only when D-2 is on. |
| `variants` | Only for `variants`. |
| `customAttributes` | List of `{ key, label, value, searchable }`. Use this for strength, size notes, materials, or any vertical fact. Do not add those as core columns. |
| `purchaseCount` | Integer ≥ 0. Default 0. This feature does not increment it. |
| `companionProductIds` | Up to 3. Only used when D-3 is on. |
| `companionStatPercent` | Optional 0–100 integer. |
| `sortOrder` | Optional integer for featured order inside the category. |

### 6.3 Variant

| Field | Rule |
|---|---|
| `id` | Stable within the product. |
| `label` | Required display text. |
| `price` | Required, `> 0`, or the variant is omitted from the storefront. |
| `stock` | Integer ≥ 0. |
| `imageUrl` | Falls back to the product `imageUrl` when empty. |
| `isDefault` | At most one true. |
| `visible` | Default true. |

### 6.4 Notify request

| Field | Rule |
|---|---|
| `id` | Stable. |
| `productId` | Required. |
| `variantId` | Required when the product is `variants`. Empty for `simple`. |
| `productTitle` | Snapshot for admin lists. |
| `variantLabel` | Snapshot. Empty for simple. |
| `name` | Display name from the form. |
| `email` | Normalised. |
| `customerId` | Optional. |
| `requestedAt` | Timestamp. |
| `status` | See §5.4. |
| `scheduledFor` | Empty unless scheduled. |
| `notifiedAt` | Set on successful send. |
| `lastError` | Set on failure. |
| `sentBy` | `system` for automatic send, or the staff id for a manual send. |

There is no separate "draft product" state. Hidden means `published = false`.

---

## 7. Relation mode

### 7.1 Choosing the mode

On create, the operator picks Simple or Variants (D-1). The product page and the catalog card read `relationMode` and do not infer it from the presence of a tier list.

### 7.2 Simple

- One unit price from `basePrice` and the active quantity-break multiplier.
- One stock count on the product.
- Notify requests use `productId` only.
- Quantity stepper from 1 to stock.
- If D-2 is on and tiers exist, show the tier chips from §5.2 and the savings against `basePrice` when the multiplier is below 1.

### 7.3 Variants

- Do not show quantity-break tiers.
- PDP quantity is 1 per add in the reference default (the variant source had no stepper). If the destination already uses a stepper on every product, keep the stepper and cap it at the selected variant's stock. Ask under D-1 if this conflicts.
- Changing the selected variant updates image, price, stock note, and whether the primary button is Add to cart or Notify me.
- Catalog card uses §5.1 "From" pricing and the preferred variant's image.
- Notify requests include `variantId`. Restock of variant A does not notify people waiting on variant B.
- Product-level in-stock means at least one visible variant has `stock > 0`.

### 7.4 Switching mode

Switching is an admin action with a confirm step.

- **Simple → Variants:** Create one visible variant labelled with the product title, copying `basePrice`, `stock`, and `imageUrl`, and mark it default. Clear quantity-break tiers. Existing pending notify requests stay on the product and attach to that new variant id.
- **Variants → Simple:** Allowed only when exactly one visible variant exists, or the operator picks one variant to keep. Copy that variant's price, stock, and image onto the product. Cancel pending notify requests for the variants that were not kept, and re-point the kept variant's pending requests to the product with an empty `variantId`.

Do not switch silently.

---

## 8. Storefront behaviour

### 8.1 Shop page

**Route.** One catalog route. REFERENCE DEFAULT path `/shop`, plus `/shop/{categorySlug}` for a category. Partitions, if D-7 adds them, each get their own route and share this layout.

**Composition.**

- A category list for the partition, ordered by `sortOrder`, then name. Include "All" first. Hide categories with zero published products.
- Search field bound to `search`.
- Sort control: Featured, Price low to high, Price high to low, Name.
- In-stock checkbox: keep products whose sellable stock is `> 0` (for variants, any visible variant).
- A grid of product cards. REFERENCE DEFAULT: responsive grid, minimum card width about 260px.
- Result count is optional. Do not add a second filter sidebar for attributes.

**Search matching.** Split the trimmed query on whitespace. A product matches when every word appears, case-insensitive, in at least one search field (§5.1). Empty query matches all.

**Sort.** Apply after filter. Featured keeps server order. Price uses the card price (base price after no extra quantity, or the minimum visible variant price). Name uses title.

**Loading.** A single loading message for the catalog. Do not skeleton a fake grid unless the destination already does.

**Empty published set.** Coming-soon for that partition. Optional email capture writes a waitlist subscriber with a source naming the partition. That waitlist is not a stock-notify request.

**Empty filtered set.** The empty-filter copy and reset control from §5.1. Reset clears in-stock, search, and category.

**Cards.**

- Image, or a neutral placeholder if missing.
- Category name.
- Title.
- Short description, clamped to two lines.
- Price as in §5.1.
- Stock: "In stock", "Out of stock", or the low-stock remaining line when `0 < stock < 20`.
- If in stock: Add to cart (hands off §8.4). If out of stock: Notify me opens §8.3 for that product, or for the preferred variant if every preferred path is out of stock and the card has no selector. A card does not contain a variant selector. Choosing a specific out-of-stock variant happens on the product page.

**URL.** Category lives in the path. Search lives in `search`. Changing search replaces history rather than stacking entries. Sort and in-stock may stay local.

### 8.2 Product page

**Route.** `/product/{slug}`, or the destination's product route. Resolve by slug, then by id if the slug misses.

**Show when** the product is published. A missing or unpublished product is a not-found page, not a hidden product with a notify form.

**Composition, in order.**

1. Breadcrumb: catalog (or partition) → category → title. Category links to the category shop path.
2. Image for the current sellable unit.
3. Category name and title.
4. Price for the current quantity and selection, with currency. When a Simple quantity break applies, also show the undiscounted line total or the savings amount so the discount is visible.
5. Stock line: in stock, out of stock, or "{n} remaining" under the low-stock threshold.
6. Optional Social Proof fragments from §12, only when selected there.
7. Short description.
8. Simple: quantity stepper and, when D-2 applies, quantity-break chips. Variants: option selector from §5.3, then quantity if the destination uses a stepper.
9. Primary actions. In stock: Add to cart and Buy now. Out of stock: one Notify me control. Buy now adds the same line as Add to cart and navigates to the cart route. If no cart exists, omit both purchase buttons and keep Notify me for out-of-stock units; do not invent a cart.
10. Long description.
11. Custom attributes that the operator marked for the product page, as a definition list. Skip empty values.
12. FBT block when D-3 is on and at least one companion resolves.
13. More from this category when D-4 is on.

**Purchase hold.** While a request is in flight, disable the purchase buttons. If stock changed and the requested quantity no longer fits, show the error and clamp to remaining stock. Do not silently succeed.

### 8.3 Notify me

Open from any out-of-stock card or product-page control.

- Fields: name (optional) and email (required). Prefill both from the signed-in customer when present.
- Explain that the message is sent when this product (and this option, for variants) is available.
- Submit creates or returns the existing pending request (§3 invariant 7).
- Success copy: they are on the list. If they were already pending, say they are already waiting. Do not imply the message has already been sent.
- Store the sellable unit so the same browser can show "You'll be notified" instead of a second form. The server remains the source of truth.
- Creating the request notifies staff (§5.4) and, when Social Proof is present, emits the real stock-notify event in §12.

Do not show the form for an in-stock unit.

### 8.4 Sellable unit handed to cart

This feature does not own the cart. When a cart exists, pass:

| Field | Simple | Variants |
|---|---|---|
| `productId` | Yes | Yes |
| `variantId` | Omit | Selected variant |
| `quantity` | Chosen quantity | 1, or the stepper quantity if D-1 kept a stepper |
| `unitPrice` | Ignored if the client sends it. Server recomputes from §3 invariant 3 or the variant price. |

Reject the handoff when the unit is unpublished, hidden, or the quantity exceeds stock.

### 8.5 More from this category (D-4)

Up to four other published products in the same category, excluding the current product and any FBT companions already shown. Prefer in-stock products when filling the list. Heading: "More from {category name}".

### 8.6 SEO

- Shop with no search query and a known category (or all): indexable title and description from the partition and category.
- Shop while loading, with an empty published set, with an unknown category slug, or with a non-empty `search` query: `noindex`.
- Product page: indexable only when published. Title from the product title. Description from the short description, else the first non-empty custom attribute summary. Open Graph image is the current primary image.
- Structured data on the product page: a Product with an Offer (price, currency, in stock or out of stock) and a breadcrumb list. For variants, the offer is the selected or preferred variant, and other visible variants may be additional offers. Do not mark an unpublished product as in stock.

---

## 9. Customer UI reference

Use this when the destination has no catalog UI. If it does, keep its layout and meet the behaviour above.

**Shop.** Sticky category column on wide screens; category chips above the grid on narrow screens. Search and sort sit above the grid, on one row on wide screens and stacked on narrow screens. Cards align in a grid, not a carousel. Out-of-stock cards stay in the grid unless the in-stock filter is on.

**Product.** One column on narrow screens. On wide screens, image on one side and the purchase column on the other. The purchase column contains price, stock, options or quantity, and the primary actions. Description and FBT sit below, full width. Do not cover the image with badges.

**Notify.** A dialog with the product title (and variant label), name, email, submit, and dismiss. Trap focus. Return focus to the control that opened it.

**Motion.** Category and sort changes replace the grid without a full page reload when the data is already loaded. Dialog open and close use the destination's dialog motion.

**Accessibility.** Sort, category, and in-stock controls have visible labels. Stock is text, not colour alone. Price and the notify dialog are available to keyboard and screen readers. Variant choices are a radio group.

---

## 10. Admin — Operations

Add these under the admin **Operations** heading. Do not place product or category management under Marketing.

| Nav label | Purpose |
|---|---|
| Products & Stock | Categories for the current partition, product list, product editor |
| Stock Notifications | Notify queue, automatic-send status, manual send and schedule |

D-10 may rename the second item. It stays under Operations.

Staff who can manage catalog content can use both screens. Shoppers cannot.

### 10.1 Categories

On Products & Stock, a category editor for the partition:

- Add by name. Slug and sort order follow §6.1.
- Rename. Update the category name. Products keep `categoryId` and do not need a copied brand string.
- Delete. Reject when any product still references the category. The error names that constraint.
- Reorder is optional. If absent, sort order is append-only and the list still displays in `sortOrder`.

An operator cannot create a product until at least one category exists in that partition.

### 10.2 Product list

Columns: category, title, price (base or "From" minimum), stock (product stock or sum of visible variant stock), stock badge (Out, Low, In), published (Live or Hidden). Search matches title and category name. Opening a row opens the editor.

### 10.3 Product editor

Tabs, in order:

1. **Identity.** Title, category, relation mode, published. Changing relation mode uses §7.4.
2. **Media.** Upload through the destination's file storage, or paste an image URL, into `imageUrl`.
3. **Pricing & stock.** Simple: base price and stock; quantity-break rows when D-2 is on (minimum quantity and percent off, stored as a multiplier). Variants: a row per variant with label, price, stock, image, default, and visible. At least one visible variant with price `> 0` is required to publish.
4. **Description.** Short description, long description (required), custom attributes (label, value, show on product page, include in search).
5. **Frequently Bought Together.** Only if D-3 is on. Statistic percent, up to three companion products. Companions must be other published products.
6. **Danger zone.** Delete asks for confirmation. Deleting a product cancels its pending notify requests and removes its id from other products' companion lists. Unpublishing also removes it from other products' companion lists. It does not delete notify history.

**Validation.** Title and category required. Long description required to publish. Prices `> 0`. Stock integers `≥ 0`. Multipliers in `(0, 1]`. `companionStatPercent` in 0–100. Slug unique.

**Bulk create** is optional. If included, creating many titles at once sets stock 0, a placeholder price the operator must replace, `published = false`, and relation mode Simple. Do not publish placeholders automatically.

### 10.4 Stock Notifications

**List.** Filters: Pending, Scheduled, Notified, Failed, All. Search by email, product title, and variant label. Show product, option, name, email, requested time, status, scheduled time, and last error.

**Automatic path.** When a sellable unit restocks, the system sends to every `pending` request for that unit (§5.4) without an operator click. The list updates those rows to Notified or Failed. Operators can see that the send was `system`.

**Manual path.** This is the backup when automatic send did not run, failed, or the operator needs to send a subset or send later.

- Selection is multi-select.
- **Send now** and **Schedule send** are disabled while the selected rows' sellable unit has stock `≤ 0`, or when the selection is empty, or when the selection mixes units that are not all in stock. Disabled controls are not clickable. The disabled state explains that the product has no stock.
- When every selected row's unit has stock `> 0`, both actions enable.
- Send now sends immediately and marks success or failure per row.
- Schedule send asks for a date and time in the destination's admin timezone, stores `scheduledFor`, and sets `scheduled`. The scheduler performs the send and applies the same stock check at send time (§5.4).
- The operator can cancel a `scheduled` row back to `pending` before it sends.
- Mark notified without sending is not the default. If an operator must clear a row they handled outside the system, provide a separate "Mark notified without email" action that records `sentBy` and does not pretend an email was sent.

**Audit.** Each attempt stores time, actor (`system` or staff id), result, and error. Do not delete requests on send.

---

## 11. Optional modules

Do not build these until the matching decision in §4 is yes.

| Module | Decision | Behaviour |
|---|---|---|
| Quantity breaks | D-2 | §5.2 and Simple pricing in §7.2 |
| Frequently Bought Together | D-3 | §5.5 and editor tab 5 |
| More from this category | D-4 | §8.5 |
| Navbar live search | D-5 | As-you-type search using the same AND match, limited to a short list, submitting to the shop route with `search` set |
| Price-range filter | D-6 | Minimum and maximum against the card price. Empty bounds are open. |
| Catalogue partitions | D-7 | Repeat shop routes and category lists per partition. A product belongs to one partition through its category. |
| PDP viewers and "N bought" | D-11 | §12 only |

Waitlist capture on an empty catalog is part of the empty state in §8.1, not a separate product feature.

---

## 12. Social Proof linkage

`social-proof-popups` remains the authority for viewer allocation, toast copy, feed windows, and generated rows. This section only states the catalog side of the link.

When that feature is **not** in the destination, skip this section.

When it **is** present:

| Catalog fact | Social Proof use (defined in that spec) |
|---|---|
| Published product id and numeric stock per sellable unit | Product allocation weights. For variants, expose the product id and the stock figure that spec already expects (product-level available stock: sum of visible variant stock). |
| Shop route | The `shop` silent sink is the catalog page. |
| Notify request created | One real activity row with source `stock_notify`, the product id, slug, and title. Variant label may be included in the display name. Do not write generated rows here. |
| `purchaseCount` | Optional "N bought" fragment. This catalog does not compute it. |
| Product page | May read `UX-PDP-Viewers` using the product id. Do not allocate viewers in the browser. |

Restock emails are not Social Proof toasts. Sending email does not by itself write a feed row. The feed row is written when the request is created.

---

## 13. Failure, recovery, and concurrency

- **Duplicate subscribe:** return the existing pending request.
- **Email provider down on auto send:** mark `failed`, keep the row, allow Send now later. Do not mark `notified`.
- **Stock returns to zero before a scheduled send:** do not send; set `pending` and record that stock was gone.
- **Two operators send the same row:** the send is idempotent. The first success sets `notified`. The second sees that status and does not send again.
- **Price or stock edited while a shopper is on the page:** the next add, buy, or notify re-reads the server. Stale client stock cannot oversell.
- **Category rename during browse:** shoppers see the new name on the next load. Ids and slugs used in links remain valid if the slug is unchanged.
- **Delete product with pending requests:** cancel those requests. Do not email them.

---

## 14. Permissions

| Actor | Can |
|---|---|
| Shopper, including guest | Browse published catalog, open published products, subscribe to notify on an out-of-stock unit |
| Catalog staff | Categories, products, stock, and the notify queue under Operations |
| System job | Automatic and scheduled notify sends |

Admin catalog routes do not appear in the public shop. Unpublished products 404 on the public route.

---

## 15. Migration

When the destination already has products:

- Map its name to `title`, its description fields to short and long description, its category or brand to a Category, and its active flag to `published`.
- If it has no variants, set `relationMode = simple` and map price and stock onto the product.
- If it has a variant array with per-variant price and stock, set `relationMode = variants` and map each entry to §6.3. A product with a single variant stays `variants`.
- Map existing back-in-stock rows onto §6.4. Rows that were only flagged manually without an email stay `pending` if still open, or `notified` if the old flag said the customer was already told. Do not re-email historical `notified` rows.
- Keep slugs that are already public.

Do not import vertical specification columns into core fields. Put them in `customAttributes` or leave them in the destination if a later vertical feature owns them.

---

## 16. Observability

Log catalog admin saves with product id and relation mode. Log each restock transition with the sellable unit id and how many notify requests were pending. Log each send attempt with request id, actor, and result. Do not log full email bodies.

---

## 17. Acceptance criteria

1. A published Simple product appears on the shop page and on its product URL. An unpublished product appears in admin only.
2. Search `search` is AND across the fields in §5.1. Category is a path (or the destination's agreed equivalent). Sort supports featured, price both ways, and name. In-stock hides units with stock `≤ 0`.
3. Variant cards show a single price or "From {min}". The product page selector changes image, price, and stock. An out-of-stock variant can be selected and offers Notify me.
4. Simple quantity breaks, when enabled, change the unit price by the best tier and refuse a tier the stock cannot cover.
5. Add to cart and Buy now are absent or inert when stock is `≤ 0`, and Notify me is present.
6. Two submits with the same email and sellable unit create one pending request.
7. A restock transition sends to each pending request once. Failed sends stay retryable. Notified requests are not sent again.
8. With stock `≤ 0`, Send now and Schedule send are disabled. With stock `> 0`, a multi-selection can send now or schedule. A schedule that comes due after stock is gone does not send.
9. Category delete is rejected while products remain. Product delete drops companion links and cancels pending notifies.
10. Switching Simple → Variants and the allowed Variants → Simple path follow §7.4, including notify retargeting.
11. FBT, when on, shows at most three companions and the statistic sentence in §5.5 when the percent is set.
12. With Social Proof absent, the product page does not read an allocator. With it present, creating a notify request is the real `stock_notify` event and the product page does not invent viewer numbers.
13. Core fields use the names in §6. No vertical attribute is required to publish beyond title, category, long description, price, and stock (or one valid variant).

---

## 18. Requirement coverage

| ID | Requirement | Class | Checked by |
|---|---|---|---|
| REQ-001 | Per-product `simple` or `variants`, mixed catalogues allowed | CORE | §7, §17.3, §17.10 |
| REQ-002 | Shop search, sort, category, in-stock, cards, empty states | CORE | §8.1, §17.1, §17.2 |
| REQ-003 | Category create, rename, delete-blocked | CORE | §10.1, §17.9 |
| REQ-004 | Products & Stock under Operations | CORE | §10 |
| REQ-005 | Notify me on out-of-stock sellable units | CORE | §8.3, §17.5, §17.6 |
| REQ-006 | Automatic customer email on restock | CORE | §5.4, §17.7 |
| REQ-007 | Admin Send now and Schedule disabled until stock `> 0`; multi-select | CORE | §10.4, §17.8 |
| REQ-008 | Scheduled send rechecks stock | CORE | §5.4, §17.8 |
| REQ-009 | Universal field names | CORE | §6, §17.13 |
| REQ-010 | FBT statistic sentence when the module is on | OPTIONAL | §5.5, §17.11 |
| REQ-011 | Quantity breaks on Simple products only | OPTIONAL | §5.2, §17.4 |
| REQ-012 | Variant price, stock, and image | CORE when mode is variants | §6.3, §17.3 |
| REQ-013 | SEO index rules | REFERENCE DEFAULT | §8.6 |
| REQ-014 | Cart handoff contract only | CORE boundary | §8.4 |
| REQ-015 | Bundles out of scope | Non-goal | §2 |
| REQ-016 | Vertical facts in custom attributes | CORE | §6.2, §15 |
| REQ-017 | Agent asks relation modes and UX | CORE process | §4 |
| REQ-018 | Staff alert on new request | REFERENCE DEFAULT | §5.4 |
| REQ-019 | Idempotent subscribe and send | CORE | §3, §13 |
| REQ-020 | Variant-level notify isolation | CORE | §7.3, §17.7 |
| REQ-021 | Low-stock copy | REFERENCE DEFAULT | §5.1, §8.2 |
| REQ-022 | Social Proof consumed, not redefined | Conditional | §12, §17.12 |
| REQ-023 | Purchase count stored, not incremented here | CORE | §6.2, §12 |
| REQ-024 | Mode switch confirm and notify retarget | CORE | §7.4, §17.10 |

Coverage: 24/24 mapped.

---

## 19. Quality notes

- Dependency links to check: this feature's `requires` is empty; Social Proof's conditional catalogue need is named in §1 and in [FEATURE_DEPENDENCIES.md](FEATURE_DEPENDENCIES.md); no hard edge is drawn.
- Unresolved product choices are the questions in §4, not silent defaults inside algorithms.
- Library alignment: inspected `social-proof-popups` and `loyalty-commerce`. Loyalty is not a consumer.

---

## 20. Handoff

1. Audit the destination and answer §4 with the owner.
2. Implement core catalog, categories, product page, Operations admin, and notify (auto plus manual) before any optional module.
3. If Social Proof is already implemented, connect §12 only.
4. Run §17 against the destination and report which checks actually ran.
