# Diagrams

# Diagrams

Draw clean node-and-line architecture visuals for card panels (about 560 by 340) or sections (1200 by 560) using semantic SVG or structured HTML/CSS with design tokens.

## When a diagram, when a UI fragment

- **A diagram**, when the point is how things connect: the tools it reads from, one input split into
  parallel jobs, many sources into one place, two systems in sync, steps in order, regions.
- **A UI fragment**, when the point is what the user sees or does: a drafted reply, a
  calendar, a dashboard. Never a diagram of a screen.
- One diagram a section, two a page at most (tech/software; a product or service page one, held still). A
  place page has none. On a gaming page a diagram shows a system of the game (matchmaking, saves,
  stores), never in place of the game's own pictures.

## Layout Archetypes

| Layout | Shows | Archetype Use |
|---|---|---|
| `hub` | A centre and its connected tools/services; radial spokes | Hub and spokes, tool integrations |
| `ring` | Logos or regions on an orbit | App ecosystem, distributed edge regions |
| `tree` | One thing branching out | Order routing, release pipelines |
| `lanes` | One input, a core, parallel lanes (three threads) | Media processing, agent orchestration |
| `fanin`, `bowtie` | Many into one; and out to many | Warehouse telemetry, event buses |
| `sync` | Two systems, records crossing | Bi-directional data sync, save games |
| `timeline` | Steps done in turn | Pipeline onboarding, game season progression |
| `grid` | Files into a pipeline | Document processing, asset conversion |

## Implementation Standard

Build diagrams with inline SVG or styled DOM nodes with SVG connectors:
- Connector lines use hairline strokes (`stroke="var(--muted)" stroke-width="1.5"` or `2px`).
- Nodes use pill or rounded card containers with `--surface` ground and `--ink` borders.
- Real brand icons use official SVGs in original brand colors; UI glyphs use Lucide icons.

## Motion: one cycle of 2.5 to 4 s

- A diagram card's pulse is a gentle, restrained loop (single pulse of 2.5 to 4 s).
- Below the hero, two loops never share a screen.
- It pauses or holds still under `prefers-reduced-motion` and on small mobile viewports (<640px).
- The accent color highlights the active flow or pulse head; lines remain subtle hairlines.
- Never trigger motion on scroll; keep motion self-contained within the diagram panel.

## Labels plain

- Name tools plainly (Gmail, Zendesk, Stripe, GitHub).
- Use concrete action results (Reply drafted, Label printed) rather than abstract jargon ("AI orchestration engine").
- Up to 8 spokes or 12 nodes per card. A diagram that exceeds this should be a structured table or list.
- Provide accessible text alternatives via SVG `<title>` or `aria-label`.
- Zero captions under the diagram. The card title and section heading introduce the system clearly.
