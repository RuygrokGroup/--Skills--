# Motion

Apply the quiet micro-interaction layer:
- Linked cards lift `2px` on hover (`transform: translateY(-2px)`).
- Linked photographs zoom `1.02` to `1.03` cleanly inside their clipped frames (`overflow: hidden`).
- Buttons step up slightly (`-1px` / `-2px` on oversized CTAs) on hover and press (`translateY(1px) scale(0.985)` or `scale(0.97)`) on `:active`.
- Underlines draw smoothly; focus rings appear instantly without transition delay.
- **The Raycast Principle:** Never animate keyboard shortcuts or command palettes (`animation: none`).
- **Physical Origin:** Tooltips, popovers, and floating menus scale from their trigger origin (`transform-origin`), entering from `scale(0.95)` with `opacity: 0`, never `scale(0)`.
- **Stagger Restraint:** Stagger delays are `30–80ms` non-uniform cascading; stagger is strictly decorative and never blocks user interaction.

## The rule: every page moves, in three places

Every page, regardless of trade archetype, shares three restrained layers of motion, and nothing else moves:

1. **The hero's entrance** on load, once: `<h1>` reveals smoothly (`~700ms` line by line), followed by its sub-line and CTAs (`520ms` fade up `12px`), while the hero visual settles cleanly (`1.05 -> 1` for photos over `1.1s`, `0.98 -> 1` for UI windows over `900ms`). Total duration `~1.1s`, then the hero stands completely still.
2. **Subtle section interaction:** At most one or two quiet interactions across the page (e.g., photo cross-fade in a showcase list, or single-fire emphasis on a statement section). On place, product, and service pages, motion stays strictly photo- or type-led; shaders and WebGL remain strictly on tech, gaming, and software (`effects-usage.md`).
3. **The hover and press layer** on links, buttons, linked cards, linked photographs, and explicit click interactions (tabs on software pages, image swaps on interactive feature lists).

On tech, gaming, and software pages only: at most one subtle UI demo loop per card group (or diagram pulse), one timed hero/featured-frame loop, one optional load-time count, and the single subtle background effect (`effects-usage.md`). Non-tech pages omit all tickers, marquees, slideshows, looping widgets, pulsing status dots, and count-ups. 3D product renders stay still by default unless explicitly requested live (max 1 context, with a corner pause button, still on mobile and under `prefers-reduced-motion`).

**Scrolling never animates elements aggressively.** No cards fading/rising/staggering continuously on scroll, no text parallax, and zero scroll-jacking or smooth-scroll hijacking libraries. Sticky multi-step sequences use native CSS `position: sticky` inside their own section container only.

**Purposefulness test:** Name the purpose of every animation in one phrase (e.g., *"hero entrance: establishes subject then action"*, *"hover: signals clickable card"*). Any decorative loop lacking concrete utility gets cut. Every element remains legible at `opacity: 1` without JavaScript and under `prefers-reduced-motion`.

## Timing & Easing Tokens

- **Durations:**
  - Hover in: `150ms` (`180ms` for linked card lift); hover out: `120ms`; press (`:active`): `90ms`
  - Menu panel open: `200ms` (after `150ms` hover intent); close: `120ms`
  - Tab indicator slide: `240ms`
  - Linked photo zoom: `600ms` in, `400ms` out
  - Tech card UI demo cycle: `2.5–4.0s` (`3.2s` default)
  - Tech entrance/roll helpers: `700ms` roll, `1000ms` hero count, `600ms` level bar, `3.2s` gentle hover/sway
- **Curves:**
  - Standard UI transitions: `cubic-bezier(0.2, 0.8, 0.2, 1)`
  - Entrances settling: `cubic-bezier(0.22, 1, 0.36, 1)`
  - Sliding travel (tab indicators): `cubic-bezier(0.65, 0, 0.35, 1)`
  - Continuous tech loops/drifts: `linear`
  - **Zero overshoot / bounce** on UI transitions.
- **GPU-composited properties only:** animate `transform` and `opacity` (plus `color`/`background-color`/`border-color` on hover). Never animate `width`, `height`, `top`, `left`, `margin`, or `padding`. (Inside self-contained tech demos, `clip-path` or `background-position` on small text spans is acceptable).
- **Exact distances:** linked card lift `2px`, photo zoom `1.02–1.03`, arrow icon nudge `3px`, dropdown panel drop `6px`, button hover step `1px` up (`2px` on oversized closing CTAs; none on plain text-link secondaries), press `1px` down + `scale(0.985)`.

## The hover layer

Hover effects apply only on fine-pointer devices (`@media (hover: hover) and (pointer: fine)`); keyboard `:focus-visible` mirrors the active state clearly. Every interactive element works by tap and keyboard without layout shift, rotation, skew, glow, shine sweeps, or pill glides.

| Element | Interaction | Timing |
|---|---|---|
| Primary / Secondary Button | Background shifts `14%` toward ink (outline gains subtle fill + stronger border) and lifts `1px` (`2px` oversized CTA); `:active` presses `1px` down + `scale(0.985)`; text-link secondaries keep underline and scale `0.985` only | `150ms` in, `120ms` out, `90ms` press |
| Arrow Icon | Moves `3px` right on parent hover and settles back; one consistent arrow glyph per page | `150ms` / `120ms` |
| Inline Link | Subtle `1px` hairline at rest with crisp `1px` ink underline drawing left-to-right on hover; nav/footer links draw `1px` line `4px` below text | `150ms` / `120ms` |
| Header Navigation | Dropdown menu opens after `150ms` intent, fades in with `6px` drop (entire panel together, never column-by-column), closes in `120ms`; chevron rotates `180deg` on tech, flips cleanly on other kinds | `200ms` / `120ms` |
| Current Page Link | Crisp `2px` underline bar under active nav item (`aria-current="page"`) | Static |
| Software Tabs (click only) | Sliding indicator moves strictly via `transform` (`240ms`), inverting label color cleanly; content panels swap (`<= 200ms`) inside a fixed container height (zero layout resize). Non-tech pages never use tabs | `240ms` |
| Linked Card | Lifts `2px`, border darkens one step, optional subtle hover shadow (`blur 24px`, `<= 10%` ink opacity) | `180ms` in, `120ms` out |
| Static Card (no link) | Zero hover lift or shadow change | None |
| Photo in Linked Card | Scales `1.02–1.03` inside clipped `overflow: hidden` frame (`frame` never grows, image never dims); product title underlines cleanly | `600ms` in, `400ms` out |
| Focus Ring | Solid `2px` `--accent` outline, `2px` offset, instant appearance (`transition: none`) | Instant |
| Form Field | Focus border in `--accent` with crisp `3px` subtle focus halo | `140ms` |
| UI Switches / Checkboxes (tech) | Thumb slides `16px` via `transform` with slight press stretch; check fades/scales `70% -> 100%`; instant toggle on non-tech | `180ms`, `90ms`, `160ms` |
| Copy-to-Clipboard Button (tech) | Icon swaps cleanly to checkmark in place, holds `1.5–2.0s`, reverts | `150ms` |

FAQs always render all answers expanded (`no accordions`, never animate `height` or `max-height`).

## The hero's entrance (every kind)

Once on initial load, the hero settles smoothly and stops:
- `<h1>` enters line-by-line from clean overflow masks (`700ms` per line, `80ms` stagger, `<= 240ms` span between first and last line).
- Subsequent hero column items (lead paragraph, CTAs, brief facts) fade up `12px` (`520ms`, `60ms` apart) as the headline settles.
- Hero photography settles gently from `scale(1.05)` to `1` over `1.1s` inside its frame; product UI windows settle from `scale(0.98)` over `900ms` as one unified unit (never animating individual text lines inside UI cards).
- **Non-blocking progressive safety:** never hide hero copy behind JS gates that risk blank text if scripts delay or fail; ensure CSS fallback reveals text within `<= 700ms`, and display immediately at rest without script or under `prefers-reduced-motion`. Never add splash preloaders or entry gates.

## Loops inside a card's visual (tech only)

- **One cycle = `2.5–4.0s`** (`3.2s` default), repeating cleanly. Seed every visual on its **completed state** (never start on a blank card or greyed placeholder): hold the completed UI state briefly (`~600ms`), demonstrate one focused interaction step (prompt typing, status changing, pointer clicking at `scale(0.96)`), and hold the finished state for the final `10–15%` of the cycle before gently resetting without blanking.
- **Hover / Focus Restart:** hovering or focusing a static card inside a tech group can play its single demo cycle once while hovered; a paused loop stays paused. Never zoom, tilt, or pan the UI window frame itself.
- **One Loop Per Card Group:** at most **one** feature card (or diagram) in a grid loops autonomously (`<= 1` active loop visible per screen below the hero); all sibling cards hold their completed state cleanly.
- **Micro Life Signs (inside active tech visuals only):** crisp `1s` spinner (`12–16px` resolving to check), subtle `2.4s` live ring pulse around a still dot, `1s` hard-stepped input caret inside a field, or `0.6s` subtle audio/activity level bars. Never place unmotivated pulsing dots elsewhere or blinking cursors after headlines.
- **Mobile & Reduced Motion:** on small screens (`< 768px`) and under `prefers-reduced-motion`, card loops (except an essential voice call visual if present) hold their crisp completed still state with pause buttons hidden.

## Tech visual budget

- **One timed hero/featured loop max:** at most one timed motion (UI tour, reel, lit border, live canvas, turning 3D object) in the hero or primary showcase frame. If the hero runs a live shader/effect, run zero additional timed hero loops. Never place two self-moving elements inside one `900px` viewport.
- **Optional count-up:** at most once per page (hero or one stat block), `1.0–1.2s` on load, reserving tabular width (`font-variant-numeric: tabular-nums`) so digits never shift layout. Never count-up years, prices, or phone numbers, and render the final number directly in HTML for zero-JS / reduced-motion / mobile.
- **WCAG 2.2.2 Pause Control:** any autonomous loop running longer than **5 seconds** requires a single `32px` circular pause/play toggle button (`12px` inset from bottom-right of its visual panel, or beside the card title in text column so it never occludes cropped UI). Keep the exact same size and position across cards, never over text, never on static visuals. Clicking freezes the active loop and swaps the icon to Play.
- **Visibility Gating:** pause all `requestAnimationFrame` loops and WebGL renders when off-screen (`IntersectionObserver`) or when the browser tab is hidden (`visibilitychange`). Never restart animations simply because the user scrolled past and returned.

## Scroll & Mobile Chrome

- Nothing triggers aggressive motion on scroll: no continuous scroll-scrubbed text/card reveals, no parallax text, and no scroll-jacking libraries. Single-fire reveals (where used) run once via `IntersectionObserver` with instant visible fallback under `prefers-reduced-motion`.
- The fixed header stays identical at every scroll position. The mobile bottom action bar slides up (`240ms`, instant under `prefers-reduced-motion`) only once the hero's primary CTA scrolls out of view, and steps away whenever another equivalent primary CTA or footer action enters the viewport.

## Reduced motion, no script, phones

Under `prefers-reduced-motion: reduce`, colors and hover states still respond, menus fade gently, presses shift tone rather than moving, tab/switch controls snap cleanly, underlines appear without travel, heroes stand settled immediately, all loops/effects/diagrams render their completed frame, and pause buttons stay hidden. On mobile (`< 768px`), heavy canvases degrade to static high-DPI posters with zero simulated pointer animations, while preserving the clean hero entrance.

## Never

- Scroll-jacking, continuous text parallax, or cards fading/staggering on unthrottled scroll listeners; shaders or WebGL on place, non-tech product, or service pages.
- Repeating entrance animations on every section heading, entrances longer than `1.1s`, or delayed text reveals blocking initial read.
- 3D tilting cards, scaling cards on hover, magnetic buttons, or cursor-following glow blobs.
- Auto-advancing carousels, timed auto-switching tabs, rotating announcement bars, or moving logo marquees.
- Random blinking dots, glitter, hue cycling, or scrambled text effects.
- Card demo cycles longer than `4s` or two loops inside one panel.
- Hover transitions slower than `150–180ms`, bouncy overshoot curves, delayed button clicks, animated focus rings, or animating `width`/`height`/`margin`/`padding`.
