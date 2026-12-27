# Safe Dead-Code Removal Protocol

Use this atomic workflow when pruning unused exports, files, dependencies, and duplicate helpers across a repository.

---

## Step 1: Detect Dead Code

| Stack / Indicator | Detection Command / Strategy |
| :--- | :--- |
| JS / TS | `npx knip` / `npx depcheck` / `npx ts-prune` |
| Python | `vulture src/` |
| Go | `deadcode ./...` |
| Rust | `cargo +nightly udeps` |
| Fallback (Any Stack) | Grep for zero-import exports and check dynamic entrypoints |

---

## Step 2: Classify Risk Tiers Before Deleting

| Tier | Examples | Required Action |
| :--- | :--- | :--- |
| **SAFE** | Unused internal helpers, private dead functions, unused dev deps | Delete cleanly one item at a time |
| **CAUTION** | UI components, API routes, middleware, shared library exports | Search dynamic imports (`import()`, `require()`), route configs, and string names before touching |
| **DANGER** | Entry points, framework config files, exported public schemas/types | Investigate consumers carefully; skip unless proven unreachable |

---

## Step 3: Atomic Deletion Loop

1. Verify full test suite passes green at baseline.
2. Delete one `SAFE` unit (or consolidate duplicate >80% similar helpers / redundant pass-through wrappers).
3. Re-run tests + build immediately. If anything fails, revert that deletion immediately and skip it.
4. Do not mix feature work or broad refactors during dead-code pruning. Report exact items removed and final passing suite status.
