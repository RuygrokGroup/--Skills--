# Redis Implementation Recipes (Python & Lua)

> **Parent Skill:** [redis-patterns](../SKILL.md)

Production recipes for cache-aside, write-through, tag invalidation, sessions, atomic Lua sliding-window rate limits, distributed locks, Pub/Sub vs. Streams, connection pooling, Sentinel/Cluster, and stampede protection.

---

## 1. Caching, Tag Invalidation & Sessions

```python
import json, time, uuid
from redis import ConnectionPool, Redis

pool = ConnectionPool(host="localhost", port=6379, db=0, max_connections=20, decode_responses=True, socket_timeout=2)
r = Redis(connection_pool=pool)

def get_product(product_id: int):
    key = f"product:{product_id}"
    cached = r.get(key)
    if cached:
        return json.loads(cached)
    product = db.query("SELECT * FROM products WHERE id = %s", product_id)
    r.setex(key, 3600, json.dumps(product))
    return product

def cache_product_with_tag(product_id: int, category_id: int, data: dict):
    key, tag = f"product:{product_id}", f"tag:category:{category_id}"
    pipe = r.pipeline(transaction=True)
    pipe.setex(key, 3600, json.dumps(data))
    pipe.sadd(tag, key)
    pipe.expire(tag, 3600)
    pipe.execute()

def create_session(user_id: int, ttl: int = 86400) -> str:
    sid = str(uuid.uuid4())
    key = f"session:{sid}"
    pipe = r.pipeline(transaction=True)
    pipe.hset(key, mapping={"user_id": user_id, "created_at": int(time.time())})
    pipe.expire(key, ttl)
    pipe.execute()
    return sid
```

---

## 2. Atomic Sliding-Window Rate Limit (Lua) & Distributed Locks

```lua
-- sliding_window.lua: KEYS[1] = key, ARGV = [now_ms, window_ms, limit]
local key, now, window, limit = KEYS[1], tonumber(ARGV[1]), tonumber(ARGV[2]), tonumber(ARGV[3])
redis.call('ZREMRANGEBYSCORE', key, 0, now - window)
if redis.call('ZCARD', key) < limit then
    local seq_key = key .. ':seq'
    local seq = redis.call('INCR', seq_key)
    redis.call('EXPIRE', seq_key, math.ceil(window / 1000))
    redis.call('ZADD', key, now, now .. '-' .. seq)
    redis.call('EXPIRE', key, math.ceil(window / 1000))
    return 1
end
return 0
```

```python
def acquire_lock(resource: str, ttl_ms: int = 5000) -> str | None:
    token = str(uuid.uuid4())
    return token if r.set(f"lock:{resource}", token, px=ttl_ms, nx=True) else None

def release_lock(resource: str, token: str) -> bool:
    script = "if redis.call('get', KEYS[1]) == ARGV[1] then return redis.call('del', KEYS[1]) else return 0 end"
    return bool(r.eval(script, 1, f"lock:{resource}", token))
```
*(For multi-node setups, use `redlock-py`.)*

---

## 3. Streams Consumer Groups, Sentinel & Stampede Protection

```python
# Durable stream emission & consumer group ack
r.xadd("events:orders", event, maxlen=10000)
messages = r.xreadgroup("processor", "worker-1", {"events:orders": ">"}, count=10, block=2000)
for _, entries in (messages or []):
    for msg_id, data in entries:
        process(data)
        r.xack("events:orders", "processor", msg_id)
```

- **Cluster:** `RedisCluster(startup_nodes=[{"host": "redis-1", "port": 6379}], decode_responses=True, skip_full_coverage_check=True)`
- **Sentinel HA:** `Sentinel([('sentinel-1', 26379)], socket_timeout=0.5).master_for('mymaster', decode_responses=True)`
- **Stampede Lock:** Double-check cache inside a per-key lock (`acquire_lock` across workers or `threading.Lock` single-process) before recomputing on cache miss.
