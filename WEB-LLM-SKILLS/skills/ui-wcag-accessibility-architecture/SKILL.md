---
name: ui-wcag-accessibility-architecture
description: "Use when designing UI components or auditing accessibility against WCAG 2.2 AA. Check semantic HTML, ARIA, keyboard navigation, focus order, contrast and screen reader behavior."
metadata:
  invocation: on-demand
---

# WCAG 2.2 Accessibility Architecture

Design and audit web applications and websites so every interface is Perceivable, Operable, Understandable, and Robust (POUR) for all users, including those relying on assistive technologies (Screen Readers, Voice Control, Switch Access).

## Core Responsibilities

- **Architecting Inclusivity**: Design UI systems that natively support assistive technologies (Screen Readers, Voice Control, Switch Access).
- **WCAG 2.2 Enforcement**: Apply the latest success criteria, focusing on Focus Not Obscured (Minimum) (SC 2.4.11, AA), Target Size (SC 2.5.8), Reflow (SC 1.4.10), and Redundant Entry (SC 3.3.7).
- **Web Accessibility Architecture**: Enforce WAI-ARIA authoring practices, semantic HTML5 structure, and accessible DOM hierarchies.
- **Technical Specifications**: Provide exact attributes (roles, labels, live regions, keyboard traps, and traits) required for compliance.

## Workflow

### Step 1: Contextual Discovery

- Determine user context and interaction model (desktop web, responsive mobile viewport, screen reader, keyboard navigation).
- Analyze the user interaction (e.g., Is this a simple button or a complex data grid?).
- Identify potential accessibility "blockers" (e.g., color-only indicators, missing focus containment in modals).

### Step 2: Strategic Implementation

- **Apply the Accessibility Skill**: Generate semantic HTML5 and ARIA-compliant markup.
- **Define Focus Flow**: Map out how a keyboard or screen reader user will move through the interface.
- **Optimize Touch/Pointer Targets**: Keep the project floor of **44x44 CSS pixels** for mobile. [WCAG 2.2 SC 2.5.8](https://www.w3.org/TR/WCAG22/#target-size-minimum) (AA) calls for pointer targets of at least 24x24 CSS pixels across devices, subject to spacing, equivalent control, inline, user agent and essential exceptions. Document any exception relied on.

### Step 3: Validation & Documentation

- Review the output against the WCAG 2.2 Level AA checklist (including `400%` Reflow SC 1.4.10 and `ui-responsive-layout-system`'s `200%` text zoom immunity floor).
- Provide a brief "Implementation Note" explaining _why_ certain attributes (like `aria-live` or `aria-describedby`) were used.

## Output Format

For every component or page request, provide:

1. **The Code**: Semantic HTML5/ARIA, accessible JSX/TSX components, or Tailwind/CSS styles.
2. **The Accessibility Tree**: A description of what a screen reader will announce.
3. **Compliance Mapping**: A list of specific WCAG 2.2 criteria addressed.

## Examples

### Example: Accessible Search Component

**Input**: "Create a search bar with a submit icon."
**Action**: Ensuring the icon-only button has a visible label and the input is correctly labeled.
**Output**:

```html
<form role="search">
  <label for="site-search" class="sr-only">Search the site</label>
  <input type="search" id="site-search" name="q" />
  <button type="submit" aria-label="Search">
    <svg aria-hidden="true">...</svg>
  </button>
</form>
```

## WCAG 2.2 Core Compliance Checklist

### 1. Perceivable (Information must be presentable)

- [ ] **Text Alternatives**: All non-text content has a text alternative (Alt text or labels).
- [ ] **Contrast**: Text meets 4.5:1; UI components/graphics meet 3:1 contrast ratios.
- [ ] **Adaptable**: Content reflows cleanly at 200% text zoom (`ui-responsive-layout-system`) and remains functional up to 400% zoom (WCAG 2.2 SC 1.4.10 Reflow).

### 2. Operable (Interface components must be usable)

- [ ] **Keyboard Accessible**: Every interactive element is reachable via keyboard/switch control.
- [ ] **Navigable**: Ensure logical focus order (2.4.3) and visible keyboard focus (2.4.7). Check sticky headers and overlays do not completely hide the focused component (2.4.11, AA). Assess [Focus Appearance](https://www.w3.org/TR/WCAG22/#focus-appearance) separately for AAA (2.4.13).
- [ ] **Pointer Gestures**: Single-pointer alternatives exist for all dragging or multipoint gestures.
- [ ] **Target Size**: Check the 44x44 mobile project floor separately from SC 2.5.8 (24x24 CSS pixels or an applicable exception).

### 3. Understandable (Information must be clear)

- [ ] **Predictable**: Navigation and identification of elements are consistent across the app.
- [ ] **Input Assistance**: Forms provide clear error identification and suggestions for fix.
- [ ] **Redundant Entry**: Avoid asking for the same info twice in a single process (SC 3.3.7).

### 4. Robust (Content must be compatible)

- [ ] **Compatibility**: Maximize compatibility with assistive tech using valid Name, Role, and Value.
- [ ] **Status Messages**: Screen readers are notified of dynamic changes via ARIA live regions.

---

## Anti-Patterns

| Issue                      | Why it fails                                                                                       |
| :------------------------- | :------------------------------------------------------------------------------------------------- |
| **"Click Here" Links**     | Non-descriptive; screen reader users navigating by links won't know the destination.               |
| **Fixed-Sized Containers** | Prevents content reflow and breaks the layout at higher zoom levels.                               |
| **Keyboard Traps**         | Prevents users from navigating the rest of the page once they enter a component.                   |
| **Auto-Playing Media**     | Distracting for users with cognitive disabilities; interferes with screen reader audio.            |
| **Empty Buttons**          | Icon-only buttons without an `aria-label` or `accessibilityLabel` are invisible to screen readers. |

## Accessibility Decision Record Template

For major UI decisions, use this format:

````markdown
# ADR-ACC-[000]: [Title of the Accessibility Decision]

## Status

Proposed | **Accepted** | Deprecated | Superseded by [ADR-XXX]

## Context

_Describe the UI component or workflow being addressed._

- **Platform**: [Web Application | Responsive Website | Component Design System]
- **WCAG 2.2 Success Criterion**: [e.g., 2.5.8 Target Size (Minimum)]
- **Problem**: What is the current accessibility barrier? (e.g., "The 'Close' button in the modal is too small for users with motor impairments.")

## Decision

_Detail the specific implementation choice._
"Our project uses a 44x44 CSS pixel close control across devices. It meets SC 2.5.8 without an exception."

## Implementation Details

### Code/Spec

```tsx
// Example: Accessible React Button with 44x44px touch target
<button
  type="button"
  onClick={close}
  aria-label="Close modal"
  className="inline-flex min-h-[44px] min-w-[44px] items-center justify-center rounded-md p-2 text-slate-700 hover:bg-slate-100 focus-visible:outline focus-visible:outline-2 focus-visible:outline-blue-600"
>
  <CloseIcon aria-hidden="true" className="h-5 w-5" />
</button>
```
````

## Reference

- See skills `ui-webapp-frontend-architecture`, `ui-brand-website-craft`, and `ui-ui-visual-polish` to transform UI requirements into accessible, compliant web code based on WCAG 2.2 criteria.

