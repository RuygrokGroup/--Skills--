---
name: security-review
description: "Stack-agnostic security vulnerability detection, OWASP Top 10 checklist, secrets/injection/SSRF remediation, session/RLS auth checks, and agent/MCP surface auditing. Use PROACTIVELY when implementing auth, user input, API endpoints, file uploads, payments, or sensitive data."
metadata:
  invocation: proactive-model
---

# Security Review Skill

Ensure application code, API boundaries, database access, and agent/cloud integrations maintain strict defense-in-depth before shipping — regardless of language or framework.

## When to Activate

- Implementing authentication, SSO/OIDC providers (e.g., WorkOS/Auth0), session cookies, or RBAC/tenant authorization
- Accepting user input, file uploads (object storage e.g., R2/S3), HTML rendering, or webhook payloads
- Writing SQL/ORM queries, external HTTP calls (SSRF exposure), or payment/quota transitions
- Handling secrets, `.env` configs, dependency lockfiles, or auditing MCP/cloud configs

---

## Core OWASP Security Checklist

1. **Secrets Management:** Zero hardcoded API keys, DB URLs, or tokens; require env vars / secret manager at boot; confirm `.env*` never enters git history.
2. **Input & Upload Validation:** Validate every body, query, and param at boundaries with strict schemas (`Zod` / `class-validator` / Pydantic). Enforce max file size, MIME allowlist, extension check, magic-byte inspection, and randomized storage object keys.
3. **Parameterized SQL & Tenant Isolation:** Zero template-literal SQL concatenation; use ORM query builders (e.g., Drizzle/Prisma/SQLAlchemy) or bound `$1` parameters. Enforce object-level ownership (`eq(records.orgId, session.orgId)`) and database RLS on multi-tenant tables.
4. **Authentication & Session Cookies:** **Never** persist session tokens or PII in `localStorage`. Store credentials exclusively in `HttpOnly; Secure; SameSite=Lax/Strict` cookies; verify signatures/issuers/expiration server-side on every mutating route.
5. **XSS & Strict CSP:** Prefer framework auto-escaping; sanitize any required rich HTML through `DOMPurify`; escape `<` (`\u003c`) inside serialized `<script type="application/ld+json">` payloads; avoid `'unsafe-inline'` and `'unsafe-eval'` in CSP.
6. **CSRF & Origin Checks:** Enforce CSRF protection or `SameSite` cookies + `Origin`/`Referer` verification on cookie-authenticated mutations.
7. **Distributed Rate Limiting:** Enforce global & strict route-level limits (auth, search, expensive exports) via shared stores/gateways (e.g., Redis, framework limiters, Cloudflare WAF) rather than local memory counters.
8. **Sensitive Data & Error Redaction:** Never log passwords, session tokens, PII, or raw cards; log full diagnostics internally while returning generic error payloads to callers.
9. **SSRF & Command Safety:** Validate outbound fetch URLs against private/link-local metadata ranges (`169.254.169.254`, `127.0.0.0/8`, `10.0.0.0/8`); execute subprocesses strictly via argument arrays (`shell: false`).
10. **Dependency & Lockfile Integrity:** Run `npm audit` / lockfile verification (`npm ci` / `pnpm install --frozen-lockfile`) in CI before release.

---

## Quick Vulnerability Matrix & Triage

| Pattern | Severity | Mandatory Fix |
| :--- | :---: | :--- |
| Hardcoded secrets or API keys | `CRITICAL` | Load from `process.env` / secret manager; rotate leaked values immediately |
| Shell command with unsanitized user input | `CRITICAL` | Use safe parameter arrays (`execFile` / `spawn` with `shell: false`) |
| String-concatenated SQL | `CRITICAL` | Use Drizzle parameterized builders or prepared statements |
| Balance / quota check without row lock | `CRITICAL` | Wrap in DB transaction using `SELECT ... FOR UPDATE` |
| Missing auth or tenant check on mutating route | `CRITICAL` | Verify server-side session & tenant ownership before query execution |
| Plaintext password comparison | `CRITICAL` | Use `bcrypt` / `argon2` constant-time verification |
| `innerHTML` / unescaped `dangerouslySetInnerHTML` | `HIGH` | Render text nodes, sanitize via `DOMPurify`, or escape `<` in JSON-LD |
| `fetch(userProvidedUrl)` | `HIGH` | Enforce SSRF allowlist & block internal metadata IPs (`169.254.169.254`) |
| Missing distributed rate limit on auth/public routes | `HIGH` | Enforce Redis/Edge sliding-window rate limits per IP/user |
| Logging tokens, passwords, or PII | `MEDIUM` | Redact sensitive headers/fields in structured logs |

### Common False Positives (Verify Context First)
- Placeholder key names in `.env.example` or clearly synthetic test-fixture strings
- Intentional public publishable client keys (verify non-privileged)
- SHA-256 / MD5 used strictly for content checksums (never password hashing)

### Emergency Response (On `CRITICAL` Findings)
1. Stop feature work and log exact file, line, and exploit vector.
2. Remediate root vulnerability and add a security regression test.
3. Rotate any exposed credential and grep the entire repo for sibling patterns.

---

## Reference & Companion Guides

- **OWASP Implementation Code Snippets:** [references/owasp-code-examples.md](references/owasp-code-examples.md)
- **Cloud, IAM, R2/S3 & CI/CD Hardening:** [references/cloud-infrastructure-security.md](references/cloud-infrastructure-security.md)
- **Agent Permissions & MCP Surface Audit:** [references/surface-scan.md](references/surface-scan.md)
- **References:** [OWASP Top 10](https://owasp.org/www-project-top-ten/) · [Next.js Security](https://nextjs.org/docs/security) · [WorkOS Security](https://workos.com/docs)
