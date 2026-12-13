---
name: 06-ui-technical-seo-and-cwv
description: "Stack-agnostic build-time SEO standard and technical SEO audit checklist for public websites: metadata, sitemaps, robots.txt, escaped JSON-LD, canonicals, Core Web Vitals & JS bundle profiling, and existing analytics preservation (Next.js recommended for new public sites)."
metadata:
  invocation: on-demand
---

# Website SEO System

Mandatory build-quality system for incorporating search engine discoverability, crawlability, and Core Web Vitals requirements into website engineering **as code is being designed, written, and deployed**.

This is a proactive build-time development standard, not an instruction to run an arbitrary retrospective marketing audit on every commit.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building, editing, or routing public-facing marketing websites, ecommerce pages, blogs, docs, and public landing pages.
- Implementing page metadata, canonicals, `sitemap.xml` / `sitemap.ts`, or `robots.txt` / `robots.ts` across any web framework.
- Creating Schema.org JSON-LD structured data in server-rendered or static HTML templates.
- Optimizing media, scripts, and JS bundles for Core Web Vitals (`FCP`, `LCP`, `INP`, `CLS`, `TBT`, `< 200 KB` gzipped initial JS).
- Implementing canonical URLs, redirects (`301`/`308`), or custom `404` error boundaries.
- Connecting or maintaining established analytics instrumentation (`gtag.js` or existing GTM container).

### Negative Triggers (When NOT to Use)
- **Backend APIs, Databases & Pipelines:** REST/GraphQL endpoints, database schemas/migrations, background workers.
- **Private / Authenticated Webapps:** Private user dashboards, internal admin portals, checkout/cart sessions, settings pages.
- **Non-Website Repositories:** CLI tools, libraries, offline background jobs.

---

## 2. Operating Principles: Build SEO In, Never Bolt It On

1. **Integrated Build Quality:** Consider indexing, crawlability, and semantic markup while drafting the component or route, not weeks after release.
2. **User Purpose First:** Pages must be fast, accurate, and genuinely useful to humans. Never compromise usability, accessibility, or security to stuff keywords.
3. **Respect Existing Architecture:** Reuse project-level metadata helpers, existing routing schemes, and established analytics wrappers. Never duplicate metadata systems.
4. **Preserve Tracking Infrastructure:** Preserve the project's established analytics setup (whether direct `gtag.js` or an existing GTM container); never duplicate trackers or swap analytics architectures unrequested, and never recreate Search Console properties.
5. **No Invented Claims:** Never fabricate customer reviews, aggregate ratings, staff credentials, publication dates, or fake business locations in schema markup.

---

## 3. Metadata, Sitemaps, Robots & Structured Data Primitives

These rules apply cleanly to **any** public website stack (Astro, SvelteKit, Nuxt, HTML/SSR, etc.).

> **Recommended Stack Note:** When building a new public website from scratch, **Next.js (App Router)** is recommended for its built-in Metadata API, `app/sitemap.ts` / `app/robots.ts` generation, SSR/ISR edge caching, and `<Image priority>` LCP optimization. Concrete examples below illustrate these patterns using Next.js.

### A. Static & Dynamic Metadata
```typescript
// app/(marketing)/pricing/page.tsx - Static metadata
import type { Metadata } from 'next';

export const metadata: Metadata = {
  title: 'Pricing & Plans | Platform Name',
  description: 'Transparent pricing with no hidden fees. Start free and scale as you grow.',
  alternates: {
    canonical: 'https://example.com/pricing',
  },
  openGraph: {
    title: 'Pricing & Plans | Platform Name',
    description: 'Transparent pricing with no hidden fees.',
    url: 'https://example.com/pricing',
    siteName: 'Platform Name',
    images: [{ url: 'https://example.com/og/pricing.png', width: 1200, height: 630 }],
    type: 'website',
  },
};
```

For dynamic routes (e.g. `app/(marketing)/blog/[slug]/page.tsx`), use `generateMetadata` (Next.js 15+ async `params`):
```typescript
// app/(marketing)/blog/[slug]/page.tsx - Dynamic metadata (Next.js 15+ async params)
type Props = { params: Promise<{ slug: string }> };

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { slug } = await params;
  const post = await getPostBySlug(slug);
  if (!post) return { title: 'Post Not Found' };

  return {
    title: `${post.title} | Platform Blog`,
    description: post.excerpt,
    alternates: { canonical: `https://example.com/blog/${post.slug}` },
  };
}
```

---

### B. Automated `sitemap.ts` and `robots.ts`
```typescript
// app/sitemap.ts
import type { MetadataRoute } from 'next';

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const routes = ['', '/pricing', '/about', '/features'].map((route) => ({
    url: `https://example.com${route}`,
    lastModified: new Date(),
    changeFrequency: 'weekly' as const,
    priority: route === '' ? 1.0 : 0.8,
  }));

  return routes;
}
```

```typescript
// app/robots.ts
import type { MetadataRoute } from 'next';

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: '*',
        allow: '/',
        disallow: ['/api/', '/admin/', '/dashboard/', '/auth/'],
      },
    ],
    sitemap: 'https://example.com/sitemap.xml',
  };
}
```

---

### C. Server-Side Schema.org JSON-LD Injection
Inject structured data directly inside React Server Components without hydration mismatch:

```tsx
// components/seo/JsonLd.tsx
export function JsonLd({ schema }: { schema: Record<string, unknown> }) {
  // Escape '<' so closing script sequences inside dynamic fields cannot trigger XSS.
  const serialized = JSON.stringify(schema).replace(/</g, '\\u003c');
  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: serialized }}
    />
  );
}
```

---

## 4. Search Crawlability & Canonicalization Invariants

- **Real HTML Links:** Navigation must use crawlable HTML `<a href="...">` (or Next.js `<Link href="...">`). Never use `div` click handlers with `router.push()` as the sole navigation mechanism.
- **Genuine HTTP Statuses:**
  - `200`: Valid indexable content.
  - `301` / `308`: Permanent route migration to a genuinely relevant destination.
  - `404` / `410`: Deleted content. **Never return soft-404s** (rendering a visual "not found" page with a `200` HTTP response).
- **Self-Referencing Canonicals:** Every genuinely indexable page should declare its preferred self-referencing canonical URL.
- **LCP Image Priority:** The primary above-the-fold/hero image must have `priority` set on Next.js `<Image>`. **NEVER lazy-load the LCP hero image**; lazy loading hero images degrades Core Web Vitals.
- **SSR vs. Hydrated Diff (Obscura Tier-1, optional; `$PATH` or `--resources--/core-tools/obscura`):** Compare `obscura fetch http://localhost:<port> --allow-private-network --dump original` vs. `--dump html` / `--dump assets` (or `curl`) to verify pre-JS `<title>`, canonicals, JSON-LD, and `<a href>` links; verify `301`/`308`/`404` statuses via `curl -ILs`/Playwright and CWV via Chromium.

---

## 5. Core Web Vitals (CWV) & JS Bundle Targets

Every public page must be engineered to meet Google 75th-percentile field targets and bundle budgets (see [references/cwv-and-bundle-profiling.md](references/cwv-and-bundle-profiling.md) for `lighthouse`, `webpack-bundle-analyzer`, `knip`, `web-vitals` v4 instrumentation, and report templates):

| Metric | Target | Key Engineering Lever |
| :--- | :---: | :--- |
| **First Contentful Paint (FCP)** | `[PASS]` **< 1.8s** | Inline critical CSS, eliminate render-blocking head scripts. |
| **Largest Contentful Paint (LCP)** | `[PASS]` **<= 2.5s** | Next.js `<Image priority>`, edge ISR caching, preload critical font subsets. |
| **Interaction to Next Paint (INP)** | `[PASS]` **<= 200ms** | Minimal main-thread blocking, defer non-critical hydration, lightweight state trees. |
| **Cumulative Layout Shift (CLS)** | `[PASS]` **<= 0.1** | Explicit `width`/`height` on images and video embeds, font fallback metric matching. |
| **Total Blocking Time (TBT)** | `[PASS]` **< 200ms** | Route/component code splitting, offload CPU-heavy work to workers. |
| **Initial Gzipped JS Bundle** | `[PASS]` **< 200 KB** | Tree shaking, dynamic imports, lean dependencies (`> 500 KB` red flag). |

---

## 6. Tracking Setup Preservation (Strict Protocol)

Preserve the project's established analytics setup (whether direct `gtag.js` or an existing GTM container); never duplicate trackers or swap analytics architectures unrequested:
- **Keep Existing Wrapper:** Maintain existing `gtag.js` scripts or an existing GTM container and measurement/container IDs (`G-XXXXXXXXXX` / `GTM-XXXXXXX`) without reinstalling or removing them.
- **No Unrequested GTM Injection:** Do NOT introduce GTM into a project configured for direct `gtag.js`, and do NOT strip an existing GTM container to swap to direct `gtag.js`.
- **Event Integrity:** Instrument business events using existing project event utilities (e.g. `trackEvent('lead_submit')`). Distinguish actual conversions from arbitrary clicks.

---

## 7. Change-Specific SEO Checks Matrix

Apply the relevant subset for the task at hand:

| When Changing... | Mandatory Build-Time Checks |
| :--- | :--- |
| **New Public Page / Route** | Unique `<title>`, `<meta name="description">`, `canonical`, H1, semantic headings, `sitemap.ts` entry. |
| **Route Rename / Migration** | Permanent redirect (`301`/`308`), update internal links, update `sitemap.ts`, verify no redirect chains. |
| **Images & Media** | Explicit dimensions (`width`/`height`), descriptive `alt` text (empty `alt=""` for decorative), `priority` on hero/LCP. |
| **Product / Catalog** | Durable canonical URL, structured `Product` + `Offer` JSON-LD, crawlable pagination links (no infinite-scroll-only traps). |
| **Articles / Editorial** | Single H1, `Article` JSON-LD, genuine author and publication timestamp, internal contextual links. |
| **Tracking / Analytics** | Preserve existing measurement ID, verify consent boundary, test event deduplication. |

---

## 8. Non-Negotiable Restrictions

- `[FAIL]` **Never apply this skill to backend or internal app tasks.**
- `[FAIL]` **Never duplicate trackers or swap analytics architectures (`gtag.js` <-> GTM) unrequested.**
- `[FAIL]` **Never lazy-load the above-the-fold hero / LCP image.**
- `[FAIL]` **Never index authenticated dashboards or expose private customer routes to crawlers.**
- `[FAIL]` **Never fabricate schema review scores, ratings, or fake physical business addresses.**
- `[FAIL]` **Never return soft-404 pages (status 200 with "Not Found" content).**

---

## 9. Technical SEO Audit Checklist & Report Format

When auditing an existing site/PR, prioritize findings by crawl and ranking impact:
- **`CRITICAL`:** Crawl/index blockers, conflicting `robots.txt`/meta-robots, canonical loops/broken canonicals, >2-hop redirect chains, broken internal links on key paths.
- **`HIGH`:** Missing/duplicate titles or meta descriptions, broken heading hierarchy, missing/malformed JSON-LD, Core Web Vitals regressions.
- **`MEDIUM`:** Thin content, missing image `alt` text, weak anchor text, orphan pages, keyword cannibalization.

Report actionable findings strictly grounded in actual repo files:
```text
[CRITICAL|HIGH|MEDIUM] Issue Title
Location: path/to/file.tsx:42 (or URL)
Issue: Why it hurts crawling/ranking
Fix: Exact remediation
```
