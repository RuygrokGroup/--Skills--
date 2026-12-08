# Landing Page Visual System & Spacing Reference

> **Parent Skill:** [06-ui-conversion-landing-pages](../SKILL.md)

Complete token lookup tables for Tailwind type snapping, named text styles, spacing scale, nested corner radii, and dark surfaces. Scroll-triggered section reveals and opacity tagline reveals are **not defaults** -- brief-only under the shared anti-AI contract ([anti-ai-tells-contract.md](anti-ai-tells-contract.md)).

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
- **Nested Radius:** `inner radius = outer radius - gap`. Marketing buttons/controls stay in the **8-16px** radius band. Zero borders on cards unless a full-perimeter neutral hairline has a job; zero single-sided accent card edges / coloured left quote bars; no divider lines inside cards.
- **Calibrated Dark Surfaces (Standalone SaaS Funnels):** `#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209` when the brief calls for dark funnels; otherwise prefer flat non-cream grounds from non-`briefOnly` brand palettes. Never default to `#F4F1EA` cream.

---

## 3. Motion Curves (defaults)

- **Base Curve:** `ease-[cubic-bezier(0.22,1,0.36,1)]`, `duration-500` for layout/position shifts, `duration-300` (`>=200ms`) for color hover, animating only `transform` and `opacity` (plus solid color/border on hover -- **no opacity-tinted body/tagline text**).
- **Navigation:** Fixed opaque header matching brand craft. Floating blurred / translucent nav bars are brief-only.
- **Hero motion:** Part 2 step 6 only -- slow float + one light sweep on the product. Nothing else animates by default.
- **Section scroll reveals / opacity tagline reveals:** **Off by default** (Set B Part 1 #19). Brief-only if explicitly requested; under `prefers-reduced-motion` always render full-contrast static text.
