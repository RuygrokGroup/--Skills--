# Coding Style

## Immutability (CRITICAL)

ALWAYS create new objects, NEVER mutate existing ones:

```
// Pseudocode
WRONG:  modify(original, field, value) → changes original in-place
CORRECT: update(original, field, value) → returns new copy with change
```

Rationale: Immutable data prevents hidden side effects, makes debugging easier, and enables safe concurrency.

## Core Principles

### KISS (Keep It Simple)

- Prefer the simplest solution that actually works
- Avoid premature optimization
- Optimize for clarity over cleverness

### DRY (Don't Repeat Yourself)

- Extract repeated logic into shared functions or utilities
- Avoid copy-paste implementation drift
- Introduce abstractions when repetition is real, not speculative

### YAGNI (You Aren't Gonna Need It)

- Do not build features or abstractions before they are needed
- Avoid speculative generality
- Start simple, then refactor when the pressure is real

### The Senior Engineer Simplicity Test

Ask: *"Would a senior engineer say this is overcomplicated?"* If yes, simplify.
- If 200 lines could be 50, rewrite it to 50 lines
- No abstractions or strategy patterns for single-use logic
- No speculative configurability or error handling for impossible scenarios
- Minimize code volume while preserving correctness and readability

## File Organization

MANY SMALL FILES > FEW LARGE FILES:
- High cohesion, low coupling
- 200-400 lines typical, 800 max
- Extract utilities from large modules
- Organize by feature/domain, not by type

## Error Handling

ALWAYS handle errors comprehensively:
- Handle errors explicitly at every level
- Provide user-friendly error messages in UI-facing code
- Log detailed error context on the server side
- Never silently swallow errors

## Input Validation

ALWAYS validate at system boundaries:
- Validate all user input before processing
- Use schema-based validation where available
- Fail fast with clear error messages
- Never trust external data (API responses, user input, file content)

## Naming Conventions

- Variables and functions: `camelCase` with descriptive names
- Booleans: prefer `is`, `has`, `should`, or `can` prefixes
- Interfaces, types, and components: `PascalCase`
- Constants: `UPPER_SNAKE_CASE`
- Custom hooks: `camelCase` with a `use` prefix

## Code Smells to Avoid

### Deep Nesting

Prefer early returns over nested conditionals once the logic starts stacking.

### Magic Numbers

Use named constants for meaningful thresholds, delays, and limits.

### Long Functions

Split large functions into focused pieces with clear responsibilities.

### Orthogonal Edit Immunity (Zero Drive-by Edits)

- Every changed line in a diff must trace directly to the explicit request or minimal defect mechanism
- Do NOT "improve", reformat, or re-comment adjacent or unrelated code
- Match existing style, quotes, indentation, and conventions exactly
- Remove only self-created orphaned imports or variables; leave pre-existing dead code untouched unless requested

## Anti-Slop Frontend & Interface Design Standards

When building or refining UI for websites and webapps:
- **Spacing Scale:** Strictly adhere to the 4px scale (4, 8, 12, 16, 20, 24, 32, 40, 48, 64px). Never use arbitrary one-off values (e.g., `mt-[13px]`).
- **Surface & Chrome Restraint:** Keep chrome, navigation, borders, and cards on quiet neutral ramps (Graphite, Warm, or Ink). Never use decorative purple/violet gradients, glows, or colored drop-shadows on chrome.
- **One Bright Element Law:** Confine high saturation and visual craft to 1–2 content moments (a rich chart, a rendered product object, or an authentic hero scene).
- **Icon Discipline:** Use one unified line icon set (e.g., Lucide) at consistent size and stroke. Never use emoji as UI decorations, status badges, or navigation markers.
- **RTL Readiness:** Always use CSS logical properties (`margin-inline-start`, `padding-inline-end`, `ms-*`, `me-*`, `rounded-s-*`) and isolate mixed Latin/numeric text with `<bdi>` in bidirectional layouts.
- **Numeric Formatting:** Use tabular figures (`tabular-nums`) and consistent formatting across related statistics.

## Production Website Layout & Viewport Geometry (`design-taste-frontend`)

When building marketing websites, landing pages, or platform storefronts:
- **One Section Per Screen:** At desktop (1440x900), the hero stands alone on screen 1; each subsequent section is exactly 1 or 2 screens tall (`--h: 1` or `2`). No next section header peeking over the fold.
- **Equal Margins & Edges:** Every section content block anchors to `.wrap` container boundaries or grid columns. Asymmetric margins and horizontal spills are forbidden.
- **Trade-Appropriate Effect Budget:** Shaders and 3D scenes are strictly permitted on technical/gaming pages (capped at 4 live WebGL contexts with static mobile fallbacks). Cafes, shops, studios, and professional services receive photography and typography with zero WebGL.
- **Quiet Micro-Interactions:** Linked cards lift 2px, photos zoom 1.02–1.03 inside frames, buttons step on hover and press on click. No 3D card tilt, carousels, or timed tabs.
- **No Photo Captions:** Never place explanatory captions or apologies under visuals. Credits go into one expandable footer line (`photos.mjs credits`).

## Landing Page Conversion & Copywriting Discipline (`landing-page-design`)

When building or refining marketing landing pages, public websites, or conversion funnels:
- **1:1:1 Intent Law:** One offer -> one audience -> one primary action. Never place competing CTAs above the fold.
- **Above the Fold Requirements:** Headline (outcome + audience), subheadline (clarity + specificity), single primary CTA (clear verb + what they get), one proof signal, and hero visual (max-width 680px with meaningful line breaks).
- **Benefit-First Copywriting:** Features state what it does; benefits state what that means for the customer. Write specific numbers ("Cut weekly reporting from 4 hours to 15 minutes"), never vague hype ("streamline and optimize").
- **Objection Handling as a Primary Section:** Treat objections as a structured mid-to-bottom section (FAQ 6-12 questions, risk reversal guarantee), not an afterthought footnote.
- **Nested Corner Radius Math:** When a card or shape sits inside another with a gap under 32px, enforce `inner radius = outer radius - gap` (applied when result > 2).
- **Typographic Flow:** Use `text-wrap: balance` for headings and `text-wrap: pretty` for body copy. Forbid hyphens inside sentences and single orphaned words on the last line.

## Figma Design System Hygiene (`figma-designer`)

When designing inside Figma files via Figma MCP:
- **Two-Layer Token Hierarchy:** Raw palette colors live in `Core Colors` (10+ calibrated shades per palette); all screen designs bind strictly to semantic tokens in `Color System` (with `Light` and `Dark` variable modes). Never bind directly to raw hex or Core Colors.
- **Living Foundations Canvas Frame:** Render all tokens (`Core Colors`, `Color System`, `spacing`, `radius`, text styles) in an organized `Foundations` frame on the `Foundations` page with live variable bindings so canvas samples auto-update on token edits.
- **Auto-Layout Everywhere:** Every frame containing child layers must enforce auto-layout with padding and gap bound to `spacing/*` variables (`GAP` scope).
- **Full Component State Sets:** Interactive buttons must provide all 25 variants (5 types: Primary, Secondary, Tertiary, Error, Warning x 5 states: Default, Hover, Pressed, Focus, Disabled). Inputs must provide Error and Filled states.

## Responsive Design System Breakpoints & Ergonomics (`responsive-design-system`)

When building responsive layouts, pages, components, or writing CSS/Tailwind:
- **4-Tier Breakpoint Geometry:** Mobile (`<= 768px`), Tablet (`768px < width <= 1024px`), Laptop (`1024px < width <= 1920px`), Desktop (`> 1920px`). No arbitrary one-off breakpoints.
- **Mobile-First Progressive Enhancement:** Base styles apply to Mobile; use `@media (min-width: 769px)`, `@media (min-width: 1025px)`, and `@media (min-width: 1921px)` to progressively enhance upward.
- **Container Queries for Component Autonomy:** Outer shells use `@media`; interior components (cards, sidebars, panels) use `@container` to adapt to immediate container width.
- **Mobile Touch Ergonomics:** Interactive controls must meet minimum 44x44px touch target bounds. Form inputs on mobile must have `font-size >= 16px` to prevent iOS Safari auto-zoom.
- **Fluid Math:** Prefer `clamp()`, `min()`, `max()`, and CSS Grid `auto-fit`/`minmax` over rigid fixed pixel widths. Layouts must remain fully functional at 200% text zoom.

## Frontend Architecture & UI/UX Standards (`frontend-architecture`)

When building frontend applications, components, or client interactions:
- **Architecture Split:** Public websites run Next.js App Router with ISR edge caching on Cloudflare; private web applications run Vite React SPA with CSR.
- **Zero-Value Number Input Interaction:** If a number input defaults to `0`, focus empties the field for immediate typing; defocusing an empty field reverts it back to `0`.
- **Input Constraints & Pointer Discipline:** Enforce strict min/max character limits, universal text truncation, and `cursor: pointer` on all interactive actions.
- **Optimistic UI Error Recovery:** Assume success immediately for user actions; on error, trigger a non-disruptive popup modal with an inline retry loop while keeping the user locked on their current page context.
- **The 5-State Data Contract:** Every asynchronous UI component must explicitly handle `loading`, `empty`, `error`, `ready`, and `partial` states.
- **The Zero-LocalStorage Law:** Private user tokens (WorkOS JWTs) and sensitive session data must live strictly in memory or `sessionStorage`. Storing private auth tokens in `localStorage` is strictly forbidden.

## Code Quality Checklist

Before marking work complete:
- [ ] Code is readable and well-named
- [ ] Functions are small (<50 lines)
- [ ] Files are focused (<800 lines)
- [ ] No deep nesting (>4 levels)
- [ ] Passed Senior Engineer Simplicity Test (no unrequested abstractions)
- [ ] Orthogonal edit immunity preserved (100% diff traceability, zero drive-by cleanup)
- [ ] Anti-slop frontend standards verified (4px scale, quiet chrome, one bright element)
- [ ] Production website viewport geometry verified (1440x900 screen math, equal edges, trade effect budget)
- [ ] Landing page conversion structure verified (1:1:1 intent, benefit-first copy, nested radius formula)
- [ ] Figma design token hygiene verified (2-layer tokens, auto-layout, living Foundations frame)
- [ ] Responsive breakpoints & mobile ergonomics verified (<=768px, 44x44px touch targets, no iOS zoom)
- [ ] Frontend architecture invariants verified (Zero-value inputs, 5 Data Contract states, zero-localStorage auth law)
- [ ] Proper error handling
- [ ] No hardcoded values (use constants or config)
- [ ] No mutation (immutable patterns used)
