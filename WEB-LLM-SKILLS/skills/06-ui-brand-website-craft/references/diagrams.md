# Diagrams (brief-only on marketing pages)

Under [anti-ai-tells-contract.md](anti-ai-tells-contract.md) Set A #17: **No architecture diagrams or node graphs on marketing pages by default.** Show the actual product UI / subject cutout instead ([product-page-default.md](product-page-default.md)).

Use this file **only when the brief explicitly requests** an architecture or node diagram.

## When a diagram (brief-asked) vs a UI fragment (default)

- **Default:** UI fragment / product cutout / photograph.
- **Brief-asked diagram:** when the point is how systems connect and the brief names that need.
- Place pages: none unless the brief asks.
- Never substitute a diagram for a screen the user actually uses.

## Layout Archetypes (brief-only)

| Layout | Shows |
|---|---|
| `hub` | Centre and connected tools |
| `ring` | Logos or regions on an orbit |
| `tree` | One thing branching out |
| `lanes` | One input, parallel lanes |
| `fanin`, `bowtie` | Many into one; out to many |
| `sync` | Two systems exchanging records |
| `timeline` | Steps in order |
| `grid` | Files into a pipeline |

## Implementation Standard

- Inline SVG or styled DOM with SVG connectors; hairline strokes in `--muted`.
- Nodes on `--surface` with `--ink` borders; official brand SVGs in real colours.
- No violet/purple gradient fills; no glow orbs unless the brief asks.
- Motion: at most one gentle 2.5-4s pulse if brief asks; hold still under `prefers-reduced-motion`.
