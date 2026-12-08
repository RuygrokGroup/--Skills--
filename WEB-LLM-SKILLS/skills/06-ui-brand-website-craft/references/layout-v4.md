# Layout: equal edges, Part 2 hero, Part 3 sections, type

The layout specification for every page (House Rules 3, 4, and 6). Default page structure is [product-page-default.md](product-page-default.md) (Set B Part 2 hero + Part 3 sections) under the [anti-ai-tells-contract.md](anti-ai-tells-contract.md). Symmetric outer container boundaries and 12-column geometry enforce `1440x900` math. Design tokens, buttons, and navigation live in `system.md`.

## 1. What the good sites do

- `figma.com` and `x.ai`: the hero fills the first screen cleanly with nothing of the second section peeking over the fold; sections hold `0.45` to `1.25` screens of content with generous vertical breathing room. We push that clarity slightly further: every major section frames cleanly inside one or two viewport screens.
- Across company sites, heroes fill screen 1 cleanly, and sections read cleanly in isolation when tall enough (`>= 0.95` screen) with Part 3 desktop gaps of **140-200px** between sections (never use the retired `>= 220px` fill target when it fights empty budgets).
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
- **Section density (Part 3 empty budgets win):** Hero keeps about **60% empty**; thesis band about **70% empty**; desktop gaps between sections **140-200px**. Do not apply older `>= 55%` fill targets when they fight these budgets. Never build bordered strip sections or divider bands.
- **Section separation:** one continuous background with **no seams or divider bands** between sections (Part 3). Separate with spacing only--never horizontal `<hr>` rules between sections, drop shadows, or inset colored bands as defaults. Swiss hairline tables may use horizontal `1px` rules inside the specs section only.
- **Close:** Part 3 tip 6 -- conversion strip (price, finish choice, one plain solid button) above an edge-to-edge oversized wordmark. **No link columns, no newsletter box** as defaults. Legal line may sit discreetly under the wordmark.
- **No scroll tricks:** never use CSS `scroll-snap`, scroll-jacking, fade-up-on-scroll on every section, or heavy smooth-scroll libraries. Part 3 sticky dissection uses native CSS `position: sticky` inside its own bounded section only; nothing else on the page is sticky.

## 3. The hero (Set B Part 2 -- default for every trade)

Default hero for **every** marketing/brand page. Full recipe and z-index CSS: [product-page-default.md](product-page-default.md). Do not use the retired multi-archetype table (`split` / `centred` / `word` / optional pill / status pulse) as the default path.

Build **in this order**:

1. **Product name ~92% viewport width** in one bold typeface, edge to edge (`clamp(6rem, 18vw, 12rem)`). No eyebrow, no badge pill, no sparkle, no arrow characters in CTAs.
2. **Cutout dead centre over the headline** -- type behind (`z-index: 1`), product in front (`z-index: 2`). Subject = trade cutout from [product-page-default.md](product-page-default.md) (UI window, hardware, venue, craft).
3. **One directional key light + grounded contact shadow** under the product. No glows, blur blobs, or gradient orbs.
4. **Pin real sourced specs to the corners** on the 12-column grid; keep about **60% of the hero empty**.
5. **One small frosted-glass control dock** only (swatches / finish, price, one solid button). Nothing else. This is the only frosted surface allowed by default.
6. **Motion:** slow float + one light sweep on the product only. Nothing else animates (including no pulsing live dots, no fade-up of sibling chrome).

- **Exactly the first screen:** `100svh`, fixed header overlaid, nothing of section 2 peeking on load across `1440x900`, `1024x768`, `768x1024`, `390x844`.
- **Ground:** one flat background colour or a real photograph -- not cream/`#F4F1EA` unless the brief asks; not purple/violet/pink gradients.
- **Mobile:** keep name + cutout layering readable; dock may go full-width under the cutout; never introduce a second CTA style or bordered card chrome in the hero.
- **Never:** hero carousels, crossfade slideshows, splash gates, optional pills, terminal-word decor, architecture diagrams, or fake code/path prompts as decoration.

## 4. Equal edges and the 12-column grid

- **Unified container:** header, every main section, and footer share identical outer horizontal bounds: `width: min(100% - 2 * 80px, 1280px)` centered (`x = 80` to `x = 1360` at `1440px`; `1200px` wide at `x = 120..1320` on place pages; `342px` at `x = 24..366` on `390px` mobile).
- **12 columns, `24px` gutter (`12px` on mobile):**
  - Standard `1280px` container (`1440px` viewport): column width ~`84.7px`, `24px` gaps; 3-col card = `302px`, 4-col = `410px`, 5-col = `519px`, 6-col = `628px`, 7-col = `737px`.
  - Place `1200px` container (`1440px` viewport): 3-col = `282px`, 4-col = `384px`, 5-col = `486px`, 6-col = `588px`, 7-col = `690px`.
  - Mobile `342px` container (`390px` viewport): 1 full `342px` column or two `165px` tiles (`12px` gap); never narrower than `165px`.
- **Strict grid anchoring:** every block starts on the left container edge or an interior column start, and ends on a column end or the right container edge. Elements wider than half the container span the full container width. Card grids (`6+6`, `4+4+4`, `3+3+3+3`) stretch from left container edge to right container edge, share equal row height, and never leave orphan half-empty rows.
- **Two text alignments maximum:** the left container edge and one chosen split column edge. Part 3 requires asymmetric **7/5 and 4/8** splits that pair a close-up with one verifiable metric each -- zigzag those ratios; never stack heading, text, and photo centred.
- **Card grids:** do **not** default to `3+3+3` icon-card rows or bordered every-card outlines. Group with spacing and alignment first ([anti-ai-tells-contract.md](anti-ai-tells-contract.md)).
- **Image framing:** either a `0..100vw` full-bleed background layer (`aria-hidden`) OR snapped cleanly to grid column widths (`628`, `410`, `302px`; place `588`, `384`, `282px`), sharing one aspect ratio per row (`4:5`, `4:3`, `3:2`, or `1:1`), and max `708px` tall outside the hero.
- **Zero asymmetrical bleeds:** full-bleed images always span edge-to-edge (`100%` viewport); cropped product UI windows bleed strictly inside their framed container boundary, never protruding out to just one side of the viewport.
- **Zero clipping or peeking:** no text ellipsis truncation, no vertical overlaps, no sideways scrollbars (`scrollWidth === clientWidth`) at `1440`, `1280`, `1024`, `768`, and `390px`.
- **Responsive grid steps:** `1024-1279px` shifts 3-up UI panel cards (`span-4`) to 2-up (`2+1` or 2x2) so UI fragments never squish below readable widths; `768-1023px` stacks splits text-first and gives panel cards full width.

## 5. Typography

- **Source of truth:** `library/type.json`. Prefer entries **without** `briefOnly: true`. Load via Google Fonts with `display=swap`. Avoid generic boilerplate defaults (`Roboto`, `Open Sans`, `Montserrat`, `Inter` on marketing pages).
- **One type family for the whole page** by default. Serif / Instrument Serif / second family only when the brief asks (`briefOnly` pairings). Mono only for real code or Swiss spec labels (Part 3 tip 4) -- never for decorative SNAKE_CASE / ALL_CAPS labels.
- **Heading tracking:** between `0` and `-0.02em` only. Never tighter.
- **Weights:** headings `400`-`500` (rare `600`); never `700`/`800` slabs; never italicise a word in a headline for emphasis. Sentence case everywhere; no all-caps letter-spaced subtitles; no full stop at the end of headings or titles.
- **Two text colours only:** `--ink` and one muted grey (`--muted`). No opacity tints on text. One accent for chrome/CTA only.
- **Type scale notes:** Part 2 name uses `clamp(6rem, 18vw, 12rem)`. Part 3 thesis `40-56px`. Pull-quote `44-52px`. Body `16px+`, `<= 62ch`. Labels sentence case `13px` / `500`.

## 6. Native CDP Visual Verification Checklist

When performing visual verification (`SKILL.md` Step 5) via the environment's prebuilt CDP instance at `1440x900`, `1024x768`, `768x1024`, and `390x844`, assert and visually inspect every invariant below:

| Audit Check | Failure Condition |
|---|---|
| `hero-fold` | Hero is shorter than viewport, overflows past `100svh`, or lets section 2 peek onto initial load |
| `hero-fit` | Long `<h1>` wraps past 3 lines or pushes primary CTA below the fold |
| `section-height` | Non-hero section fails 1-screen (`100svh`) or 2-screen (`200svh`) geometry on desktop |
| `empty-budget` | Hero not ~60% empty, thesis not ~70% empty, or section gaps outside 140-200px on desktop |
| `part2-part3` | Hero or below-hero flow diverges from product-page-default.md without brief override |
| `neighbour-bleed` | Divider bands / seams appear between sections, or adjacent chrome intrudes |
| `edge-alignment` | Content blocks miss shared left/right container coordinates, bleed asymmetrically to one edge, or clip UI panels unevenly |
| `left-lines` | Page prose aligns to more than two consistent left grid coordinates |
| `overflow-x` | `document.documentElement.scrollWidth > window.innerWidth` at any tested breakpoint |
