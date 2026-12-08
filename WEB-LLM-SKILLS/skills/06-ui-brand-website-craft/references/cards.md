# Cards

Prefer **spacing and alignment first** under [anti-ai-tells-contract.md](anti-ai-tells-contract.md). Do not wrap every item in a bordered card. Do not ship rows of three icon cards, bordered stat cards, divider lines inside cards, or coloured left-border bars on quotes. Default page proof lives in Part 3 (sticky dissection, macros, Swiss specs, hung pull-quote) -- not a SaaS card kit.

When a brief still needs a card surface (e.g. optional pricing tier), keep craft high:

## Why great feature cards look crafted

1. **Spacing-first container:** group with alignment; a border must have a job. Prefer borderless tiles; hairline only when it separates a true interactive surface.
2. **Real visual depth in the panel:** on tech pages, the panel holds a calm lit surface (soft painterly field, subtle static grain, or mesh--never a flat two-stop CSS gradient or noisy line/dot grid behind UI). On dark pages, a brighter daylight-toned panel lifts the UI cleanly off the dark card.
3. **True-scale UI cropped at the edge:** the product UI fragment inside the panel sits at authentic readable scale (`13px` text, crisp controls) and bleeds cleanly past the panel's bottom or right edge--reading as a window into real software, never a miniature toy centered in empty space.
4. **Restrained motion:** at most one subtle UI demo moves per card group on technical pages. Cards themselves never float or wobble autonomously; linked cards lift `2px` on hover (`motion.md`).
5. **Optical alignment:** panel edges align flush with card text edges, nested corner radii follow `inner = outer - padding`, and titles align horizontally across rows.

## Card container & typography

- **Surface & Border:** `--surface` fill clearly separated from `--bg` (light: white `#fff` on `#f3f3f1`; dark: `#151517` on `#070708`), or borderless open cards where photography/panels carry the boundary. Border `1px` at `8-14%` ink opacity (plus subtle `1px` top inner highlight `rgba(255,255,255,0.06)` on dark surfaces). No blurred drop shadow at rest (optional subtle soft shadow only on hover for linked cards). Never tilt cards or put cards in carousels.
- **Grid alignment:** place rows on the 12-column grid (`6+6`, `4+4+4`, `3+3+3+3`), anchored edge-to-edge across the container, equal heights per row, every row complete (`layout-v4.md` section 4).
- **Corner radius & Padding:** card outer radius matches the chosen radius scale (`20px` default soft; `18px` mobile). Padding `32px` at `>= 1024px`, `28px` at tablet, `24px` on mobile (never under `24px`); filled split cards may use `48px` padding.
- **Typography inside cards:** single-line card title (`20px` desktop / `18px` mobile, weight `500`), `8px` gap, then at most two lines of body copy (`16/24px` in solid `--ink` -- **no opacity tints**, max `46ch`). Use `--muted` only as the second text colour for metadata. Never dim small `14-15px` grey body copy.
- Keep `32px` between the last text line and the visual panel; maintain one shared panel height across a card group (`264-340px` desktop, e.g., `180px` on stacked mobile tiles so 4 cards fit comfortably in two mobile screens).

## Two levels deep, never three

A card holds a picture/panel, and the panel holds the product UI. Stop at two levels:

- **Card -> Panel (lit picture/surface) -> UI Fragment:** the panel reads as an open backdrop, never an extra bordered box inside a card.
- **Never** nest three boxes (`card -> gridded/bordered panel -> white card -> inner sub-cards`).
- **Never** apply glassmorphism (`backdrop-filter`) on card panels or nested UI widgets (frosted glass is reserved for the Part 2 hero control dock only).
- **Never** add divider lines inside cards -- use spacing.
- **Never** add coloured left-border bars on quotes, callouts, or code-comment chrome.

## The panel

- **Standard inset-bottom panel (`x.ai` style):** aligns horizontally with the card's text edges, runs flush off the card's bottom edge, top corner radius `12px`, occupying the lower `60-65%` of the card (`264-340px` tall).
- **Inset-all-sides panel:** equal `8px` margin on sides/bottom; `innerRadius = outerRadius - margin` (`20px - 8px = 12px`, minimum `6px`) so corners stay concentric. Keep one consistent aspect ratio (`4:3` or `16:10`) across a row. Smaller UI popovers sitting over a panel remain solid (never frosted), `40-60%` of panel width, offset so an edge clips cleanly.
- **Flush panel:** runs edge-to-edge to the card's sides and bottom (`figma.com` band style).
- **Top media panel:** sits at top of card with `8px` margin and text lines below (tall vertical cards).
- **Device window panel:** a minimal header strip directly on the card (app name + quiet status dot) above a screen-toned panel running off the bottom--do not add a separate outer device bezel box that creates a fourth nested rectangle.
- **Panel edge polish:** add a subtle `1px` inner edge (`rgba(0,0,0,0.06)` / `rgba(255,255,255,0.08)`) over cropped panels and calm the background under any bottom fade mask so faded UI transitions smoothly into the panel.

## The UI fragment inside the panel

- **Show the product's own subject:** depict exactly what users work on inside this specific product. A code review tool shows a real red/green diff with an inline comment and `Accept`/`Apply` action; an invoicing tool shows a line-item invoice; a booking app shows a real schedule; a CI product shows pipeline steps or terminal output. Never drop a generic dashboard, chat box, or random stat card in place of the real domain interface.
- **Show the whole product once elsewhere:** feature cards show focused fragments; software sites also show the full two-pane application showcase once (`sections.md`). On gaming pages, omit UI fragments altogether--use open verb cards (`Sail`, `Salvage`, `Rebuild`) each framing an in-engine screenshot or setting photograph.
- **True-scale live HTML:** render UI fragments as crisp HTML/CSS at real proportions (`13px` UI body, `12px` metadata, never under `11px`; weights `400` and `500`), populated with realistic domain names, amounts, order numbers, and timestamps--never lorem ipsum or flat screenshots. Maintain sensible minimum component widths (e.g., compact chat `>= 140px`, checklist `160px`, toggles `230px`, terminal/calendar/diff/pipeline `>= 280px`, code `365px`, doc `400px`, full list window `456px`) so controls never crush awkwardly, and ensure fragments never bleed past outer page container lines.
- **Fragment surface & color:** white `#ffffff` on light panels, `#1c1d20` on dark panels (one step lighter than `#151517` card), `1px` border at `12%` opacity, `12px` radius, layered elevation shadow contained inside the panel. Use `--ink` for primary buttons, active switches, and product icons; use **`--accent` strictly once per fragment** (the active row, selected date, focal progress bar, or dragged slider thumb). Never create rows of bright green status dots or pulsing green "live" status dots unless the brief asks.
- **Official full-color brand icons:** tool tiles inside fragments (integrations, file icons) sit on clean neutral/light chips using **local/inline official brand SVGs** in their genuine brand colors (`icons.md`). Never call external CDNs at runtime, never mix monochrome and full-color logos in the same row, and avoid unreadable wordmarks inside tiny `20-24px` squares. Inline breadcrumbs keep `currentColor` ink.
- **Vary fragment placement across a grid:** never repeat the exact same corner crop across four cards in a 2x2:
  - **Top-left corner crop (`28-40px` inset):** clipped cleanly by right and bottom edges.
  - **Bottom-rise crop (`24-56px` down):** centered horizontally, clipped cleanly at the bottom (chats, voice cards, calendars).
  - **Right-anchored crop:** pinned to right edge, narrowing gracefully on tighter panels without slicing labels.
  - **Low stack:** pushed low so the top rows read cleanly and the bottom row clips cleanly (`>= 24px` past panel edge).
  - **Secondary overlap (`cursor` / `notify` popover):** anchored cleanly over the lower-right corner of a larger UI window--never floating alone on an empty panel.
  - **Compact focal control (`<= 250x130px`):** centered only for tiny interactive controls (like a grain/contrast slider driving a texture preview)--never center full dialogs or multi-row windows.
  - **Developer tool fragments (tech pages only):**
    - *Code diff review:* centered or corner-aligned (`max 480px`), keeping the reviewed hunk, comment, and `Apply` action in the top `250px` with `>= 2` trailing context lines cropped cleanly under a `64px` bottom fade (`>= 340px` tall on mobile). Put the file's real language icon on a crisp light chip; mark the comment accent with a vertical accent bar.
    - *Terminal test run:* keep the final summary status row (green checkmark + counts) intact `>= 24px` above the bottom edge (never clip or fade the status line); truncate long paths cleanly on narrow viewports.
    - *Pipeline board:* fit complete nodes cleanly `>= 24px` above the bottom edge (no bottom fade over the active running step), label queued steps `"Queued"` (never blank boxes), use real tool icons (Git, npm, Node.js, Docker, Kubernetes), and leave the bottom-right corner clear for any pause button.

## Edges and fades

- Maintain either **`>= 24px` clear panel margin** around an intact side, OR **clip cleanly by `>= 24px`** (`16px` mobile margin)--never leave an awkward `1-23px` sliver of panel or half-sliced text at an edge.
- Use a subtle linear fade mask (`40-64px` high into the panel background) **only** on clipped edges (`bottom`, `right`, or `bottom-right`), and **never** obscure the focal subject (active row, Apply button, primary stat, or transcript line). Never add fades on edges that aren't clipped.
- Verify placement across `1440px`, `1024px`, `768px`, and `390px` viewports; on mobile (`390px`), keep `16px` side margins and clip only at the bottom edge.

## Panel backgrounds

Subtle shader/gradient panel fields belong strictly on **technical pages** (software and hardware; gaming uses real game photography/captures, not UI feature cards), used on at most one card group per page and rendered **still** (matching the aesthetic of the hero visual). On product and service pages, card panels hold clean photography (`1.02-1.03x` hover zoom on linked cards), official tool icons, or still diagrams on flat `--surface` or `--bg` grounds; place pages omit feature cards entirely.

- **Soft fields behind UI fragments:** default to flat `--surface`. Mesh / grain / dither / halftone fields are brief-only and never sit on authentic photographs. Architecture/node diagram panels are brief-only on marketing pages.
- **Maintain high contrast behind UI (both light and dark themes):** give UI-holding panels a distinct, calm daylight-toned palette (`sand`, `sky`, `sage`, or `mist`--e.g. `#d9ccb7`, `#c6d3df`, `#cdd6c6`, `#a3b0b6`), never stacking dark charcoal UI inside a dark charcoal panel on a dark card on a dark page. Keep hues muted so the page's `--accent` stays rare; never use violet or lavender.
- **Hold card panel grounds still:** zero moving film grain or continuous shader drift inside panels (`1` still frame rendered once, or pure CSS static radial/mesh gradient) unless a single interactive slider explicitly drives one focal panel preview.
- **Never decorate empty space:** a strip of decorative gradient sitting below a number with no UI content is visual clutter. Marketing pages do **not** use bordered stat cards -- use Part 3 asymmetric metric splits and Swiss hairline specs instead ([product-page-default.md](product-page-default.md)).

## Laptop GPU discipline

Pages must run smoothly on integrated laptop GPUs (`~2GB` shared memory):

- **Bake still panel visuals once:** render static shader/canvas backdrops once as static bitmap/image snapshots when nearing the viewport (one context at a time, freed immediately) or implement them in pure CSS gradients--never hold persistent idle WebGL contexts across a 4-card or 6-card grid.
- **Total live WebGL context cap:** strictly **`<= 4` live contexts simultaneously** across the entire page (`perf.md`), ideally at most 1 active moving hero/focal canvas at a time.
- **Hardware / 3D panels:** mount raymarched or 3D canvases lazily via `IntersectionObserver`, unmount when scrolled far away, render at `<= 1x` CSS pixel resolution (`<= 1.5MP`, `0.75x` on large frames), and pause offscreen or in background tabs.

## Motion inside card visuals (tech only)

All timing constants (`2.5-4.0s` cycle, hover/focus replay, pause disc geometry, life signs) live in `motion.md`. Core rule: **at most one card in a card group loops autonomously (`<= 1` active loop on screen below the hero); every sibling card renders its completed UI picture at rest.**

- **Pick the most expressive card to loop** (e.g., an interactive slider preview, chat reply, or live voice orb); all other cards hold their completed state and play a single cycle only when hovered or keyboard-focused.
- **WCAG 2.2.2 Pause Control:** mount a `32px` solid circular pause/play button on every loop running `> 5s`--positioned cleanly next to the card title in the text header (keeping `44px` clear right margin so it never overlaps cropped UI corners) or `12px` from bottom-right in standalone visual frames.
- **Always start on completed data:** animate only the active incremental transition (streaming the final reply sentence, ticking an item, sliding a switch) over `<= 0.8s` at `>= 72%` ink contrast (`>= 4.5:1`), then hold the finished state rather than blanking the window. Keep clipped item labels hidden rather than half-sliced horizontally.
- **Stop cleanly under `prefers-reduced-motion` and on mobile (`< 768px`):** hold completed frames still and hide pause discs; never trigger card loops from page scroll.

## Specialized card visuals

- **Interactive slider driving panel texture:** keep compact (`<= 250x130px`) centered in a single focal tile (`Figma` texture card style), updating only when interacted with or during its single group loop.
- **Knockout / Cutout data bars:** cut stat bars cleanly into the underlying calm panel field, or use `mix-blend-mode` carefully over exact `--surface` tones--never shiny/glass/metallic textures on small pills or bars (`effects-usage.md`).
- **Voice call orb / glow orbs:** brief-only. Default marketing pages show the real product UI instead of glowing orbs.
- **3D hardware render (tech only, when brief requests 3D):** centered whole subject inside a top-panel card on a calm neutral ground, slowly rotating (`with pause control`) or static, never tilting the card frame.
- **Featured pricing plan highlight:** at most one subtle lit hairline (`1.5px`) around the recommended pricing card on hover/focus (completing one quiet perimeter lap, never pulsing on scroll); keep its badge muted ink so the border stays the single highlight.

## Never

- Large UI windows centered with wide empty borders on all four sides, or lonely dialogs floating over empty gradients.
- Three nested borders (`card -> gridded panel -> inner UI card -> tiny sub-cards`).
- Busy grids, ruled lines, contours, or dots behind readable UI windows or text lists.
- Bottom fades that obscure the focal button, changed row, or main stat; `1-23px` edge slivers.
- Dark UI placed inside a dark panel on a dark card on a dark page.
- Highlighting every row, date, or keyword in `--accent`; mixing monochrome and full-color logos in one group; glossy 3D pill textures.
- Autonomous loops `> 5s` without a WCAG pause button; spinners/carets pulsing endlessly in static cards.
- Cards tilting, scaling, or fading in on scroll; multiple live WebGL contexts held open across still card panels.
- `"Sample"`, `"Example"`, or apology notes anywhere (`"Names are examples"`), captions under visuals (except Part 3 macro corner caption), `[Placeholder]` tokens, or `14-15px` dim grey card body text.
- Bordered every-item card grids, 3-up icon card rows, bordered stat cards, or `01 / 02 / 03` numbered feature cards.
