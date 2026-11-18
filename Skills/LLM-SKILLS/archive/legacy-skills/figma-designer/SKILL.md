---
name: figma-designer
description: >-
  Design inside Figma with production-grade structure via Figma MCP: two-layer color tokens (Core Colors to Color System with Light/Dark modes), text styles on the Tailwind scale, spacing and radius variables, auto-layout on all parent frames, living Foundations canvas frames with bound swatches, and complete 25-variant component state matrices. Use whenever creating, editing, or auditing designs, components, tokens, or mockups in Figma. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas (Neon Postgres, Drizzle ORM), or web application source code writing.
metadata:
  origin: ai-design-skills-main (elayadesign)
---

# Figma Designer

Production-grade rules for designing inside Figma files via the Figma MCP. These rules sit on top of base Figma MCP execution and provide strict design governance.

- **Load `figma-use` before any `use_figma` call.** It establishes Plugin API rules (color ranges, font loading, layout sizing). This skill governs the visual and architectural design system.
- For full screens and pages, also load `figma-generate-design`. For component libraries and tokens, also load `figma-generate-library`.
- Exact token names, roles, and values are detailed in the [Token Reference](#token-reference) section below. Read it before creating or binding any variable or text style.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Interacting with Figma files via the Figma MCP or Figma API tools (`use_figma`, `search_design_system`, etc.).
- Creating or editing design systems, variable collections (`Core Colors`, `Color System`, `spacing`, `radius`), or text styles in Figma.
- Designing landing pages, web applications, dashboards, mobile frames, or components inside Figma.
- Building interactive component variants (Primary, Secondary, Tertiary, Error, Warning across Default, Hover, Pressed, Focus, Disabled states).
- Setting up a living `Foundations` frame on the Figma canvas that reflects bound variables.

### Negative Triggers (When NOT to Use)
- **Direct Code Implementation:** Do NOT trigger for writing React, Next.js, HTML, or CSS code in the workspace (use `landing-page-design`, `design-taste-frontend`, or `unslop`).
- **Backend Architecture & APIs:** Do NOT trigger for NestJS controllers, Fastify plugins, or AWS Lambda handlers (use `backend-patterns` or `api-design`).
- **Database Engineering:** Do NOT trigger for Neon Postgres schemas, Drizzle ORM queries, or SQL migrations (use `database-reviewer`).
- **Authentication & Security:** Do NOT trigger for WorkOS AuthKit or SSO implementation.

---

## 2. Execution Workflow

1. **Inspect the File First:**
   List local variable collections and text styles, and query file libraries (`search_design_system`) for existing variables, styles, and components. Reuse existing assets before generating new ones.
2. **Establish Foundations if Missing:**
   Create these foundations before constructing any application screens:
   - `spacing` and `radius` variable collections
   - Two-layer color architecture: `Core Colors` collection, then `Color System` collection with `Light` and `Dark` modes
   - Text styles organized in type folders (`Heading/`, `Title/`, `Body/`, `Button/`, `Caption/`)
   - *Modes Note:* Light and Dark must be configured as variable modes, never two sets of hardcoded colors.
3. **Render Tokens on the Canvas (`Foundations` Frame):**
   Place a `Foundations` frame on the `Foundations` page (matching component frame isolation). Add an auto-layout section for each collection:
   - `Core Colors`: One row per palette, one swatch per shade.
   - `Color System`: One row per group, with Light and Dark modes side by side using explicit variable modes across two columns.
   - `spacing`: A bar per token, sized to its numeric value.
   - `radius`: A square per token, corner-styled to that radius.
   - `Text styles`: One sample line per named style.
   - **Bind the Samples:** Every swatch fill, spacing bar, radius square, and text sample must be bound to its variable/style so canvas samples auto-update when tokens change.
   - **Labels:** Label each sample with its token name and alias (e.g., `Surface/Primary -> Grayscale/870`).
4. **Build Section by Section:**
   Construct the hero first, then build subsequent sections step-by-step. Never build an entire page in a single unmonitored pass. Review or screenshot each section before proceeding.
5. **Enforce Auto-Layout Everywhere:**
   Every frame with children must use auto-layout. Padding and gaps must be bound to spacing variables, never raw numbers.
6. **Bind, Do Not Type:**
   - Bind every fill, stroke, radius, padding, and gap to a variable.
   - Every text layer must use a named text style.
   - Designs bind strictly to `Color System` semantic tokens, never to `Core Colors` directly.
7. **Self-Check Before Finishing:**
   Run the pre-flight checklist at the end of this skill, fix all failures, and report what was constructed.

---

## 3. Typography

- **Fonts:** Any specified brand font is permitted. Inspect font availability with `figma.listAvailableFontsAsync()` before loading.
- **One Typeface per File:** Use a single typeface across the file unless the prompt explicitly requests a secondary font. `Geist Mono` is permitted alongside the primary font only for code, data, or numeric UI.
- **No Italic Styles. No Ultra-Bold Weights:** Cap weights at semibold or bold; never use black/900.
- **Tailwind Type Scale Only:** 12, 14, 16, 18, 20, 24, 30, 36, 48, 60, 72, 96, 128. If an imported size falls between steps, snap to the step below and take its corresponding line height.
- **Organized Text Styles:** Group styles into folders: `Heading / Heading 1`, `Title / Title 1`, `Body / Body 1`, `Button / Button-md`, `Caption / Caption 1`.
- **Layer Hygiene:** Every text layer must use one of these styles. Never set loose font sizes or weights on layers (changing weight on a styled layer detaches the style).
- **Copy Discipline:**
  - No hyphens inside body text or labels.
  - No single orphaned word on a heading's last line. Break headings manually at meaningful phrasing points.
  - The hero heading (`Heading 1`) contains no periods. Split ideas with a line break:
    [GOOD] `See the issue` / `Decide what to fix`
    [BAD] `See the issue. Decide what to fix.`

---

## 4. Spacing

- Use only the `spacing/*` number variables: 0, 2, 4, 8, 12, 16, 24, 32, 40, 48, 64, 80, 96.
- Bind `paddingTop`, `paddingRight`, `paddingBottom`, `paddingLeft`, and `itemSpacing` via `setBoundVariable`.
- Assign spacing variables the `GAP` scope, which covers both padding and gaps.
- Main buttons use 8px vertical padding (`spacing/75`) and 12px horizontal padding (`spacing/100`).

---

## 5. Corner Radius

- Use Tailwind radius values only (0, 2, 4, 6, 8, 12, 16, 24, full/9999), defined as `radius/*` variables with the `CORNER_RADIUS` scope. Bind all corners (`topLeftRadius`, etc.).
- **Nested Radius Rule:** When a shape sits inside another frame and the gap is under 32px:
  ```
  inner radius = outer radius - gap
  ```
  Apply when result is greater than 2. Example: Card with 16px radius and 8px padding gives child element 8px radius.

---

## 6. Color Architecture: Two-Layer Token Hierarchy

### Layer 1: `Core Colors` Collection
Raw color palettes. Contains: `Primary`, `Secondary`, `Accent`, `Grayscale`, and semantic palettes `Red` (error), `Green` (success), `Yellow` (warning).
- Each palette must have at least 10 calibrated shades from `00` (near white) to `1000` (near black), with `500` as the base hue.
- Transparent neutrals live in `Grayscale-Alpha` (`700-16`, `700-24`, `700-40`, `700-64`, `700-80`) with opacity stored in the variable's opacity field.

### Layer 2: `Color System` Collection
Semantic tokens featuring `Light` and `Dark` modes. Every value in this collection is an **alias** to a `Core Colors` variable, never a raw hex code.
- Groups: `Border/`, `Surface/`, `Action/`, `Text/`, `Icon/`, `Overlay/`.
- Each role includes a base token plus necessary state variants: `-Hover`, `-Click` or `-Selected`, `-Disabled`, `-Subtle`, `-Inverted`.
- Screen designs bind **strictly** to `Color System` tokens. Brand updates then require modifying only `Core Colors`.
- Scope variables appropriately: `FRAME_FILL`/`SHAPE_FILL` for surfaces, `TEXT_FILL` for text, `STROKE_COLOR` for borders. Never leave `ALL_SCOPES`.

### Surfaces & Backgrounds
- **Dark mode backgrounds:** Restrict to `#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209`.
- **No background gradients:** All surface backgrounds are flat.
- **Hero heading gradient exception:** Left-to-right gradient strictly on text:
  - Dark theme: `#FFFFFF` -> `#9B9B9B`
  - Light theme: `#000000` -> `#666666`
  Bind both gradient stops to color variables (`boundVariables.color`).
- **Borders:** Must go all the way around or not at all. Never use single-sided borders on cards. Use a 1px rectangle filled with `Border/*` to create row dividers.

---

## 7. Contrast & Accessibility

- **Body Text:** At least 4.5:1 contrast against surface.
- **Large Text (>=24px or >=18px bold) & UI Controls:** At least 3:1 contrast.
- On gradient text, check contrast at the lightest end of the gradient.
- Never rely on color alone for state; pair with icons, labels, or weight changes.
- Mobile touch targets must measure at least 44x44px.

---

## 8. Layout

- Hero heading and subheading: Max width 680px.
- No eyebrow tags (small pill/label above heading) by default. Add only when requested.
- Desktop frames: 1440px width with centered content container of 1200px to 1280px.
- Responsive breakpoints: Provide 768px (tablet) and 390px (mobile) frames when required.
- Align shared elements across side-by-side cards: Titles, prices, lists, and buttons must align along the Y axis.

---

## 9. Icons

- Use Phosphor, Solar, or Iconamoon. Never Material Icons or Material Symbols.
- Maintain a single unified stroke weight across the entire file.
- Import icons as SVGs (`createNodeFromSvg`) and color with a bound `Icon/*` token. Never redraw icons from raw geometric primitives.

---

## 10. Components & States

- Any element used more than once must be converted into a component with exposed component properties.
- Interactive components require variants for: `Default`, `Hover`, `Pressed`, `Focus`, `Disabled`.
- Form inputs also require `Error` and `Filled` variants.
- **Button Component Sets:** Provide full 5 types x 5 states matrix (25 variants per size):
  - `Type`: `Primary` | `Secondary` | `Tertiary` | `Error` | `Warning`
  - `State`: `Default` | `Hover` | `Pressed` | `Focus` | `Disabled`
  - Bind fills to `Action/*`, borders to `Border/*`, labels to `Text/*`. Focus states include a visible 2px ring at 3:1 contrast.
- Data views include `Loading` (skeleton loader shaped like content), `Empty` (composed state), and `Error`.

---

## 11. Motion (Prototypes)

- Use Figma Smart Animate with custom cubic-bezier `0.22, 1, 0.36, 1`:
  - 500ms for layout and position transitions.
  - 300ms for color or opacity shifts.
- Never use Figma default linear or ease presets.

---

## 12. Content Realism

- **Real Draft Copy:** Draft authentic copy in the product's domain voice; never use placeholder text or generic Latin.
- **Believable Numbers & Brands:** Use industry-appropriate brand names and plausible numbers. Avoid suspiciously round figures and stock names like "Acme".
- **Banned Filler Words:** Forbid AI cliches: "revolutionize", "supercharge", "cutting edge", "effortless", "transform your workflow", "take it to the next level", "harness the power", "world class". State what the product does in plain, direct terms.
- **Sentence Case:** Enforce sentence case for headings, buttons, and badges.

---

## 13. Landing Pages Integration

When designing a marketing landing page or conversion funnel inside Figma:
- Always cross-reference and follow the `landing-page-design` skill for page structure, intake sequencing, and conversion copywriting rules (A1–A6).
- Include the mandatory large tagline reveal section as a prototype interaction with word-by-word opacity transition.
- Ensure all above-the-fold elements (headline, subheadline, primary CTA, proof signal, hero visual) conform to the 1:1:1 intent law.

---

## 14. File Hygiene

- Name every layer descriptively (`Pricing / Card / Pro`). Never leave default names like `Frame 427`, `Group 3`, or `Rectangle 1`.
- Standardize collection names: `spacing`, `radius`, `Core Colors`, `Color System`.
- Organize document pages: `Foundations`, `Components`, `Screens`.
- Place new top-level frames in clear canvas space; never overwrite or displace existing work.

---

## 15. Pre-Flight Checklist

- [ ] Every text layer uses a named text style on the Tailwind scale.
- [ ] Every padding and gap is bound to a `spacing/*` variable.
- [ ] Every radius is bound to a `radius/*` variable, and nested radii follow the formula.
- [ ] Every fill and stroke is bound to a `Color System` token (never raw hex or direct Core Color).
- [ ] `Core Colors` palettes contain at least 10 shades each; `Color System` tokens are aliases.
- [ ] `Foundations` frame displays all tokens and styles with bound samples and up-to-date labels.
- [ ] Contrast meets 4.5:1 for body and 3:1 for large text / UI elements.
- [ ] No background gradients, no single-sided card borders, no italics.
- [ ] Hero heading and subheading capped at 680px, hero heading has no periods, no unrequested eyebrows.
- [ ] Interactive components have all state variants; buttons have full 5x5 matrix.
- [ ] Icons use Phosphor, Solar, or Iconamoon at uniform stroke weight.
- [ ] Real draft copy used; no placeholder text; all layers descriptively named.

---

## Token Reference

### Spacing Variables
Collection `spacing`, `FLOAT`, scope `GAP`:
- `spacing/0`: 0
- `spacing/25`: 2
- `spacing/50`: 4
- `spacing/75`: 8
- `spacing/100`: 12
- `spacing/200`: 16
- `spacing/300`: 24
- `spacing/400`: 32
- `spacing/500`: 40
- `spacing/600`: 48
- `spacing/700`: 64
- `spacing/800`: 80
- `spacing/900`: 96

### Radius Variables
Collection `radius`, `FLOAT`, scope `CORNER_RADIUS`:
- `radius/0`: 0
- `radius/2`: 2
- `radius/4`: 4
- `radius/6`: 6
- `radius/8`: 8
- `radius/12`: 12
- `radius/16`: 16
- `radius/24`: 24
- `radius/full`: 9999

### Text Styles
Folder structure: `<Type> / <Name>`:
- `Heading / Heading 1`: `text-6xl` (60 / 60) Semibold
- `Heading / Heading 2`: `text-5xl` (48 / 48) Semibold
- `Heading / Heading 3`: `text-4xl` (36 / 40) Semibold
- `Heading / Heading 4`: `text-3xl` (30 / 36) Semibold
- `Heading / Heading 5`: `text-2xl` (24 / 32) Semibold
- `Heading / Heading 6`: `text-xl` (20 / 28) Semibold
- `Title / Title 1`: `text-xl` (20 / 28) Medium
- `Title / Title 2`: `text-lg` (18 / 28) Medium
- `Title / Title 3`: `text-base` (16 / 24) Medium
- `Title / Title 4`: `text-sm` (14 / 20) Medium
- `Title / Title 5`: `text-xs` (12 / 16) Medium
- `Body / Body 1`: `text-base` (16 / 24) Semibold
- `Body / Body 2`: `text-base` (16 / 24) Medium
- `Body / Body 3`: `text-base` (16 / 24) Regular
- `Body / Body 4`: `text-sm` (14 / 20) Semibold
- `Body / Body 5`: `text-sm` (14 / 20) Medium
- `Body / Body 6`: `text-sm` (14 / 20) Regular
- `Button / Button-lg`: `text-lg` (18 / 28) Semibold
- `Button / Button-md`: `text-base` (16 / 24) Semibold
- `Button / Button-sm`: `text-sm` (14 / 20) Semibold
- `Button / Button-Xsm`: `text-xs` (12 / 16) Semibold
- `Caption / Caption 1`: `text-sm` (14 / 20) Medium
- `Caption / Caption 2`: `text-sm` (14 / 20) Regular
- `Caption / Caption 3`: `text-xs` (12 / 16) Semibold
- `Caption / Caption 4`: `text-xs` (12 / 16) Medium
- `Caption / Caption 5`: `text-xs` (12 / 16) Regular

### Core Colors (Layer 1)
Palettes: `Primary`, `Secondary`, `Accent`, `Grayscale`, `Red` (error), `Green` (success), `Yellow` (warning).
Shades: `00`, `50`, `100`, `150`, `200`, `300`, `400`, `500` (base hue), `600`, `700`, `800`, `850`, `900`, `950`, `1000`.
`Grayscale-Alpha`: `700-16`, `700-24`, `700-40`, `700-64`, `700-80`.

### Color System Semantic Tokens (Layer 2)
Modes: `Light` and `Dark`. Every value is an alias to a Core Color.
- **Border:** `Border/Primary` (Dark: Grayscale/750), `Border/Primary-Disabled` (Grayscale/800), `Border/Primary-light` (Grayscale/700), `Border/Secondary` (Grayscale/750), `Border/Tertiary` (Grayscale/600), `Border/Action-Primary` (Primary/400), `Border/Action-Disabled` (Primary/600), `Border/Action-Secondary` (Grayscale/500), `Border/Error` (Red/400), `Border/Error-disabled` (Red/700), `Border/Success` (Green/400), `Border/Warning` (Yellow/300), `Border/Warning-Disabled` (Yellow/700).
- **Surface:** `Surface/Primary` (Dark: Grayscale/870), `Surface/Primary-Hover` (Grayscale/800), `Surface/Primary-Selected` (Grayscale/700), `Surface/Primary-subtle` (Grayscale/850), `Surface/Secondary` (Grayscale/800), `Surface/Secondary-Hover` (Grayscale/700), `Surface/Secondary-Selected` (Grayscale/700), `Surface/Secondary-Subtle` (Grayscale/750), `Surface/Tertiary` (Grayscale/600), `Surface/Tertiary-Hover` (Grayscale/450), `Surface/Accent` (Accent/500), `Surface/Accent-subtle` (Accent/200), `Surface/Info` (Primary/400), `Surface/Info-subtle` (Primary/150), `Surface/Error` (Red/500), `Surface/Error-subtle` (Red/100), `Surface/Error-Darker` (Red/700), `Surface/Inverted` (Grayscale/00), `Surface/Inverted-Hover` (Grayscale/250), `Surface/Inverted-Disabled` (Grayscale/450), `Surface/Warning` (Yellow/500), `Surface/Warning-subtle` (Yellow/100), `Surface/Warning-Hover` (Yellow/700), `Surface/Success` (Green/500), `Surface/Success-Subtle` (Green/100).
- **Action:** `Action/Primary` (Dark: Primary/500), `Action/Primary-Hover` (Primary/700), `Action/Primary-Click` (Primary/600), `Action/Primary-Disabled` (Primary/700), `Action/Secondary` (Grayscale/600), `Action/Secondary-Hover` (Grayscale/750), `Action/Secondary-Click` (Grayscale/700), `Action/Error` (Red/700), `Action/Error-Hover` (Red/800), `Action/Error-Disabled` (Red/800), `Action/Error-Subtle` (Red/150), `Action/Warning` (Yellow/500), `Action/Warning-Hover` (Yellow/700), `Action/Warning-Disabled` (Yellow/800), `Action/Warning-Subtle` (Yellow/100).
- **Text:** `Text/Primary` (Dark: Grayscale/50), `Text/Primary-Disabled` (Grayscale/750), `Text/Primary-Subtle` (Grayscale/500), `Text/Secondary` (Grayscale/200), `Text/Secondary-Disabled` (Grayscale/500), `Text/Tertiary` (Grayscale/400), `Text/Inverted` (Grayscale/850), `Text/Error` (Red/500), `Text/Error-Disabled` (Red/800), `Text/Error-Inverted` (Red/800), `Text/Error-Inverted-Disabled` (Red/200), `Text/Success` (Green/600), `Text/Success-Inverted` (Green/700), `Text/Success-Inverted-Disabled` (Green/300), `Text/Info` (Primary/350), `Text/Info-Inverted` (Primary/700), `Text/Info-Inverted-Disabled` (Primary/200), `Text/Warning` (Yellow/500), `Text/Warning-Disabled` (Yellow/800), `Text/Warning-Inverted` (Yellow/800), `Text/Warning-Inverted-Disabled` (Yellow/300).
- **Icon:** `Icon/Default` (Dark: Grayscale/50), `Icon/Secondary` (Grayscale/200), `Icon/Subtle` (Grayscale/500), `Icon/Inverted` (Grayscale/850), `Icon/Disabled` (Grayscale/750), `Icon/Error` (Red/500), `Icon/Error-Disabled` (Red/800), `Icon/Error-Inverted-Disabled` (Red/200), `Icon/Info` (Primary/350), `Icon/Info-Disabled` (Primary/200), `Icon/Warning` (Yellow/500), `Icon/Warning-Inverted` (Yellow/700), `Icon/Warning-Disabled` (Yellow/800), `Icon/Warning-Inverted-Disabled` (Yellow/300), `Icon/Success` (Green/400), `Icon/Success-Inverted-Disabled` (Green/300).
- **Overlay:** `Overlay/xs` (Grayscale-Alpha/700-16), `Overlay/sm` (Grayscale-Alpha/700-24), `Overlay/md` (Grayscale-Alpha/700-40), `Overlay/lg` (Grayscale-Alpha/700-64), `Overlay/xlg` (Grayscale-Alpha/700-80).
