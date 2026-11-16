---
name: website-seo-system
description: "Proactive build-time SEO and crawlability standard for public websites, landing pages, and search-relevant web applications. Enforces Next.js App Router metadata, sitemap.ts, robots.ts, structured data JSON-LD, Core Web Vitals (LCP <=2.5s, INP <=200ms, CLS <=0.1), and tracking setup preservation with direct gtag.js. DO NOT trigger for backend APIs (NestJS, Fastify, AWS Lambda), database schemas (Neon Postgres, Drizzle ORM), private dashboards, or internal admin applications."
metadata:
  origin: Frontend-Extra-Skills (Ruygrok Group)
---

# Website SEO System

Mandatory build-quality system for incorporating search engine discoverability, crawlability, and Core Web Vitals requirements into website engineering **as code is being designed, written, and deployed**.

This is a proactive build-time development standard, not an instruction to run an arbitrary retrospective marketing audit on every commit.

---

## 1. Triggering Guidelines & Context Boundaries

### Positive Triggers (When to Use)
- Building, editing, or routing public-facing marketing websites, ecommerce pages, blogs, docs, and public landing pages.
- Implementing Next.js App Router metadata (`metadata`, `generateMetadata`), `app/sitemap.ts`, or `app/robots.ts`.
- Creating Schema.org JSON-LD structured data in React Server Components.
- Optimizing media for Core Web Vitals (LCP priority loading, dimensions/aspect ratios for CLS).
- Implementing canonical URLs, redirects (`301`/`308`), or custom `404` error boundaries.
- Connecting or maintaining direct `gtag.js` Google Analytics event instrumentation.

### Negative Triggers (When NOT to Use)
- **Backend APIs & Lambdas:** NestJS, Fastify, AWS Lambda functions, microservices.
- **Database Engineering:** Neon Postgres, Drizzle ORM migrations, SQL queries.
- **Data & ML Pipelines:** Python, FastAPI, Apache Spark, dbt.
- **Private / Authenticated Webapps:** Private user dashboards, internal admin portals, checkout/cart sessions, settings pages.
- **Non-Website Repositories:** CLI tools, libraries, offline background jobs.

---

## 2. Next.js App Router Primitives

All public websites in the platform run on **Next.js App Router (TypeScript)** deployed via `@opennextjs/cloudflare` on Cloudflare Workers.

### A. Static & Dynamic Metadata
```typescript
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

---

### C. Server-Side Schema.org JSON-LD Injection
Inject structured data directly inside React Server Components without hydration mismatch:

```tsx
export function JsonLd({ schema }: { schema: Record<string, unknown> }) {
  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(schema) }}
    />
  );
}
```

---

## 3. Search Crawlability & Canonicalization Invariants

- **Real HTML Links:** Navigation must use crawlable HTML `<a href="...">` (or Next.js `<Link href="...">`).
- **Genuine HTTP Statuses:** Return `200` for valid content, `301`/`308` for permanent moves, `404`/`410` for missing content. Never return soft-404s.
- **Self-Referencing Canonicals:** Every genuinely indexable page should declare its preferred self-referencing canonical URL.
- **LCP Image Priority:** The primary above-the-fold/hero image must have `priority` set on Next.js `<Image>`. **NEVER lazy-load the LCP hero image**.

---

## 4. Core Web Vitals (CWV) Targets

- **Largest Contentful Paint (LCP):** `[PASS]` **<= 2.5s**
- **Interaction to Next Paint (INP):** `[PASS]` **<= 200ms**
- **Cumulative Layout Shift (CLS):** `[PASS]` **<= 0.1**

---

## 5. Tracking Setup Preservation (Strict Protocol)

- Direct `gtag.js` is standard across platform sites.
- **NEVER inject Google Tag Manager (GTM)** when direct `gtag.js` is established.
- Preserve existing measurement IDs (`G-XXXXXXXXXX`).

---

## 6. Non-Negotiable Restrictions

- `[FAIL]` **Never apply this skill to backend or internal app tasks.**
- `[FAIL]` **Never introduce Google Tag Manager when the project uses direct `gtag.js`.**
- `[FAIL]` **Never lazy-load the above-the-fold hero / LCP image.**
- `[FAIL]` **Never index authenticated dashboards or expose private customer routes to crawlers.**
- `[FAIL]` **Never fabricate schema review scores, ratings, or fake physical business addresses.**
- `[FAIL]` **Never return soft-404 pages (status 200 with "Not Found" content).**
