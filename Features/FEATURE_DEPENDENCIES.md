# Feature dependencies

**Purpose:** Inventory of feature specifications in this library and the hard prerequisite edges between them.  
**Update policy:** When a spec is added, renamed, or its `requires` / `conditional_requires` / `provides` metadata changes, update this registry and the graph in the same change. Do not draw optional or conditional links as hard arrows.  
**Last reviewed:** 2026-10-13  
**Inspection:** Complete for the library root. Three product specifications were present. The Universal Feature Architect skill under `.cursor/skills/` is not a product feature and is omitted.

## Registry

| ID | Title | Path | Status | Provides | Hard predecessors | Conditional predecessors |
|---|---|---|---|---|---|---|
| `product-catalog` | Product Catalog, Categories & Product Pages | [Product-Catalog.md](Product-Catalog.md) | draft | `catalogue-with-stock`, `product-categories`, `product-detail-surface`, `stock-notify-subscriptions`, `purchase-count`, `sellable-unit-identity` | None | Outbound email, only to deliver restock messages. `social-proof-popups`, only for PDP viewer and bought fragments and for writing real `stock_notify` feed rows |
| `social-proof-popups` | Social Proof Popups | [Social-Proof Popups.md](Social-Proof%20Popups.md) | draft | `live-presence-signals`, `social-proof-activity-feed`, `viewer-allocation`, `social-proof-toast-surface` | None | Catalogue with stock, only for product allocation and order / stock-notify rows. Domain create-hooks, only for real feed rows of those types. `product-catalog` is the library feature that satisfies the catalogue and stock-notify parts of those conditions when it is present |
| `loyalty-commerce` | Loyalty Commerce | [Loyalty Commerce.md](Loyalty%20Commerce.md) | draft | `spendable-reward-points`, `rolling-loyalty-points`, `tier-evaluation`, `shared-price-reward-catalogue`, `cart-session`, `checkout-draft`, `payment-processor-adapter`, `order-result-receipt`, `post-purchase-loyalty-panel`, `order-addon-window`, `tier-agnostic-spend-unlock` | None | `product-catalog` (`sellable-unit-identity`, `catalogue-with-stock`), only when paid or reward lines are taken from that catalogue and stock is allocated. Outbound customer notification, only when order, payment-failure, stock-conflict, or loyalty emails are sent |

## Graph

`A --> B` means A must be done before B. There is no hard edge between these features.

```mermaid
flowchart LR
  productCatalog[product-catalog]
  socialProofPopups[social-proof-popups]
  loyaltyCommerce[loyalty-commerce]
```

## Adjacency

| Feature | Must follow | Then unblocks |
|---|---|---|
| `product-catalog` | — | — |
| `social-proof-popups` | — | — |
| `loyalty-commerce` | — | — |

## Notes

- All three features are standalone. No hard edge and no cycle.
- Conditional link, not drawn above: when `product-catalog` is present it satisfies `social-proof-popups`' catalogue-with-stock and stock-notify conditions. Social Proof does not require the catalog feature. The catalog does not require Social Proof. See the library-link sentence in [Social-Proof Popups.md](Social-Proof%20Popups.md).
- Conditional link, not drawn above: `loyalty-commerce` uses `product-catalog` only when paid or reward lines come from that catalogue and stock is allocated. Loyalty still functions without it when the destination already has sellable units. Loyalty does not require `social-proof-popups`. Social proof does not grant or spend loyalty points.
- `loyalty-commerce` was formerly `tiered-loyalty-program` / `Tiered-Loyalty Program.md` (later briefly `Loyalty Program - Payment Cycle.md`). The current path is [Loyalty Commerce.md](Loyalty%20Commerce.md).
- Unconfirmed edges: none proposed.
