# Legacy Spec Output Format & Examples

Companion reference for `02-disc-legacy-spec-extraction`. Contains the exact Markdown/HTML-comment schema and mining rules for `docs/specs/<capability>/spec.md` (or `openspec/specs/<capability>/spec.md`).

---

## 1. Output Template

```markdown
# Spec: [capability-name]

> Auto-extracted by 02-disc-legacy-spec-extraction. Last mined: YYYY-MM-DD.
> Source: [key files analyzed]
> Last verified: YYYY-MM-DD (commit abc1234)

---

### Requirement: [behavior name]
<!-- id: FileName.methodName -->
<!-- entities: EntityA, EntityB -->
<!-- depends_on: [optional: prerequisite Requirement name, same capability only] -->
<!-- triggers: [optional: downstream Requirement name, same capability only] -->
<!-- enforced: FileName.methodName() -->

[Concise description of the behavior using SHALL/MUST. One paragraph.]

#### Scenario: [scenario name]
<!-- test: [optional: TestClass.testMethod()] -->
- **WHEN** [precise condition -- inputs, entity state, context]
- **THEN** [observable outcome -- return value, state change, side effect, error]

---

### Invariant: [invariant name]
<!-- entities: EntityA -->
<!-- enforced: FileName.methodName() -->
<!-- verified_by: [optional: TestClass.testMethod()] -->

[What must ALWAYS be true, regardless of triggers. Use SHALL.]

> Last verified: YYYY-MM-DD (commit abc1234)
```

---

## 2. Strict Format & Anti-Pattern Rules

1. **Only two `###` block types:** `### Requirement:` (triggered, must have `>= 1` `#### Scenario:` using 4 `#`s) and `### Invariant:` (always true, zero Scenarios, optional `<!-- verified_by: -->`). Never add `## Business Rules` or `## API Contracts` chapters.
2. **Machine-parseable metadata (`<!-- key: value -->`):**
   - `id`: derived from upstream `enforced` (`FileName.methodName`); stable across heading renames for future delta matching. Omit if `enforced` is unknown.
   - `entities`, `enforced`, `test`, `depends_on` / `triggers` (same-capability synchronous chains only--never cross-module async events).
   - Document-level tags: `<!-- deferred: file1, file2 -->` and `<!-- uncertainty: <reason> -->`.
3. **Commit Anchor:** Every `Last verified` line records the exact git commit hash. Split capabilities exceeding ~500 lines.
4. **Anti-Patterns:** Never copy docstrings verbatim without verifying callers; never describe folder structure instead of behavior; never mine generated/vendored code; never guess unclear behavior (`<!-- uncertainty: -->` instead); never omit `entities`/`enforced` when traceable.
