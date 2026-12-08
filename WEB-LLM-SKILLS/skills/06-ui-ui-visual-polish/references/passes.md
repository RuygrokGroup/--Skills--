# Unslop Detailed Passes & Visual Direction

> **Attribution:** `unslop` was created by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)) and is licensed under **CC BY 4.0**. Keep this attribution in any copy or adaptation. Incorporates design studio anti-template guardrails merged from `frontend-design`.

---

## Aesthetic Direction & Anti-Slop Signature Rules

Approach every interface as a design studio giving the product a visual identity grounded in its own subject world. Spend boldness in **one memorable element**; keep chrome quiet and disciplined.

### Eliminate the Classic AI Tells
- Enforce the shared marketing contract: [anti-ai-tells-contract.md](anti-ai-tells-contract.md).
- No cream (`#F4F1EA` and friends) as defaults; cream/serif pairings only when the brief asks (`briefOnly` palette/type entries).
- No pitch-black surfaces paired solely with single neon acid-green or vermilion accents.
- No artificial broadsheet layouts with hairline grids and dense newspaper-like columns.
- No uniform SaaS card kits with identical border-radii, purple gradient washes, sparkles, glowing blurs, 3-up icon cards, or bordered every-item chrome.
- No template chrome: eyebrows, badge pills, all-caps tracked subtitles, interpuncts (`*`), arrow characters in CTAs (-> -> > / `->`), or `01 / 02 / 03` numbering.

### Typography Ceiling
- Marketing pages: **one type family**; heading tracking `0` to `-0.02em`; comfortable body measure (<80 chars per line). Serif / Instrument Serif / second family only if the brief asks.

---

## Pass-by-Pass Craft Rules (Passes 1-9 Details)

### 1. Spacing
- Align strictly to a 4px grid (`28`, `104`, etc. allowed; 2px nudges inside compact controls allowed; exact odd centering allowed).
- Equal items share equal sizes: list rows share height and gap; sibling cards share padding.
- Space shows hierarchy: internal group gaps stay tighter than section gaps; icons align in one column, labels on one baseline, numbers right-aligned (`tabular-nums`).
- Compact panels/sidebars `~16px`, cards `20-24px`, page edges `24-32px`. Navigation rows `32-36px` tall with `2-4px` gap; section label tighter to its own items (`24px` above, `8px` below). Replace random values like `mt-[13px]` or `py-[11px]`.

### 2. Color
- Marketing: one tinted neutral ramp with **exactly two text colours** (ink + one grey) and 1 accent in chrome (4.5:1 minimum). No opacity tints on text.
- App/dashboard chrome may keep denser roles but stays neutral; rich multi-color sits inside real moments (charts, photos, domain objects), not chrome.
- Dark themes: primary CTA can use off-white neutral ramp with dark text; depth from surface steps + hairlines rather than heavy drop shadows.
- Ban surface hue gradients, colored glows/shadows, radial blobs, neon borders, cream defaults, and gradient/opacity text on marketing copy.

### 3. Icons
- Replace every emoji used as a UI icon or decorative prefix with clean geometric SVG icons from one consistent library (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide` -- match the repo's existing icon set; never Material Icons/Symbols on custom brand interfaces).
- Uniform size & stroke (`16-18px`, `1.5` stroke), tinted to secondary/muted text color, aligned in fixed-width icon boxes (`8-10px` gap to label).

### 4. Copy
- Headlines state concrete value from sourced product facts; zero `!` / greetings; no full stops on headings/titles; no decorative quiet/calm/real; no two-word sentence runs.
- Concise labels (`Search`), specific comparisons (`+12% vs last month`), no periods on short labels/buttons/captions.
- Strip hype filler, invented stats, eyebrows, badge pills, interpuncts, and arrow CTAs. Sourced numbers only; max three metrics in a marketing visual, lead with the one that matters.

### 5. Type
- Marketing: one type family (Instrument Serif / serif / second family only if brief asks). Weights `400`/`500` (`600` rarely; zero `700-900`; zero italics for emphasis). Mono only for real code / Swiss specs -- not decorative labels.
- Sentence case everywhere; heading tracking `0` to `-0.02em` only; `tabular-nums` on numbers.

### 6. Layout & Mobile Floor
- Keep user features and section flow intact. Apps fill desktop shell proportions (`240-280px` sidebar + fluid content up to `1440-1600px`); landing scenes or asymmetric splits center text cleanly against calm space (`text-align: left` for multi-line headlines, 1 primary + max 1 secondary CTA).
- Quiet single-row navigation (logo, links, 1 action; `Log in` as plain text link).
- Mobile (`<=768px`): simplify dense tables/previews cleanly rather than shrinking them. Read-only micro-labels may go down to `11px` floor ONLY for non-interactive compact badges/previews; all interactive `<input>`, `<select>`, and `<textarea>` elements MUST stay `>= 16px` (`1rem`) on mobile (`06-ui-responsive-layout-system`).

### 7. Details & 8. Visuals
- Nested corners: `inner radius = outer radius - padding` (minimum `4px`; controls/buttons `8-16px` on marketing; not everything is `9999px` pill).
- Spacing-first grouping; borders must have a job; no card-internal dividers; no coloured left quote bars; no 3-up icon card rows as defaults.
- Strip decorative blobs/cubes/neural grids/architecture diagrams/fake terminal decor; no dither/halftone on photos. Render real product UI previews. Consult [refs.md](refs.md) and [visuals.md](visuals.md). Marketing structure: [product-page-default.md](product-page-default.md).

### 9. Motion
- Strip `animate-pulse`/`animate-ping`, pulsing green live dots, fade-up-on-scroll every section, breathing glows, shimmer headings, `transition-all`, bouncy springs, and `hover:scale` on cards.
- Animate strictly `transform`, `opacity`, `color`, `background-color`, `border-color`. Marketing heroes: slow float + one light sweep on the product only (Part 2 step 6).
