# Feature dependencies

**Purpose:** Inventory of feature specifications in this library and the hard prerequisite edges between them.  
**Update policy:** When a spec is added, renamed, or its `requires` / `conditional_requires` / `provides` metadata changes, update this registry and the graph in the same change. Do not draw optional or conditional links as hard arrows.  
**Last reviewed:** 2026-10-12  
**Inspection:** Complete for the library root. Two product specifications were present. The Universal Feature Architect skill under `.cursor/skills/` is not a product feature and is omitted.

## Registry

| ID | Title | Path | Status | Provides | Hard predecessors | Conditional predecessors |
|---|---|---|---|---|---|---|
| `social-proof-popups` | Social Proof Popups | [Social-Proof Popups.md](Social-Proof%20Popups.md) | draft | `live-presence-signals`, `social-proof-activity-feed`, `viewer-allocation`, `social-proof-toast-surface` | None | Catalogue with stock, only for product allocation and order / stock-notify rows. Domain create-hooks, only for real feed rows of those types |
| `tiered-loyalty-program` | Universal Tiered Loyalty & Rewards Program | [Tiered-Loyalty Program.md](Tiered-Loyalty%20Program.md) | blueprint (no `feature_id` or lifecycle enum in the source file; id assigned here for the map only) | Spendable reward points, rolling-window loyalty points, tier evaluation, retention and promotion rules (see that document) | None recorded | None recorded |

`tiered-loyalty-program` was not given new metadata inside its own file. The id exists so this map has a stable node.

## Graph

`A --> B` means A must be done before B. These two features have no hard edge.

```mermaid
flowchart LR
  socialProofPopups[Social Proof Popups]
  tieredLoyalty[Tiered Loyalty Program]
```

## Adjacency

| Feature | Must follow | Then unblocks |
|---|---|---|
| `social-proof-popups` | — | — |
| `tiered-loyalty-program` | — | — |

## Notes

- Both features are standalone. No cycle.
- Conditional catalogue and domain-event needs for social proof are not drawn as arrows because those capabilities are not separate library specs.
- Loyalty mentions optional popups, marketing consent, and a warning against misleading urgency. That does not make it a consumer of `social-proof-popups`, and social proof does not grant or spend loyalty points.
- Unconfirmed edges: none proposed.
