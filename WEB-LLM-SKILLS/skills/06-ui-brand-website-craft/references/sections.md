# Sections & Pattern Library

Build each page from its trade archetype plan (`SKILL.md` sections 1-3, `layout-v4.md` heights/grid edges, `effects-usage.md` visual limits). Read only the archetype and section recipes needed for the current page plan.

---

## 1. Screen-by-Screen Planning Rules

Write a crisp screen plan before coding: `(1)` trade archetype & site kind, `(2)` palette/type & structural stack, `(3)` one line per section (`pattern`, `single idea`, `visual subject`, `1` or `2` screens, and the single optional tech effect).

### Universal Structural Invariants
- **Container & Grid:** Symmetric inner container (`1280px` max inside `80px` gutters at `1440px`; `1200px` at `x = 120..1320` on places; `342px` on `390px` mobile), `24px` column gaps (`12px` mobile), `h1: 72px`, `h2: 48px`, `120px` top padding (`96px` mobile).
- **Every section shows the real subject:** Photo, portrait, official logos, live UI, diagram card, or (tech only) the single subtle effect. Picture-less sections allowed only once each for pricing, open FAQ, spec table, booking form, or typographic statement (never two adjacent).
- **Whole-object cap:** Main product/game art/two-pane showcase leads the hero + max 2 additional sections; remaining sections use distinct evidence (fragments, diagrams, parts, context scenes). Re-crops/mirrors count toward the cap.
- **Consistent splits & card depth:** Keep one split ratio (`text` left, `visual` right, `align-items: start`; mobile stacks text first). Cards max two boxes deep (`card -> panel -> UI fragment`, `cards.md`).
- **One idea & identical primary CTA:** One `<h2>` per section; primary CTA reads word-for-word identically in nav, hero, closing CTA, and mobile bottom bar (`copy-rules.md`).
- **Merge short blocks & prevent adjacent repeats:** Blocks `< 495px` (`464px` mobile)--short quotes, logo rows, stat rows, tiny FAQs--merge into the preceding section bottom (`64-96px` gap, no extra `<h2>`). Never repeat the same card layout (`2x2`, `bento`, `3-col`, `split-card`) consecutively, and alternate dense visual sections with calmer typographic/list bands.
- **Brief-only proof & real anchors:** Omit proof when absent; point links strictly to `#section-id`, `#booking`/`#order`/`#visit`, or `mailto:hello@brand.example` (never `href="#"`).
- **Client-supplied asset slots:** When the brief names un-delivered media, render properly sized `16:9` / `split` slots filled with vetted stand-ins (`photos.md`) + `<!-- CLIENT FILE ... -->` comment, and list in the handoff report.

---

## 2. Structural Layout Selection (Vary Across Builds)

Select a cohesive non-templated stack matching the trade and asset inventory:
- **Navigation (`system.md`, fixed opaque `72px` desktop / `56px` mobile, `1px` bottom hairline):** `nav-mega` (grouped columns + 1 featured release card), `nav-cards` (3 visual offer cards), `nav-centre` (4-5 centered links), `nav-split` (`3-4` left links, centered `28px` lockup, right CTA for places). Dark bar on dark tech only.
- **Close (`footer.closing` row 1):** `close-type` (`<= 8` word `<h2>` + oversized CTA), `close-photo` (copy + CTA + unused photo), `close-word` (heading + CTA + `<= 12vw` brand wordmark).
- **Footer (`footer.closing` row 2):** `footer-columns`, `footer-dark` (never directly after another dark section), `footer-statement` (tech lit neutral slab), `footer-visit` (`address + transit + <dl> hours` for places/services).
- **Rhythm & Buttons:** `dark-band`, `media-band` (never on places), `surface-pairs`, `space`, `brand-band` (flat brand color in back half for product/place). Commit to one button style (`solid`, `pill`, `tonal`, `arrow`, or `block`) and official SVG or minimal geometric mark (`arc`, `ring`, `stack`, `dots`, `petal`, `leaf`, monogram).

---

## 3. Archetype Blueprints

1. **Software (SaaS, AI, Devtools, Fintech):** Nav -> Hero (`split`/`centred`/`collage`) -> [Docked `logo-row` <= 6 official SVGs] -> **Two-pane application showcase** (whole product once in section 2/3: `5fr/7fr` list + active workspace, `9+` rows / `24+` lines, `64px` bottom fade; stacks at `768px`, workspace-only at `390px`) -> `2-3` distinct feature bands (`features-2x2`, `bento`, `split-text-left`, `tabs-tour`, `chapter`, `steps`) -> [`integrations-grid` (`4` UI previews or `hub`/`fanin` diagram; `8` `72px` icons/row if `9+` tools)] -> [Brief `quote-stat` / `customer-proof-row`] -> [`pricing-three` / `pricing-two` / `comparison-table`] -> `faq` (open `<h3>`+`<p>`, zero accordions) -> Close + Footer (`nav-mega|nav-cards|nav-centre` | `footer-dark|footer-statement|footer-columns` | `close-type|close-word`). *Avoid stock laptop photos, 3D hardware props, or disconnected widgets without a full showcase.*
2. **Gaming (`site-kind: gaming`):** Nav -> Hero (name + genre `<= 40` chars, brief launch status) -> [Trailer video slot] -> `1-2` full-bleed Game World bands -> `3-5` open Gameplay Verb cards (*Sail, Salvage, Rebuild*) -> [Matchmaking/saves diagram] -> Platforms & Editions (official Steam/PS/Epic SVGs + clean text Xbox/Nintendo + `from` prices) -> [Brief press/quote] -> [FAQ] -> Close (`Add to Steam wishlist`) + Footer. *If art is un-supplied, use type-led hero over vetted setting landscape + annotated stand-in strip (`3-5` `16:9` frames).*
3. **Product (Consumer Goods & Hardware):** Nav -> Hero (`80-100%` stage product presence) -> `product-statement` (`2:1` cutout + 3 brief specs) or `line-up` (`3-4` models with `from` prices) -> `2-3` varied feature/material bands (`bleed`, `pair`, `trio`, `strip`, `tall-small`, `split-text-left`; interactive colorway swatches swap adjacent photo) -> Technical Specs (`rows`/`comparison-table`) -> Brief Proof -> [`visit-map`] -> [FAQ `<= 5`] -> Close + Footer. *Max 3 whole-product sections; tech hardware allows 1 subtle effect; 3D renders only if brief requests 3D.*
4. **Service (Clinics, Firms, Studios, Trades):** Nav -> Hero -> `services-list` (`<= 8` ruled rows with `from` price beside `4:5`/`4:3` photo, or `peek-list` when every row has a distinct photo) -> Selected Work (`photo-pair` / `trio`) -> `steps` -> `people-row` (`<= 8` real brief portraits) -> Brief quote -> [Pricing rows] -> [FAQ] -> `booking-form` + `visit-map` -> Close + Footer. *Flat grounds, zero shaders or SaaS dashboards.*

---

## 4. Place Archetype (Hospitality, Retail & Local Venues)

Applies to any physical-door venue (cafes, bakeries, restaurants, guesthouses, hotels, bookshops, florists, bike shops, studios).
- **Strictly Forbidden on Place Pages:** WebGL, shaders, CSS gradients, grain, glassmorphism, textures, autonomous loops, counters, UI fragments, diagrams, SaaS pricing/feature cards, tabs, accordions, logo walls, timelines, fact strips, maps without a real street, invented quotes, text over photos, rounded/filtered photos, translucent navbars, dark sections (beyond 1 flat `brand-band`).
- **Length & Photo Tiers:**
  - *Full (`12-20` photos, max 6 screens):* Hero -> Visit (`#visit`, screen 2) -> Offer -> Place atmosphere -> [Orders/Booking] -> Close/Footer.
  - *Compact (`8-12` photos, `4-5` screens):* Hero -> Visit -> Offer -> [Place] -> Close/Footer.
  - *Short (`< 8` photos, 3 screens `<= 2,700px` at `1440px`):* Hero (`100svh`) -> Combined open-typography Offer (`<= 24`-char names) + 3-col Visit beside 1 optional photo (`100svh`) -> Close/Footer (`100svh`). *(Add 4th screen only if zero photos exist, using flat `brand-band` typographic hero + brief-quote band.)*
- **Compositions (`1200px` container, `24px` gap, square corners, zero captions):** `bleed` (`1440x560` once), `pair` (two `588px`), `trio` (`5-col` `4:5` + `4-col` `1:1` + `3-col` `4:3`), `strip` (four `282x282` or six `180x180` detail shots), `tall-small` (`6-col` `4:5` left + copy + `3-col` `1:1` bottom-right). Offer and Place must use different compositions.
- **Visit (`#visit`, screen 2):** `6+6` split: `--surface` panel (`48px` padding) beside `1:1`/`4:3` shopfront photo (or static OSM map if brief gives street). Include live status *only* with real brief hours + timezone; link address (`20/30px`) to OSM search, weekly `<dl>` with `tabular-nums`, max 2 `44px` practical rows.
- **Place Sub-Specs & Trade Order:**
  - *Menus:* Live ruled rows (`>= 16/24px`, `tabular-nums`), never PDFs/tabs. *Rooms:* `4:3` window-lit photos, `3-4` cols, `from` price, `"Book this room"`. *Goods:* 4 `span-3` square/4:5 flat cards (name + price inside padding).
  - *One typographic moment:* Either `address` (`clamp(48px,7vw,104px)` in Visit) OR `name` (`<= 12vw` wordmark in footer).
  - *Palette & Type:* Light, low-saturation palette from `library/palettes.json`; serif display + sans for hospitality/bakeries, crisp sans for shops/trades (`library/type.json`). Hover only (`1.03` photo zoom, `2px` card lift, `3px` arrow nudge, zero duplicate `"Get directions"` buttons).

---

## 5. Core Section Implementation Recipes

- **`features-2x2` / `bento`:** `features-2x2` uses four equal `span-6` cards (verb+object title, `<= 2` lines, `~336px` cropped realistic UI or trade photos; max 1 card looping on tech with WCAG pause button). `bento` pairs one `span-8` flagship card + four `span-4` cards (`2x2` at `1024px`). Keep readable minimum UI widths (`>= 304-324px`).
- **`split-text-left` / `tabs-tour` / `chapter` / `steps`:** `split-text-left` pairs `span-5` text + `span-6` `5:4` visual. `tabs-tour` (software only) uses accessible `role="tablist"` (`3-6` verb+object tabs, `240ms` transform indicator) + fixed-height panel so switching never causes CLS. `chapter` (`2` screens) pairs header row + `16:7` showcase + 4 `span-3` sub-features. `steps` renders 3 equal `span-4` sequential cards (`1 -> 2 -> 3`, zero arrows/offsets).
- **`quote-stat` / `customer-proof-row` / `timeline-rail` / `calendar-frame`:** `quote-stat` pairs `span-8` `28px` blockquote (`<= 40` words + real portrait) + `span-3` static stat. `customer-proof-row` shows 3 `span-4` brief customer outcome cards. `timeline-rail` shows 4 dated milestones on a `1px` rail (static `--accent` dot on newest). `calendar-frame` (tech scheduling only) keeps `>= 600px` frame height with accurate weekday alignment.
- **`pricing-three` / `pricing-two` / `comparison-table` / `faq`:** `pricing-three` uses 3 `span-4` cards (CSS subgrid alignment, middle `"Most popular"` with single `--accent` CTA; optional `role="tab"` billing toggle). `comparison-table` uses semantic `role="table"` (`48px` rows, `.sr-only` `"Included"`/`"Not included"`, stacks cleanly at `390px`). `faq` uses open `<h3>` + `<p>` pairs (`<= 60`-char questions, `< 50`-word answers, zero accordions).
- **`visit-map` / `booking-form`:** `visit-map` renders street+district address, `<dl>` hours, and static OSM SVG (only when street is in brief; zero iframes). `booking-form` pairs `<h2>` + reply SLA with `--surface` form (`<= 6` fields, `48px` height, `16px` mobile font, inline validation).
