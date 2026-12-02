# System

One cohesive design system for the whole page. Use one set of design tokens (`--bg`, `--surface`, `--ink`, `--muted`, `--accent`) and consistent component classes; never add a second grid, spacing scale, type scale, radius family, button style, card recipe, hairline, fade, or link style. One strict system per page: one button shape, one radius family, one card recipe, one hairline weight, one corner-control size, one link style, and one repeated block template. Section heights, hero frames, edges, splits, and type sizes are defined in `layout-v4.md`; backgrounds in `backgrounds.md`; hover and loop timings in `motion.md`.

## Base

- Reset box-sizing and margin cleanly: `*, *::before, *::after { box-sizing: border-box }`, `html, body { margin: 0 }`, and `<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content">`.
- **Modular spacing scale:** `4, 8, 12, 16, 24, 32, 48, 64, 96, 128px` for every margin, gap, and padding. Heading-to-content gap is `48px` (`32px` on mobile); cards sit `24px` apart (`12px` on mobile).
- Keep one consistent height per card row and per tile kind page-wide; keep sections at one or two viewport screens (`100svh` or `200svh`).
- **Skip link:** First focusable child inside `<header>` pointing to `<main id="top">`: `<a class="skip-link" href="#top">Skip to content</a>` in the page's language. Visually hidden until `:focus`, then rendered cleanly over the header corner without shifting layout alignment.
- **`<html lang>`:** Always set to the language of the brief (e.g. `"en"`, `"de"`). Screen readers rely on it, and long headings can use `hyphens: auto` for words of 10+ characters where appropriate.

## Rhythm Dimensions

Standard layout spacing across desktop (`>= 1024px`) and mobile (`< 768px`):

| Dimension | Desktop / Mobile | Use |
|---|---|---|
| Header height | `72px` / `56px` | Fixed opaque top navigation bar |
| Section top padding | `120px` / `96px` | Where the section `<h2>` begins |
| Section bottom padding | `72px` / `48px` (+ mobile bar) | Bottom clearance above section boundary |
| Container side gutter | `80px` / `24px` (`120px` on place sites `>= 1024px`) | Symmetric page container (`1280px` content max, `1200px` on place pages) |
| Hero top-to-copy gap | `48px` / `40px` (`40px` / `24px` below place photo) | Breathing room between header/photo and hero text |
| Hero bottom padding | `64px` / `24px` (+ mobile bar) | Guarantees hero CTA sits cleanly above the fold |
| Mobile bottom action bar | `64px + env(safe-area-inset-bottom)` (under `768px`) | Fixed footer bar when active; never obscures labels or links |

**Grid:** 12 columns with a `24px` gutter (`12px` under `768px`); exact column coordinates are in `layout-v4.md` section 4. A tight photograph wall may use its own grid (`0px` or `2px` gap) while keeping the base layout grid untouched.

## Type

Select the typography pairing from `library/type.json` (`"w"` indicates a variable `[min, max]` weight range; `"s"` indicates discrete static font weights `[400, 500, ...]`) and apply a strict hierarchy (`h1`, `h2`, `h3`, lead, card title, `16px` body, `14px` small, `13px` label, `38px/28px` stat). On hospitality/place pages, keep `<h2>` compact (`clamp(24px, 0.762vw + 21px, 32px)`).

- Headline and text weights follow `layout-v4.md` section 5 with tight display tracking.
- Body text (`sub-lines`, card descriptions, list items, FAQ answers) is `16px` or larger, line-height `1.5` to `1.8`, in `--ink` at `>= 7:1` contrast. `--muted` (`>= 4.5:1` contrast) is strictly for labels, dates, metadata, and a muted heading continuation (`<h2>Send invoices in minutes. <span class="muted">Clients pay by card.</span></h2>`). Large muted text (`24px+`) maintains at least `3:1` contrast. On place pages, all text stays `>= 4.5:1` (`>= 7:1` on any brand-colored band). Never use `14px` paragraphs or `15px` grey card copy.
- Keep at most one quieter small-text tier in the hero (a muted fact line or a subtle eyebrow pill above `<h1>`).
- Highlight by ink contrast, never marker-style highlights or colored text badges; accent-colored words appear at most once per page (never on place pages).
- Use sentence case everywhere; labels at `13px` weight `500` (never all-caps tracked eyebrows or small caps); italics only for quotes, attributions, and contact notes. Use curly quotes, non-breaking spaces before units (never break `"250"` from `"W"`), and cap prose lines at `62ch`. Keep page labels/notes at `13px+` (never render any compact read-only micro-badge/UI preview below the `11px` absolute floor).
- Keep one consistent size per element role across the page. A stat figure never outgrows `<h2>` or `<h1>`, even at `390px`. Every visible word is live DOM text, never baked into an image, and text never shrinks automatically to cram a box.

## Colour

- **The interface stays 90 to 95% neutral;** colour comes from photographs, real product UI, and authentic logos. Choose one near-black ink (never pure `#000`) for copy, hairlines (`12-15%` ink opacity), button outlines, UI icons, and a designed brand mark.
- **Real logos keep their authentic colours:** a client's mark or a third-party integration icon uses official SVGs (`icons.md`), never redrawn or arbitrarily tinted. A newly coined fictional client gets a simple geometric brand mark rather than a borrowed logo.
- **One accent at most,** drawn from the client's product, storefront, or `library/palettes.json`: used for the primary button (the single filled accent button per view), focus rings, interactive links, active state in UI previews, and an optional brand band. Keep accent coverage under `3%` of viewport area elsewhere; ensure label text on accent passes `>= 4.5:1` and the accent passes `>= 3:1` against the page ground.
- **Grounds:** use the three ground roles (`--bg`, `--surface`, and dark inverse/brand band) plus subtle CSS grounds on technical pages (`backgrounds.md`). Full dark pages and dark heroes belong strictly to tech/software/gaming.
- **Grade consistency:** light or dark theme is chosen once at design time or via explicit user toggle, never switched on scroll.
- **Copy over photography:** allowed only in the hero and one closing band on tech, product, or service pages--strictly over a calm, naturally dark crop area (verified on mobile crop too) or inside an opaque surface container. Never add artificial dark scrims or gradient overlays over photos; never place copy on photos on place pages.
- **Never violet or lavender:** keep OKLCH hues outside `270deg-330deg` for all site backgrounds, accents, and gradients (shift toward `255deg` blue or `345deg` rose; third-party trademarks like Stripe retain their official colors).

## Radius and Buttons

- Pick one corner-radius scale per site: `sharp` (`4px / 6px / 8px`), `soft` (`8px / 12px / 20px`, default), or `round` (`10px / 16px / 24px`) for controls, panels, and outer cards/frames. Software UI windows use one consistent radius (`12-20px`) with a `1px` border. Place/hospitality pages keep square photographs and cards (`0px` radius) with subtle `2px` button corners.
- Primary and secondary buttons share one consistent height (`44px` standard, `48px` on place pages and mobile bottom bars, including the header CTA), `16px` label text, `24px` horizontal padding, at most two buttons in a row, and full-width stacking on mobile. Keep one consistent visual family (`solid`, `pill`, `tonal`, `arrow`, or `block`) across the page. Exactly one filled button marks the primary action per view; secondary buttons share one outline/tonal style; inline links use `.link`. The closing section may feature one oversized primary button on software/product/service pages. Never mix slanted, gradient, ghost, or shadowed buttons, or introduce a third button style. Hover and press behaviour: `motion.md`.
- Where the chosen button style includes a directional arrow SVG, keep one consistent arrow icon style and apply it only to action links/buttons that navigate or trigger flow.

## Nav

- **`<header>`:** `position: fixed`, full viewport width, `72px` height (`56px` mobile), opaque background matching `--bg` (or dark inverse on dark tech navs), crisp `1px` bottom hairline from first paint, `z-index: 10`, invariant across all scroll depths (never translucent blur, shrinking, hiding on scroll, shadow-on-scroll, color flip, or floating detached pill). Nothing else on the page is sticky (except intentional multi-step sticky showcases inside their own section). The header inner container matches the exact page container width and edge lines.
- Pick one navigation layout suited to the client (`sections.md`): standard bar with mega-menu or product cards, centered links (`nav-centre`), or split left-links / centered-brand / right-action (`nav-split` for hospitality/place sites).
- **Logo:** client's official SVG, or a minimal geometric SVG mark beside the brand name at `20px` in the display font. Repeat the exact lockup in the footer.
- **Links:** four to six plain one-word nouns (`Menu`, `Rooms`, `Workshop`, `Visit`, `About`) at `15px` weight `500` that never wrap, each pointing to an on-page `#id` or existing route; at most one secondary text link when genuinely supported (e.g., `Sign in` for an app with accounts, `Gift cards` for a shop), plus the primary CTA button. Dropdown panels open cleanly after `150ms` hover intent (flat solid surface with `1px` border--no drop shadows on product/service/place pages); clicking the parent word navigates directly to its section. Mark the active page with `aria-current="page"` and a crisp `2px` underline bar.
- **Tablet (`768px-1023px`):** retain the primary CTA button beside a `44x44px` menu toggle button (styled like the secondary button), never collapsing to logo + hamburger alone.
- **Mobile (`< 768px`):** the menu toggle opens a full-screen navigation sheet (`56px` tap rows, closing on any link tap; place sites append the street address and weekly hours at the bottom). Include a fixed bottom action bar (`nav.actionbar`, required on place pages, optional elsewhere) on `--bg` with a `1px` top hairline holding one full-width (`342x48px`) primary button or two equal `48px` buttons. Keep it hidden on initial load until the hero's primary button scrolls out of view, and hide it whenever an equivalent primary CTA (or footer directions link) is visible on screen so duplicate primary actions never appear simultaneously. Mark hidden bars `inert` so focus never enters off-screen controls.

## Footer

The closing CTA and directory footer share a single final viewport-height `<footer class="closing">` (`layout-v4.md`): row 1 holds the closing action, row 2 holds the directory on one unified ground. Variants: multi-column directory (`footer-columns`), dark inverse closing footer (`footer-dark` -- one step darker than dark pages with a top hairline), lit neutral statement slab (`footer-statement`, tech only), or large-address hospitality footer (`footer-visit`).

The legal row contains: brand copyright with current year, `Privacy`, `Terms` (`Imprint` only when the brief supplies real company registration details), and a single concise credits line (`<details class="credits">` or compact credits link per `copy-rules.md`). Keep social links omitted unless real account URLs are provided in the brief.

## Cards, Lists and Forms

- Cards follow `cards.md`; one consistent height per row; never text in a box inside a box. Use borderless tiles for rooms, models, and team portraits; ruled `.rows` (`1px` bottom border per row) for menus, pricing tables, and technical specs; open un-collapsed FAQs (never accordions).
- **Opening hours:** structure cleanly as a `<dl class="hours">` of `<dt>`/`<dd>` pairs. Only highlight today's row dynamically when real hours and a real venue timezone are provided in the brief; never show a live "Open now" indicator derived from assumed placeholder hours. Ensure hours read cleanly as static HTML without JavaScript.
- **Visible placeholders:** never leave `[bracketed placeholders]`, `"(sample)"`, or broken/empty visual containers in rendered markup.

## Forms

Use one consistent form pattern for booking, enquiry, callback, and newsletter requests. If the brief specifies an external booking system URL, link directly to it instead of building a form.

- **Submission target:** wire to the client's endpoint if provided; otherwise set `action="mailto:hello@brand.example"` as an unsubmitted stand-in and list it in the handoff report for the client to wire up. Never use `action="#"`, empty `action`, or silent JavaScript `preventDefault()` stubs that fake success.
- **Sizing:** inputs `48px` tall with `14px` visible labels and `16px` input text (prevents iOS Safari auto-zoom on mobile), `44x44px` minimum tap targets, max 6 fields, stacked single-column under `768px`.
- **Visible labels:** every control has an explicit `<label for="...">` positioned above it (`"Arrival"`, `"Guests"`). Never rely on `placeholder` or `aria-label` alone.
- **Input semantics:** `type="email"` with `autocomplete="email"`, `type="tel"` only when collecting a phone number, `autocomplete="name"`, `inputmode="numeric"` for guest counts, and text inputs (rather than browser-localized `type="date"`) on non-English pages. Never block paste or disable the submit button prematurely before click.
- **Inline validation on submit:** validate on submit (never aggressively mid-typing). Mark invalid fields with `aria-invalid="true"`, bind a specific `.field__error` via `aria-describedby` explaining what to enter (`"Enter an email address with an @"`), focus the first invalid field, and announce the error count in the live status line.
- **Accessible status line:** `<p class="form__status" role="status">` directly below the submit button announcing `"Sending..."` then confirmation or error while preserving typed inputs on failure.
- **Honest confirmation:** show a sent confirmation only after a real endpoint response; a `mailto:` stand-in never displays a fake `"Thank you"` message.
- **Button & reply copy:** the submit button uses the primary CTA wording verbatim (`"Request a table"`), paired with a plain reply-time note (`"We reply within a day."`).

## Accessibility

Every page works seamlessly via keyboard and screen reader out of the box:

- **Accessible names:** every link, button, input, tab, and toggle has a clear text label or `aria-label` in the page's language (essential for icon-only buttons).
- **Images:** informative photographs carry descriptive `alt` text; purely decorative images use `alt=""`; composite live-HTML product UI mocks carry `role="img"` and a descriptive `aria-label` (or clear semantic landmarks).
- **Heading hierarchy:** step strictly one level at a time inside `<main>` (`h1` -> `h2` -> `h3`); footer column headings use `<h3>` (or `<h2>` where structurally appropriate without skipping levels).
- **Logical tab order:** natural DOM order only--never use positive `tabindex` (`> 0`).
- **Immediate focus visibility:** crisp `2px` `:focus-visible` outline in `--accent` (`>= 3:1` contrast against background), `2px` offset, with zero animation delay. Ensure `scroll-margin-top` keeps anchor-targeted or focused elements clear of the fixed `72px` header.
- **Menu toggle state:** toggle `aria-expanded` accurately on the mobile navigation button when opening/closing the drawer.

## Head Metadata

Every page's `<head>` includes:

- `<title>` formatted `"Brand: what it is for whom or where"` paired with a distinct one-sentence `<meta name="description">`.
- Open Graph & Twitter metadata (`og:title`, `og:description`, `og:type`, `og:image`, and `twitter:card="summary_large_image"`), backed by a clean `share.jpg` hero capture.
- `<link rel="icon">` pointing to the client's mark or generated `favicon.svg` rendered in `--ink`.
- `<meta name="theme-color">` matching `--bg`.
- `<link rel="canonical">` included only when the client's real production domain is known (leave commented out and document in the handoff report otherwise).

## Motion

See `motion.md`.

## Framework Integration Example (Next.js App Router + Tailwind)

1. **Token Integration (`app/globals.css`):**
   ```css
   :root {
     --bg: #0c0d0e;
     --ink: #f4f5f6;
     --accent: #ff4d00;
     --accent-ink: #0c0d0e; /* 5.85:1 on #ff4d00; on light grounds use e.g. #c23b00 with #ffffff (5.04:1) */
     --surface: #141618;
     --muted: #8e949e;
     --font-display: 'Geist', sans-serif;
     --font-text: 'Geist', sans-serif;
   }
   ```
   *(Always pair `--accent` button labels with `--accent-ink` at `>= 4.5:1` contrast.)*

2. **Viewport Container Geometry (`HeroSection`):**
   ```tsx
   export function HeroSection({ children }: { children: React.ReactNode }) {
     return (
       <section className="relative w-full min-h-[100svh] lg:h-[100svh] lg:max-h-[1080px] flex items-center justify-center">
         <div className="w-full max-w-[1440px] mx-auto px-6 md:px-12 lg:px-20">
           {children}
         </div>
       </section>
     );
   }
   ```
