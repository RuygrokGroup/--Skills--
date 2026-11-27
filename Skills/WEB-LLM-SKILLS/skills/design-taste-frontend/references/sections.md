# Sections

A page is built from its trade archetype's plan, choosing distinct section structures suited to the client's brief and assets. Every section pattern has a detailed recipe in `sections-library.md`. Trade classification and visual limits live in `SKILL.md` sections 1–3 and `effects-usage.md`; heights and grid edges live in `layout-v4.md`.

## 1. Plan in screens

Write a crisp screen-by-screen plan before building: line 1 the trade archetype & site kind, line 2 the chosen palette/typography & structural layout pairing, then one line per section: its pattern, its single idea, its visual subject, its desktop screen count (`1` or `2` screens from `layout-v4.md` section 2), and (on tech pages) which single section holds the subtle visual effect or interaction.

- **Every section shows the real subject:** a photograph, portrait, official tool logos, authentic live UI, a diagram card, or (tech only) the single subtle effect. A picture-less section is permitted only for pricing, an open FAQ, a spec table, a booking form, or a standalone typographic statement section—once each, and two picture-less sections are never adjacent (except the rare short place page with zero photos, section 4). Quotes require a real portrait or merge into the section above. Visuals command real presence: half a card tile or more, `50/50` in a split, or full-bleed background layer. The closing section carries its own visual (photo, oversized primary CTA, or full-width brand display word).
- **One object never carries the whole page.** Showing the main product/art whole (product cutout/photo, game key art, full two-pane application showcase) leads the hero and **at most two more sections**. All remaining visual sections use distinct visual evidence from the trade row below (no visual category more than twice). A re-crop, mirror, or recolor of the same product angle still counts as the whole object; an "in-use" photo counts as context only when the surrounding environment (bench, street, room) fills at least half the frame.
  | Trade Kind | Whole subject (hero + max 2) | Carries remaining sections |
  |---|---|---|
  | Software | Two-pane application showcase window | Focused UI fragments in cards, diagram cards, official tool icons, typographic statement, named quote with portrait, subtle effect |
  | Gaming | Game key art (or setting photograph under title) | Game world shots (in-engine or setting photos), crew/team captures, trailer video slot, 3–5 screenshot strip, typographic statement, official platform marks |
  | Tech hardware | Product whole (client photo or CAD render; 3D render only if brief asks for 3D) | Machine in use at bench/site, close-ups of parts, motion video slot, static diagram card, oversized spec figure, workshop/lab context photo |
  | Product | Product whole (photo; 3D render only if brief asks for 3D) | Product loaded/carried/at home, real users, part close-ups, static diagram card, statement figure, environment context photo |
- **Client-supplied asset slots read finished today:** when the brief states the client owns a trailer, key art, in-engine screenshots, CAD renders, or exploded views that aren't supplied yet, reserve properly sized slots (`sections-library.md`, Client Asset Slots) holding vetted stand-in photography of that exact world or equipment class (`photos.md`; 3D renders only when requested), annotated with a clear HTML comment naming the expected client file. Never leave grey placeholder boxes or "asset coming soon" copy on screen. Document every stand-in slot in the handoff report.
- **One idea per section:** one `<h2>`, at most one secondary action besides the primary CTA (pair only in the hero, or `Compare` beside `Buy`). Two-screen sections hold one cohesive list/form or two clear visual groups of the same subject—never two unrelated topics.
- **Consistent primary CTA wording:** the main action reads identically, word for word, across the nav, hero, closing CTA, and mobile bottom bar, and appears nowhere else as a filled button (if the main action on a place page is `Get directions`, keep it out of the desktop nav—use `Visit` link there).
- **Merge short blocks:** standalone quotes, logo strips, stat rows, or FAQs under `495px` (`464px` mobile) merge cleanly into the bottom of the preceding section (`64–96px` gap, no extra `<h2>` or background change). An open FAQ reaching `495px+` gets its own section.
- **Prevent repetition:** reuse any card layout (`2x2`, `bento`, `3-col`, `split-card`) at most twice per page, never on adjacent sections; alternate dense visual sections with a calmer typographic/list section (`quote`, `pricing`, `FAQ`) at least every two visual blocks, keeping the back third calm before closing.
- **Brief-only proof:** show only real named customers, verbatim quotes (with portrait), footnoted metrics, press lines, or ratings explicitly present in the brief. Omit proof entirely if none exists—never invent logos, quotes, or stat strips.
- **Two boxes deep max:** card + panel, or panel + UI fragment. Drop outer card borders when panels contain crisp UI boxes (`open card`) or run media panels flush to card edges.
- **Single-page real anchors:** nav links, CTAs, and footer links point cleanly to `#section-id` targets (brand mark to `#top`). Main CTA targets `#booking`, `#order`, `#visit`, or a `mailto:` on `.example` (`copy.md`) when no endpoint exists. Never point top-level links to `#contact` inside `<footer>`, never link to non-existent `/routes`, and never leave bare `href="#"`.
- **Responsive fidelity (`1024px`, `768px`, `390px`):** mobile preserves desktop palette grounds, photographs, and section sequence with text before visuals. Tablet (`768x1024`) ensures stacked content stays within 1 or 2 screens (`832px` per screen) and ends screen 1 cleanly on an intact visual or intentional bleed (`layout-v4.md`).

## 2. Structural Layout Selection

Choose a cohesive, non-templated combination of navigation, footer, closing CTA, section rhythm, button style, and minimal geometric mark tailored to the client's trade archetype and asset inventory (never copy the exact same layout stack across consecutive builds):

- **Navigation (`system.md`):**
  - `nav-mega` (grouped link columns + 1 featured preview card in dropdown)
  - `nav-cards` (2–4 product/offer visual cards in dropdown)
  - `nav-centre` (centered 4–5 nav links, logo left, CTA right)
  - `nav-split` (place/hospitality: 3–4 links left, centered brand lockup, CTA right)
  - Dark navigation bar allowed on dark tech sites only.
- **Footer (`footer.closing` row 2):** `footer-columns`, `footer-dark`, `footer-statement` (lit neutral slab, tech only), `footer-visit` (large address + transit + hours for places/local services).
- **Close (`footer.closing` row 1):** `close-type` (oversized primary button across container), `close-photo` (heading + CTA + unused photo down to links), `close-word` (heading + CTA + brand wordmark across container). Adapt automatically if photos are absent (`close-photo` falls back to `close-word` head row without big wordmark; `nav-cards` falls back to `nav-split` or `nav-centre`; `media-band` falls back to `space`).
- **Rhythm:** `dark-band` (one dark inverse section mid-to-late holding strongest visual), `media-band` (one full-bleed photo layer mid-page, never on places), `surface-pairs` (one `--surface` band spanning 1–2 sections), `space` (single `--bg` ground parted by whitespace), `brand-band` (one flat brand-colored section in the second half on product/place pages). Never separate sections with hairline borders.
- **Buttons:** commit to one consistent family site-wide: `solid`, `pill`, `tonal`, `arrow`, or `block`.
- **Mark:** client's official SVG logo, or a minimal geometric emblem (`arc`, `ring`, `stack`, `dots`, `petal`, `leaf`, or initial monogram) matching the footer lockup.

## 3. Archetype Blueprints

Optional parts in brackets; build in sequence so the visitor understands what it is, sees it working, sees brief proof, and acts. Tabs belong strictly to software (click-driven only).

**Software (SaaS, AI, developer tools, fintech).** Nav -> Hero -> [Docked customer logo row] -> **Two-pane application showcase** (product shown whole: list pane beside active open workspace across container in section 2 or 3; `sections-library.md`) -> 2–3 distinct feature layouts (`features-2x2`, `bento`, `split-text-left`, `tabs-tour`, `chapter`, `steps`) -> [Integrations hub/fan-in diagram card; 9+ tools grid only if listed in brief] -> [Brief quote+stat or customer proof cards; otherwise calm pricing/FAQ] -> [Pricing or comparison table] -> FAQ -> Closing Footer. Use live HTML/CSS UI fragments showing the product's actual workflow (`cards.md`), diagram cards for data flow, and official full-color brand icons. Effects obey `effects-usage.md`.
*Recommended pairs:* `nav-mega|nav-cards|nav-centre` · `footer-dark|footer-statement|footer-columns` · `close-type|close-word` · `dark-band|surface-pairs|space` · `solid|pill|tonal|arrow`.
*Avoid:* stock people at laptops, hardware 3D props replacing software UI, or pages showing only tiny disconnected widget cards without a full application showcase.

**Gaming (games & game studios; site kind `gaming`).** Nav -> Hero (names the game + genre) -> [Trailer video slot] -> Game World (1–2 full-bleed world sections) -> Gameplay Verbs (`3–5` open verb cards e.g. *Sail*, *Salvage*, *Rebuild* with captures) -> [Game system diagram card: matchmaking/saves] -> Platforms & Editions (official Steam, PlayStation, Epic Games icons; Xbox/Nintendo set in clean type; `from` pricing) -> [Brief press lines or quote] -> [FAQ] -> Closing Footer (`Add to Steam wishlist` / `Pre-order`).
- **Hero names the game:** `<h1>` gives game name + genre (`<= 40` chars on product stage, `<= 32` on photo hero) with brief launch date/status (`"Out 12 March on Steam"`, `"Coming to PC"`—never invent a date).
- **Art & world lead:** use client key art, trailer, and in-engine captures graded consistently. If art files are not supplied yet, lead with a **type-led hero over vetted setting photography** (`photos.md`: e.g. `"flooded coastal town at dusk"`, `"harbor at night"`), keeping 3–5 matching frames without readable signage for the world band, trailer poster slot, and screenshot strip (`sections-library.md`). A subtle tech effect may sit behind text in its own non-photo section; 3D renders only if brief requests 3D.
*Recommended pairs:* `nav-mega|nav-centre|nav-cards` · `footer-dark|footer-statement` · `close-word|close-type` · `dark-band|media-band|space` · `solid|pill|block`.
*Avoid:* unnamed game titles, abstract shaders standing in for key art, SaaS dashboards/widgets, or stock gamers at screens.

**Product (consumer goods & technical hardware).** Nav -> Hero -> Product range / line-up within first 3 sections -> 2–3 distinct feature sections (one benefit each, varied compositions) -> Technical specs (`rows` or `comparison-table`) -> Brief proof -> [Showroom visit/map] -> [FAQ, max 5] -> Closing Footer with newsletter. Show product whole in **at most 3 sections** (hero + 2); carry remaining sections via in-use scenes, part close-ups, people using it, static diagrams, or context photography. Prices use `"from"` format (`Price on request` or omitted if absent from brief—never monthly toggles on physical goods). Tech hardware (`site-kind: tech`) permits one subtle effect; standard consumer products stay flat; 3D renders appear only when the brief requests 3D.
- **Scale & variety rules (Figure / 1X standard):**
  1. **Large presence:** product fills `80–100%` of its hero/anchor stage cleanly on `--bg` (no mid-size gadget trapped inside grey rounded boxes on a grey page).
  2. **Max 3 whole shots, zero repeats:** never reuse the same angle mirrored or resized as a "new" visual.
  3. **Prove every headline visually:** a child-seat bike shows the seat + belts; a lamp claim shows light spread across a desk.
  4. **Varied compositions + 1 contrasting band:** alternate `bleed`, `pair`, `trio`, `strip`, `tall-small`, `split`, and final `order` section (max 1 `dark-band` or flat `brand-band`).
  5. **Interactive color swatches:** swatch selection in the order card swaps the adjacent product image/angle, and every offered colorway appears at least once down the page (or list missing colorways in the handoff shot list if using stand-in photos).
  6. **Zero duplicate specs:** highlight 3 selling metrics early; keep full technical rows once in Specs.
  7. **Crisp button/card hover:** linked product cards lift `2px` and zoom photos `1.03`.
- **No client photos yet:** source clean licensed stand-in photos of that exact product class (`photos.md`)—crop/exclude rival brand logos, avoid fake customer faces, match lighting grade, and list every stand-in on the handoff shot list.
*Recommended pairs:* `nav-cards|nav-split|nav-mega` · `footer-columns|footer-dark` · `close-photo|close-type|close-word` · `dark-band|brand-band` · `arrow|solid|block|pill`.
*Avoid:* unrelated gadgets, fake app UI screens, customer logo rows, tabs, or grey-box thumbnails.

**Service (clinics, firms, agencies, studios, trades).** Nav -> Hero -> Services list (1 line + `from` price if in brief, or interactive hover/focus image list when each service has its own photo) -> Selected Work (`3–6` project photos or pairs) -> Process steps -> Team portraits (real brief staff only) -> Brief quote -> [Fixed pricing / rows] -> [FAQ] -> Booking form + address -> Closing Footer.
*Recommended pairs:* `nav-mega|nav-split|nav-centre` · `footer-visit|footer-dark|footer-columns` · `close-type|close-photo` · `surface-pairs|dark-band|space` · `solid|tonal|block|arrow`.
*Avoid:* fake software dashboards, stock handshakes, invented client logos, or tabs.

## 4. Place (Hospitality, Retail & Local Venues)

Cafés, bars, bakeries, restaurants, guesthouses, small hotels, bookshops, florists, bike shops, and local studios (if customers visit a physical door, it is a `place`, even with an online shop section). Driven by real still photography, crisp typography, and flat surfaces (`--bg`, `--surface`, hairlines, single `2px`-radius button look). Study benchmarks: *Daunt Books, Prufrock, Bourke Street Bakery, Gail's, Tartine, Bonanza* (never copy directly).

**Strictly forbidden on place pages:** WebGL, canvas effects, CSS gradients, grain, glassmorphism, textures, autonomous loops, counters, UI fragments, diagrams, SaaS feature/pricing cards, tabs, accordions, switches, logo walls, timelines, fact strips, maps for ungiven streets, invented quotes/reviews, text over photographs, rounded/filtered photos, translucent navbars, outline/rotated display type, or dark sections (other than the single flat brand band).

### Plan length & photo count

Navigation does not count as a screen; `<footer class="closing">` counts as 1; a 2-screen section counts as 2.

- **Full page (`12–20` photos, max 6 screens):** Hero -> Visit (screen 2) -> Offer (menu/rooms/goods) -> Place/atmosphere -> [Orders/Booking before footer] -> Closing Footer. (If exceeding 6 screens, omit Place atmosphere rather than Booking.)
- **Compact page (`8–12` photos, `4–5` screens):** Hero -> Visit -> Offer -> [Place] -> Closing Footer.
- **Short page (`< 8` usable photos, 3 screens / `<= 2,700px` at `1440px`):** Hero -> Combined Visit & Offer -> Closing Footer (details below).
- **No client photos yet (draft path):** curate authentic stand-in photography (`photos.md`) so the page reaches `8+` frames where suitable. Remote guesthouses/lodges naming a region (*Westfjords, Lofoten, Lake District*) lead the hero with landscape photography of that region; fall back to a flat brand-colored typographic `statement` hero only when zero high-res relevant photos exist. Document all stand-in frames in the handoff report.
- **Photo budget per section (all distinct):** Hero `1`; Visit `1` (`0` if rendering static OSM map); Menu/Prices `1`; Rooms `2–6`; Goods `4`; Place `1–4`; Orders `2–3` or Booking `1`; Close `1`.

### Structural variety without effects

A place page feels bespoke through photography cadence, varied multi-photo compositions, and one bold typographic moment—never repetitive single-photo splits (`<= 1` single-photo split outside Visit):

- **Five photo compositions (`1200px` container, `24px` gap; 3-col `282px`, 4-col `384px`, 5-col `486px`, 6-col `588px`, square corners, consistent grade, zero captions/text on photos):**

  | Composition | Desktop (`1440px`) | Mobile (`390px`) |
  |---|---|---|
  | `bleed` | Header row inside container, then 1 full-bleed `1440x560px` photo across viewport (once per page, never immediately after hero) | `390x488px` (`4:5` crop) |
  | `pair` | Two equal `6-col` (`588px`) photos sharing one aspect ratio (`4:3` or `4:5` in 2-screen section), top-aligned under header row | Stacked `342px` wide, `24px` gap |
  | `trio` | Asymmetric offset trio: `5-col` (`4:5`, `486x607`), `4-col` (`1:1`, `384x384`), `3-col` (`4:3`, `282x212`), top-aligned across one subject family | First `342px` wide, next two side-by-side at `165px` |
  | `strip` | Detail strip: four `1:1` (`282x282`) or six `2-col` (`180x180`) close-up craft shots (hands, tools, ingredients) beneath copy/groups | Two-up `165px` (max 4) |
  | `tall-small` | Tall `4:5` photo (`6-col`, `588x735`) on left; right `5-col` stacks `<h2>`, copy, link at top + `1:1` photo (`3-col`, `282x282`) bottom-aligned with tall photo | Copy, tall `342px`, small `165px` |

- **Choose distinct compositions:** Offer uses `pair`, `strip`, or `tall-small`; Place uses `bleed`, `trio`, `strip`, `pair`, `wall`, or `story` (never matching the Offer's layout).
- **One typographic moment (choose `address` OR `name`):**
  - *Address moment:* sets street + district large (`clamp(48px, 7vw, 104px)/1.02`, tracking `-0.03em`) on 1–2 lines below `"Find us"` `<h2>` in Visit, linking to OpenStreetMap search.
  - *Name moment:* sets brand wordmark wide across container in closing section (`close-word`). Keep footers capped at `<= 12vw` (`~170px` at `1440px`) and never repeat the giant wordmark twice.
- **Visible hover affordances:** every linked photo zooms `1.03` inside its square frame while its card lifts `2px`, header row links nudge arrows `3px`, nav links draw crisp `1px` underlines (`motion.md`). Include at least one linked element in every post-hero section.
- **Never duplicate `Get directions`:** if `Get directions` is the hero CTA, omit it as a button in Visit (use `"Visit"` nav link to `#visit` and keep footer address as a text link) so at most hero + mobile bar show the action.
- **Readable lists:** menus, room specs, and hours stay `>= 16/24px` (`--muted` for descriptions, never tiny `14px` text; `13px` strictly for group labels).
- **Single footer credits link:** one concise footer line (`"Photographs via Unsplash and Wikimedia Commons"` + map credit if applicable) linking/toggling `<details>` credits (`copy.md`).

### Place section specifications (`1200px` container, `x = 120..1320`)

- **Hero:** place hero (`layout-v4.md` section 3). What + where (`<= 40` chars), sub-line (`<= 80` chars with today's hours), one primary CTA button.
- **Visit (always screen 2, `#visit`):** `6+6` split with `--surface` panel (`48px` padding, strictly `6` columns wide—never `80%+` wide!) beside a `1:1` or `4:3` straight-on shopfront/interior photo (or static OpenStreetMap SVG map if brief gives a street). Panel opens with `<h2>` (`"Visit"`) and right-aligned live status only when real brief hours + timezone are supplied (never show live status for assumed hours). Below (`16px` gap): 2 sub-columns (`24px` gap) showing `20/30px` address (linked to OSM search if street/district given), `tel:` link (only if brief provides phone), secondary button (`"Get directions"` / `"See the area"` if primary CTA differs, `"Call"` only if phone given), and weekly `<dl class="hours">` aligned with `tabular-nums`. Below both: max 2 compact `44px` practical rows (step-free access, delivery cutoff, check-in/out, repair turnaround, or `"By appointment"`). Mobile (`390px`): panel first (`24px` padding), then photo (`342px` wide).
- **The Offer:** header row (`<h2>` `<= 40` chars left; concise `16px` line + action link right; `56px` margin below).
  - *Menu / Prices:* `strip` (3 equal groups on `span-4` above detail photos) or `pair`/`tall-small` (2 equal-row-count groups on `span-3` beside right `span-6` photos). Group label `13px` weight `500` (`12px` air below, no underline rule), then `1px` bottom-ruled rows (`44px`, `64px` with descriptions; max 6–8 rows, link remainder). Always live text with prices—never PDFs, images, tabs, or accordions.
  - *Rooms:* `<h2>` `"Rooms and prices"` + check-in/out summary. Each room: `4:3` straight-on window-lit room photo, `20px` gap, `<h3>` (`20/28px`), `16/24px` muted facts (`"2 guests · 18 m² · garden side"`), `from` price with season, `"Book this room"` link. Lay out cleanly as `3–4` columns (`row` or `side` header cell; 5–6 rooms use 2-screen `3+3` rows).
  - *Goods:* 4 equal `span-3` square (`1:1`, `282x282`, or `4:5` `282x352` for bouquets) flat cards under consistent lighting/angle; inside card padding show only 2-line product name (`16/500`) + price + aligned outline `Add` button where online checkout exists. Mobile: 2-up `165px` grid.
- **The Place:** header row + chosen photo composition (`bleed`, `trio`, `strip`, `pair`, `wall` `0–2px` gap, or `story` `6/6` left bio + right `4:3` team-at-work shot—max 1 story row per page, zero captions under photos).
- **Orders:** `3` cards on `span-4` (4:3 photo, `1px` hairline, `13px` label, `20/28px` title, 1–2 sentences with lead time/pickup/`from` price, arrow link). Florist events specify what to send (*date, venue, guests, budget*).
- **Booking:** header row -> `4:3` room/space photo (`span-6`) beside `--surface` form (`span-6`, `48px` padding: arrival, departure, guests, name, email, primary CTA, reply expectation; use text inputs for dates on non-English pages; never place form over a photo or glass). Link externally if brief specifies a booking platform.
- **Closing Footer:** `close-photo` (`<= 8` word `<h2>`, hours line, primary CTA, unused `1:1` photo on `span-5`, or flat `brand-band` fill at `7:1` ink contrast with inverted button) + `footer-visit` (`32/40px` address linked to map on `span-7`, transit note, opening hours on `span-4`, nav row, legal + credits row, and optional `<= 12vw` brand display name if not using `brand-band` or `name` moment).
- **Mobile bottom bar:** primary CTA (`Order`/`Book`, or `Get directions` + optional `Call`) hidden on screen 1 until hero CTA scrolls away and hidden whenever the same CTA is visible on screen (`system.md`).
- **Notice line:** single still `14px` line containing a brief figure (delivery cutoff, holiday hours) `16px` above `<h1>`.
- **Splits:** always `6/6`, copy left, visual right, top-aligned (`390px`: copy first).

### Place order by trade (`4–6` screens)

- **Cafe:** Hero -> Visit -> Text Menu + composition -> Place/Story -> [Beans/Goods if sold] -> Close/Footer.
- **Bakery:** Hero -> Visit -> Goods with prices -> Orders -> Process (`strip`/`trio`) -> Multiple locations as ruled street list -> Close/Footer. (Use short page below if `< 8` usable frames.)
- **Guesthouse / Small Hotel:** Hero (region landscape if named) -> Visit (`address` moment fits well) -> Rooms -> Shared house/breakfast (`bleed` surrounding landscape) -> Booking -> Close/Footer (include check-in/out).
- **Shop / Bookshop:** Hero -> Visit -> New In goods -> Categories text list -> Story row -> Multi-shop addresses/hours + newsletter in Footer (nav: 4–6 category nouns).
- **Bike Shop:** Hero -> Visit + repair turnaround -> Workshop ruled price list (`Book a service`) -> New bikes (clean white-backdrop cutouts + prices) -> Brands text list -> Story -> Close/Footer.
- **Florist:** Notice line (delivery zone/cutoff/fee) -> Hero -> Visit + Delivery -> Bouquets (`4:5` tiles with `from` prices) -> Weddings/Events (`3` installations + inquiry requirements) -> Workshops ruled list -> Close/Footer.

### Place Palette & Typography Rules

- **Palette:** select a trade-matched light, low-saturation palette from `library/palettes.json` (`trades` field—e.g. `flour-terracotta`, `barista-amber`, `linen-olive`), or calibrate directly from the client's own shopfront/bag colors (ensuring `>= 4.5:1` label contrast on accent and `>= 3:1` accent contrast against `--bg` and `--surface`). Never pick identical palettes across similar venues consecutively. Document the rationale in the build plan (*"flour-terracotta: flour-white ground and bread-oven terracotta tiles"*—never invent brief facts).
- **Grounds:** flat `--bg`, at most one full `--surface` band, and at most one flat `brand-band` (`backgrounds.md`).
- **Typography:** choose a trade-appropriate pairing from `library/type.json` (display `400`, text `400` and `500`): editorial serif heading + clean sans for bakeries/restaurants/guesthouses; crisp single sans for shops/bike shops/florists/studios; friendly soft sans for cafés/yoga studios (`layout-v4.md` section 5).
- **Motion:** hover/press layer only (`motion.md`) plus single hero entrance on load (`~1.1s`).

### The short place page (under 8 usable photos)

When usable authentic photos total `< 8`: build a crisp **3-screen (`<= 2,700px` at `1440px`)** site: Hero (`100svh`), one combined Visit + Offer section (`100svh`), and Closing Footer (`100svh`). (Add a 4th screen only if zero photos exist, using a flat `brand-band` typographic `statement` hero + one brief-quote statement section + combined open-type Visit & Offer + Footer.)
- **Combined section:** open typography directly on `--bg` (never a wide card/box): Offer as equal-row ruled text groups (`<= 24` chars per name so items never wrap awkwardly) in one top row beside 1 optional `1:1` (`3-col`, `282x282`) or `3:2` (`6-col`, `588x392`) photo (shifting to `16:9` stacked after groups on mobile under `200lvh`), with the 3-column Visit block (`address`, `hours`, `access`) cleanly below (`32px` top margin).
- **Nav:** 3–4 links pointing directly to group `#ids` (`#tableware`, `#classes`, `#visit`).
- **Tablet (`640–1023px`):** keep the 3 offer groups and 3 visit columns across in a 3-column grid (or 2 tablet screens if including a full-width photo above the groups) so content stays balanced without awkward gaps or fold slicing.

## 5. Visuals

- **Product UI (`cards.md`):** craft semantic live HTML/CSS UI components in panel slots tailored to the client's exact product names, data, and icons. Never show generic stand-in widgets or UI on gaming pages.
- **Diagram cards (`diagrams.md`):** use when illustrating connections/flows (`0–2` subtle pulses on tech, `1` static on product/service, none on places).
- **Official brand icons (`icons.md`):** local/inline official full-color SVGs for genuine client tools/integrations.
- **Shader / CSS grounds (tech only):** at most one subtle effect + still panel grounds (`effects-usage.md`).
- **Photographs (`photos.md`):** client photography first, else vetted licensed stand-ins with explicit `aspect-ratio`, `width`/`height`, `srcset`, and accurate `alt` text.
