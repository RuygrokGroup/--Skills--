# Silent Failure & Error Handling Audit Targets

Zero tolerance for errors that disappear silently or fall back in ways that corrupt downstream state.

---

## 5 Audit Targets

1. **Empty / Swallowed Catch Blocks:** `catch {}`, `except: pass`, `_ = err`, or returning `null`/`[]` on failure without logging or rethrowing context.
2. **Inadequate Logging:** Logs omitting entity IDs, operation names, or correlation context; wrong log severity (`debug`/`info` on unexpected failure); log-and-continue when failure makes subsequent state invalid.
3. **Dangerous Fallbacks:** `.catch(() => [])`, stale default objects, or permissive fallback values that mask broken DB/API calls and cause subtle data corruption later.
4. **Broken Error Propagation:** Lost stack traces (`throw new Error(e.message)` discarding `cause`), overly broad generic catch blocks masking distinct failure types, detached unhandled async promises.
5. **Missing Operational Safeguards:** Network/DB/file calls with no timeouts, retries without backoff/bounds, or multi-step mutations lacking transactional rollback.

## Finding Report Format
For each issue: **Location** (`file:line`) $\to$ **Severity** $\to$ **Issue** $\to$ **Downstream Impact** $\to$ **Exact Fix**.
