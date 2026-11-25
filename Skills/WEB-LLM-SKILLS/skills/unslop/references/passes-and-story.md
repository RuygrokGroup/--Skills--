# Unslop Detailed Passes, Visual Direction & Story Video

> **Attribution:** `unslop` was created by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)) and is licensed under **CC BY 4.0**. Keep this attribution in any copy or adaptation. Incorporates design studio anti-template guardrails merged from `frontend-design`.

---

## Aesthetic Direction & Anti-Slop Signature Rules

Approach every interface as a design studio giving the product a visual identity grounded in its own subject world. Spend boldness in **one memorable element**; keep chrome quiet and disciplined.

### Eliminate the Classic AI Tells
- No unmotivated cream (`#F4F1EA`) backdrops paired with high-contrast serifs and terracotta (`#D97757`) accents.
- No pitch-black surfaces paired solely with single neon acid-green or vermilion accents.
- No artificial broadsheet layouts with hairline grids and dense newspaper-like columns.
- No uniform SaaS card kits with identical border-radii, purple gradient washes, sparkles, or glowing blurs.
- No template chrome: all-caps tracked eyebrows, dot-joined meta strings (`A · B · C`), `→` appended to buttons, or unmotivated `01 / 02 / 03` numbering.

### Typography Ceiling
- 1–2 distinct font families maximum; explicit scale (*The Elements of Typographic Style* / tokenized project scale); comfortable body measure (<80 chars per line).

---

## Pass-by-Pass Craft Rules (Passes 1–9 Details)

### 1. Spacing
- Align strictly to a 4px grid (`28`, `104`, etc. allowed; 2px nudges inside compact controls allowed; exact odd centering allowed).
- Equal items share equal sizes: list rows share height and gap; sibling cards share padding.
- Space shows hierarchy: internal group gaps stay tighter than section gaps; icons align in one column, labels on one baseline, numbers right-aligned (`tabular-nums`).
- Compact panels/sidebars `~16px`, cards `20–24px`, page edges `24–32px`. Navigation rows `32–36px` tall with `2–4px` gap; section label tighter to its own items (`24px` above, `8px` below). Replace random values like `mt-[13px]` or `py-[11px]`.

### 2. Color
- Build from one tinted neutral ramp (graphite, warm, or ink matching the product world) with 3 text roles (primary, secondary, muted) and 1 accent in chrome (4.5:1 text contrast minimum).
- App/dashboard chrome stays neutral; hero/marketing pages may tint surfaces further toward the world. Rich multi-color sits inside real moments (charts, photos, domain objects), not chrome.
- Dark themes: primary CTA can use off-white neutral ramp with dark text; depth comes from surface steps + quiet 6–10% hairlines rather than heavy drop shadows.
- Ban surface hue gradients, colored glows/shadows, radial blobs, neon borders, and gradient text across application UI and cards *(when building dark marketing heroes under `landing-page-design`, only a subtle single-hue neutral ink fade on `<h1>` is permitted)*.

### 3. Icons
- Replace every emoji used as a UI icon or decorative prefix with clean geometric SVG icons from one consistent library (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide` — match the repo's existing icon set; never Material Icons/Symbols on custom brand interfaces).
- Uniform size & stroke (`16–18px`, `1.5` stroke), tinted to secondary/muted text color, aligned in fixed-width icon boxes (`8–10px` gap to label).

### 4. Copy
- Headlines state concrete value for the target audience from existing product facts; zero exclamation marks (`!`, `!!`) or unprompted greetings (`Welcome back...`).
- Concise labels (`Search`), specific comparisons (`+12% vs last month`), no periods on short labels/buttons/captions.
- Strip hype filler (`supercharge`, `seamless`, `unlock`, `magic`, `revolutionize`, `game-changing`, `AI-powered` fluff), invented stats (`10,000+ teams`), or `PRO`/`New` sparkle badges. Real plausible sample data only.

### 5. Type
- Character-fitted font pairing (1 UI family + at most 1 partner mono or display family), weights `400` and `500` (`600` rarely; zero `700–900` slabs, zero italics for emphasis), hierarchy driven by size + color.
- Sentence case everywhere (strip uppercase tracked metadata labels), `tabular-nums` on numbers, positive/normal letter spacing on small text (tight tracking reserved for display headlines).

### 6. Layout & Mobile Floor
- Keep user features and section flow intact. Apps fill desktop shell proportions (`240–280px` sidebar + fluid content up to `1440–1600px`); landing scenes or asymmetric splits center text cleanly against calm space (`text-align: left` for multi-line headlines, 1 primary + max 1 secondary CTA).
- Quiet single-row navigation (logo, links, 1 action; `Log in` as plain text link).
- Mobile (`<=768px`): simplify dense tables/previews cleanly rather than shrinking them. Read-only micro-labels may go down to `11px` floor ONLY for non-interactive compact badges/previews; all interactive `<input>`, `<select>`, and `<textarea>` elements MUST stay `>= 16px` (`1rem`) on mobile to prevent iOS Safari zoom.

### 7. Details & 8. Visuals
- Nested corners: `inner radius = outer radius - padding` (minimum `4px`; controls `8–10px`, cards `12–16px`, panels `14–20px`; not everything is `9999px` pill).
- Charts carry clear visual hierarchy: one hero chart + smaller supporting ranked list/table; one highlighted series accent; quiet hairline grids.
- Stat cards show label, figure, and comparison only (no filler mini-sparklines inside KPI boxes unless the domain object itself demands it). Vary grid rhythm instead of uniform 4-column box rows.
- Strip decorative blobs/cubes/neural grids; render real product UI previews or true domain visuals. Consult [references/refs.md](refs.md) and [references/visuals.md](visuals.md).

### 9. Motion
- Strip `animate-pulse`/`animate-ping` on static elements, breathing glows, shimmer headings, `transition-all`, bouncy springs, and `hover:scale` on cards.
- Animate strictly `transform`, `opacity`, `color`, `background-color`, `border-color` (never `width`/`height`/`top`/`left`/margins). One easing curve, snappy hovers, micro-press (`scale`), max one calm load entrance.

---

## Story Video Recording (`scripts/story.mjs`)

Build `unslop-story/story.html` and render only when explicitly requested by the user:

1. Keep base original styles untouched (step `0`); layer `.s1`, `.s2`, ... step classes changing CSS values (not DOM structure) so transitions morph smoothly (`unslop-steps` meta tag lists step titles).
2. Fade hue gradients/glows cleanly on a separate opacity layer (`span.swap` max `8` per story; crossfade emoji-to-icon swaps without counting toward swap cap; `data-out` / `data-in` for appear/disappear beats).
3. Tag `data-gap`, `data-radius`, and up to `5` `data-slop="..."` redline overlays; set `<meta name="unslop-frame" content="0 0 960">`.
4. Render MP4 via:
   ```bash
   node skills/unslop/scripts/story.mjs unslop-story/story.html unslop-story.mp4 [--wide] [--play]
   ```
   Include small `unslop by @heydamir` attribution per CC-BY-4.0.
