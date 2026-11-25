---
name: figma-designer
description: "Design inside Figma with production-grade structure via Figma MCP: two-layer color tokens (Core Colors to Color System with Light/Dark modes), text styles on the Tailwind scale, spacing and radius variables, auto-layout on all parent frames, living Foundations canvas frames with bound swatches, and complete 25-variant component state matrices."
metadata:
  invocation: proactive-model
---

# Figma Designer: Production-Grade Canvas & Token Architecture

Production-grade rules for designing inside Figma files via the Figma MCP. Governs design token hierarchy, variable bindings, auto-layout discipline, living Foundations canvas frames, and component state completeness.

## When to Trigger
- Interacting with Figma files via the Figma MCP or Figma API tools (`use_figma`, `search_design_system`, etc.).
- Creating or editing design systems, variable collections (`Core Colors`, `Color System`, `spacing`, `radius`), or text styles in Figma.
- Designing landing pages, web applications, dashboards, mobile frames, or components inside Figma.
- Building interactive component variants (Primary, Secondary, Tertiary, Error, Warning across Default, Hover, Pressed, Focus, Disabled states).
- Setting up a living `Foundations` frame on the Figma canvas that reflects bound variables.
- DO NOT trigger for writing raw application source code, backend APIs (NestJS, Fastify, AWS Lambda), or database schemas (Neon Postgres, Drizzle ORM).

## Execution Protocol
1. **Inspect First:** Check existing variables (`search_design_system`) and styles before creating new items.
2. **Foundations First:**
   - Variables: `spacing` (0-96) with `GAP` scope; `radius` (0-full) with `CORNER_RADIUS` scope.
   - Two-Layer Color System: `Core Colors` (raw palettes with 10+ shades) -> `Color System` (semantic tokens with Light/Dark variable modes).
   - Text styles: Grouped in folders (`Heading/`, `Title/`, `Body/`, `Button/`, `Caption/`) on Tailwind type scale.
3. **Canvas Foundations Frame:**
   - Place a `Foundations` frame on the `Foundations` page.
   - Auto-layout sections for `Core Colors` swatches, `Color System` 2-column Light/Dark swatches, `spacing` bars, `radius` squares, and text samples.
   - Bind all samples to their respective variables/styles so canvas auto-updates.
4. **Auto-Layout & Variable Binding:**
   - Every frame with children uses auto-layout.
   - Never type raw values for padding, gap, radius, fill, stroke, or font size. Bind to variables.
   - Designs bind strictly to `Color System` semantic tokens, never `Core Colors` directly.
5. **Component Completeness:**
   - Buttons require full 5x5 matrix (25 variants per size): Primary, Secondary, Tertiary, Error, Warning x Default, Hover, Pressed, Focus, Disabled.
   - Interactive inputs require Default, Hover, Focus, Disabled, Error, Filled.
   - Data views require Loading (skeleton), Empty, and Error states.
6. **Visual Constraints:**
   - Dark mode backgrounds: `#000000`, `#181818`, `#1F1F1F`, `#272727`, `#313131`, `#131209`.
   - No background gradients. Surfaces are flat.
   - Text gradient exception on hero heading: dark (`#FFF` -> `#9B9B9B`), light (`#000` -> `#666`).
   - Nested radius formula: `inner radius = outer radius - gap`.
   - Single typeface per file (Geist Mono allowed for code/data).
   - Icons: Phosphor, Solar, or Iconamoon (never Material Icons/Symbols).

