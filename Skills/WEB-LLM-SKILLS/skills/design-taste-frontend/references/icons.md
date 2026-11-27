# Icons

A page that names a tool shows that tool's real logo in its authentic colours. A file card that says Google Docs
carries the Google Docs icon; a Word file carries the Word file icon. Never draw a look-alike, never put a letter in a
circle or a generic page glyph where a real icon exists. A client's own brand mark is designed, never borrowed.

Pages embed or bundle local SVG files directly; no page calls a third-party CDN at runtime for an icon.

## Where They Come From

| Set | Recommended Source | Type | Usage |
|---|---|---|---|
| `logos` | Brand official press kits / SVG repositories | Full colour SVG marks | Primary choice for tool integrations and platforms |
| `si` | Simple Icons (`simple-icons`) | One-colour SVG marks in brand hex | Clean fallback where no multi-colour mark exists |
| `file` | Document type icons | Document format marks (`docx`, `xlsx`, `pdf`) | File cards and exports |
| `ui` | Lucide (`lucide-react`, `@iconify-json/lucide`) | Crisp interface glyphs | Nav, arrows, checks, buttons, search |

Every mark remains its owner's trademark (nominative fair use). Name tools the product genuinely integrates with; never imply
unendorsed partnership. The footer carries: *"Product names and logos are trademarks of their respective owners."*

## Usage Guidelines

- **Brand or Tool Integrations:** Use the official full-colour SVG icon.
- **Interface Glyphs:** Use one consistent line set (Lucide). Glyphs are inline SVGs and inherit `currentColor`.
- **Monochrome Partner Rows:** Use single-colour (`--mono`) treatment for rows of customer or backer logos, and footer social links.
- **Dark Ground Treatment:** Black marks (GitHub, Apple, X) invert to white on dark grounds (`filter: invert(1)` or white fill).
- **No Runtime CDN Calls:** All icons must be bundled locally or embedded inline in SVG markup.

### The Violet Rule

"Never violet or lavender" is an invariant for the page's own design and gradients. A third-party logo is its owner's mark and must NOT be arbitrarily recoloured. However:
- A tool the product genuinely works with keeps its authentic colours (Stripe, Twitch, Datadog, etc.).
- The violet ban strictly governs the site's own palette, accents, and surfaces—never a third-party brand mark.
- For a dense row of customer logos, use monochrome ink (`opacity-60 hover:opacity-100`) to maintain visual harmony.

## Icon Containers & Sizing

- **Tile Container (`.ic-tile`):** A soft, neutral tile behind a logo (e.g. `bg-surface` or `bg-white/5` with a subtle border) so every brand mark reads clearly.
- **Chips & Rows:** Compact integration chips (`.ic-chip`) or list rows with icons at `20px` to `24px`.
- **Sizing Standards:** Snap strictly to standard scale: `16px`, `20px`, `24px`, `32px`, `40px`, `48px`.
- **Motion:** Icons do not spin, bounce, or cycle automatically. Hover interactions are limited to quiet tile lifts or subtle opacity shifts.
