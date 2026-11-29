---
name: 07-ops--architecture-codemaps-and-docs
description: "Synchronize repository documentation from source-of-truth files (package.json, env templates, schemas, routes) and generate token-lean architectural codemaps under docs/CODEMAPS/."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Documentation & Architecture Codemaps

Maintain documentation and compact architectural codemaps derived strictly from actual source files, never stale hand-written claims.

---

## 1. Codemap Generation (`docs/CODEMAPS/`)

Analyze repository topology (`apps/*`, `packages/*`, `src/`, entry points) and build focused, token-lean maps (<500 lines / ~1,000 tokens each):

| File | Contents |
| :--- | :--- |
| `docs/CODEMAPS/INDEX.md` | Overview across subsystems, entry points, and cross-links |
| `docs/CODEMAPS/architecture.md` | Service boundaries, ASCII data-flow diagrams, runtime topology |
| `docs/CODEMAPS/backend.md` | Routes $\to$ controller $\to$ service $\to$ repository mappings + key file line counts |
| `docs/CODEMAPS/frontend.md` | Page/route tree, component hierarchy, state boundaries |
| `docs/CODEMAPS/data.md` | Database schema tables, relationships, external integrations & workers |

Include freshness metadata (`<!-- Last Updated: YYYY-MM-DD | Files scanned: N -->`). If updating existing codemaps changes $>30\%$ of content, display the diff and request approval before overwriting.

---

## 2. Source-of-Truth Documentation Sync

Sync docs directly from code artifacts (marking auto-updated blocks with `<!-- AUTO-GENERATED -->` and preserving surrounding manual prose):

| Source of Truth | Generated Output |
| :--- | :--- |
| `package.json`, `Makefile`, `Cargo.toml`, `pyproject.toml` | Command reference table |
| `.env.example` / `.env.template` | Required vs. optional env var table with descriptions & defaults (never real secrets) |
| `openapi.yaml`, route files, exported public symbols | Endpoint and public API reference tables |
| `Dockerfile` / `docker-compose.yml` | Setup, runbook, rollback, and health-check instructions (`docs/CONTRIBUTING.md`, `docs/RUNBOOK.md`) |

*Do not create unsolicited doc files (`docs/RUNBOOK.md`, `docs/CONTRIBUTING.md`) unless requested or already present.*

---

## 3. Analysis, Staleness Check & Verification

Optional external dependency graphing (only when installed in the target project): `npx madge --image graph.svg src/`, `npx jsdoc2md src/**/*.ts`, `gh search code`.
1. Flag any docs untouched for >90 days that contradict recent source changes.
2. Verify **every** file path, script, env variable, link, and snippet matches the current codebase before reporting summary (`Updated`, `Flagged stale`, `Skipped`).
