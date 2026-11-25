# Python Packaging, Memory & Tooling Configuration

> **Parent Skill:** [python-patterns](../SKILL.md)

Standard `src/` layout, explicit `__init__.py` exports, memory efficiency (`__slots__`, `join`), and baseline `pyproject.toml` tooling configuration (`ruff`, `mypy`, `pytest`).

---

## 1. `src/` Package Layout & Imports

```text
myproject/
├── src/
│   └── mypackage/
│       ├── __init__.py     # Explicit __all__ public exports
│       ├── main.py
│       ├── api/
│       ├── models/
│       └── utils/
├── tests/
│   ├── conftest.py
│   └── test_api.py
└── pyproject.toml
```

Import grouping order (`ruff` rule `I`): standard library -> third-party packages -> local modules. Always export public surface via explicit `__all__` in `__init__.py`; avoid `from module import *`.

---

## 2. Memory & Performance Primitives

- **`__slots__` on high-cardinality classes:** Avoids per-instance `__dict__` allocation when instantiating thousands/millions of small value objects.
- **Lazy Iterators Over Intermediate Lists:** Return generators (`Iterator[T]`) and prefer `sum(x * x for x in seq)` over `sum([...])`.
- **`"".join(...)` / `StringIO` in Loops:** String concatenation inside `for` loops is $O(n^2)$; join slices linearly in $O(n)$.

---

## 3. Baseline `pyproject.toml` & CI Tooling

```toml
[project]
name = "mypackage"
version = "1.0.0"
requires-python = ">=3.11"
dependencies = ["pydantic>=2.0.0"]

[project.optional-dependencies]
dev = ["pytest>=8.0.0", "pytest-cov>=5.0.0", "ruff>=0.4.0", "mypy>=1.10.0"]

[tool.ruff]
line-length = 100

[tool.ruff.lint]
select = ["E", "F", "I", "N", "W", "B", "UP"]

[tool.mypy]
python_version = "3.11"
warn_return_any = true
warn_unused_configs = true
disallow_untyped_defs = true

[tool.pytest.ini_options]
testpaths = ["tests"]
addopts = "--cov=mypackage --cov-report=term-missing"
```

```bash
ruff check . && ruff format --check .
mypy .
pytest --cov=mypackage --cov-report=term-missing
pip-audit && bandit -r src/
```
