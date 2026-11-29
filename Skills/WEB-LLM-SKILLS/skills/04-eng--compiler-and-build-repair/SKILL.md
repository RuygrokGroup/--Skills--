---
name: 04-eng--compiler-and-build-repair
description: "Unified polyglot build and compilation error resolution specialist. Detects build systems across TypeScript/Node, Go, Rust, Python, and JVM, resolving errors incrementally with minimal safe diffs and zero masking."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Compiler and Build Repair

Rapidly get failing builds and typechecks passing using minimal, targeted fixes—no gratuitous refactoring, no architectural redesign, and zero warning suppression.

---

## Step 1: Detect Build System & Run Diagnostics

| Manifest / Indicator | Build / Check Command |
| :--- | :--- |
| `package.json` (`build`) / `tsconfig.json` | `<pm> exec tsc --noEmit --pretty` and `<pm> run build` (detect `<pm>` from lockfile: `pnpm`/`bun`/`yarn`/`npm`) |
| `go.mod` | `go vet ./... && go build ./... && go test -run=^$ ./...` |
| `Cargo.toml` | `cargo check --all-targets && cargo build 2>&1` |
| `pyproject.toml` / Python | `python3 -m py_compile ...` and `mypy .` / `ruff check .` |
| `pom.xml` / `build.gradle` | `mvn compile` / `./gradlew compileJava` |

### Stack-Specific Focus
- **TypeScript / Next.js:** Fix `tsconfig.json` path aliases, missing `'use client'` boundaries for client hooks/state inside RSC, union narrowing, and generic bounds.
- **Go:** Resolve unexported struct fields, unused imports, `:=` shadowing, missing returns, and `go mod tidy` mismatches.
- **Rust:** Fix borrow-checker collisions (`E0499`, `E0502`), ownership/move issues, missing trait bounds (`Clone`, `Send`, `Sync`), lifetimes, and `Cargo.toml` feature flags.
- **Python:** Resolve circular import guards, relative import paths, venv environment mismatches, and Pydantic / `typing` annotation incompatibilities.

---

## Step 2: Incremental 1-Error-at-a-Time Fix Loop

1. Run the build command, capture `stderr`, group errors by file, and sort in **dependency order** (imports/types first, logic errors second).
2. For each error: read ~10 lines of surrounding context, diagnose root cause, apply the **smallest possible edit**, and re-run the build before moving on.

---

## Step 3: Guardrails & Recovery Matrix

### Core Invariants
- **Minimal Diff Principle:** Change only lines directly needed to fix the compiler/type error.
- **Never Mask Errors (`04-eng--universal-engineering-standards` Floor Guard):** Strictly prohibit inserting `@ts-ignore`, `@ts-nocheck`, `eslint-disable`, `biome-ignore`, `#[allow(warnings)]`, `// nolint`, `# type: ignore`, or `# noqa`. Fix the underlying type contract or write a typed boundary adapter instead; any rare external-boundary exemption must be recorded as an explicit tracked `Exceptions` row in `CONSTRAINTS.md` (`03-plan--quality-constraints-contract`).
- **Stop & Escalate After 3 Attempts:** Stop and consult the user if an edit introduces more errors than it fixes, the same error persists after 3 attempts, architectural redesign is required, or missing dependencies need installation.

### Recovery Strategies

| Situation | Action |
| :--- | :--- |
| **Missing module / import** | Verify dependency presence in lockfile/manifest; suggest install if missing rather than stubbing |
| **Type mismatch** | Inspect both producer and consumer definitions; narrow the producer/caller cleanly |
| **Circular dependency** | Trace import cycle; extract shared interface/type cleanly into a leaf module |
| **Version conflict** | Check `package.json` / `Cargo.toml` / `pyproject.toml` constraints |
| **Misconfigured build tool** | Read `tsconfig.json` / build config; compare flags against runtime expectations |

Verify a completely green build before reporting completion (summary: fixed errors + files, remaining blockers, 0 new errors).
