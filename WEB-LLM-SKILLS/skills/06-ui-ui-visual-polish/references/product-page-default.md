<!-- Mirror of 06-ui-brand-website-craft/references/product-page-default.md. Keep in sync with that skill. -->

# Default Product-Page Structure (Set B Part 2 + Part 3)

**Default for every marketing / brand / conversion page** (software, SaaS, gaming, hardware, physical product, service, place). Adapt the *subject* to the trade; do not substitute alternate hero or section recipes as the default path.

Pair with [anti-ai-tells-contract.md](anti-ai-tells-contract.md). Clean is not premium.

---

## Trade subject notes (what "product" means)

| Trade | Hero cutout / subject | Specs / metrics source |
|---|---|---|
| Software / SaaS / fintech / AI | True-size product UI window or UI fragment cutout (not architecture diagrams unless brief asks) | Real product specs, latency, seats, pricing from brief |
| Gaming | Title key-art / character / world subject as cutout | Platforms, modes, launch facts from brief |
| Tech hardware / physical product | Hardware or goods cutout on flat ground | Measured specs with test-condition footnotes |
| Service | Craft / room / outcome subject photo as cutout | Fees, turnaround, coverage from brief |
| Place | Venue / counter / shopfront subject (still prefer Part 2 layering; if photo-led place brief forbids overlays, keep type behind a clean cutout region without text-on-photo scrims) | Hours, address, prices from brief |

---

## Part 2: build the hero in these 6 steps, in order

1. Set the product name in one bold typeface, scaled edge to edge (about 92% of the viewport width).
2. Float a cutout of the product dead centre over the headline: type behind, product in front.
3. Use one directional key light and a grounded contact shadow under the product. No glows.
4. Pin real specs to the corners on a 12-column grid and keep about 60% of the hero empty.
5. Put every control in one small frosted-glass dock (swatches, price, one button). Nothing else.
6. Save motion for one moment: a slow float and one light sweep on the product. Nothing else animates.

### Z-axis layering for step 2

```css
.hero-title {
  font-size: clamp(6rem, 18vw, 12rem);
  z-index: 1;
}
.hero-cutout {
  position: relative;
  z-index: 2; /* overlaps headline */
}
```

**Frosted-glass exception:** The Part 2 control dock is the only frosted-glass surface allowed by default. Elsewhere glass / frosted chrome stays banned unless the brief explicitly asks.

---

## Part 3: build every section below the hero, in this order, with these 6 tips

Keep one continuous background with no seams or divider bands between sections, a strict 12-column grid, 140 to 200px between sections on desktop, and only two text colours (ink and one muted tone). No eyebrows above headings, no 3-column icon grids, no bordered stat cards, no coloured left borders, no fade-up on every section.

1. Below the hero, open with a one-sentence thesis band (40 to 56px, about 70% empty). Then a 55/45 sticky dissection: the product pinned on one side, three short chapters scrolling past, each lighting its part with a 1px line.
2. Use one full-bleed, edge-to-edge macro of the product's material with a single small corner caption. No headline, no rounded box.
3. Never stack heading, text and photo centred. Use asymmetric 7/5 and 4/8 splits that pair a real close-up photo with one verifiable metric each.
4. Put the specs in a Swiss hairline table: horizontal 1px rules only, mono labels left, real specs right, and footnote every measured number with its test conditions. No stat cards.
5. Set one review as an oversized pull-quote (44 to 52px) with the opening mark hung in the margin and one muted attribution line. No box, no left bar, no stars.
6. End on a conversion strip (price, finish choice, one plain solid button) above an edge-to-edge oversized wordmark. No link columns, no newsletter box.

---

## Empty-space budgets (override older fill targets)

| Region | Default empty budget |
|---|---|
| Hero (Part 2) | About 60% empty |
| Thesis band (Part 3 tip 1) | About 70% empty |
| Section gaps (desktop) | 140-200px between sections |

Do **not** apply older `>= 55%` section-fill rules when they fight these budgets.

---

## Pre-ship

Before finish: check the page against all 20 Set A rules, all 20 Set B Part 1 signs, all 6 Part 2 steps, and the rest-of-page Part 3 tips; fix anything that slipped in ([anti-ai-tells-contract.md](anti-ai-tells-contract.md)).
