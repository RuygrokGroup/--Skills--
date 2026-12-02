# Landing Page Visual System & Spacing Reference

> **Parent Skill:** [06-ui-conversion-landing-pages](../SKILL.md)

Complete token lookup tables for Tailwind type snapping, named text styles, spacing scale, nested corner radii, dark surfaces, and scroll-triggered tagline reveals.

---

## 1. Type Scale Snapping & Named Text Styles

Always resolve font sizes to Tailwind's default scale steps (never leave arbitrary values like `text-[19px]` or `22px`; snap down to the closest step with its paired line height):

| Class | Size | Line height |
|---|---|---|
| `text-xs` | 12px (0.75rem) | 16px |
| `text-sm` | 14px (0.875rem) | 20px |
| `text-base` | 16px (1rem) | 24px |
| `text-lg` | 18px (1.125rem) | 28px |
| `text-xl` | 20px (1.25rem) | 28px |
| `text-2xl` | 24px (1.5rem) | 32px |
| `text-3xl` | 30px (1.875rem) | 36px |
| `text-4xl` | 36px (2.25rem) | 40px |
| `text-5xl` | 48px (3rem) | 1 |
| `text-6xl` | 60px (3.75rem) | 1 |
| `text-7xl` | 72px (4.5rem) | 1 |
| `text-8xl` | 96px (6rem) | 1 |
| `text-9xl` | 128px (8rem) | 1 |

Named style classes (define once in kebab-case, e.g., `heading-1`, `body-4`, `button-md`, `caption-2`):

| Style | Scale step | Size / line height | Weight |
|---|---|---|---|
| Heading 1 | `text-6xl` | 60 / 60 | Semibold |
| Heading 2 | `text-5xl` | 48 / 48 | Semibold |
| Heading 3 | `text-4xl` | 36 / 40 | Semibold |
| Heading 4 | `text-3xl` | 30 / 36 | Semibold |
| Heading 5 | `text-2xl` | 24 / 32 | Semibold |
| Heading 6 | `text-xl` | 20 / 28 | Semibold |
| Title 1..5 | `text-xl` .. `text-xs` | paired step | Medium |
| Body 1 / 2 / 3 | `text-base` | 16 / 24 | Semibold / Medium / Regular |
| Body 4 / 5 / 6 | `text-sm` | 14 / 20 | Semibold / Medium / Regular |
| Button-lg / md / sm / Xsm | `text-lg` .. `text-xs` | paired step | Semibold |
| Caption 1..5 | `text-sm` .. `text-xs` | paired step | Medium / Regular / Semibold |

---

## 2. Spacing Tokens & Nested Radius Formula

- **Spacing Tokens:** Shared `4px` modular scale (`Spacing-0` (`0`), `Spacing-50` (`4px`), `Spacing-100` (`8px`), `Spacing-150` (`12px`), `Spacing-200` (`16px`), `Spacing-300` (`24px`), `Spacing-400` (`32px`), `Spacing-500` (`40px`), `Spacing-600` (`48px`), `Spacing-700` (`64px`), `Spacing-800` (`80px`), `Spacing-900` (`96px`), nested inside `06-ui-brand-website-craft`'s `128px` macro scale).
- **Nested Radius:** `inner radius = outer radius - gap` (e.g., card `24px` + padding `16px` -> inner image `8px`; pill `9999px` inner stays pill; zero borders on cards unless full perimeter neutral hairline; zero single-sided accent card edges).
- **Calibrated Dark Surfaces (Standalone SaaS Funnels):** `#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209` (multi-screen editorial sites use `06-ui-brand-website-craft`'s near-black `#0c0d0e`..`#141416` palette tokens).

---

## 3. Motion Curves & Scroll Tagline Reveal Specification

- **Base Curve:** `ease-[cubic-bezier(0.22,1,0.36,1)]`, `duration-500` for layout/position shifts, `duration-300` (`>=200ms`) for color/opacity hover, animating only `transform` and `opacity`.
- **Navigation Entrance:** Floating bar centered off top edge with subtle blur; mobile panel opens full-height; staggered links translate up `24px` (`Spacing-300`) fading in (`60ms` step, capped at `400ms`).
- **Section Scroll Reveals:** Rise `32px` fading `0 -> 1` over `600-800ms` once via `IntersectionObserver` / `whileInView` (zero unthrottled scroll listeners).
- **Mandatory Tagline Reveal Section:**
  - Dedicated mid/lower section (`>=2` lines in `Heading 3`-`Heading 1`, max-width `680px`, muted `25-35%` base opacity -> full text color word-by-word via `IntersectionObserver` or `requestAnimationFrame`).
  - Under `prefers-reduced-motion: reduce`, render all words at full contrast immediately.
