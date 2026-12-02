# Layout: one section per screen, equal edges, heroes, type

The layout specification for every page (House Rules 3, 4, and 6). Symmetric outer container boundaries, viewport-screen section heights, and hero geometry enforce `1440x900` math and consistent alignment from top to bottom. Design tokens, buttons, and navigation live in `system.md`.

## 1. What the good sites do

- `figma.com` and `x.ai`: the hero fills the first screen cleanly with nothing of the second section peeking over the fold; sections hold `0.45` to `1.25` screens of content with generous vertical breathing room. We push that clarity slightly further: every major section frames cleanly inside one or two viewport screens.
- Across company sites, heroes fill screen 1 cleanly, and sections read cleanly in isolation when tall enough (`>= 0.95` screen) with generous vertical padding (`>= 220px` visual gap between blocks).
- Achieve this rhythm purely with intentional CSS section sizing and padding--never scroll-jacking.

## 2. One section per screen

**The viewport frame.** Scrolling screen-by-screen (`scrollY = k * H`, where `H = 900` at `1440x900` and `H = 844` at `390x844`) reveals one focused section per viewport, starting with the hero. Plan the page screen by screen before writing code. Keep `html { scroll-padding-top: 0; scroll-behavior: auto; }` when anchoring screen-aligned sections so anchor jumps land cleanly on section boundaries (fixed header sits over the section's `120px` top padding).

**Clean document shell.** `<body>` contains only the fixed `<header>`, `<main>`, `<footer class="closing">`, and on mobile `<nav class="actionbar">` (plus styles/scripts). Never inject newsletter popups, floating chat bubbles, help pills, back-to-top squares, award strips, or modal gates.

**Section box geometry.** Top-level `<main> > section` elements and `<footer class="closing">` use exact viewport-screen heights: `height: 100svh` for single-screen marketing sections and `height: 200svh` for two-screen sections (using `min-height` or responsive expansion under `1024px` where stacked content grows taller, and `100lvh` / `200lvh` under `768px` when mobile browser chrome shifts; interactive full-height SPA shells under `06-ui-webapp-frontend-architecture` may use `100dvh` / `min-h-dvh`). Keep one shared inner page container (`max-w-[1280px]` inside symmetric `80px` gutters at `1440px`, or `1200px` on place pages) as the section's in-flow layout boundary (`z-index: 1`); full-bleed background layers sit behind it (`position: absolute; inset: 0; z-index: 0`). Never use `dvh` on multi-screen marketing bands (causes scroll jitter), never create three-screen sections, and never size section heights dynamically in JavaScript.

**Content windows** (measured content height `c` from `<h2>` top to last content bottom; one `1440x900` screen holds up to `708px` inside `y = 120..828`):

| Content height `c` at `1440x900` | Section height |
|---|---|
| Under `360px` | Merge into adjacent section above, or add a purposeful visual |
| `360px` to `495px` | One screen (`100svh`), add a visual if sparse |
| `495px` to `708px` | One screen (`100svh`) |
| `708px` to `1,320px` | Awkward in-between height: trim under `708px`, split into two `100svh` sections (`495px+` each with its own `<h2>`), or arrange as two full-screen rows (`200svh`) |
| `1,320px` to `1,608px` | Two screens (`200svh`; `1,200-1,320px` is tight) |
| Over `1,608px` | Split into separate sections |

At `390x844` (`96px` top padding, `48px` bottom padding + mobile bar height): one screen fits `464px` to `700px - bar`; two screens fit `1,268px` to `1,544px - bar`. When stacking makes a section slightly too tall for one mobile screen, either expand cleanly to two mobile screens (`min-height: 200lvh` in a two-row grid) or trim verbose mobile copy/cards--never shrink fonts below `16px`.

**Tablet (`768px` to `1023px`, verified at `768x1024`).** Stacked layouts grow taller than on desktop, so inspect tablet height explicitly rather than letting cards slice across fold edges:

| Stacked content `c` at `768x1024` | Action |
|---|---|
| Up to `832px` | Keep at one tablet screen (`100svh`) |
| `832px` to `1,130px` | Trim to fit one screen: reduce card panel height slightly at tablet, let split frames fill remaining height, or tighten optional third-line copy |
| `1,130px` to `1,856px` | Explicitly allow two screens at tablet (`@media (min-width: 768px) and (max-width: 1023px)`) so no card row gets sliced mid-viewport |

Verify layout rhythm across `1440x900`, `1024x768`, `768x1024`, and `390x844` via native CDP inspection: confirm sections align cleanly to 1 or 2 screens without awkward fold cutoffs or cramped gutters (`48px` tablet side gutter works cleanly).

- **Two-screen sections as two distinct screen rows:** When using a two-screen (`200svh`) section, divide its inner container into two `100svh` rows: row 1 (`360-708px` content) holds the `<h2>` and first group; row 2 (`420-708px` content, no second `<h2>`) begins at `120px` top padding inside the second screen so scrolling down lands cleanly on a balanced view.
- **Top-aligned:** the single `<h2>` begins at top padding (`120px` desktop, `96px` mobile, leaving `48px` clear under the fixed header). Never vertically center non-hero section content; never place a second `<h2>` inside one section.
- **Section density (`>= 55%` target fill; `< 50%` fails):** keep vertical gaps clean (`~192px` between screen contents); merge sparse blocks (standalone quotes, short logo rows, small stat rows, short FAQs under `495px`) into the bottom of the preceding section without adding a new heading or background change. Never build thin "strip" sections.
- **Section separation:** separate sections only by full-bleed background changes (`--bg` / `--surface` / inverse) or generous whitespace--never horizontal `<hr>` rules, drop shadows, or inset colored bands. Lists inside a section may use crisp `1px` row dividers inside container edges.
- **Close + footer together:** `<footer class="closing">` occupies one final screen (`100svh`, expanding cleanly on mobile if needed) with two rows: row 1 holds the closing CTA and row 2 holds directory links and the legal line. Never add a separate closing banner section above the footer.
- **No scroll tricks:** never use CSS `scroll-snap`, scroll-jacking, or heavy smooth-scroll libraries. Only multi-step visual chapters may use native CSS `position: sticky` inside their own bounded section; nothing else on the page is sticky.

## 3. The hero

- **Exactly the first screen:** `100svh` (`min-height` safe fallback for tall content only if never clipping CTA), fixed header overlaid at top, top padding `120px` desktop (`96px` mobile), bottom padding `64px` (`24px` + mobile bar clearance on mobile). Desktop hero content finishes by `y <= 836` at `1440x900`. Nothing of section 2 peeks onto the initial load across `1440x900`, `1024x768`, `768x1024`, and `390x844`.
- **Hero composition:** holds an optional `14px` notice line above `<h1>`, the `<h1>`, one plain sub-line (`15-30` words), at most two buttons (one on place pages), and the hero visual. One clear factual claim, zero slogans, zero captions under the visual, zero floating duplicate cards, and max two button styles (`primary` + `secondary`). Primary CTAs stay above the fold at every breakpoint.
- **The `<h1>`:** sits first at `y = 120` (`96` on mobile), wraps to at most three lines at every width, and is never smaller than `<h2>` (`28-60px` on mobile). An optional `14px` notice line (`>= 4.5:1` contrast, containing a real number like changed hours or delivery cutoff) sits `16px` above `<h1>`--never a colored announcement bar above `<header>`.
- **Visual terminates cleanly inside screen 1:** placed as a full-bleed background layer behind words, beside words in a `5/6` split, or below words ending by `y = 836` (`~296px` under text). Never let the fold slice half of a bare photograph or floating box awkwardly at `1440x900` or `768x1024`.
- **First screen at tablet (`768x1024`):** stacked splits place text first, then the visual in remaining viewport space. Either end cleanly `>= 24px` above the bottom of the screen (whole product/card) OR bleed cleanly across a generous cropped region (`>= 96px` faded edge on a product window) with the focal UI/CTA clearly above the fade--never losing the bottom border of a boxed card across the fold. Below `1024px`, drop secondary overlapping float cards (`cursor`/`notify` popovers) so the primary visual remains clean and centered.
- **Optional docked trust row:** software and product pages may dock one compact strip (`<= 96px` tall) at the bottom of screen 1 for real customer logos (with permission), a real brief rating, or three hard brief facts--hidden on mobile unless everything fits comfortably above the fold. Never dock strips on service or place pages.
- **Mobile (`390x844`):** copy leads above the visual (except place hero photography, below, when ending cleanly above the fold). Stack buttons cleanly unless both fit comfortably side by side.
- **Allowed hero media:** full-bleed still photograph, centered product hero stage, framed product UI window, or bold typographic statement (when no visual assets exist). Tech/software/gaming only: muted inline poster-first video loop (with pause button) or interactive 3D cutaway/render (poster first, progressive canvas hydration). Non-tech pages never autoplay video or WebGL. Never build hero carousels, crossfade slideshows, splash gates, or load animations that hide text.
- **Every hero image shows the real work:** the client's actual product, UI, device, or room--never abstract gradient art or stock lifestyle filler.

### Hero archetypes by trade

Select the hero layout matching the project's trade archetype and genuine client assets:
- **Gaming:** Full-bleed key art or trailer poster with game title + genre (`<= 40` chars) and status/launch date.
- **Software / SaaS:** Authentic live-HTML product UI in an inset/split frame alongside plain `<h1>` (`2-8` words) and primary CTA.
- **Physical Product / Tech Hardware:** Product featured prominently (`>= 80%` container span) on flat ground, cutaway, or authentic 3D render (only if brief asks for 3D).
- **Place (Hospitality / Local Shop):** Daylight exterior/interior photography of the room, counter, or shopfront.

| Archetype | Composition at `1440px` | At `390px` | Motion |
|---|---|---|---|
| `split` | Text cols `1-5`; visual cols `7-12`, top-aligned with `<h1>`, right edge anchored; max one small opaque float card at lower-left | Text, then visual (`>= 240px` tall) | Optional single dot/status pulse (tech only) |
| `photo` | Full-bleed photograph background, copy on calm dark region across 6 cols (`h1: 80px`, max 2 lines), 3-4 brief facts along bottom | Top-cropped photo, words below on `--bg` | None |
| `product` | Header row (`h1` cols `1-7` max 2 lines; lead + stacked buttons cols `9-12`), then large unboxed product photo/cutout across container (`>= 80%` width) ending `>= 24px` above fold | Stacked; full-width photo or `86%` centered render | None (renders stay still unless live 3D requested) |
| `editorial` | Oversized `156px` headline across container with 1-2 inline cropped product/craft pills inside text lines | `56px` over 4 lines | Inline pills open once on load (tech only); still elsewhere |
| `collage` | Text cols `1-5`; lit frame cols `7-12` showing live product UI cropped at bottom + 1 small looping result card | Main UI frame alone | 1 looping card (tech only) |
| `word` | Oversized `144px` `<h1>` (2 lines) with 1 subtle animated terminal word; lead + buttons cols `1-6`, facts cols `8-12` | `54px` over 3 lines | Live word runs 2 cycles then rests (tech only) |
| `film` | 16:9 cinema frame holding poster across container, crisp white `<h1>` on calm region, centered play control | Frame, then copy | Plays video only on user click |
| `statement` | Calm `56px` typographic statement (2 lines) on `--bg` (or dark inverse on tech), lead, buttons, brief facts | `34px` over 3 lines | None |
| `triptych` | `52px` `<h1>` cols `1-3`, 3-5 framed collage pieces cols `4-9`, single bold CTA cols `10-12` | Stacked collage (`342px`), full-width CTA | Gentle swap every `2.8s` (tech only; still elsewhere) |
| `centred` | Optional pill, centered `72px` `<h1>` with brand mark, lead, up to 2 pill buttons, full-width product UI window fading cleanly over its bottom `18%` | Window drops sidebar column cleanly | Single window story loop (tech only) |

Every hero fills exactly one viewport screen, honors the symmetric left/right container edges, caps `<h1>` length (`2-8` words), and permits at most one quiet motion (which rests under `prefers-reduced-motion` and on mobile).

### The place hero

For hospitality and local brick-and-mortar businesses (cafes, bakeries, guesthouses, bookshops, local studios): one crisp, still, full-bleed daylight photograph under the fixed header with zero overlays (no text on image, no gradient scrim, no badge), and the copy cleanly below on `--bg`.

- **`1440px`:** full-bleed `480px`-tall photograph (`y = 72..552`, focal subject centered in middle `640px`), `40px` gap below. Underneath on the `1200px` container: `<h1>` at `48/53px` on columns `1-6` (`max 3` lines); from the center split line (`x = 732`), sub-line at `20/30px` (what it is, where it is, today's hours, `<= 80` chars) and one `48px`-tall filled primary CTA `24px` underneath. Ends around `y = 760` (`<= 836`).
- Bookshops/retail shops may optionally use a `1200x504px` letterboxed photo inside container lines (`24px` under header).
- **`768-1023px`:** photo `<= 56vw` tall, words stacked below, ending `>= 24px` above bottom edge. **`390px`:** at least `390x292px` (or `4:5` portrait crop filling remaining screen height up to `390x488px` so the screen ends cleanly on the button), `24px` gap, `<h1>` at `32/37px` (`<= 3` lines), sub-line `18/28px`, one `342x48px` primary CTA.
- **Subject rule:** always a real daylight shot of the venue itself (room from the doorway, counter with espresso machine/oven, shopfront with real customers)--never moody coffee foam closeups or generic scenery. Put the visit/hours section on screen 2, never inside screen 1.

## 4. Equal edges and the 12-column grid

- **Unified container:** header, every main section, and footer share identical outer horizontal bounds: `width: min(100% - 2 * 80px, 1280px)` centered (`x = 80` to `x = 1360` at `1440px`; `1200px` wide at `x = 120..1320` on place pages; `342px` at `x = 24..366` on `390px` mobile).
- **12 columns, `24px` gutter (`12px` on mobile):**
  - Standard `1280px` container (`1440px` viewport): column width ~`84.7px`, `24px` gaps; 3-col card = `302px`, 4-col = `410px`, 5-col = `519px`, 6-col = `628px`, 7-col = `737px`.
  - Place `1200px` container (`1440px` viewport): 3-col = `282px`, 4-col = `384px`, 5-col = `486px`, 6-col = `588px`, 7-col = `690px`.
  - Mobile `342px` container (`390px` viewport): 1 full `342px` column or two `165px` tiles (`12px` gap); never narrower than `165px`.
- **Strict grid anchoring:** every block starts on the left container edge or an interior column start, and ends on a column end or the right container edge. Elements wider than half the container span the full container width. Card grids (`6+6`, `4+4+4`, `3+3+3+3`) stretch from left container edge to right container edge, share equal row height, and never leave orphan half-empty rows.
- **Two text alignments maximum:** the left container edge and one chosen split column edge (`col 6`, `col 7`, or `col 8`; place pages always `6+6` at `col 7`). Use that exact split ratio consistently across hero splits, feature splits, FAQs, and visit blocks. Left-align headings (`<h1>`, `<h2>`, closing and pricing headings)--the `centred` hero is the sole centered exception. Never center or right-align wide (`> 50%`) text blocks.
- **Splits:** text left, visual right, top-aligned (`align-items: start`), on every split across the page--never zigzag or alternate left/right. Place `<h2>` and intro at the left edge; only card boxes add internal text padding (`32-48px`), never inset bare column text. On mobile, text always stacks before the visual.
- **Image framing:** either a `0..100vw` full-bleed background layer (`aria-hidden`) OR snapped cleanly to grid column widths (`628`, `410`, `302px`; place `588`, `384`, `282px`), sharing one aspect ratio per row (`4:5`, `4:3`, `3:2`, or `1:1`), and max `708px` tall outside the hero.
- **Zero asymmetrical bleeds:** full-bleed images always span edge-to-edge (`100%` viewport); cropped product UI windows bleed strictly inside their framed container boundary, never protruding out to just one side of the viewport.
- **Zero clipping or peeking:** no text ellipsis truncation, no vertical overlaps, no sideways scrollbars (`scrollWidth === clientWidth`) at `1440`, `1280`, `1024`, `768`, and `390px`.
- **Responsive grid steps:** `1024-1279px` shifts 3-up UI panel cards (`span-4`) to 2-up (`2+1` or 2x2) so UI fragments never squish below readable widths; `768-1023px` stacks splits text-first and gives panel cards full width.

## 5. Typography

- **Source of truth:** `library/type.json` defines every approved pairing, weights (`"w"` for variable `[min, max]` weight axes; `"s"` for static discrete weights), tracking, and scale adjustment. Load via Google Fonts with `display=swap` (max 4 font files total). Avoid generic boilerplate defaults (`Roboto`, `Open Sans`, `Montserrat`).
- **One or two families max:** one display + one body/UI family (plus optional mono for developer tools), never three.
- **Weights:** display headings at `400` on product, service, and place pages; `500` on tech/software/gaming pages--rely on size contrast and tight negative tracking (`-0.5%` to `-4.5%` at `40px+`), never heavy bold (`700` or `800`). Body and UI labels use `400` and `500` (`600` strictly for an initial brand monogram if used). Never use `300` light weights under `20px`.
- **Type scale (`1440px / 390px`):**
  - Standard / Tech: `h1: 72 / 38px`, `h2: 48 / 30px`, `h3 & quotes: 28 / 24px`, `lead & card title: 20 / 18px`, `body: 16 / 26px` line-height, `small: 14px`, `labels: 13px / 500` sentence case, `stat: 38 / 28px` (strictly smaller than `h2`).
  - Place (Hospitality / Local): `h1: 48/53px` (`32/37px` mobile), `h2: 32/40px` (`24/30px` mobile), `room/offer names: 20/28px` (`18/26px`), `sub-line: 20/30px` (`18/28px`), `body: 16/26px`, `small: 14/20px`, `labels: 13/16px`.
  - Maintain `>= 1.3x` scale step between heading levels on desktop (`>= 1.2x` mobile), `13px` labels (`11px` absolute floor strictly for non-interactive compact badges/UI metadata), and `<= 62ch` line width.
- Never style non-heading body text at `>= 40px` outside an intentional oversized hero wordmark/footer display brand mark.

## 6. Native CDP Visual Verification Checklist

When performing visual verification (`SKILL.md` Step 5) via the environment's prebuilt CDP instance at `1440x900`, `1024x768`, `768x1024`, and `390x844`, assert and visually inspect every invariant below:

| Audit Check | Failure Condition |
|---|---|
| `hero-fold` | Hero is shorter than viewport, overflows past `100svh`, or lets section 2 peek onto initial load |
| `hero-fit` | Long `<h1>` wraps past 3 lines or pushes primary CTA below the fold |
| `section-height` | Non-hero section fails 1-screen (`100svh`) or 2-screen (`200svh`) geometry on desktop |
| `sparse-section` | Section content fills under 50% of its screen height without visual balance |
| `neighbour-bleed` | Adjacent section background or headings intrude into current viewport tile |
| `edge-alignment` | Content blocks miss shared left/right container coordinates, bleed asymmetrically to one edge, or clip UI panels unevenly |
| `left-lines` | Page prose aligns to more than two consistent left grid coordinates |
| `overflow-x` | `document.documentElement.scrollWidth > window.innerWidth` at any tested breakpoint |
