# Backend Resilience, Caching, Queues & Error Handling Reference

> **Parent Skill:** [05-back-backend-service-patterns](../SKILL.md)

Complete TypeScript implementation patterns for caching, centralized API error normalization, retries, RBAC guards, background queues, and structured JSON logging. Examples use common TypeScript/Node.js patterns; adapt for your framework and ORM.

---

## 1. Repository & Transaction Pattern (ORM Example)

```typescript
// Repository interface isolates domain logic from Drizzle queries
export interface OrderRepository {
  findMany(filters?: { status?: string; limit?: number }): Promise<Order[]>;
  findById(id: string): Promise<Order | null>;
  createWithItems(order: CreateOrderDto, items: CreateItemDto[]): Promise<Order>;
}

export class DrizzleOrderRepository implements OrderRepository {
  constructor(private readonly db: DrizzleDatabase) {}

  async findMany(filters?: { status?: string; limit?: number }): Promise<Order[]> {
    return this.db
      .select({ id: orders.id, status: orders.status, totalCents: orders.totalCents })
      .from(orders)
      .where(filters?.status ? eq(orders.status, filters.status) : undefined)
      .limit(Math.min(filters?.limit ?? 20, 100));
  }

  async findById(id: string): Promise<Order | null> {
    const [row] = await this.db
      .select({ id: orders.id, status: orders.status, totalCents: orders.totalCents })
      .from(orders)
      .where(eq(orders.id, id))
      .limit(1);
    return row ?? null;
  }

  async createWithItems(order: CreateOrderDto, items: CreateItemDto[]): Promise<Order> {
    return this.db.transaction(async (tx) => {
      const [created] = await tx
        .insert(orders)
        .values(order)
        .returning({ id: orders.id, status: orders.status, totalCents: orders.totalCents });
      if (items.length > 0) {
        await tx.insert(orderItems).values(items.map((item) => ({ ...item, orderId: created.id })));
      }
      return created;
    });
  }
}
```

---

## 2. Redis Cache-Aside Repository Decorator

```typescript
class CachedOrderRepository implements OrderRepository {
  constructor(
    private readonly baseRepo: OrderRepository,
    private readonly redis: RedisClient
  ) {}

  async findById(id: string): Promise<Order | null> {
    const key = `order:${id}`;
    const cached = await this.redis.get(key);
    if (cached) {
      try {
        return JSON.parse(cached) as Order;
      } catch {
        await this.redis.del(key);
      }
    }

    const record = await this.baseRepo.findById(id);
    if (record) {
      await this.redis.setex(key, 300, JSON.stringify(record));
    }
    return record;
  }

  async invalidateCache(id: string): Promise<void> {
    await this.redis.del(`order:${id}`);
  }
}
```

---

## 3. Centralized Error Handler & Exponential Backoff

```typescript
export class ApiError extends Error {
  constructor(
    public readonly statusCode: number,
    public readonly code: string,
    message: string,
    public readonly isOperational = true
  ) {
    super(message);
    Object.setPrototypeOf(this, ApiError.prototype);
  }
}

export function errorHandler(error: unknown): Response {
  if (error instanceof ApiError) {
    return Response.json(
      { error: { code: error.code, message: error.message } },
      { status: error.statusCode }
    );
  }
  if (error instanceof z.ZodError) {
    return Response.json(
      {
        error: {
          code: 'validation_error',
          message: 'Request validation failed',
          details: error.issues.map((i) => ({
            field: i.path.join('.'),
            message: i.message,
            code: i.code,
          })),
        },
      },
      { status: 422 }
    );
  }
  console.error('Unexpected error:', error);
  return Response.json(
    { error: { code: 'internal_error', message: 'Internal server error' } },
    { status: 500 }
  );
}

export async function fetchWithRetry<T>(fn: () => Promise<T>, maxRetries = 3): Promise<T> {
  let lastError: unknown;
  for (let i = 0; i < maxRetries; i++) {
    try {
      return await fn();
    } catch (error) {
      lastError = error;
      if (i < maxRetries - 1) {
        const delayMs = Math.pow(2, i) * 1000;
        await new Promise((resolve) => setTimeout(resolve, delayMs));
      }
    }
  }
  throw lastError;
}
```

---

## 4. Auth Middleware, RBAC Guards & Async Queues

```typescript
type Permission = 'read' | 'write' | 'delete' | 'admin';
interface AuthUser {
  id: string;
  role: 'admin' | 'moderator' | 'user';
}

const ROLE_PERMISSIONS: Record<AuthUser['role'], Permission[]> = {
  admin: ['read', 'write', 'delete', 'admin'],
  moderator: ['read', 'write', 'delete'],
  user: ['read', 'write'],
};

export function hasPermission(user: AuthUser, permission: Permission): boolean {
  return ROLE_PERMISSIONS[user.role].includes(permission);
}

// Durable production workloads belong on Redis Streams, BullMQ, Cloudflare Queues,
// or Postgres SKIP LOCKED rather than volatile in-process memory queues.
```

---

## 5. Structured Request Logging

```typescript
export function createRequestLog(level: 'info' | 'warn' | 'error', message: string, context: Record<string, unknown>) {
  return JSON.stringify({
    timestamp: new Date().toISOString(),
    level,
    message,
    ...context,
  });
}
```
