# Backgrounds

Better grounds come from fewer, better colours, and on technical pages from a small catalogue of subtle grounds drawn in CSS. Every site kind uses the three core ground roles; only technical pages add subtle CSS grounds.

## The three ground roles (every kind)

Section and panel backgrounds use three token roles (`--bg`, `--surface`, and a single dark inverse ground): one to three colours down the page, footer included, in the same order on mobile (`390px`). Photograph layers and the tech grounds below do not count among them.

- **Primary page ground (`--bg`):** white, or a tint of lightness `0.80` to `0.97` with low saturation (channel spread `0.12` or less), taken from the client via `library/palettes.json`: a place's walls, paper or shopfront (never one fixed off-white for every place; white for a shop that sells mostly online), a product's photo backdrop, warm greys for a service, blue-leaning or cool grey for software. It covers 55% of the page's height or more (60% on software and product). Never pure-white panels on a cream page.
- **Secondary surface (`--surface`):** the same hue (within 20 degrees), `0.06` to `0.15` darker, never under `0.70` lightness (`#ffffff` to `#f2f2ef`, `#f7f3ec` to `#ede6da`). Panels, tiles, cards, and at most one full alternating section band.
- **Dark inverse band:** lightness `0.05` or less -- near-black (`#0c0d0e` to `#141416`, lightness `<= 0.05`) or the deepest shade of the brand hue, never flat mid-charcoal (`#2a2a2e` to `#3a3a3f`), never violet. One dark body section at most (one screen tall), at the page's middle or later, never right under the hero; the footer may be dark. A dark page (primary `--bg` `0.02` or darker) and a dark hero are for tech/software/gaming only.
- **The brand band (product and place):** one section in a flat brand fill (from the product or shopfront) may replace the dark band, once, in the second half. On a place its lightness is `0.03` to `0.60` and its saturation `0.25` or more, never a neutral near-black; every word on it (heading, text, label, link) takes the colour that passes `7:1` -- darken the brand colour until it passes `7:1` for body text and `4.5:1` for labels to guarantee WCAG AAA/AA readability; the primary button is inverted. Otherwise saturated colour lives in the accent and the pictures; one mid-tone section at most, never as the primary ground.
- Grounds change in big blocks at the full section edge: never inset onto the page container alone, no border-top or rule between sections, no band inside a section (a box of 80% of its width or more with its own ground holding the heading), and no inset coloured box standing in for a ground. A frame holding a visual is fine.

## Other kinds stay flat

Product, service, and place (`site-kind: other`): every ground and panel is a flat CSS colour and photographs are shown as they are. No gradient (a hard-stop two-tone included), grain, paper, halo, texture, pattern, glass, contour, canvas, `backdrop-filter`, gradient mask, or shadow or tint on the interface. Product, service, and place archetypes stay strictly on flat neutral tokens. A hardware/product page with `site-kind: tech` is treated as tech.

## Tech: subtle CSS grounds

Subtle technical grounds drawn in pure CSS (no WebGL, no heavy script) on `<section>` containers (e.g., radial wash or faint perimeter grid behind a visual). Ink keeps `7:1` and muted `4.5:1` on every palette to guarantee readability.

- **Soft CSS washes:** subtle accent-tinted colour wash; soft radial halo behind a heading or focal visual; fine perimeter grid lines on container edges (clear behind text); subtle margin dots; rising subtle arcs for the closing section; or a slow ambient mesh gradient (`prefers-reduced-motion` holds it still).
- **Hard CSS bands:** subtle tinted surface with static CSS grain; tonal gradient melting smoothly into `--bg`; clean horizontal/vertical surface band; subtle studio field gradient; full-bleed dark photograph layer; dark horizon band with a subtle lit rim; or deep near-black with a cool focal pool (x.ai style).
- **Application Rules:**
  Apply at most one or two subtle CSS grounds per page on technical pages; keep non-tech pages strictly flat. Never stack two strong grounds as neighbours, and never apply a textured ground to a card.
- **The effect rule:** a ground with grain, dither, texture, or ambient motion counts as the page's one visual effect (`effects-usage.md`) and holds still under `prefers-reduced-motion`.
- **Lit neutral grounds (`sand`, `sky`, `sage`, `mist`):** tech only -- behind UI showcase frames or in closing statements.
- **Words on a photograph layer** sit on its calm, dark corner (configured cleanly for mobile crop too); only in the hero and one closing band (`system.md`).
- **Tints** lean toward `--accent` or neutral slate, never violet or lavender.
- A ground never changes a section's height (`layout-v4.md`); soft washes fade cleanly over ~120px, while hard bands fill the full section box; inset panels align strictly to page container column boundaries.

## Tech: crafted gradients & studio lighting

Calm and specific as a studio photograph: one light source, one palette, grain noticed only up close. Build colour ramps from palette tokens (`--bg`, `--surface`, `--ink`, `--accent`) mixed in OKLCH with low chroma (`< 0.12`). Build gradients light-first: multi-stop radials (4 to 6 eased stops in one hue so no banding shows) with optional 4-10% static grain; every dark gradient gets subtle static dither; never use a two-stop linear gradient as decoration (linear gradients only as subtle edge fades inside a cropped visual container). Grain belongs only inside the page's single permitted effect, never over UI text or photographs:

- **Lit studio sweep:** behind a cut-out or UI window -- an elliptical radial (`50-60% x 40-50%`, centred `35-42%` down), faint floor bounce, 4-6% static grain, soft contact shadow.
- **Corner glow:** dark footer, closing band, or featured pricing card -- a radial near one corner, radius `110-130%`, five eased stops.
- **Painterly field:** behind a UI window or closing band -- large soft ellipses in muted palette tones, blurred `60-120px` and cropped cleanly.
- **Spotlight floor:** hardware stage or dark hero -- soft light pool (`70%` wide) with a subtle contact shadow behind the object and dark side vignettes.
- **Product-colour wash:** hardware showcase or variant switch -- radial tint from below matching the active finish, cross-fading smoothly on click (never on scroll).
- **Ordered dither / subtle grid marks:** at most one subtle pattern per technical page (e.g., `12-18%` ink plus signs at column intersections on a dark technical band or footer, never behind body prose). Hairline ledgers use crisp 1px sibling rules at `12-15%` ink, never as dividers between main sections.
