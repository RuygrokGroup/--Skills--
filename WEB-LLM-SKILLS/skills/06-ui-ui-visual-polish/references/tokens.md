# Tokens

Starting values for each pass. When the project already has a good system, keep its values and only fix how they are used. These are starting points, not a house style, so let the direction move them.

## Spacing scale

4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96, 128

- Inside a control: 4 to 12
- Between related items, like rows in a list: 2 to 8
- Between groups, like a label and its list or two cards: 12 to 24
- Between sections: 32 to 64, landing sections 80 to 128
- Row heights: 32 compact, 36 default, 40 to 44 touch
- Hero: 96 to 128 from the navigation to the headline on desktop, 48 to 64 on mobile

## App layout

- Sidebar 240 to 280 wide, content fluid with page padding 24 to 32, capped around 1440 to 1600.
- Top bar or page header 56 to 64 tall.
- Navigation rows 32 to 36, gap 2 to 4, section labels 24 above and 8 below.
- Stat cards in a row share one height, usually 3 or 4 compact cards per row on desktop, numbers only.
- The main chart spans at least two thirds of the content width and is 280 to 360 tall. A second data block next to it is a list or table, narrower, not another chart.

## Neutral ramps

For apps and dashboards use graphite (or a low-chroma grey) for every surface. For **marketing / landing pages**: exactly **two text colours** -- ink + one muted grey -- plus one accent for chrome ([anti-ai-tells-contract.md](anti-ai-tells-contract.md)). Do **not** default to cream / beige / `#F4F1EA` friends (Warm cream columns below are **brief-only**). Prefer Graphite or Ink for marketing defaults.

### Dark

| Role | Graphite (default) | Ink (default) | Warm (brief-only cream-adjacent) |
| --- | --- | --- | --- |
| Deepest surface, like a sidebar | #0f0f10 | #07080d | #12110f |
| Page background | #141415 | #0b0d14 | #161513 |
| Card | #19191b | #11141c | #1c1a18 |
| Raised, like an active row or input | #232325 | #1a1e28 | #262421 |
| Hairline | ink at 8% | ink at 8% | ink at 8% |
| Ink (primary text) | #ededed | #eef0f5 | #efe9de |
| Muted (secondary text / icons) | #8a8a8f | #7e8699 | #908b81 |

### Light

| Role | Graphite (default) | Ink (default) | Warm (brief-only; not for marketing defaults) |
| --- | --- | --- | --- |
| Page background | #fafafa | #f5f7fa | #f7f4ee |
| Card | #ffffff | #ffffff | #fdfbf7 |
| Raised, like an active row or input | #f4f4f5 | #eceff4 | #efe9df |
| Hairline | ink at 8% | ink at 8% | ink at 8% |
| Ink (primary text) | #171717 | #111827 | #1f1b16 |
| Muted (secondary text / icons) | #6f6f6f | #646c7e | #70675d |

Marketing copy uses **only ink + muted** (no third "secondary" body colour; no opacity tints). Muted is for meta, captions, and attributions and passes `>= 4.5:1`. App/dashboard chrome may keep denser roles, but marketing pages stay at two text colours.

Semantic colors, toned to sit inside any ramp: positive #4cc38a on dark and #16a34a on light, negative #e5484d on dark and #dc2626 on light.

## Accent

- Keep a real brand color. A violet to blue or any other hue to hue glow gradient is slop, not a brand color, unless the user says otherwise.
- Without a brand color, take it from the world. Warm worlds suit amber, coral or ember orange. Cool worlds suit cobalt, teal or a clear sky blue. Natural worlds suit moss or sage. Avoid the purple to blue family unless the brand really is purple.
- Text on the accent reaches 4.5 to 1 contrast. Darken the accent or use dark text when it does not.
- The accent covers a few percent of the screen, like the primary action, the selection and one key figure.

## Buttons

- Hero buttons 44 to 48 tall, desktop navigation buttons 32 to 36 (on mobile/touch viewports, expand interactive hit areas to >= 44x44px via padding or `::before` pseudo-elements per `06-ui-responsive-layout-system`), padding 16 to 20 on the sides.
- Primary on dark: an off white from the ramp with dark text, or the accent. Primary on light: the primary text color as a fill with white text, or the accent.
- Secondary: the raised surface with a hairline, primary text.
- A soft top highlight like `inset 0 1px 0 rgba(255,255,255,0.12)` on dark buttons gives depth without a glow.

## Type families

Pick by the character in the direction. All of these are free, and a partner can come from any row.

| Character | Default family (marketing = one family) | Brief-only / mono |
| --- | --- | --- |
| Precise, technical, calm | Geist, IBM Plex Sans, Plus Jakarta Sans | Mono for real code only; serif partners only if brief asks |
| Warm, friendly, human | Instrument Sans, DM Sans, Figtree | Instrument Serif / Newsreader only if brief asks |
| Editorial, literary, crafted | Instrument Sans or Plus Jakarta Sans | Newsreader / Instrument Serif / Fraunces only if brief asks |
| Playful, bold | Space Grotesk, Bricolage Grotesque | Mono for real code only -- not decorative labels |

Do not default to Instrument Serif or any serif for headlines. Prefer non-`briefOnly` entries from `06-ui-brand-website-craft/library/type.json`.

For Arabic, Persian, Urdu and Hebrew, the families and sizes are in [rtl.md](rtl.md). The letter spacing values below are for Latin only.

## Type scale

| Use | Size | Line height | Weight |
| --- | --- | --- | --- |
| Small labels, meta, counts | 12 | 16 | 400, mono welcome |
| Secondary text, captions | 13 to 14 | 20 | 400 |
| Body, nav items | 14 to 15 | 20 to 22 | 400 to 500 |
| Logo wordmark | 16 to 18 | 1 | 500 to 600 |
| Hero subhead | 18 to 20 | 28 to 30 | 400, secondary color, at most 36rem wide |
| Card figures | 28 to 32 | 1 | 500, tabular |
| Page title | 28 to 36 | 1.15 | 400 to 500 |
| Hero headline | 56 to 72 desktop, 36 to 44 mobile | 1.02 to 1.08 | 400 to 500 |

Letter spacing is 0 for anything under 16px; slightly positive like 0.01em is fine for small muted text. Heading / display tracking stays between `0` and `-0.02em` -- never tighter.

## Radius

| Element | Radius |
| --- | --- |
| Keycap, tag, small button | 4 to 6 |
| Row, input, button | 8 to 10 |
| Card | 12 to 16 |
| Panel or window | 14 to 20 |

Nested radius: inner = outer - padding, never below 4. A 16px card with 8px padding holds items with an 8px radius.

## Icons

One consistent geometric SVG set matching the codebase (`Phosphor`, `Solar`, `Iconamoon`, or `Lucide`; see `06-ui-brand-website-craft/references/icons.md`), 16 or 18px, stroke 1.5, color of the muted or secondary text role, 8 to 10px gap to the label.

## Depth

- Dark: surface steps plus a hairline. An active row can carry `inset 0 1px 0 rgba(255,255,255,0.12)` as a top highlight.
- Light: `0 1px 2px rgba(0,0,0,0.05)` for small things, `0 8px 24px rgba(0,0,0,0.06)` for floating ones.

## Motion

One easing curve for everything, `cubic-bezier(0.22, 1, 0.36, 1)`.

| Use | Duration |
| --- | --- |
| Hover, press, toggles | 120 to 180ms |
| Menus, popovers, tooltips | 160 to 220ms |
| Entrances, sheets, layout changes | 300 to 500ms |
| Stagger between items | 40 to 60ms, at most six items |

- Rise distance on enter: 6 to 12px. Press scale: 0.97 to 0.98.
- Transition color, background, border, opacity and transform only.

---

Part of unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Keep this credit in copies and adaptations.
