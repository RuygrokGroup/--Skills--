---
name: fastapi-patterns
description: FastAPI best practices covering project structure, Pydantic v2 schemas, Annotated dependency injection, async SQLAlchemy handlers, authentication, authorization, transactional service layers, and testing with httpx and pytest.
metadata:
  invocation: proactive-model
  origin: ECC
---

# FastAPI Patterns

Production-grade FastAPI architecture: clean router/service/schema separation, Pydantic v2 validation, `Annotated` dependency injection, atomic DB constraint handling, and async `httpx` testing.

## Project Layout

```text
my_app/
├── app/
│   ├── main.py          # App factory + @asynccontextmanager lifespan + CORS
│   ├── config.py        # pydantic-settings v2 BaseSettings (.env)
│   ├── dependencies.py  # DbDep, CurrentUserDep, ActiveUserDep aliases
│   ├── database.py      # AsyncEngine + async_sessionmaker
│   ├── routers/         # Thin HTTP routing & status mapping
│   ├── models/          # SQLAlchemy ORM models with DB constraints
│   ├── schemas/         # Pydantic v2 BaseModel (from_attributes=True)
│   └── services/        # Business logic & atomic DB commits
├── tests/               # pytest_asyncio + httpx ASGITransport fixtures
└── pyproject.toml
```

---

## Core Architecture Rules

1. **Lifespan Over Deprecated Events:** Use `@asynccontextmanager async def lifespan(app)` inside `create_app()` to manage connection setup/teardown (`await engine.dispose()`), never `@app.on_event`. Use Alembic migrations in production rather than `create_all`.
2. **Pydantic v2 + Settings Hygiene:** Use `SettingsConfigDict(env_file=".env")` in `BaseSettings`, `model_config = {"from_attributes": True}` on ORM response models, and `@model_validator(mode="after")` for cross-field validation. Always declare `response_model=...` on endpoints to prevent accidental field/PII leaks.
3. **Annotated Dependency Aliases:** Standardize shared injectors (`DbDep = Annotated[AsyncSession, Depends(get_db)]`, `ActiveUserDep = Annotated[User, Depends(get_current_active_user)]`). Separate authentication (`401`) from authorization (`403`) dependencies cleanly.
4. **Thin Routers -> Transactional Services:** Keep SQL queries and password/token logic out of `routers/*.py`. Services commit inside `try ... except IntegrityError` (relying on DB `unique=True` indexes instead of race-prone pre-checks), rolling back cleanly on failure and translating into typed domain exceptions mapped to HTTP codes in routers.
5. **Async Non-Blocking I/O:** **Never** execute synchronous SQLAlchemy sessions or blocking file/HTTP calls directly inside `async def` path functions (`AsyncSession` + `await db.execute(...)`, or `def` threadpool routes if legacy sync libraries are unavoidable).
6. **Deterministic Pagination:** Bound query limits (`Query(ge=1, le=100)`) and always specify `.order_by(Model.id)` on paginated queries to prevent dropped/duplicated rows.
7. **Defensive JWT Claim Parsing:** Expect string subjects (`sub`) cleanly (`int(subject)` wrapped in `try/except (JWTError, TypeError, ValueError)`) returning explicit `401` with `WWW-Authenticate: Bearer`.
8. **Async Isolation in Tests:** Override `get_db` in `httpx.AsyncClient(transport=ASGITransport(app=app))` using per-test isolated `AsyncSession` transactions.

---

## Quick Anti-Pattern Checks

- `[BAD]` Business logic, raw SQL, or `bcrypt` calls inside route functions -> Move to `services/*` classes.
- `[BAD]` Sync `Session.query(...)` inside `async def` FastAPI routes -> Use `AsyncSession` + `select(...)`.
- `[BAD]` Pre-checking uniqueness in Python before `INSERT` without catching `IntegrityError` -> Enforce `unique=True` index + catch `IntegrityError`.
- `[BAD]` Omitting `response_model` on user/record routes -> Always bind typed output schemas.

---

## Reference Templates & Pytest Harness

- **Copy-Ready Modules & Fixtures (`main.py`, `config.py`, `dependencies.py`, `routers`, `services`, `tests/conftest.py`):** [references/templates-and-testing.md](references/templates-and-testing.md)
