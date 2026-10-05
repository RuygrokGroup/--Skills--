---
name: responsivedesignsystem
description: Use this skill whenever building websites, web applications, UI components, pages, or layouts that need to be responsive across different screen sizes. Triggers include: creating any visual design work with CSS, building interactive components, designing page layouts, working with Tailwind or other design systems, and any mention of mobile, tablet, responsive, or breakpoints. Reference this system before writing CSS or HTML/component code to ensure all design work follows mobile-first responsive principles and intentional breakpoint-specific layouts.
---

# responsivedesignsystem

For ALL website, UI, component, page, and layout work, follow this responsive design system. These are mandatory requirements.

BREAKPOINTS:
Mobile: viewport width <= 768px
Tablet: 768px < viewport width <= 1024px
Laptop: 1024px < viewport width <= 1920px
Desktop: viewport width > 1920px

MOBILE-FIRST APPROACH:
Start with mobile base styles. Progressively enhance using @media queries:
@media (min-width: 769px) for Tablet
@media (min-width: 1025px) for Laptop
@media (min-width: 1921px) for Desktop

DISTINCT LAYOUTS:
Design intentionally for each breakpoint. Do not assume scaling works. Change as needed:
- Number of columns
- Navigation structure
- Content alignment
- Spacing
- Typography scale
- Component arrangement
- Grid/flex behavior
- Image sizing
- Container widths
- Visibility of secondary UI
- Sidebar placement
- Card layouts
- Header/footer structure

FLUID SCALING:
Within each breakpoint, scale fluidly. Avoid fixed pixel dimensions.
Use: %, rem, em, vw, clamp(), min(), max(), minmax(), CSS Grid, Flexbox
Examples:
width: 100%;
max-width: 90rem;
padding-inline: clamp(1rem, 4vw, 4rem);
font-size: clamp(1rem, 1.5vw, 1.5rem);
grid-template-columns: repeat(auto-fit, minmax(min(100%, 18rem), 1fr));
