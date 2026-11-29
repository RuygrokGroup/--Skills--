---
name: 04-eng--browser-e2e-testing
description: "General browser end-to-end (E2E) testing workflow: risk-prioritized journeys, semantic locators, network-state waits, authenticated storage state, flake quarantine, and trace artifacts (Playwright & browser automation examples)."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Browser End-to-End (E2E) Testing Workflow

Create, run, and maintain resilient browser E2E suites covering critical user journeys (auth, checkout/payments, CRUD, multi-step uploads) using **any** modern runner (Playwright, Cypress, Vitest browser mode, or Agent Browser — concrete examples below use Playwright).

## Execution Workflow & Quick Commands

1. **Prioritize Journeys by Risk:** `HIGH` (auth, billing, mutations) $\to$ `MEDIUM` (search, nav) $\to$ `LOW` (polish).
2. **Author Deterministically:** Follow POM + `[data-testid]` / semantic role locators; wait on network/state (`waitForResponse` / auto-wait locators), **never** `waitForTimeout()`. Keep tests fully isolated.
3. **Verify Stability & Quarantine Flakes:** Run new critical tests 3–5x locally (or `--repeat-each=10` when triaging), never skip/weaken assertions to force a green build (`04-eng--universal-engineering-standards` Floor Guard), quarantine pre-existing tracked CI flakes only with `test.fixme(true, 'Issue #...')`, and retain traces/screenshots (`trace: 'on-first-retry'`).

Detect the repository's package manager from `package.json` / lockfiles (`pnpm`, `bun`, `yarn`, or `npm`) before running commands (`<pm> exec` / `<pm> dlx` / `npx --no-install`):

```bash
# Agent Browser (when installed)
agent-browser open http://localhost:3000 && agent-browser snapshot -i

# Playwright standard execution (replace <pm> with detected package manager)
<pm> exec playwright test --trace on && <pm> exec playwright show-report
```

## Test File Organization

```
tests/
├── e2e/
│   ├── auth/
│   │   ├── login.spec.ts
│   │   ├── logout.spec.ts
│   │   └── register.spec.ts
│   ├── features/
│   │   ├── browse.spec.ts
│   │   ├── search.spec.ts
│   │   └── create.spec.ts
│   └── api/
│       └── endpoints.spec.ts
├── fixtures/
│   ├── auth.ts
│   └── data.ts
└── playwright.config.ts
```

## Page Object Model (POM)

```typescript
import { Page, Locator } from '@playwright/test'

export class ItemsPage {
  readonly page: Page
  readonly searchInput: Locator
  readonly itemCards: Locator
  readonly createButton: Locator

  constructor(page: Page) {
    this.page = page
    this.searchInput = page.locator('[data-testid="search-input"]')
    this.itemCards = page.locator('[data-testid="item-card"]')
    this.createButton = page.locator('[data-testid="create-btn"]')
  }

  async goto() {
    await this.page.goto('/items')
    await this.page.waitForLoadState('networkidle')
  }

  async search(query: string) {
    await this.searchInput.fill(query)
    await this.page.waitForResponse(resp => resp.url().includes('/api/search'))
    await this.page.waitForLoadState('networkidle')
  }

  async getItemCount() {
    return await this.itemCards.count()
  }
}
```

## Test Structure

```typescript
import { test, expect } from '@playwright/test'
import { ItemsPage } from '../../pages/ItemsPage'

test.describe('Item Search', () => {
  let itemsPage: ItemsPage

  test.beforeEach(async ({ page }) => {
    itemsPage = new ItemsPage(page)
    await itemsPage.goto()
  })

  test('should search by keyword', async ({ page }) => {
    await itemsPage.search('test')

    const count = await itemsPage.getItemCount()
    expect(count).toBeGreaterThan(0)

    await expect(itemsPage.itemCards.first()).toContainText(/test/i)
    await page.screenshot({ path: 'artifacts/search-results.png' })
  })

  test('should handle no results', async ({ page }) => {
    await itemsPage.search('xyznonexistent123')

    await expect(page.locator('[data-testid="no-results"]')).toBeVisible()
    expect(await itemsPage.getItemCount()).toBe(0)
  })
})
```

## Playwright Configuration

```typescript
import { defineConfig, devices } from '@playwright/test'

export default defineConfig({
  testDir: './tests/e2e',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  workers: process.env.CI ? 1 : undefined,
  reporter: [
    ['html', { outputFolder: 'playwright-report' }],
    ['junit', { outputFile: 'playwright-results.xml' }],
    ['json', { outputFile: 'playwright-results.json' }]
  ],
  use: {
    baseURL: process.env.BASE_URL || 'http://localhost:3000',
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
    actionTimeout: 10000,
    navigationTimeout: 30000,
  },
  projects: [
    { name: 'chromium', use: { ...devices['Desktop Chrome'] } },
    { name: 'firefox', use: { ...devices['Desktop Firefox'] } },
    { name: 'webkit', use: { ...devices['Desktop Safari'] } },
    { name: 'mobile-chrome', use: { ...devices['Pixel 5'] } },
  ],
  webServer: {
    command: 'pnpm dev', // match repo package manager (pnpm/bun/yarn/npm)
    url: 'http://localhost:3000',
    reuseExistingServer: !process.env.CI,
    timeout: 120000,
  },
})
```

## Flaky Test Patterns

### Quarantine (Floor Guard Compliant)
Per the `04-eng--universal-engineering-standards` Floor Guard, **never** add `.skip()` or `.fixme()` to silence a failing test during feature/bug work. Only use tracked `test.fixme` for pre-existing, issue-tracked infrastructure flakes or explicit environment safety guards (never to hide regressions):

```typescript
test('flaky: complex search', async ({ page }) => {
  test.fixme(true, 'Tracked flake - Issue #123')
  // test code...
})
```

### Identify Flakiness

```bash
<pm> exec playwright test tests/search.spec.ts --repeat-each=10
<pm> exec playwright test tests/search.spec.ts --retries=3
```

### Common Causes & Fixes

**Race conditions:**
```typescript
// Bad: assumes element is ready
await page.click('[data-testid="button"]')

// Good: auto-wait locator
await page.locator('[data-testid="button"]').click()
```

**Network timing:**
```typescript
// Bad: arbitrary timeout
await page.waitForTimeout(5000)

// Good: wait for specific condition
await page.waitForResponse(resp => resp.url().includes('/api/data'))
```

**Animation timing:**
```typescript
// Bad: click during animation
await page.click('[data-testid="menu-item"]')

// Good: wait for stability
await page.locator('[data-testid="menu-item"]').waitFor({ state: 'visible' })
await page.waitForLoadState('networkidle')
await page.locator('[data-testid="menu-item"]').click()
```

## Artifact Management

### Screenshots

```typescript
await page.screenshot({ path: 'artifacts/after-login.png' })
await page.screenshot({ path: 'artifacts/full-page.png', fullPage: true })
await page.locator('[data-testid="chart"]').screenshot({ path: 'artifacts/chart.png' })
```

### Traces

```typescript
await browser.startTracing(page, {
  path: 'artifacts/trace.json',
  screenshots: true,
  snapshots: true,
})
// ... test actions ...
await browser.stopTracing()
```

### Video

```typescript
// In playwright.config.ts
use: {
  video: 'retain-on-failure',
  videosPath: 'artifacts/videos/'
}
```

## CI/CD Integration

```yaml
# .github/workflows/e2e.yml
name: E2E Tests
on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
      - run: pnpm install --frozen-lockfile   # or npm ci / bun install --frozen-lockfile
      - run: pnpm exec playwright install --with-deps
      - run: pnpm exec playwright test
        env:
          BASE_URL: ${{ vars.STAGING_URL }}
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: playwright-report
          path: playwright-report/
          retention-days: 30
```

## Test Report Template

```markdown
# E2E Test Report

**Date:** YYYY-MM-DD HH:MM
**Duration:** Xm Ys
**Status:** PASSING / FAILING

## Summary
- Total: X | Passed: Y (Z%) | Failed: A | Flaky: B | Skipped: C

## Failed Tests

### test-name
**File:** `tests/e2e/feature.spec.ts:45`
**Error:** Expected element to be visible
**Screenshot:** artifacts/failed.png
**Recommended Fix:** [description]

## Artifacts
- HTML Report: playwright-report/index.html
- Screenshots: artifacts/*.png
- Videos: artifacts/videos/*.webm
- Traces: artifacts/*.zip
```

## Authenticated Session Testing (Cookie Storage State)

```typescript
// Reuse authenticated browser context rather than logging in before every spec
test('authenticated dashboard access', async ({ page, context }) => {
  await context.addCookies([
    {
      name: 'session',
      value: process.env.TEST_SESSION_TOKEN ?? 'test-sealed-session',
      domain: 'localhost',
      path: '/',
      httpOnly: true,
      sameSite: 'Lax',
    },
  ]);

  await page.goto('/dashboard');
  await expect(page.locator('[data-testid="user-menu"]')).toBeVisible();
});
```

## Critical Mutation & Upload Flow Testing

```typescript
test('project upload and billing checkout submission', async ({ page }) => {
  // Environment safety guard (mocked/staging only; never skip to hide a failing test)
  if (process.env.NODE_ENV === 'production') {
    throw new Error('Refusing to run destructive billing E2E test against production')
  }

  await page.goto('/projects/new');
  await page.locator('[data-testid="project-name"]').fill('Q4 Analytics');
  await page.locator('[data-testid="asset-upload"]').setInputFiles('tests/fixtures/sample.pdf');

  await Promise.all([
    page.waitForResponse(
      (resp) => resp.url().includes('/api/projects') && resp.status() === 201,
      { timeout: 15000 }
    ),
    page.locator('[data-testid="create-project"]').click(),
  ]);

  await expect(page.locator('[data-testid="project-ready"]')).toBeVisible();
});
```
