# Backgrounds

Default grounds follow [anti-ai-tells-contract.md](anti-ai-tells-contract.md) and [product-page-default.md](product-page-default.md): **one flat background colour or a real photograph**, continuous down the page with **no seams or divider bands** between sections.

## Default (every trade)

- **Primary page ground (`--bg`):** one flat neutral from non-`briefOnly` entries in `library/palettes.json`. Prefer white or low-chroma neutrals that are **not** cream/beige/`#F4F1EA` and friends unless the brief explicitly asks.
- **Continuous surface:** keep one continuous ground across Part 2 + Part 3. Do not alternate `--surface` / dark / brand bands as decorative seams. Secondary `--surface` may appear inside the frosted hero dock or Swiss table rows without breaking the page ground.
- **No purple / violet / pink gradients** and **no glowing blur blobs / gradient orbs** behind content unless the brief asks (authentic third-party marks like Stripe may keep official colours).
- **No dither / halftone / grain / mesh / painterly blur fields / corner glows** as default craft. Those are brief-only.
- Grounds never change a section's height; Part 3 gaps are **140-200px** of spacing, not coloured bands.

## Hero lighting (Part 2 step 3)

- One directional key light and a grounded **contact shadow** under the product cutout.
- Flat `--bg` or a real photograph behind the stack -- not a glow orb field.

## Brief-only tech grounds

Only when the brief explicitly requests them (never as AI defaults): soft radial wash, ambient mesh, corner glow, ordered dither, grain, or dark inverse bands. Even then: never dither/halftone over authentic photographs; keep ink `7:1` and muted `4.5:1`; never violet/lavender site chrome (OKLCH hues outside `270deg-330deg` for site backgrounds/accents).

## Place / service / product

Stay on flat CSS colours and real photographs. No glass except the Part 2 hero control dock. No gradient masks or artificial scrims over photos.
