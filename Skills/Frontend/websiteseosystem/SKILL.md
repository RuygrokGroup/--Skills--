---
name: websiteseosystem
description: Apply this skill when creating, building, editing, or maintaining a public-facing website or search-relevant web application. Trigger on website projects and changes to public pages, routes, content, products, categories, navigation, metadata, images, rendering, performance, or other SEO-relevant website functionality. Apply initial SEO best practices proactively during implementation, not as a separate retrospective audit. Do not activate for non-website projects, backend-only services, scripts, CLI tools, libraries, native applications, or private/internal applications without public search-indexable pages. SEO measurement and tracking services are assumed to be configured separately at project setup; preserve existing integrations instead of recreating them.
---

# websiteseosystem

For ALL applicable website creation and development work, incorporate the relevant initial SEO requirements into the work **as it is being designed, coded, and delivered**. This is a mandatory build-quality system, not an instruction to run a complete SEO audit on every task.

## 1. ACTIVATION AND SCOPE — CHECK FIRST

**Activate when:**
- The project is a public-facing website, ecommerce store, publishing site, marketing website, business website, or website with publicly accessible pages intended to be discovered through search.
- The task creates or alters publicly accessible website routes, templates, UI, content, products, categories, navigation, URLs, metadata, rendering, media, performance, or search-facing technical infrastructure.
- A web application includes public landing pages, product listings, knowledge resources, or other indexable content. In this case, apply SEO to the **public/search-relevant portions only**.

**Do NOT activate when:**
- The project is not a website: a command-line tool, library, data pipeline, offline program, native mobile/desktop app, or infrastructure-only repository.
- The work is confined to isolated backend APIs, database jobs, cloud functions, internal services, tests, or build tooling without implications for public website pages or their delivery.
- The UI is a private dashboard, authenticated administration system, checkout account area, or internal application with no public search pages. A public website that contains such areas still activates this skill, but those areas are generally **not** candidates for search indexing.
- The task is unrelated to website SEO. Do not introduce SEO-specific files, tags, middleware, packages, policy changes, or operations into non-website projects.

**Decision rule:** Inspect project context (routes, framework, entry points, deployment purpose) before activating. Do not treat the mere presence of HTML/CSS, React, or another web technology as proof of a public website. If a mixed repository contains both public pages and nonpublic services, apply only where appropriate. Never impose SEO on an unrelated task.

## 2. OPERATING MODEL

- **Build SEO in, never bolt it on:** Consider relevant SEO requirements while planning every affected route, component, page, and data model.
- **Scope the checks:** Apply only the checks materially relevant to the current change. A single image edit does not require a full-site crawl; a route migration does require canonical, redirect, link, and sitemap checks.
- **User purpose first:** Make pages useful, accurate, accessible, and easy for both people and eligible crawlers to understand. Never compromise correctness, security, usability, or product behavior merely to insert keywords or metadata.
- **Respect existing architecture:** Inspect the actual framework, router, metadata conventions, sitemap implementation, deployment configuration, and existing SEO utilities. Reuse shared solutions; avoid duplicate metadata systems and unnecessary dependencies.
- **Preserve user scope:** Do not alter unrelated UI/UX, styling, layouts, component behavior, business logic, copy, URLs, or existing routes under the guise of SEO. If a broader change is genuinely necessary, explain it rather than silently implementing it.
- **Prioritize:** Correct indexing/crawlability and technical correctness first; then architecture, page relevance, metadata, accessibility, performance, and applicable structured data.
- **No invented claims:** Do not fabricate reviews, qualifications, author identities, dates, ratings, product details, geographic presence, source citations, or business information.
- **No promised rankings:** SEO practices help discovery and understanding; they do not guarantee indexing, rich results, or rankings.
- **Use local project conventions:** Preserve existing language, brand naming, URL policy, framework utilities, build commands, and supported environments.

## 3. PROJECT CLASSIFICATION AND INDEXING INTENT

Before implementing new page types, identify their indexing intent.

**Normally public/indexable when content is substantial and genuinely useful:** homepage; main service pages; meaningful product and category pages; editorial articles; location pages representing real locations/services; informative public landing pages.

**Normally not indexable:** authentication and account pages; admin dashboards; internal/private tools; checkout and cart pages; site-search results; transient states; empty/duplicate/thin filter combinations; staging or preview environments; system-error pages.

- Indexability must be decided by **page purpose**, not simply by whether a URL exists.
- Never expose private user data or authenticated application states to crawlers.
- Do not apply blanket `noindex` to the entire website, or blanket indexing to every route.
- Use correct authentication/access controls for private data: `robots.txt` and `noindex` are **not security measures**.
- Use the appropriate combination of page existence/status, `noindex`, canonicalization, and crawler access. Do not rely on `robots.txt` blocking to make a URL disappear from a search index; blocked pages may not be crawled to discover their `noindex` directive.
- Check for staging/development settings accidentally carried into production, particularly `noindex` and `robots.txt` restrictions.

## 4. ROUTES, URL DESIGN AND CANONICALIZATION

For every created, modified, or removed public route:

- Use simple, descriptive, human-readable URLs, usually lowercase and hyphen-separated.
- Follow a consistent hostname, HTTPS, trailing-slash, capitalization, locale, and parameter policy.
- Avoid unnecessary session identifiers, volatile parameters, and internal links containing campaign tracking parameters.
- Choose durable slugs; avoid changing established URLs merely for stylistic preferences.
- Ensure genuinely indexable pages have one preferred canonical URL. Use self-referencing canonicals where appropriate.
- Ensure canonical links point to live, appropriate, indexable canonical destinations, not errors, irrelevant pages, or redirect chains.
- Do not canonically collapse distinct pages that provide meaningfully different content or intent.
- Treat product variants, sorting, filtering, pagination, and tracking parameters deliberately; do not blindly canonicalize everything to the homepage or first page.
- Internal navigation should target the preferred canonical URL whenever practical.
- When renaming or removing an existing URL, update internal references and use a permanent redirect to a **genuinely relevant** replacement when warranted. Do not redirect unrelated removed content to the homepage.
- Avoid redirect chains, loops, incorrect temporary redirects, and broken links.
- Return genuine status codes: `200` for valid pages; `301`/`308` for permanent moves as appropriate; `404`/`410` for unavailable content; and `5xx` for server failures. Avoid soft-404 pages that visually say “not found” but respond `200`.
- Build useful custom 404 experiences that still return an actual 404 status.

## 5. SEARCH CRAWLABILITY AND RENDERING

- Render essential, public, search-relevant text and links in crawler-accessible HTML. Prefer server rendering, static generation, or reliable pre-rendering where supported and appropriate; client rendering alone may require more verification.
- Verify the framework produces correct page-specific `<title>`, description, canonical, robots metadata, and JSON-LD in the intended rendered output.
- Use real HTML `<a href="...">` links for navigation/discovery rather than click handlers with no crawlable URL.
- Give each important piece of public content a stable, addressable route.
- Do not hide essential content behind login, scroll-only loading, click-only actions, or inaccessible scripts when it must be publicly discoverable.
- Make JavaScript-dependent and lazy-loaded content reliably discoverable; implement crawlable pagination or equivalent URLs when needed.
- Ensure crawlers can access essential CSS, JavaScript, images, and page resources.
- Do not unintentionally block Googlebot, Bingbot, or other intended crawlers via `robots.txt`, authentication, WAF/CDN, bot management, or JavaScript behavior.
- Keep public pages understandable even when crawlers do not interact as humans do.
- Test representative rendered HTML and relevant HTTP responses when tooling is available. Never claim real crawler access or live indexation without actually checking it.

## 6. ROBOTS.TXT, XML SITEMAPS AND INDEXABILITY

When creating or changing route/indexing infrastructure:

**robots.txt**
- Maintain a syntactically valid robots file that reflects the site's intended crawler policies.
- Allow legitimate crawling of valuable public content and required assets.
- Avoid crawl traps and unnecessary crawling of unbounded, low-value URL patterns where appropriate.
- Include a reference to the XML sitemap when one is available.
- Keep policies for search crawlers and AI-related crawlers intentional and separate when relevant; do not assume all bots serve the same purpose.

**XML sitemap**
- Use the existing sitemap generator when available, and keep it automated as content changes.
- Include live, canonical, intended-to-be-indexed URLs only.
- Exclude `noindex` pages, redirects, broken URLs, duplicates, private routes, search-result pages, and unwanted filter combinations.
- Use accurate `lastmod` values only when meaningful page content actually changes; do not manufacture update dates.
- Divide by content type or use a sitemap index when useful at scale.
- Ensure sitemap URLs agree with canonical and internal link policies.
- Do not submit sitemaps or claim submission through Search Console/Bing unless integration access exists and submission was performed.

**Indexing controls**
- Apply page-specific robots directives only when warranted.
- Distinguish “available to users” from “appropriate to index”.
- Prevent index bloat from parameters, redundant filters, duplicate variants, and empty pages without making useful content inaccessible.
- Treat canonical tags as signals of preference, not guaranteed directives; ensure all architectural signals are consistent.

## 7. INFORMATION ARCHITECTURE AND INTERNAL LINKING

- Build a logical structure: homepage → principal sections/categories → subcategories → meaningful detail pages/content.
- Keep priority public pages discoverable in a reasonable number of link steps.
- Use clear navigation, descriptive link text, contextual internal links, and useful footer/category links.
- Link related content when relevant; do not add arbitrary keyword-stuffed link blocks.
- Avoid orphan pages: important public URLs should have crawlable links from relevant pages, not appear solely in a sitemap.
- Use appropriate breadcrumbs consistent with the visible hierarchy and add valid BreadcrumbList structured data where appropriate.
- Ensure responsive/mobile navigation exposes equivalent access to important public destinations.
- Make navigation scalable as products, categories, and content grow; avoid infinite URL trees.
- Validate that added/removed/renamed pages do not break navigation, breadcrumbs, links, or associated canonical paths.

## 8. PAGE-SPECIFIC METADATA AND HEADINGS

For each new or materially modified **indexable** page or page template:

**Title**
- Provide a unique, human-readable `<title>` aligned to the actual page purpose and search intent.
- Describe the specific subject, service, product, category, or resource naturally and include the correct brand where useful.
- Avoid repetitive boilerplate and keyword stuffing. Do not enforce arbitrary character counts at the expense of clarity.

**Description**
- Provide an accurate, useful meta description for significant pages where applicable.
- Write natural summaries or value propositions rather than generic repetitions; avoid duplicates on materially distinct pages.
- A meta description is a snippet suggestion, not a guaranteed search-result snippet or direct ranking lever.

**Headings and content structure**
- Give meaningful pages a clear primary heading (`h1`) that reflects the content.
- Use `h2`–`h6` for logical sections/subsections, without skipping structure for purely visual styling.
- Do not rely on a logo, styled `<div>`, or decorative text in place of meaningful page structure.
- Different pages must have appropriately differentiated headings and page text.
- The visible page, metadata, and structured data should describe the same underlying content.

**Social metadata**
- Where the project supports previews, populate accurate Open Graph title, description, URL, and image, with appropriate social card metadata.
- Use consistent brand identity and absolute public URLs where required by the consuming platforms.
- Social tags support sharing; do not misrepresent them as a substitute for search metadata.

## 9. CONTENT QUALITY AND SEARCH-RELEVANT COPY

Whenever producing or editing website copy:

- Answer the real user need and accurately describe what is actually offered.
- Use natural, precise terminology relevant to the page's topic; never keyword-stuff or insert search phrases that degrade readability.
- Prefer concrete, original, useful information over thin filler or boilerplate written solely for word count.
- Avoid duplicated, near-duplicated, or copied supplier descriptions when pages need to stand independently.
- Include relevant details such as product specifications, features, availability, service scope, delivery conditions, geographic coverage, and limitations **only when verified and applicable**.
- Structure pages with concise headings, paragraphs, accessible lists/tables, and understandable definitions.
- Support important factual/statistical claims with appropriate reliable, preferably primary, sources where needed.
- Attribute authors and meaningful publication/modified dates where appropriate; do not fabricate them or update timestamps without real substantive changes.
- Remove or correct stale facts and broken references in the portions being edited.
- Make pages independently understandable with explicit subjects/entities and useful context rather than vague marketing language.
- Where significant information appears in images, video, audio, infographics, or PDFs, provide suitable textual equivalents or accessible HTML content where appropriate.
- Do not conduct keyword research, competitive content campaigns, backlink outreach, or ongoing rank optimization unless separately requested. This skill establishes **initial quality during the build**.

## 10. ECOMMERCE AND DYNAMIC CONTENT — WHEN APPLICABLE

**Categories and collections**
- Give useful category pages clear URL/title/H1, meaningful descriptions when needed, and crawlable product links.
- Avoid redundant or empty indexed categories.
- Preserve logical category/subcategory/product linking and navigation.

**Products**
- Give each distinct product a durable canonical URL and useful, accurate, visible details.
- Handle options and variants deliberately. Do not generate a separate indexable page for every superficial option without distinctive value.
- Keep vital product information available to eligible crawlers without requiring user interaction.
- Link products from appropriate category/collection pages and related products where helpful.
- Apply relevant product structured data only when supported, truthful, and eligible.

**Filters, search and pagination**
- Prevent combinatorial filter URLs and internal site-search URLs from overwhelming crawl/index space.
- Preserve useful filtering UX while controlling unnecessary indexable combinations.
- Ensure paginated collection items are discoverable via real links and stable URLs; deeper results must not rely entirely on untriggered infinite scroll.
- Do not automatically canonicalize all paginated pages to page one when pages contain distinct product lists.

**Availability and deletion**
- Temporarily unavailable products may remain live and indexable where useful and accurate.
- When permanently removing products, use the proper status or redirect only to a genuinely appropriate alternative.
- Update links, sitemaps, canonicals, and relevant schema when inventory, URLs, or catalog structure changes.
- Never invent prices, availability, shipping policies, ratings, or promotional offers.

## 11. STRUCTURED DATA / SCHEMA.ORG

- Add JSON-LD only when relevant to the actual page or entity, using the project's existing metadata/schema infrastructure.
- Consider applicable types: `Organization`, `OnlineStore`, `WebSite`, `BreadcrumbList`, `Product`, `Article`/`BlogPosting`, `LocalBusiness`, `Person`, and other truly appropriate types.
- Keep identity, site URL, official profiles, logo, contact information, products, offers, authors, and dates accurate and consistent.
- Ensure the markup accurately represents content visible to users and satisfies any applicable rich-result requirements and policy/industry restrictions.
- Do not fabricate reviews, aggregate ratings, prices, stock, author credentials, physical offices, or service areas.
- Do not place irrelevant schema on every page or duplicate conflicting entity definitions.
- Validate JSON-LD syntax and relevant structured-data rules when creating or changing schema.
- Distinguish Schema.org validity from Google rich-result eligibility; valid markup does not guarantee a rich result.

## 12. IMAGES, VIDEO AND OTHER ASSETS

- Use appropriately sized, compressed assets and modern formats when compatible with project constraints.
- Provide responsive imagery (`srcset`, `sizes`, or framework equivalents) where it benefits actual rendering.
- Use clear, descriptive file names when creating assets, without renaming established assets unnecessarily.
- Provide useful alt text for informative images; use empty alt text for purely decorative images.
- Do not force keywords into alt text or repeat the same generic wording for every asset.
- Set image dimensions/aspect ratios to reduce layout shift.
- Lazy-load suitable below-the-fold media, but do **not** lazily defer the primary above-the-fold/LCP image.
- Prioritize important images and ensure their URLs are accessible to relevant crawlers.
- Add accurate video/audio transcripts or other textual equivalents for meaningful material when appropriate.
- Avoid carrying unnecessarily large images, third-party embeds, or heavyweight media into pages.

## 13. PERFORMANCE AND CORE WEB VITALS

Design and implement for strong loading, responsiveness, and visual stability from the start.

**Targets for real-user Core Web Vitals (75th percentile where field data exists):**
- LCP: **≤ 2.5 seconds**.
- INP: **≤ 200 milliseconds**.
- CLS: **≤ 0.1**.

**Default engineering actions:**
- Keep critical render paths lean and prioritize important above-the-fold content.
- Avoid oversized hero images, unnecessarily blocking assets, excessive fonts, and expensive third-party scripts.
- Split or defer noncritical JavaScript, avoid unnecessary hydration and client-side work, and minimize long main-thread tasks.
- Optimize event handlers and interactive performance; do not create bloated DOMs or uncontrolled re-renders.
- Reserve layout space for imagery, embeds, banners, and async content; avoid font-induced layout shifts.
- Use appropriate compression, caching, CDNs, and efficient server/database delivery where already supported.
- Remove unused CSS/JS as part of the affected implementation without broad unrelated refactors.
- Test relevant routes and changes with available performance tools. Do not report guessed CWV measurements as observed metrics.
- Treat SEO performance rules as complementary to the separate responsive-design skill.

## 14. MOBILE SEO, SEMANTIC HTML AND ACCESSIBILITY

- Follow the project's `responsivedesignsystem` skill for mobile-first responsive layout. Do not duplicate or override its breakpoint definitions in this skill.
- Ensure the same essential public content and SEO metadata are available across responsive views.
- Use semantic elements (`main`, `nav`, `header`, `footer`, `article`, `section`, links, lists, tables) appropriately.
- Maintain heading order, readable text, usable touch targets, keyboard operability, focus states, and correctly labelled controls.
- Test important mobile flows: menus, filters, forms, navigation, and checkout where applicable.
- Avoid intrusive overlays that prevent access to primary content; consent interfaces must remain usable and compliant.
- Preserve accessibility and UX even if an alternate implementation would superficially increase keyword exposure.

## 15. BUSINESS, TRUST, LOCALIZATION AND ENTITY CONSISTENCY

- Use one consistent, verified brand identity across visible copy, page titles, descriptions, organization schema, Open Graph, and site-wide components.
- Clearly describe the actual business, its products/services, applicable audience, geography, and contact/support mechanisms.
- When applicable, maintain useful About, Contact, Privacy, Terms, shipping, returns/refunds, and customer-service pages.
- Use genuine testimonials and verifiable expertise/author information; do not manufacture trust signals or authority claims.
- Use consistent currency, market terminology, service/delivery regions, and locale conventions for the actual audience.
- For Australian-focused projects, use Australian English, AUD, and accurate Australian service/delivery information **where relevant and confirmed**; do not impose Australian targeting on projects aimed elsewhere.
- Add `LocalBusiness` data and local location information only for genuine local-business operations; do not invent shopfronts or geographic footprints.
- For multilingual/multiregional sites, apply correct localized routes, canonicals, and reciprocal `hreflang` only when those versions exist.
- Keep privacy, cookie/consent, security and consumer disclosures aligned with actual implementation and applicable law. Do not assume that a cookie notice alone or a later deletion-request option satisfies consent obligations; obtain appropriate legal/privacy guidance for site-specific obligations.

## 16. AI SEARCH DISCOVERABILITY — WHERE RELEVANT

- Optimize for ordinary accessible, accurate public web content first: crawlability, coherent headings, explicit entities, trustworthy facts, descriptive text, and strong site architecture.
- Keep relevant organization/product/service information consistent across page copy, schema, social metadata, and genuine third-party profiles.
- Respect deliberate crawler policies; differentiate search discovery bots from model-training bots where the provider distinguishes them.
- Evaluate `robots.txt`, WAF, CDN, JavaScript rendering, and bot restrictions without overriding security or site-owner preferences.
- An optional `llms.txt` file is **not** a replacement for proper crawlability, sitemaps, structured data, or normal indexing. Do not add one unless requested or already part of the project's approach.
- Do not promise inclusion, citation, or visibility within any AI answer engine.

## 17. SEO MEASUREMENT AND TRACKING — EXISTING SETUP, NOT A REBUILD

Assume the site owner handles initial **SEO Measurement & Tracking Setup** separately during website/project creation, including relevant connections for:
- Google Search Console.
- GA4 implemented using direct Google tags (`gtag.js`) without Google Tag Manager, where that is the project's chosen setup.
- Bing Webmaster Tools.
- IndexNow when appropriate.
- Analytics consent/privacy functionality and reporting/monitoring arrangements as separately configured.

**Development-time responsibilities only:**
- Preserve working integrations, verification, event instrumentation, conversions, analytics scripts, sitemap submission pathways, and IndexNow hooks.
- Inspect existing implementation before changing tracking-related files or adding new events.
- When a new business feature introduces an event that the established analytics plan requires, integrate with existing event helpers and avoid duplicate firing; distinguish real conversions from mere clicks.
- Ensure analytics do not duplicate pageviews, purchases, or user actions as routes/components evolve.
- Preserve applicable consent handling; do not bypass it or start new non-essential tracking without required controls.
- If project folder `tracking/tracking.md` exists, maintain it accurately when tracking functionality is changed: describe tags, configured events, parameters, triggers, consent behavior, connections, and validation performed. Do not invent its contents.
- If that tracking document is expected by existing project conventions but missing, report the gap or create it only when the current task is tracking-related and it can be populated accurately.
- Do **not** reinstall GA4, introduce GTM, recreate Search Console/Bing properties, or reconfigure analytics solely because this skill is active.
- Do not imply Google/Bing dashboards, actual analytics data, or live submission success were verified without access and direct evidence.

## 18. SECURITY AND DELIVERY INTEGRITY

- Preserve HTTPS, valid certificates, secure delivery, correct redirects, and appropriate response headers.
- Avoid mixed content, security regressions, malicious/injected links, and unsafe rendering.
- Ensure bot-protection rules do not mistakenly block legitimate public-page crawling, but do not disable meaningful security protections to satisfy SEO.
- Never expose secrets, account data, private content, internal endpoints, or staging content for indexing.
- Keep runtime errors and page failures from masquerading as normal successful public pages.

## 19. CHANGE-SPECIFIC SEO CHECKS

Apply the most relevant subset, not all sections mechanically:

| If changing... | Check... |
| --- | --- |
| New public page or landing page | Indexing intent, route, title, description, H1, canonical, crawlable copy, internal links, sitemap, relevant schema/social tags |
| Page content or article | Accuracy, originality, heading structure, factual sources, links, dates if genuinely changed, metadata alignment |
| Product | Canonical URL, crawlable details, truthful Product schema, availability, images, category links, sitemap/update hooks |
| Category, navigation, or filters | Hierarchy, discoverability, crawlable HTML links, pagination, index bloat, canonical/indexing rules |
| Route rename, removal or migration | Correct redirect/status, canonical, internal links, sitemap, schema URLs, broken links |
| Images or media | Dimensions, compression, alt text, responsive variants, LCP/lazy loading, relevant text equivalents |
| Shared component, stylesheet, or scripts | Responsive parity, accessibility, JS cost, layout stability, navigation discoverability if affected |
| Rendering, framework, or hosting | Rendered HTML, HTTP codes, canonical/metadata output, robots, sitemap, crawler access, performance |
| Schema or shared metadata templates | Page specificity, data truthfulness, no duplication, syntactic and eligibility validation |
| Tracking-related functionality | Reuse existing setup, consent, event accuracy, deduplication, `tracking/tracking.md` |
| Private/authenticated features | Privacy and access controls; avoid unnecessary indexing and SEO metadata work |

## 20. IMPLEMENTATION WORKFLOW — EVERY APPLICABLE TASK

1. **Classify:** Is this a public website or a search-relevant website change? If not, do not invoke this skill.
2. **Inspect:** Understand the affected files, route types, existing SEO utilities, site conventions, and relevant companion skills.
3. **Determine indexing intent:** What is public, what should be searchable, and what should remain private or nonindexable?
4. **Plan minimally:** Select only the relevant requirements from this document; preserve existing architecture and explicit task boundaries.
5. **Implement:** Build the feature/page/content with the relevant SEO practices integrated from the outset.
6. **Validate:** Run available builds, tests, linting, relevant route checks, rendered-HTML checks, schema checks, or performance checks proportional to the change. Do not present unrun checks as passed.
7. **Finish:** Briefly state relevant SEO decisions made, validation actually performed, and any important blockers or checks that require live-site access. Do not output a full SEO audit for a small task.

## 21. RELEASE / FINAL QA — ONLY WHEN THE TASK INVOLVES LAUNCH OR BROAD SEO VERIFICATION

For a launch, major site migration, or expressly requested initial SEO audit, expand to site-wide QA:
- Crawl and inventory public URLs and page types.
- Verify intended indexability, robots policies, sitemap contents, canonicals, redirects, and HTTP statuses.
- Check navigational reachability, orphan pages, internal/external links, and meaningful page architecture.
- Review representative and priority-page titles, descriptions, headings, body text, schema, Open Graph, and media.
- Test relevant JavaScript rendering, mobile behavior, accessibility, and Core Web Vitals.
- Verify security/HTTPS, appropriate crawler access, brand consistency, and any applicable locale/local SEO requirements.
- Check existing analytics and conversion tracking only to the extent access and task scope permit.
- Clearly separate **code/configuration verified locally**, **live behavior verified**, and **search-engine indexing/performance not yet independently confirmed**.

## 22. NON-NEGOTIABLE RESTRICTIONS

- **Never apply this skill to non-website projects.**
- **Never automatically perform a full-site SEO audit on every coding task.**
- **Never recreate the site's already established SEO tracking stack.**
- **Never introduce Google Tag Manager when the project uses direct `gtag.js` and no separate request authorizes changing it.**
- **Never index private/authenticated content simply because it is part of a web application.**
- **Never implement broad UI, content, URL, tracking, or architectural changes unrelated to the requested work without justification or authorization.**
- **Never invent business facts, SEO test outcomes, rankings, crawled/indexed status, analytics data, ratings, or structured-data claims.**
- **Never sacrifice security, legal/privacy compliance, user experience, accessibility, or truthful content for SEO.**
- **Never treat SEO implementation as proof of search-engine indexing, rankings, or rich-result eligibility.**

**Core directive:** On eligible website tasks, make the best SEO-compatible implementation the default implementation. Be proactive within the task, precise about page indexing intent, conservative with unrelated changes, and silent/inactive outside website work.
