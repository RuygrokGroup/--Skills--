# Sections & Pattern Library

Default below-hero structure is **Set B Part 3** in [product-page-default.md](product-page-default.md), under [anti-ai-tells-contract.md](anti-ai-tells-contract.md). Trade archetypes change the subject and proof inventory -- not the section order.

---

## 1. Screen-by-Screen Planning Rules

Write a crisp screen plan before coding: `(1)` trade archetype & cutout subject, `(2)` palette/type (non-`briefOnly` unless brief asks), `(3)` Part 2 hero + Part 3 section checklist.

### Universal Structural Invariants
- **Container & Grid:** Symmetric inner container (`1280px` max inside `80px` gutters at `1440px`; `1200px` on places; `342px` on `390px` mobile), `24px` column gaps (`12px` mobile), strict 12-column grid.
- **Continuous background:** one continuous page ground with **no seams or divider bands** between sections; desktop gaps **140-200px**.
- **Two text colours only:** `--ink` + one muted tone; no eyebrows; no 3-column icon grids; no bordered stat cards; no coloured left borders; no fade-up on every section.
- **Every section shows the real subject:** Product cutout, photo, official logos, or live UI -- not architecture/node diagrams unless the brief asks; not decorative ASCII/terminal art.
- **One idea & identical primary CTA:** One primary solid button label reads word-for-word identically in the hero dock, conversion strip, and mobile bar when present (`copy-rules.md`). No arrow characters (-> -> >) in buttons/links unless the brief asks.
- **Brief-only proof & real anchors:** Omit proof when absent; never invent statistics; footnote measured specs with test conditions (Part 3 tip 4).

---

## 2. Default Below-Hero Flow (Part 3 -- every trade)

Build **in this order**:

1. **Thesis band** -- one sentence, `40-56px`, about **70% empty**. Then **55/45 sticky dissection**: product pinned on one side, three short chapters scrolling past, each lighting its part with a **1px line**.
2. **Full-bleed macro** -- edge-to-edge material/close-up of the subject with a **single small corner caption**. No headline, no rounded box.
3. **Asymmetric metric splits** -- **7/5 and 4/8** only; each pairs a real close-up photo with **one verifiable metric**. Never stack heading, text, and photo centred. Never a row of three icon cards.
4. **Swiss hairline specs table** -- horizontal `1px` rules only; mono labels left; real specs right; **footnote every measured number** with test conditions. **No stat cards.**
5. **Oversized pull-quote** -- `44-52px`, opening mark hung in the margin, one muted attribution line. **No box, no left bar, no stars.**
6. **Conversion strip + wordmark** -- price, finish choice, one plain solid button; then edge-to-edge oversized wordmark. **No link columns, no newsletter box.**

Navigation stays a fixed opaque header (`system.md`). Do not default to `footer-columns` link directories.

---

## 3. Trade Subject Notes (same Part 3 order)

| Trade | Sticky / macro / metrics subject |
|---|---|
| Software / SaaS | UI panes and authentic fragments; metrics from brief (latency, seats, price) |
| Gaming | World/character art; platforms and modes from brief |
| Hardware / physical product | Materials, finishes, measured specs with footnotes |
| Service | Craft/rooms/outcomes; fees and turnaround from brief |
| Place | Venue materials and visit facts; hours/prices from brief; still no WebGL/glow defaults |

---

## 4. Retired defaults (do not use unless brief asks)

These older recipes are **not** the default path:

- `steps` as `1 -> 2 -> 3` / `01 / 02 / 03` numbered feature cards
- `features-2x2` / `bento` / `pricing-three` as bordered every-card chrome
- `customer-proof-row` three equal icon/outcome cards
- Architecture / hub / node diagram sections
- `dark-band` / `brand-band` seams that break the continuous background
- `arrow` button family, eyebrow pills, badge pills above headlines
- Pulsing green live status dots; fade-up-on-scroll section reveals

When a brief needs pricing tiers or FAQ, render them as ruled Swiss rows or open `<h3>`+`<p>` pairs inside the Part 3 flow -- not as bordered 3-up icon cards.

---

## 5. Place-Specific Hard Bans (still apply)

On place pages, still forbid WebGL, shaders, glassmorphism **except the Part 2 hero dock**, artificial grain/halftone/dither on photos, invented quotes, text-over-photo scrims, and translucent navbars -- unless the brief explicitly asks.
