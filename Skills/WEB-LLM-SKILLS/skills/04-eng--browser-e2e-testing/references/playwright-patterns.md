# Playwright & Browser E2E Reference Patterns

Companion reference for `04-eng--browser-e2e-testing`. Contains full POM, spec, `playwright.config.ts`, GitHub Actions CI, cookie auth, and mutation/upload examples.

---

## 1. Directory Layout & Page Object Model (POM)

```text
tests/
├── e2e/{auth,features,api}/*.spec.ts
├── fixtures/{auth,data}.ts
└── playwright.config.ts
```

```typescript
import { Page, Locator } from '@playwright/test'

export class ItemsPage {
  readonly page: Page
  readonly searchInput: Locator
  readonly itemCards: Locator

  constructor(page: Page) {
    this.page = page
    this.searchInput = page.locator('[data-testid="search-input"]')
    this.itemCards = page.locator('[data-testid="item-card"]')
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
}
```

---

## 2. Config, Authenticated Storage & Mutation Flows

```typescript
// playwright.config.ts
import { defineConfig, devices } from '@playwright/test'

export default defineConfig({
  testDir: './tests/e2e',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  workers: process.env.CI ? 1 : undefined,
  reporter: [['html'], ['junit', { outputFile: 'playwright-results.xml' }]],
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
    { name: 'webkit', use: { ...devices['Desktop Safari'] } },
    { name: 'mobile-chrome', use: { ...devices['Pixel 5'] } },
  ],
  webServer: {
    command: 'pnpm dev', // match repo package manager
    url: 'http://localhost:3000',
    reuseExistingServer: !process.env.CI,
  },
})
```

```typescript
// Authenticated cookie state & mutation/upload guard
test('authenticated mutation flow', async ({ page, context }) => {
  if (process.env.NODE_ENV === 'production') {
    throw new Error('Refusing destructive E2E test against production')
  }
  await context.addCookies([{
    name: 'session',
    value: process.env.TEST_SESSION_TOKEN ?? 'test-sealed-session',
    domain: 'localhost', path: '/', httpOnly: true, sameSite: 'Lax',
  }])

  await page.goto('/projects/new')
  await page.locator('[data-testid="project-name"]').fill('Q4 Analytics')
  await page.locator('[data-testid="asset-upload"]').setInputFiles('tests/fixtures/sample.pdf')

  await Promise.all([
    page.waitForResponse(r => r.url().includes('/api/projects') && r.status() === 201),
    page.locator('[data-testid="create-project"]').click(),
  ])
  await expect(page.locator('[data-testid="project-ready"]')).toBeVisible()
})
```

---

## 3. Flaky Patterns, Traces & CI Workflow

- **Race conditions:** use auto-wait `page.locator(...).click()` instead of `page.click()`.
- **Network timing:** use `waitForResponse(...)` instead of arbitrary `waitForTimeout()`.
- **Animation stability:** `locator.waitFor({ state: 'visible' })` before clicking.
- **Quarantine (Floor Guard compliant):** never add `.skip()` to hide failing feature tests; pre-existing tracked infra flakes use `test.fixme(true, 'Tracked flake - Issue #123')`.
- **CI (`.github/workflows/e2e.yml`):** install frozen lockfile $\to$ `playwright install --with-deps` $\to$ `playwright test` $\to$ `actions/upload-artifact@v4` on `if: always()` (`retention-days: 30`).
- **E2E Report Template:** record Date, Duration, Status, Total/Passed/Failed/Flaky/Skipped counts, failing `file:line`, screenshot/trace paths, and recommended fix.
