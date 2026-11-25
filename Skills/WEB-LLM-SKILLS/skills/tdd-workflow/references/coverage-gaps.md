# Systematic Coverage Gap Analysis & Test Synthesis

Use this workflow when analyzing test coverage reports and closing gaps toward the $\ge 80\%$ target across branches, statements, functions, and lines.

---

## 1. Framework Coverage Commands

| Ecosystem Indicator | Command |
| :--- | :--- |
| `jest.config.*` or `package.json` Jest | `npx jest --coverage --coverageReporters=json-summary` |
| `vitest.config.*` | `npx vitest run --coverage` |
| `bunfig.toml` / `bun:test` | `bun test --coverage` |
| `pytest.ini` / `pyproject.toml` | `pytest --cov=src --cov-report=json` |
| `go.mod` | `go test -coverprofile=coverage.out ./... && go tool cover -func=coverage.out` |
| `Cargo.toml` | `cargo llvm-cov --json` (or `--summary-only`) |
| `pom.xml` (JaCoCo) | `mvn test jacoco:report` |

---

## 2. Gap Analysis & Test Generation Loop

1. **Run Baseline Coverage:** Execute the project's coverage command and sort files below 80% worst-first.
2. **Diagnose Missing Surfaces:** Inspect uncovered lines for untested functions, complex branches (`if/else`, `switch`), error/catch handlers, API boundary validations, and dead code inflating the denominator.
3. **Synthesize Tests in Priority Order:**
   - **Priority 1:** Happy path core contracts
   - **Priority 2:** Error paths & exception boundaries (4xx/5xx, network/DB drops)
   - **Priority 3:** Boundary & null edge cases (`null`, `""`, `[]`, `0`, `-1`, max limits)
   - **Priority 4:** Remaining conditional branches
4. **Verify Isolation & Re-Measure:** Place tests adjacent to source following repo convention (`foo.ts` $\to$ `foo.test.ts`), keep tests independent with clean mocks, rerun the full suite + coverage, and repeat until $\ge 80\%$.

---

## 3. Report Format

```text
Coverage Report
────────────────────────────────────────────────────
File                        Before    After
src/services/auth.ts        45%       88%
src/utils/validation.ts     32%       82%
────────────────────────────────────────────────────
Overall:                    67%       84%   [PASS]
```
