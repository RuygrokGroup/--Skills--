---
name: 02-disc--legacy-spec-extraction
description: "Extracts flat behavioral specs (Requirement and Invariant blocks with metadata anchors) from brownfield codebases under docs/specs/{capability}/spec.md without prerequisite skills."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

## Tool Guardrails
- File writes may only create `docs/specs/<capability>/spec.md` (or `openspec/specs/<capability>/spec.md` when OpenSpec is already configured).
- Shell commands must stay strictly read-only (no mutations, installs, network calls, or secret dumps).

---

# Legacy Spec Extraction

Extract behavioral specifications from existing codebases lacking formal specs so downstream delta specs (`02-disc--specification-authoring`) have verified baseline truth.

**Core philosophy:** A spec is a flat list of behavioral assertions—never chapters organized by type. Every behavior is either a **Requirement** (triggered: `WHEN → THEN`) or an **Invariant** (always true). Machine-readable anchors live in HTML comments ([references/output-format.md](references/output-format.md)).

## When Activated

- *"Mine specs for this project"* / *"extract specs from the codebase"*
- Onboarding a brownfield module to spec-driven development

## Process

### Phase 1: Scope Discovery (Self-Bootstrapping)
1. **Detect structure:** Inspect manifests (`package.json`, `go.mod`, `pom.xml`, `pyproject.toml`), framework configs, top-level directories (skipping `node_modules`, `vendor`, `.git`, `dist`, `build`), and entry points (`main.*`, `index.*`, `app.*`, `server.*`, `cmd/`, `src/main/`).
2. **Group into capabilities:** Cluster entry points sharing service namespaces into kebab-case capabilities (`orders`, `payments`, `user-auth`, `inventory`).
3. **Confirm scope:** Present the capability list and ask which to mine first.

### Phase 2: Sample-and-Expand Mining
1. **Sample:** Read entry surfaces first (routers, controllers, service facades — ~70% of assertions).
2. **Expand:** Trace synchronous call chains one level down until reaching an external boundary (DB/HTTP/queue), 3 consecutive files with no new assertions, or **15 files max** per capability. List unread files in `<!-- deferred: ... -->`.
3. **Sources to mine:** Public signatures/errors, service guard clauses, status transitions, domain validations, pure calculations, auth/ownership/rate checks, DB constraints/assertions, events, and compensating sagas. Cross-validate docstrings against actual callers.
4. **Extract metadata (never guess):** `id` (`FileName.methodName` at upstream check), `entities`, `enforced`, `test`, and same-capability synchronous `depends_on` / `triggers`.

### Phase 3: Generate & Integrate
Write one spec file per capability using the exact schema in [references/output-format.md](references/output-format.md). Flag ambiguous code via `<!-- uncertainty: <reason> -->` without modifying code.

**Downstream integration:** `07-ops--codebase-execution-tracing` checks `Last verified` freshness; `02-disc--specification-authoring` authors follow-up delta specs; `03-plan--implementation-planning` turns spec changes into `### Task N:` plans; `04-eng--test-driven-development` derives tests from `#### Scenario:` blocks.
