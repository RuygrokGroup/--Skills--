---
name: python-patterns
description: Pythonic idioms, PEP 8 standards, modern type hints, context managers, generators, concurrency (asyncio/threads/processes), memory efficiency, and ruff/mypy/pytest tooling for maintainable Python applications.
metadata:
  invocation: proactive-model
  origin: ECC
---

# Python Development Patterns

Idiomatic, explicit, maintainable Python 3.10+ engineering patterns across typing, resource safety, concurrency, packaging, and static analysis.

## When to Activate

- Writing, reviewing, or refactoring Python modules, libraries, CLIs, or backend workers
- Designing Python package structure, `pyproject.toml` configs, or exception hierarchies
- Choosing between `asyncio`, `ThreadPoolExecutor`, and `ProcessPoolExecutor`

---

## Core Idioms & Practices

1. **Readability & Explicitness:** Write clear comprehensions/helpers instead of cryptic one-liners. Avoid hidden import-time side effects; configure logging, settings, and clients explicitly at startup.
2. **EAFP (`try`/`except`) & Chained Specific Exceptions:** Handle expected failures directly (`except KeyError:`), catch concrete exception types (never bare `except:`), and chain domain exceptions (`raise ConfigError(...) from exc`) preserving original tracebacks.
3. **Modern Type Annotations & `Protocol`:** Use built-in generics (`list[str]`, `dict[str, int]`, `User | None`), `TypeVar`, and structural `Protocol` duck typing instead of heavy inheritance or `Any` escape hatches.
4. **Context Managers & Resource Safety:** Always acquire files, DB transactions, locks, and HTTP clients inside `with` / `async with` blocks (or `@contextmanager` helpers returning `False` on `__exit__` so exceptions propagate).
5. **Lazy Iteration Over Materialized Lists:** Use generator expressions (`sum(x * x for x in data)`) and `Iterator[T]` generator functions when streaming large files or datasets. Avoid nested multi-clause comprehensions (extract a readable generator helper).
6. **Dataclasses & `NamedTuple`:** Model structured entities with `@dataclass` + `__post_init__` domain invariant validation, and immutable coordinate/value records with `NamedTuple`; add `__slots__` / `slots=True` for high-volume value objects.
7. **Decorator Hygiene:** Always wrap decorator functions with `@functools.wraps(func)` so `__name__`, `__doc__`, and signatures stay intact.
8. **Pick the Right Concurrency Model:**
   - Blocking sync I/O batches -> `concurrent.futures.ThreadPoolExecutor`
   - CPU-bound crunching (bypassing GIL) -> `concurrent.futures.ProcessPoolExecutor`
   - High-concurrency async I/O -> `asyncio.gather(..., return_exceptions=True)`
9. **Package & String Discipline:** Organize code under `src/<package>/` with explicit `__all__` in `__init__.py` (std -> third-party -> local imports). Build iterative strings with `"".join(...)` or `StringIO`, never loop `+=`.

---

## Quick Idiom & Anti-Pattern Check

| Anti-Pattern (`[FAIL]`) | Idiomatic Fix (`[PASS]`) |
|---|---|
| `def f(items=[]):` mutable default arg | `def f(items=None): items = items if items is not None else []` |
| `type(obj) == list` | `isinstance(obj, list)` / structural `Protocol` |
| `value == None` | `value is None` / `value is not None` |
| `from module import *` | Explicit named imports |
| Bare `except: pass` | Catch specific exception + log / re-raise domain error |
| Building strings with `out += s` in loops | `"".join(...)` or `io.StringIO` |

---

## Tooling & References

- **Run Checks (`ruff` + `mypy` + `pytest` + security):** `ruff check . && mypy . && pytest --cov=<pkg>` + `pip-audit`
- **Detailed Code Examples (Protocols, Exceptions, Context Managers, Decorators, Concurrency):** [references/idioms-and-concurrency.md](references/idioms-and-concurrency.md)
- **Packaging, `__slots__`, & Complete `pyproject.toml` Config:** [references/tooling-and-packaging.md](references/tooling-and-packaging.md)
- *(For FastAPI services, also load `fastapi-patterns`.)*
