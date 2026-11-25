# Python Idioms, Error Handling & Concurrency Examples

> **Parent Skill:** [python-patterns](../SKILL.md)

Detailed Python implementation examples covering type protocols, custom exceptions, context managers, lazy generators, dataclasses, decorators, and concurrency primitives.

---

## 1. Protocols, TypeVars & EAFP

```python
from typing import Any, Protocol, TypeVar

T = TypeVar("T")


def first(items: list[T]) -> T | None:
    return items[0] if items else None


class Renderable(Protocol):
    def render(self) -> str: ...


def render_all(items: list[Renderable]) -> str:
    return "\n".join(item.render() for item in items)


# EAFP: catch expected key absence directly
def get_value(mapping: dict[str, Any], key: str, default: Any = None) -> Any:
    try:
        return mapping[key]
    except KeyError:
        return default
```

---

## 2. Exception Hierarchy & Chaining

```python
class AppError(Exception):
    """Base domain exception."""


class ValidationError(AppError):
    """Raised on malformed or out-of-range input."""


class NotFoundError(AppError):
    """Raised when a requested resource is missing."""


def load_config(path: str) -> dict[str, Any]:
    import json
    try:
        with open(path, encoding="utf-8") as f:
            return json.load(f)
    except FileNotFoundError as exc:
        raise AppError(f"Config file not found: {path}") from exc
    except json.JSONDecodeError as exc:
        raise AppError(f"Invalid JSON in config: {path}") from exc
```

---

## 3. Context Managers & Generators

```python
import time
from collections.abc import Iterator
from contextlib import contextmanager


@contextmanager
def timer(label: str):
    start = time.perf_counter()
    yield
    print(f"{label} took {time.perf_counter() - start:.4f}s")


class DatabaseTransaction:
    def __init__(self, connection):
        self.connection = connection

    def __enter__(self):
        self.connection.begin_transaction()
        return self

    def __exit__(self, exc_type, exc_val, exc_tb):
        if exc_type is None:
            self.connection.commit()
        else:
            self.connection.rollback()
        return False


def read_large_file(path: str) -> Iterator[str]:
    with open(path, encoding="utf-8") as f:
        for line in f:
            yield line.strip()
```

---

## 4. Dataclasses, Validation & NamedTuples

```python
from dataclasses import dataclass, field
from datetime import datetime, timezone
from typing import NamedTuple


@dataclass
class User:
    email: str
    age: int
    created_at: datetime = field(default_factory=lambda: datetime.now(timezone.utc))

    def __post_init__(self) -> None:
        if "@" not in self.email:
            raise ValueError(f"Invalid email: {self.email}")
        if not 0 <= self.age <= 150:
            raise ValueError(f"Invalid age: {self.age}")


class Point(NamedTuple):
    x: float
    y: float
```

---

## 5. Decorators & Concurrency (`ThreadPool` / `ProcessPool` / `asyncio`)

```python
import asyncio
import concurrent.futures
import functools
from collections.abc import Callable


def timed(func: Callable) -> Callable:
    @functools.wraps(func)
    def wrapper(*args, **kwargs):
        return func(*args, **kwargs)
    return wrapper


def run_io_threads(urls: list[str], fetch_fn: Callable[[str], str]) -> dict[str, str]:
    results: dict[str, str] = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=10) as pool:
        future_map = {pool.submit(fetch_fn, u): u for u in urls}
        for future in concurrent.futures.as_completed(future_map):
            url = future_map[future]
            try:
                results[url] = future.result()
            except Exception as exc:
                results[url] = f"Error: {exc}"
    return results


def run_cpu_processes(datasets: list[list[int]], fn: Callable[[list[int]], int]) -> list[int]:
    with concurrent.futures.ProcessPoolExecutor() as pool:
        return list(pool.map(fn, datasets))


async def gather_async(urls: list[str], fetch_async: Callable[[str], Any]) -> list[Any]:
    return await asyncio.gather(*(fetch_async(u) for u in urls), return_exceptions=True)
```
