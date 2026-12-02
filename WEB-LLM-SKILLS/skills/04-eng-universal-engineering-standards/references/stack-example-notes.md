# Stack-Specific Illustrative Notes & Edge Cases

Use these concise notes as adaptable reference patterns when working in a matching stack. For deep domain playbooks, load `06-ui-webapp-frontend-architecture`, `06-ui-brand-website-craft`, `05-back-backend-service-patterns`, `05-back-relational-database-engineering`, or `02-disc-official-docs-grounding`.

---

## TypeScript & JavaScript

- **Strict Public Contracts & No `any`:** Annotate exported function signatures explicitly; use `unknown` for untrusted inputs and narrow safely (`instanceof Error`, Zod `.parse()`/`safeParse()`). Prefer string literal unions over `enum` unless interop requires it; use `interface` for extensible objects and `type` for unions/intersections/utility types.
- **Immutability & Logging:** Never mutate parameters (`Readonly<T>`, `{ ...obj, key }`). Remove `console.log` before shipping; use structured loggers (`pino`, `winston`).
- **Prototype Pollution Guard:** Never spread unvalidated parsed JSON directly into objects/state (`{ ...state, ...reqBody }`); validate allowed keys through a schema first.

---

## React & Next.js (App Router / Web UI)

- **Server / Client Component Boundaries:** Default to Server Components; place `"use client"` strictly on leaf interactive files. Never import server-only secrets/DB clients into client modules (`import "server-only"` guards help catch leaks). Client components can accept Server Components via `children`/slots.
- **Hooks Discipline:** Call hooks unconditionally at component top level (`eslint-plugin-react-hooks`). Never use `useEffect` for derived state, data transforms, or prop resets--derive during render or reset via `key`. Always clean up subscriptions/timers (`AbortController`, `clearInterval`). Avoid premature `useMemo`/`useCallback` unless passing to `React.memo` children or effect dependencies.
- **State Location:** Local `useState` first -> lift to nearest ancestor -> Context strictly for low-frequency globals (theme/auth/locale) -> Zustand/Jotai for high-frequency shared client state -> TanStack Query/SWR/RSC for server state (never duplicate server state into client stores; persist shareable filters/tabs/pagination in URL search params).
- **Lists, Forms & Suspenses:** Never use array `index` as React `key` on reorderable lists. Pair `<Suspense>` with an `<ErrorBoundary>` close to data boundaries. On React 19+, prefer `use()`, `useActionState`, `useOptimistic`, and native `ref` props over legacy `forwardRef`. Validate every Next.js Server Action (`"use server"`) with schema + auth/authz checks inside the action itself.
- **React/Web Security:**
  - Treat `dangerouslySetInnerHTML` as a review halt -- use plain JSX or sanitized markdown, or `DOMPurify.sanitize()` at the call site.
  - Validate user-supplied `href`/`src` schemes (`http:`, `https:`, `mailto:` only -- block `javascript:` and `data:`); always add `rel="noopener noreferrer"` on `target="_blank"`.
  - Never leak secrets in client-bundled prefixes (`NEXT_PUBLIC_*`, `VITE_*`, `REACT_APP_*`). Never store auth tokens or credentials in `localStorage` or `sessionStorage` -- use `HttpOnly; Secure; SameSite` cookies for auth tokens (`memory`/`sessionStorage` is strictly for non-credential UI/session view state per `06-ui-webapp-frontend-architecture`).
  - Ship nonce-based CSP headers (`script-src 'self' 'nonce-{RANDOM}'`), HSTS, `X-Frame-Options: DENY`, `X-Content-Type-Options: nosniff`, `Referrer-Policy`, and strip public source maps in production.
- **Testing & Performance:** Prefer **React Testing Library + Vitest/Jest** querying by accessible roles (`getByRole`, `getByLabelText`) + `userEvent` + MSW network mocking; avoid DOM snapshot tests for UI components and reach for Playwright (`04-eng-browser-e2e-testing`) for layout/animation flows. Target Web Vitals (`LCP < 2.5s`, `INP < 200ms`, `CLS < 0.1`), animate only GPU compositor properties (`transform`, `opacity`, `clip-path`), use CSS custom properties & `clamp()`, and keep semantic HTML over nested `div` stacks.

---

## Python

- **Idioms & Typing:** Follow PEP 8 with full type annotations across public functions, `Protocol` for structural duck typing, `@dataclass(frozen=True)` / `NamedTuple` for immutable DTOs, `with` context managers for resource cleanup, and generators for lazy iteration. Never block `async def` routes with sync I/O (`05-back-backend-service-patterns`, `02-disc-official-docs-grounding`).
- **Tooling:** Format/lint with `ruff` / `black` + `isort`, typecheck via `mypy`/`pyright`, test with `pytest` (`@pytest.mark`, `--cov`), and scan with `bandit -r src/`.

---

## Go

- **Idioms & Interfaces:** Enforce `gofmt` / `goimports`. Accept small interfaces (1-3 methods) defined at the consumer side; return concrete structs. Use constructor DI and Functional Options (`Option func(*Server)`) cleanly.
- **Safety & Testing:** Wrap errors (`fmt.Errorf("context: %w", err)`), always bound work with `context.Context` (`context.WithTimeout` + `defer cancel()`), write table-driven tests (`go test -race ./...`), and run `go vet ./...` / `gosec ./...`.

---

## Rust

- **Ownership & Borrowing:** Default to immutable `let` and borrowed parameters (`&str`, `&[T]`, `Cow<'_, T>`); avoid unnecessary `.clone()`. Use `impl Into<String>` cleanly in owning constructors.
- **Type-Safe Design:** Prevent primitive mix-ups with **Newtypes** (`struct UserId(u64);`), model workflows as **Enum State Machines** with exhaustive `match`, use Builder pattern for config structs, and seal external traits via private modules where needed.
- **Error Handling & `unsafe`:** Propagate via `Result<T, E>` / `?` with `thiserror` (libraries) or `anyhow::Context` (apps)--reserve `.unwrap()` for tests. Minimize `unsafe`; every `unsafe` block **must** carry a `// SAFETY:` invariant comment. Never format variables into SQL (`sqlx::query(...).bind(...)`).
- **Tooling & Testing:** Run `cargo fmt`, `cargo clippy -- -D warnings`, `cargo test` (`#[cfg(test)]`, `tests/`, `rstest`, `proptest`, `mockall`, `#[tokio::test]`), `cargo llvm-cov --fail-under-lines 80`, and `cargo audit` / `cargo deny check`.
