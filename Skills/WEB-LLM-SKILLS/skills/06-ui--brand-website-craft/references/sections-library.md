# Section library

Detailed implementation recipes for every section pattern in `sections.md`. Read only the recipes needed for the current page plan. Each recipe defines desktop (`1440px`) and mobile (`390px`) geometry, copy guidance, visual rules, motion limits, and common defects. Place pages follow `sections.md` section 4 wherever specialized rules apply.

## Shared Baseline Across Recipes

- **Container & Rhythm:** symmetric inner container (`1280px` max inside `80px` gutters at `1440px`; `1200px` at `x = 120..1320` on place pages; `342px` at `x = 24..366` on `390px` mobile), `24px` column gaps (`12px` mobile), `h1: 72px`, `h2: 48px`. Every section is `100svh` or `200svh` with `<h2>` starting at `120px` top padding (`96px` mobile) (`layout-v4.md`).
- **Splits:** use one consistent column split ratio across the whole page, text left and visual right, top-aligned (`align-items: start`), never mirrored; mobile stacks text first.
- **Cards:** governed by `cards.md` (max two boxes deep: card -> panel -> UI fragment). Use open borderless text headers (`open card`) or flush panels when UI sits inside a panel; reserve inset-margined panels for clean photography or calm graphics. At `640–1023px`, panel cards span full row width; at `1024–1279px`, 3-col panel cards shift 2-up so UI panels stay `>= 304px` wide.
- **Panel Grounds (tech only):** max 1 live effect per page (hero or one dedicated visual showcase) plus at most 1 card group with distinct still calm grounds (`effects-usage.md`). Other frames use a quiet neutral surface (`--surface`), photograph, or diagram. Product, service, and place frames use photos on flat solid color—never shaders or WebGL.
- **Live UI Fragments (`cards.md`):** write semantic HTML/CSS UI previews tailored to the client's exact domain data, tools, and icons, respecting minimum readable widths (`>= 324px` in 2x2 at `1024px`, `>= 256px` in 3-col cards) and leaving either `>= 24px` clean margin or clipping cleanly by `>= 24px` with an edge fade across `1440`, `1280`, `1024`, and `768px` (`16px` mobile inset).
- **Motion:** keep fragments at their completed state; permit at most one looping fragment (`with 32px WCAG pause button if >5s`) per card group/split, never two loops in one screen, zero scroll-triggered loops (`motion.md`), and zero loops on non-tech pages.
- **Photography:** lead product, place, and service sections with client or vetted stand-in photography (`photos.md`), consistently graded, no captions or price lines floating under bare images (prices belong inside card padding), credited in one concise footer `<details>` line.
- **Example names:** client names below (*Ferrow, Rotaro, Kestrow, Ledgewick, Clausewise, Fenn, Halden*) illustrate copy structure only—never reuse them, and never invent proof, quotes, or figures outside the brief (`copy.md`).
- **Links & Logo:** header brand lockup links to `#top`; nav items, buttons, and footer links point to real `#section-id` targets (or real sub-pages like Privacy/Terms); never use dead `#` links.

# Navigation

All navigation bars share `system.md` invariants: fixed, opaque `--bg` (or dark inverse on dark tech pages), `72px` tall (`56px` mobile), crisp `1px` bottom hairline, zero scroll-blur/shrink/transparency; dropdown opens after `150ms` hover intent with `6px` fade-drop; clicking parent link scrolls directly to its section; mobile toggle manages `aria-expanded` and full-screen sheet cleanly.

## nav-mega

- **Use:** Software or multi-product companies with 6–12 feature destinations grouped by buyer intent.
- **1440px:** full container bar (`logo` left, `4–6` single-word links with chevron indicators only on dropdown parents, `Sign in` plain link only if product has accounts + `primary CTA` right). Dropdown spans full viewport width below bar, laying out 2–3 `span-3` link columns (`13px` group label + 3–4 links each with `<= 30`-char grey description) and 1 `span-3` featured release card (`160px` panel with corner-cropped live UI fragment of newest feature, still, on calm surface). No icons inside link columns.
- **390px:** full-screen drawer sheet (`56px` tap rows; tapping dropdown parent expands links instantly with zero height animation; featured card becomes plain row; full-width CTAs at bottom).
- **Copy example (*Ferrow* clinic software):** `Product, Clinics, Pricing, Resources, Company` -> *Front desk* (`Online booking / Patients book a free slot`; `Reminders / Texts before each visit`), *Treatment* (`Patient notes / Templates for every treatment`), Featured Card (`New / Online payments / Take a deposit at booking`).
- **Avoid:** chevrons on non-dropdown links, off-grid menus, >1 featured visual card, grey descriptions >30 chars, vague labels (`"Platform"`, `"Solutions"`).

## nav-cards

- **Use:** Multi-product SaaS, studios with 3 service lines, or hospitality places showcasing 3–4 visual offers.
- **1440px:** dropdown spans full width holding 3 `span-4` visual cards (410px wide, `200px` panel holding corner-cropped product fragment or photo; or on place pages 3 `span-4` `4:3` photos `384x288` with `16/500` name and `from` price, zero shadow).
- **390px:** renders each card as a clean text row (title + summary, hiding thumbnail).
- **Avoid:** identical background hues across all three cards, unequal panel heights, text overlaid on panels, cryptic single-word product names (`"Pulse"`).

## nav-centre

- **Use:** Quiet software or service bars with 4–5 single-word links.
- **1440px:** logo pinned left container edge, 4–5 nav links centered horizontally (`nowrap` at `1024px`), primary CTA pinned right container edge. Small text-only dropdown columns where needed.
- **Avoid:** link clusters colliding with logo/CTA at `1024px`, multi-line nav wrapping.

## nav-split

- **Use:** Cafés, restaurants, shops, and local studios (`3–4` short links left, centered `28px` display brand lockup, primary CTA + optional `Gift cards` text link right).
- **1440px:** equal `1/3` flex/grid tracks so brand lockup stays truly centered; one menu word (*Menu, Rooms, Classes, Shop*) opens a flat dropdown of 3–4 `span-3` (`282x212`, `4:3`) clean photographs with name + `from` price inside card padding (no shadows, no UI fragments).
- **390px:** brand moves left, toggle right; drawer appends street address and weekly hours at foot.
- **Copy example (*Fenn* pottery studio):** `Classes` (*Taster evening / from €39*; *Six-week course / from €260*; *Open studio / €18 a day*), `Shop, Studio, Visit` + `Gift cards` + `Book a class`.
- **Avoid:** lopsided tracks shifting centered logo, >4 left links, UI widgets inside place dropdowns.

# Heroes

Full-screen geometry for all 10 hero variants plus the Place hero lives in `layout-v4.md` section 3. Implementation details:

- **Copy (`copy.md`):** `<h1>` states category + buyer/place in `2–8` words; sub-line explains how + benefit in `15–30` words with one concrete brief fact (`<= 80` chars including today's hours on places); primary CTA (`verb + object`) matches nav/close/mobile bar word for word, plus max 1 quieter secondary link/button (`none` on places). Example (*Halden Dental*): `"Dental clinic in central Malmö"` / `"Check-ups, cleaning and fillings from €95. Book online, most visits within a week."` / `"Book a check-up"` + `"See prices"`.
- **Pictures:** real product/place/staff photos (`product/place/service`); sleek CSS-framed `280x570px` mobile bezel (`8px` border, `32px` radius, single crisp UI screen, `role="img"`) for mobile apps; split live-HTML application window (`56px` inset corner crop + optional small lower-right notification card) for web apps; clean hardware photo or requested 3D stage on tech hardware. Write app store buttons in plain text (`"Download for iPhone"`), never third-party store badge graphics beside system buttons.
- **Window heroes (`centred`, `collage`, `split`):** write realistic client UI into the showcase frame (max 1 looping primary piece with WCAG pause control if `> 5s`, optional secondary card held still—never >2 nested pieces, never tilted/scaled, never generic demo text).
- **Technical spec dimension drawing:** permitted only as an inline orthographic SVG (`1 unit = 1mm`, crisp `2–3` dimension callout lines) beside specs on a product page that ALREADY displays real product photographs—never as the hero or sole product visual, and never on hardware lacking photos (source real equipment photos per `photos.md`).

# Proof

Show only brief-supplied customers, quotes, reviews, press, and metrics (`copy.md`). Omit proof sections entirely when the brief provides none—never fabricate logos or metrics.

## logo-row

- **Use:** Real named client organizations (with display permission), docked cleanly inside the bottom of software/product heroes (`layout-v4.md`, max `96px` tall).
- **1440px:** `14px` muted caption (`"Clinics using Ferrow"`) above one horizontal row (max 6 logos, `28px` tall) using official SVGs (`icons.md`). Strictly static—zero marquee scrolling, zero monochrome dim fading if official color is permitted (or consistent neutral mono across the whole row).
- **390px:** hidden unless hero still clears mobile CTA comfortably (`3-col` grid).
- **Avoid:** fictional customer logos, scrolling marquees, boasting copy, or logo rows on service/place pages.

## quote-stat

- **Use:** Verbatim named customer quote paired with one supporting brief statistic. Merge into bottom of section above if total height `< 495px`.
- **1440px:** `12-col` grid: `span-8` `<figure>` holding `28px` `<blockquote>` (`<= 40` words) + `32px` below a `div.person` (`40px` real portrait or company logo + name + role/company), beside `span-3` (`col 10`) stat column (`38px` desktop / `28px` mobile figure + `<= 8`-word muted label).
- **390px:** stacked quote, person, then `1px` top divider + `24px` gap + stat.
- **Visual/Motion:** static (tech pages may apply subtle ink/gradient fill to the stat figure only if it is the page's single permitted effect). Never invent quotes, use stock portraits, or animate count-ups.

## customer-proof-row

- **Use:** Three brief-named B2B customers with one concrete outcome each.
- **1440px:** header row (`<h2>` left, `"All customer stories"` link right) + `48px` gap + 3 equal `span-4` cards (company logo `28px` or `20px` title, `24px` gap, `<= 7`-word outcome heading, 1 summary line, `"Read the story"` link, and bottom flush panel with cropped stat/chart UI showing real before/after metric—or real customer project photo on service/studio sites).
- **1024–1279px:** `2+1` grid; **768px & 390px:** 1 column.
- **Motion:** tech pages may animate at most the first card's chart highlight; cards 2 and 3 remain still.

# Features

## product-statement

- **Use:** Product sites (never places): one concise paragraph defining what makes the product different, followed by a wide hero-scale product showcase (`2:1` aspect ratio cutout/photo with `>= 64px` clear margin, or hardware stage) and 3 hard brief specs below (`span-4` columns: `1px` hairline, `28px` value + unit, muted label). Never place directly after a full-width hero image of identical framing.
- **1440px:** `span-8` `<h2>` (`48px`, `<= 4` lines: first sentence `--ink`, remainder `<span class="muted">`), `48px` gap, wide showcase frame, `48px` gap, 3 spec columns. On tech hardware without client photos, use vetted stand-in equipment photos (`photos.md`), reserving 3D stages solely for briefs requesting 3D (`with pause control` if slowly turning).
- **390px:** `30px` `<h2>`, `1:1` frame, stacked spec list.
- **Copy example (*Pellum* desk lamp):** `"Pellum lights a whole desk without glare. One dial dims it and turns it from warm light to daylight."` · `"1,100 lm"` Brightness · `"2,700 to 6,500 K"` Colour · `"9 W"` Power.

## features-2x2

- **Use:** Equal-weight 4-feature breakdown inside one screen (`x.ai` style: title, 2 lines, cropped panel holding realistic UI). Use `bento` if one feature dominates.
- **1440px:** `<h2>` (with optional `.muted` continuation) + `48px` gap + four `span-6` equal-height cards (light pages: open borderless text above `12px`-radius panel; dark pages: `#151517` card with `1px` border and flush bottom panel `~336px` tall). Each card holds a crisp verb+object title, `<= 2` lines (`16–20` words in primary `--ink`), and a panel with bottom fade containing one distinct realistic UI preview (live chat thread, low-stacked notification list/checklist, right-cropped toggle rules, compact device window, or crisp node diagram—never tiny `calendar`, `doc`, or `code` blocks that break readability at `324px` (`1024px` width)).
- **768px & 390px:** 1 card per row; keep UI readable (`>= 16px` mobile margins, bottom crop only).
- **Copy example (*Ferrow*):** `"Run your practice from one app. Bookings, notes and payments."` -> `"Takes online bookings"`, `"Takes card payments"`, `"Builds treatment plans"`, `"Sends text reminders"`.
- **Visual & Motion:** tech uses calm distinct still panel hues (`sand/sky/sage/mist`), max 1 looping demo (card 1, with WCAG pause button next to title; cards 2–4 static until hovered/focused). Product/service uses 4 crisp photographs of each feature.

## bento

- **Use:** One flagship feature (`span-8`) paired with four supporting features (`span-4`, 2-row asymmetric grid).
- **1440px:** Row 1: `span-8` wide card (`window` or multi-column `files` grid cropped cleanly right/bottom) + `span-4` card; Row 2: three `span-4` cards (`~336px` uniform panel height). Keep small card titles/copy concise (`2–4` words + 1–2 crisp lines); avoid cramped wide fragments (`calendar`/`doc`/`code`) in small `span-4` cards.
- **1024–1279px:** wide card full width across top, 4 small cards in 2x2 below; **768px & 390px:** 1 column.
- **Motion:** tech loops only the flagship wide card (or voice orb if present); all four small cards stay still.

## split-text-left

- **Use:** Detailed explanation of one key workflow/capability beside a `5:4` visual (`1:1` mobile) that proves it step-for-step.
- **1440px:** `span-5` text column (`<h2>`, `24px`, 2–3 sentences at `20px`, `24px`, max 3 plain facts, `24px`, 1 `.link`) + `span-6` (`col 7`) visual frame (`5:4`), top-aligned (`align-items: start`). Show either real domain UI cropped cleanly at bottom (with max 1 small overlapping action card at lower-right—never obscuring top rows) or a crisp `4:3` (`628x471px`) photograph on product/service pages.
- **1024–1279px:** drop overlapping float cards so main visual keeps clean breathing room; **768px & 390px:** text first, `48px` gap, full-width visual.
- **Copy example (*Clausewise*):** `"Finds risky clauses in contracts"` / `"Upload a contract and every clause is checked against your firm's playbook."` / `"See how review works"` beside a cropped contract review view highlighting `"unlimited liability"`.

## tabs-tour

- **Use:** Software only: interactive click-driven tour of `3–6` workflows inside one steady preview frame.
- **1440px:** left `span-5` holds `<h2>`, grey sub-line, semantic `role="tablist"` of `3–6` verb+object tab buttons (`"Book a session"`, `"Move an appointment"`, `"Pay by card"`), active tab panel (2 sentences + `.link`) locked to one **uniform fixed height** so switching tabs never shifts page height; right `span-6` (`col 7`) displays the matching `role="tabpanel"` UI frame (cropped at bottom). Clicking a tab swaps both description and screen simultaneously (`240ms` sliding indicator via `transform`, `motion.md`).
- **390px:** tabs wrap cleanly onto rows (never horizontal scroll); preview frame sits `48px` below active copy.
- **Avoid:** clickable `<div>` tabs, noun-only labels, resizing frames, identical previews across tabs, or tabs on non-software sites.

## chapter

- **Use:** Deep dive into one major platform pillar (`usually 2 screens` via two-screen rows), optionally repeated 2–4 times in sequence for multi-product suites (one of the rare places adjacent sections may share structure).
- **1440px:** top header grid (`<h2>` on `span-5`, ~25-word summary + `.link` on `span-6 col 7`), `64px` gap, wide `16:7` showcase frame across full container (`window`/`code`/`doc`/`files` cropped at bottom + max 1 focal action card on right), `48px` gap, 4 `span-3` sub-feature columns (short title + 1 muted line).
- **390px:** text first, `1:1` visual frame, 4 sub-features stacked.
- **Motion:** at most one loop per chapter (in a multi-chapter sequence, alternate chapters static so no two loops sit adjacent).

## Full-Width Product Showcase (Two-Pane App View)

- **Use:** Every software/SaaS page features the full product **whole** once across the container (Linear/Cursor/Vercel pattern) in section 2 or 3—putting the real item list beside the active workspace inside one unified application window (`~1280x550px`). Never use on gaming, product, service, or place pages.
- **Two-Pane Pairings (write real client names/statuses, `9+` list rows and `24+` content lines so both panes bleed cleanly beneath the `64px` bottom fade):**
  - *Code review:* Pull requests list + inline red/green diff review (`Apply` action in top `250px`).
  - *Support / CRM / Agents:* Conversations list + live reply thread.
  - *Docs / Contracts:* Documents list + highlighted document body.
  - *CI / Deploys:* Pipeline runs list + node graph & logs / terminal run.
  - *Booking / Scheduling:* Bookings list + calendar view.
- **Responsive Window Grid:**
  - `1440px`: `5fr / 7fr` split columns inside one unified `1px`-bordered, rounded (`12–20px`) window container (`overflow: hidden`) with a subtle `64px` linear fade to `--bg` along the bottom edge (never two separate floating boxes with ground between them).
  - `1024–1279px`: `4fr / 8fr` split (hide inner left sidebar inside list pane).
  - `768–1023px`: stack list pane (`max-height: 252px`, 4 crisp rows) above open workspace pane separated by a `1px` horizontal border.
  - `390px`: hide list pane cleanly and show the active workspace pane full width.
- **Motion:** loop only the active right workspace pane (typing reply or clicking Apply, with pause button); keep the left list pane calm and still.

## steps

- **Use:** Strictly sequential 3-step workflows (`1 -> 2 -> 3`).
- **1440px:** `<h2>` (including count: `"Set up Ledgewick in 3 steps"`) + three `span-4` equal-height cards (`step number`, verb+object title, 1–2 lines, `336px` visual panel—live UI on tech, crisp step photos on service). Zero connecting arrows or stair-stepped vertical offsets.
- **1024–1279px:** `2+1`; **768px & 390px:** 1 column.
- **Motion:** tech loops card 1 only; cards 2 and 3 hold still.

# Photographs, Rooms, Services & People

## photo-band

- **Use:** Full-bleed media band (`product` and `service` only, never `place`), showing one crisp photograph across the entire viewport with `<h2>` (`<= 8` words, 1 line) + optional `.link` placed over a naturally calm corner (never adding fake gradient scrims or using the hero image again).
- **390px:** crop photo cleanly to retain calm copy corner, or stack text cleanly below on `--bg`.

## photo-pair

- **Use:** Two side-by-side `span-6` photographs (`4:5` or `4:3`, identical aspect ratio and lighting grade) under a shared heading + single summary line—ideal visual breather between denser sections. Zero captions under individual photos.

## line-up

- **Use:** Product pages showing `3–4` models/sizes early (`span-4` for 3, `span-3` for 4): consistent-angle photo or cutout on `--surface` (`32px` padding, `object-fit: contain`), `<h3>` model name, `"from €1,290"`, and 1 factual spec line (`"Top 140 x 70 cm · 65 to 130 cm"`). Never render physical product line-ups like SaaS subscription cards with checkmarks or `"Most popular"` badges.

## rooms-list

- **Use:** Rooms, cabins, or co-working studios: `4:3` straight-on window-lit photos, name, concise facts, seasonal `from` price, `"Book this room"` link (`sections.md` section 4).

## services-list

- **Use:** Clinics, firms, and trades: `span-5` service list (`<h2>`, summary, ruled `.rows` with service name, 1-line detail, `"from €95"` right-aligned, bottom `.link`) beside `span-6` (`col 7`) `4:5` or `4:3` work photograph. Never replace with grids of generic icon cards; limit to `<= 8` rows (link remainder).

## peek-list

- **Use:** Interactive hover/focus/tap image switcher (`3–6` rows) where **every single row has its own distinct photograph** (otherwise use `services-list`).
- **1440px:** `span-5` `<ul>` of interactive rows (`tabindex="0"`, `role="button"` or buttons, name + line + price) beside `span-6` (`col 7`) frame swapping between preloaded `<img>` elements (instant swap on place/product/service, `200ms` cross-fade on tech) with no captions.
- **768px & 390px:** list above photo; tapping a row updates the photo cleanly.

## people-row

- **Use:** Real named staff portraits (`max 8` people, strictly from brief) in borderless `span-3` cards (`4:5` consistent-lighting portrait above name `<h3>`, role, and 1 plain line on what they do). Two-up `165px` grid on mobile. Never use stock headshots.

# Specialized Content Sections

## integrations-grid

- **Use:** Showcase genuine tool/file integrations using **official full-color brand SVGs** (`icons.md`):
  - *Up to 8 tools:* 4 `span-6` cards showing integration UI previews or a `hub` / `fanin` node diagram (`diagrams.md`).
  - *9+ brief-listed tools:* one full-width `span-12` container (`48px` padding) displaying 8 `72px` icon tiles per row (`24px` col gap, `32px` row gap; `4` across at `64px` on mobile) with `13px` tool name beneath each mark. Omit `"See all integrations"` links on single-page sites.

## calendar-frame

- **Use:** Tech scheduling apps only, showing real calendar months with accurate weekday alignment (`split` layout with `>= 600px` frame height so full month renders without vertical text slicing).

## timeline-rail

- **Use:** Software/product release history (`4` dated milestones in `ol` `span-3` columns): `200px` top panel, horizontal `1px` rail with `8px` static dot (`--accent` on newest item only), `13px` date, card title, `<= 10`-word sentence. Zero zig-zags or pulsing dots.

## menu-in-type

- **Use:** Typography-led menu/price rows (`sections.md` section 4): tabular aligned currency figures, single format, never PDFs/images/tabs/accordions.

## visit-map

- **Use:** Showrooms, studios, and local services (`sections.md` section 4 for places): `6/6` split with address (street + district only, never house number/postcode), `<dl>` hours, brief-only phone/email, primary CTA + `"Get directions"` (OSM search link—`"See the area"` if district only, omitted if town only) beside a **static OpenStreetMap vector/SVG map** (only if street given in brief, pin placed on street line, footer attribution only; otherwise shopfront photo). Never embed third-party iframes or fake contour patterns (`effects-usage.md`).

## booking-form

- **Use:** Place/service booking or enquiry (`system.md` Forms): left `<h2>` (`"Book a room"`) + brief reply expectation; right `--surface` panel (`48px` padding, beside/below space photo on places) holding `<= 6` clearly labeled controls (`48px` height, `16px` mobile font), wired to the client's form endpoint or `mailto:hello@brand.example` stand-in, with inline submit validation. Link out directly if brief specifies an external booking platform.

## Client Asset Slots

Reserve clean, finished-looking slots whenever the brief states the client has media not yet delivered (`sections.md` section 1):
- **HTML comment marker:** `<!-- CLIENT FILE trailer: trailer.mp4 (1920x1080 H.264) & poster trailer.jpg; stand-in: <file> -->` (list every slot in the handoff report).
- **Trailer / Video slot:** `16:9` container (`max-height` bounded inside `100svh`) holding `<video playsinline preload="none" poster="...">` with vetted setting/equipment stand-in poster (`photos.md`). Include `controls` + `<source>` ONLY if real media file exists; if the brief supplies an external store/trailer link, link a clean centered play disc (`<a>`) to that URL; otherwise leave clean poster still. Muted tech loops (`autoplay muted loop`) require a pause button and freeze under `prefers-reduced-motion` and mobile.
- **Screenshot strip:** `3–5` uniform `16:9` captures (`trio` or 4-col row; 1-col mobile), zero device chrome/shadows/captions, filled with distinct vetted setting photos (`photos.md`, one grade).
- **CAD / Exploded frames:** `split` or `bleed` frame holding client render or vetted equipment/part close-ups (`max 3` whole-product appearances page-wide).

# Pricing & Questions

## pricing-three

- **Use:** Software: 3 `span-4` plan cards (middle featured with `"Most popular"` badge and single `--accent` primary CTA; optional accessible `role="tab"` monthly/yearly toggle updating prices cleanly without changing card heights; CSS subgrid aligning buttons and `5–7` feature rows from `1024px`). Tech pages may put one subtle hover-lit border on the featured plan if it is the page's single permitted effect. Never use subscription plan cards for physical products or hospitality places.

## pricing-two

- **Use:** `span-4` header column (`"Pricing"`, summary, shared inclusions, `.link`) beside two `span-4` plan/service cards (`cols 5–8` and `9–12`).

## comparison-table

- **Use:** Semantic `role="table"` grid comparing 2–3 plans/models against requirements (`48px` rows with `1px` dividers, `.sr-only` `"Included"` checkmarks, `"Not included"` dashes, non-sticky header; mobile stacks each option cleanly as its own block with zero horizontal scroll).

## faq

- **Use:** Split layout (`<h2>` `"Questions"`, summary, contact link left; `5–8` `<h3>` + `<p>` pairs separated by `1px` rules right). **No accordions**—all answers visible on load (`<= 60`-char questions, `< 50`-word direct answers). Merge into previous section if `< 495px`.

# Closes & Footers

Closing CTA (row 1) and directory (row 2) always live together inside `<footer class="closing">` (`100svh`):

## Close Variants

- **`close-type`:** `<= 8`-word `<h2>`, muted trial/hours line, oversized primary CTA (`88px` tall / `32px` display text across container on software; `640x72px` on product/service; `48px` full-width on mobile).
- **`close-photo`:** Place/product/service: `<= 8`-word `<h2>`, summary line, primary CTA, and unused `1:1` (`span-5` on places) or full-width clean photograph down to footer links (zero captions/overlays on photo).
- **`close-word`:** `<h2>` + CTA row above the brand name set wide across the container (`<= 12vw`, static, carefully sized so `1024px` never overflows).

## Footer Variants

- **`footer-columns`:** `span-4` brand lockup + `<= 8`-word `28px` summary, four `span-2` link columns matching nav + `#contact`, optional single-input `Subscribe` newsletter, legal row (`brand`, `year`, `Privacy`, `Terms`, brief-only `Imprint`, brief-only social links, single `<details>` credits line). `2-col` on mobile.
- **`footer-dark`:** Dark inverse ground (one step darker + top hairline on already-dark pages), `span-4` large `48px` brand lockup (`30px` mobile), 4 link columns, legal row. Never stack directly beneath another dark section.
- **`footer-statement`:** Tech only: subtle `8px`-inset rounded slab on calm neutral tone (`sand/sky/sage/mist`, full bleed square on mobile) pairing oversized `close-type` CTA (`96px` below) with directory columns and legal row.
- **`footer-visit`:** Place / local firm: `span-7` large address (`32/40px` place, `48px` service) linked to OSM search + transit note + `"Get directions"` link, `span-4` (`col 9`) `"Opening hours"` `<dl>`, compact nav row, legal + single credits line, and optional `<= 12vw` brand wordmark (omit if using `brand-band` or `name` moment).

# Worked Page Examples (Reference Structure Only)

1. **Software (*Fernbill* agency invoicing):** `nav-mega`, `split` hero (invoice preview + payment notification), `Two-pane app showcase` (invoice list + client thread), `features-2x2` (calm still panel tints: matched payouts, toggle rules, 3-ledger lanes diagram, client chat; card 1 looping), standalone typographic statement section, `split-text-left` (receipts), `tabs-tour` on dark inverse band, integrations (`fanin` diagram with official icons), `pricing-three`, `faq`, `close-type` + `footer-dark`.
2. **Product (*Brinwood* standing desks):** `nav-cards`, `photo` hero (desk in room), `product-statement` (cutout + 3 specs), `line-up` (3 sizes from €1,290), `split-text-left` (oak grain close-up), `photo-band` (`"Built to order in Porto"`), `split-text-left` (handset photo), `specs` (`rows` beside frame photo), brief review merged, `faq`, `close-photo` + `footer-columns`. Flat grounds, zero shaders. *(Without client photos: source vetted lamp/desk photos per `photos.md`, max 3 whole shots, interactive finish swatches, 3D only if requested.)*
3. **Gaming (*Kelpmoor* co-op sailing game):** `nav-centre`, `film` hero (trailer poster, `"Kelpmoor, a co-op sailing game"`, `"Add to Steam wishlist"`), `photo-pair` (2 in-engine world shots), typographic statement, `3` open verb cards (*Sail, Salvage, Rebuild*), `media-band` (full-bleed key art), platforms & editions (official Steam/PS/Epic SVGs + Xbox/Nintendo text), `faq`, `close-word` + `footer-dark`. *(Without art files: `photo` hero with game title over vetted setting landscape + stand-in trailer/screenshot strip slots annotated in HTML comments.)*
4. **Place (*Fenn* pottery studio):** `nav-split`, place hero (`480px` morning workshop photo, `"Pottery classes in Leipzig-Plagwitz"`), Visit screen 2 (`address` type moment + hours + step-free row + `4:3` shopfront), Offer on `--surface` band (`tall-small` wheel/bowl photos beside 2 equal class groups), Place (`trio` workshop/shelves/trimming shots), Booking split (`photo` + `--surface` form), `close-photo` + `footer-visit` (14 real photos, flat grounds, hover zoom `1.03`).
5. **Service (*Halden Dental*):** `nav-mega`, `split` hero (treatment room `4:5`), `services-list` (6 priced treatments beside reception photo), `steps` (3 photographed steps), `people-row` (4 brief dentists), `pricing-two`, `faq` (with merged patient quote), `booking-form` + address/hours, `close-photo` + `footer-visit`. Flat grounds, zero shaders.
