---
name: 05-back-relational-database-engineering
description: "Relational database engineering & SQL review patterns: indexing (B-tree/GIN/BRIN/partial/covering), query plan (EXPLAIN) diagnostics, keyset pagination, schema types, multi-tenant RLS isolation, connection pooling, and SKIP LOCKED queues. PostgreSQL shown as primary illustrative example."
metadata:
  invocation: on-demand
---

# Relational Database Patterns & Schema Review

Stack-agnostic relational database engineering, query optimization, schema design, multi-tenant Row Level Security (RLS), concurrency safety, and pre-merge SQL review -- with PostgreSQL shown as the primary illustrative example. Adapt SQL syntax for your specific RDBMS (MySQL, SQLite, SQL Server, etc.) as needed.

## When to Activate
- Designing relational schemas, migrations, or ORM models (Drizzle, Prisma, SQLAlchemy, raw SQL)
- Reviewing slow queries (`EXPLAIN ANALYZE`), index strategy, lock contention, or N+1 access patterns
- Implementing multi-tenant isolation (RLS / tenant scoping), connection pooling, or durable worker queues (`SKIP LOCKED`)

## Schema, Index & Review Checklist

1. **Query Performance (`CRITICAL`):**
   - Index every `WHERE`, `JOIN`, and foreign key column (verify composite order: equality first, then range).
   - Inspect hot queries with `EXPLAIN ANALYZE`--eliminate sequential scans on large tables and N+1 loops.
   - Prefer cursor pagination (`WHERE id > $last ORDER BY id LIMIT N`) over `OFFSET`.
2. **Schema & Types (`HIGH`):**
   - Use `bigint` / UUIDv7 (or `IDENTITY`) for PKs, `text` over arbitrary `varchar(255)`, `timestamptz` over bare `timestamp`, `numeric` for money, `boolean` for flags, `lowercase_snake_case` identifiers.
   - Define explicit `PK`, `FK ... ON DELETE`, `NOT NULL`, and `CHECK` constraints.
3. **Security & Concurrency (`CRITICAL`):**
   - Enable RLS on multi-tenant tables wrapping session context once per statement as `(SELECT current_setting('app.current_tenant_id', true))` (or `(SELECT auth.uid())` if on Supabase), and index policy filter columns.
   - Never run `SELECT *` in hot endpoints or grant `GRANT ALL` to app roles (`REVOKE ALL ON SCHEMA public FROM public`).
   - Keep transactions short (never hold row locks across network/API calls); lock rows deterministically (`ORDER BY id FOR UPDATE`) and use multi-row batch `INSERT` / `COPY`.

```bash
# Live diagnostics (PostgreSQL example -- adapt for your RDBMS)
psql -c "SELECT query, mean_exec_time, calls FROM pg_stat_statements ORDER BY mean_exec_time DESC LIMIT 10;"
psql -c "SELECT relname, pg_size_pretty(pg_total_relation_size(relid)) FROM pg_stat_user_tables ORDER BY pg_total_relation_size(relid) DESC;"
```

## Quick Reference

### Index Cheat Sheet

| Query Pattern | Index Type | Example |
|--------------|------------|---------|
| `WHERE col = value` | B-tree (default) | `CREATE INDEX idx ON t (col)` |
| `WHERE col > value` | B-tree | `CREATE INDEX idx ON t (col)` |
| `WHERE a = x AND b > y` | Composite | `CREATE INDEX idx ON t (a, b)` |
| `WHERE jsonb @> '{}'` | GIN | `CREATE INDEX idx ON t USING gin (col)` |
| `WHERE tsv @@ query` | GIN | `CREATE INDEX idx ON t USING gin (col)` |
| Time-series ranges | BRIN | `CREATE INDEX idx ON t USING brin (col)` |

### Data Type Quick Reference

| Use Case | Correct Type | Avoid |
|----------|-------------|-------|
| IDs | `bigint` | `int`, random UUID |
| Strings | `text` | `varchar(255)` |
| Timestamps | `timestamptz` | `timestamp` |
| Money | `numeric(10,2)` | `float` |
| Flags | `boolean` | `varchar`, `int` |

### Common Patterns

**Composite Index Order:**
```sql
-- Equality columns first, then range columns
CREATE INDEX idx ON orders (status, created_at);
-- Works for: WHERE status = 'pending' AND created_at > '2024-01-01'
```

**Covering Index:**
```sql
CREATE INDEX idx ON users (email) INCLUDE (name, created_at);
-- Avoids table lookup for SELECT email, name, created_at
```

**Partial Index:**
```sql
CREATE INDEX idx ON users (email) WHERE deleted_at IS NULL;
-- Smaller index, only includes active users
```

**RLS Policy (Optimized Session Context):**
```sql
CREATE POLICY tenant_orders_policy ON orders
  USING (tenant_id = (SELECT current_setting('app.current_tenant_id', true))::uuid);  -- Wrap current_setting / auth helper in SELECT!
```

**UPSERT:**
```sql
INSERT INTO settings (user_id, key, value)
VALUES (123, 'theme', 'dark')
ON CONFLICT (user_id, key)
DO UPDATE SET value = EXCLUDED.value;
```

**Cursor Pagination:**
```sql
SELECT id, name, price_cents FROM products WHERE id > $last_id ORDER BY id LIMIT 20;
-- O(1) vs OFFSET which is O(n)
```

**Queue Processing:**
```sql
UPDATE jobs SET status = 'processing'
WHERE id = (
  SELECT id FROM jobs WHERE status = 'pending'
  ORDER BY created_at LIMIT 1
  FOR UPDATE SKIP LOCKED
) RETURNING id, status, updated_at;
```

### Anti-Pattern Detection (PostgreSQL)

```sql
-- Find unindexed foreign keys
SELECT conrelid::regclass, a.attname
FROM pg_constraint c
JOIN pg_attribute a ON a.attrelid = c.conrelid AND a.attnum = ANY(c.conkey)
WHERE c.contype = 'f'
  AND NOT EXISTS (
    SELECT 1 FROM pg_index i
    WHERE i.indrelid = c.conrelid AND a.attnum = ANY(i.indkey)
  );

-- Find slow queries
SELECT query, mean_exec_time, calls
FROM pg_stat_statements
WHERE mean_exec_time > 100
ORDER BY mean_exec_time DESC;

-- Check table bloat
SELECT relname, n_dead_tup, last_vacuum
FROM pg_stat_user_tables
WHERE n_dead_tup > 1000
ORDER BY n_dead_tup DESC;
```

### Configuration Template (PostgreSQL)

```sql
-- Connection limits (adjust for RAM and your RDBMS)
ALTER SYSTEM SET max_connections = 100;
ALTER SYSTEM SET work_mem = '8MB';

-- Timeouts
ALTER SYSTEM SET idle_in_transaction_session_timeout = '30s';
ALTER SYSTEM SET statement_timeout = '30s';

-- Monitoring
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- Security defaults
REVOKE ALL ON SCHEMA public FROM public;

SELECT pg_reload_conf();
```

## Related
- `05-back-backend-service-patterns` -- API layering, transactions, and caching integration
- `04-eng-universal-engineering-standards` -- Tenant scoping invariant and parameterized query enforcement

*Includes PostgreSQL optimizations adapted from Supabase Agent Skills (MIT License).*
