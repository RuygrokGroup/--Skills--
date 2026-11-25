# OWASP Code Examples & Hardening Patterns

> **Parent Skill:** [security-review](../SKILL.md)

Concrete TypeScript examples for parameterized Drizzle/SQL queries, WorkOS AuthKit session cookies, PostgreSQL tenant Row Level Security (RLS), `DOMPurify` XSS sanitization, strict CSP headers, CSRF double-submit protection, Fastify/NestJS rate limiting, and automated security tests.

---

## 1. Secrets, Validation & Safe File Uploads

```typescript
// FAIL: Hardcoded credentials
const apiKey = 'sk-proj-xxxxx';

// PASS: Environment-sourced secret check at boot
const apiKey = process.env.OPENAI_API_KEY;
if (!apiKey) throw new Error('OPENAI_API_KEY not configured');
```

```typescript
import { z } from 'zod';

const CreateUserSchema = z.object({
  email: z.string().email(),
  name: z.string().min(1).max(100),
});

export function validateUpload(file: File, maxBytes = 5 * 1024 * 1024) {
  const allowedMime = new Set(['image/jpeg', 'image/png', 'image/webp']);
  if (file.size > maxBytes) throw new Error('File exceeds limit');
  if (!allowedMime.has(file.type)) throw new Error('Unsupported MIME type');
  // In production, also verify magic bytes server-side and randomize stored R2 object keys.
}
```

---

## 2. Parameterized Queries (`Drizzle ORM` & Raw SQL) & Tenant RLS

```typescript
// PASS: Parameterized query builder / bound SQL
const [user] = await db.select().from(users).where(eq(users.email, userEmail)).limit(1);
// Or raw pg/neon parameterized:
await sql`SELECT id, email FROM users WHERE email = ${userEmail}`;
```

```sql
-- Multi-tenant Row Level Security (works across Neon/vanilla Postgres via session variable, or auth.uid() where used)
ALTER TABLE records ENABLE ROW LEVEL SECURITY;

CREATE POLICY tenant_isolation_select ON records
  FOR SELECT
  USING (tenant_id = current_setting('app.current_tenant_id', true)::uuid);
```

---

## 3. Auth Cookies, XSS Sanitization, CSP & CSRF

```typescript
// PASS: WorkOS AuthKit / Session token strictly in httpOnly cookie — NEVER localStorage
res.setHeader(
  'Set-Cookie',
  `session=${sealedSession}; HttpOnly; Secure; SameSite=Lax; Path=/; Max-Age=3600`
);
```

```typescript
import DOMPurify from 'isomorphic-dompurify';

export function SafeHtml({ html }: { html: string }) {
  const clean = DOMPurify.sanitize(html, {
    ALLOWED_TAGS: ['b', 'i', 'em', 'strong', 'p', 'a'],
    ALLOWED_ATTR: ['href'],
  });
  return <div dangerouslySetInnerHTML={{ __html: clean }} />;
}
```

```typescript
// Strict Next.js CSP starter (avoid 'unsafe-inline' / 'unsafe-eval' in script-src)
export const cspHeader = [
  "default-src 'self'",
  "base-uri 'self'",
  "object-src 'none'",
  "frame-ancestors 'none'",
  "script-src 'self'",
  "style-src 'self'",
  "img-src 'self' data: https:",
  "font-src 'self'",
].join('; ');
```

---

## 4. Distributed Rate Limiting (`Fastify` / `NestJS` / Redis)

```typescript
// Fastify distributed limiter backed by Redis (avoid in-memory limits across cluster/edge)
await fastify.register(rateLimit, {
  max: 100,
  timeWindow: '1 minute',
  redis: redisClient,
});
```

---

## 5. Automated Security Regression Tests

```typescript
test('rejects unauthenticated requests and enforces ownership/role checks', async () => {
  const unauth = await fetch('/api/admin');
  expect(unauth.status).toBe(401);

  const nonAdmin = await fetch('/api/admin', {
    headers: { Authorization: `Bearer ${standardUserToken}` },
  });
  expect(nonAdmin.status).toBe(403);
});
```
