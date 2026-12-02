#!/usr/bin/env bash
# test-scripts.sh -- Isolated fixture regression suite for engineering scripts (*.sh).
# Runs strictly inside a temporary /tmp directory and leaves no workspace artifacts behind.
#
# Usage:
#   bash ./--resources--/tests/test-scripts.sh                     # Runs tests against WEB-LLM-SKILLS/scripts
#   bash ./--resources--/tests/test-scripts.sh /path/to/scripts    # Runs tests against custom scripts directory
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
target="${1:-$root/WEB-LLM-SKILLS/scripts}"

if [[ ! -d "$target" ]]; then
  echo "test-scripts: Error: scripts directory not found: $target" >&2
  exit 1
fi

scripts_dir=$(cd "$target" && pwd)
echo "=== Running Script Regression Suite against: $scripts_dir ==="

tmp=$(mktemp -d)
cleanup() {
  rm -rf "$tmp"
}
trap cleanup EXIT

fail() {
  echo "test-scripts: FAIL: $*" >&2
  exit 1
}

echo "=== 0. CLI --help exits 0 ==="
for s in "$scripts_dir"/*.sh; do
  bash "$s" -h >/dev/null || fail "$(basename "$s") -h did not exit 0"
done
echo "  all scripts --help: PASS"

echo "=== 1. floor-guard.sh ==="
repo="$tmp/fg-repo"
mkdir -p "$repo/src" "$repo/docs" "$repo/src/generated"
git -C "$repo" init -b main >/dev/null
git -C "$repo" config user.email "test@example.com"
git -C "$repo" config user.name "Test"
cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 80% | test | CI |
| Accessibility | WCAG 2.1 AA | axe | CI |
| Bundle | Initial JS 200 KB | bundle | CI |

## Exceptions
| W1 | Legacy helper pending refactor | owner: @alex | expires: 2026-12-31 |
EOF
cat > "$repo/src/app.ts" <<'EOF'
export const ok = 1;
EOF
cat > "$repo/src/app.test.ts" <<'EOF'
expect(1).toBe(1);
EOF
git -C "$repo" add .
git -C "$repo" commit -m "init" >/dev/null

# Clean main repo without origin/main should auto-detect main (and test -C DIR flag)
bash "$scripts_dir/floor-guard.sh" -C "$repo" >/dev/null || fail "floor-guard -C clean repo failed"

# Markdown docs AND lockfiles/minified assets mentioning TODO / eslint-disable must NOT trigger false positives
cat > "$repo/docs/notes.md" <<'EOF'
TODO: document why eslint-disable is banned.
EOF
cat > "$repo/package-lock.json" <<'EOF'
{"name": "demo", "todo": "TODO: safe ignore in lockfile", "note": "@ts-ignore"}
EOF
cat > "$repo/src/bundle.min.js" <<'EOF'
/* TODO: minified vendor artifact */
EOF
bash "$scripts_dir/floor-guard.sh" -C "$repo" >/dev/null || fail "floor-guard flagged prose in .md or lockfile/minified asset"

# .constraintsignore exempts generated paths (including **/*.generated.ts at repo root)
cat > "$repo/.constraintsignore" <<'EOF'
src/generated/**
**/*.generated.ts
EOF
cat > "$repo/src/generated/gen.ts" <<'EOF'
// @ts-ignore
// TODO: generated output
export const g = 1;
EOF
cat > "$repo/foo.generated.ts" <<'EOF'
// TODO: root generated output
export const rootGen = 1;
EOF
bash "$scripts_dir/floor-guard.sh" -C "$repo" >/dev/null || fail "floor-guard did not honor .constraintsignore"
rm -f "$repo/.constraintsignore" "$repo/src/generated/gen.ts" "$repo/foo.generated.ts"

# Upgraded assertion (toBe -> toStrictEqual) must NOT false-positive
cat > "$repo/src/app.test.ts" <<'EOF'
expect(1).toStrictEqual(1);
EOF
bash "$scripts_dir/floor-guard.sh" -C "$repo" >/dev/null || fail "floor-guard false-positived on upgraded assertion"
git -C "$repo" checkout -- src/app.test.ts

# Dropping an assertion without replacement must fail
cat > "$repo/src/app.test.ts" <<'EOF'
// removed
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed dropped assertion (rc=$rc)"
git -C "$repo" checkout -- src/app.test.ts

# WCAG 2.1 AA -> WCAG 2.2 AA and Python 3.9 -> Python 3.12 upgrades pass cleanly; downgrade or undirected change (200 -> 250) fails
cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 80% | test | CI |
| Accessibility | WCAG 2.1 AA | axe | CI |
| Runtime | Python 3.9 | python | CI |
| Bundle | Initial JS 200 KB | bundle | CI |

## Exceptions
| W1 | Legacy helper pending refactor | owner: @alex | expires: 2026-12-31 |
EOF
git -C "$repo" add CONSTRAINTS.md
git -C "$repo" commit -m "add runtime constraint" >/dev/null

cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 80% | test | CI |
| Accessibility | WCAG 2.2 AA | axe | CI |
| Runtime | Python 3.12 | python | CI |
| Bundle | Initial JS 200 KB | bundle | CI |

## Exceptions
| W1 | Tightened scope for helper | owner: @alex | expires: 2026-12-31 |
EOF
bash "$scripts_dir/floor-guard.sh" -C "$repo" >/dev/null || fail "floor-guard flagged WCAG 2.1->2.2, Python 3.9->3.12, or in-place W1 edit"

cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 80% | test | CI |
| Accessibility | WCAG 2.0 AA | axe | CI |
| Runtime | Python 3.9 | python | CI |
| Bundle | Initial JS 200 KB | bundle | CI |

## Exceptions
| W1 | Legacy helper pending refactor | owner: @alex | expires: 2026-12-31 |
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed WCAG 2.1->2.0 downgrade (rc=$rc)"

cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 80% | test | CI |
| Accessibility | WCAG 2.1 AA | axe | CI |
| Runtime | Python 3.9 | python | CI |
| Bundle | Initial JS 250 KB | bundle | CI |

## Exceptions
| W1 | Legacy helper pending refactor | owner: @alex | expires: 2026-12-31 |
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed undirected Bundle threshold-changed (rc=$rc)"
git -C "$repo" checkout -- CONSTRAINTS.md

# Silenced checkers: @ts-ignore, @ts-expect-error, // nolint, v8 ignore, c8 ignore
for snippet in \
  "// @ts-ignore" \
  "// @ts-expect-error" \
  "// nolint:errcheck" \
  "/* v8 ignore next */" \
  "/* c8 ignore start */"; do
  printf '%s\nexport const x = 1;\n' "$snippet" > "$repo/src/bad.ts"
  rc=0
  (cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
  [ "$rc" -eq 1 ] || fail "floor-guard missed '$snippet' (rc=$rc)"
  rm -f "$repo/src/bad.ts"
done

# Typed empty catch and multi-line empty catch
cat > "$repo/src/bad.ts" <<'EOF'
try { run(); } catch (err: unknown) {}
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed typed empty catch (rc=$rc)"
rm -f "$repo/src/bad.ts"

cat > "$repo/src/bad.ts" <<'EOF'
try {
  run();
} catch (err) {
}
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed multi-line empty catch (rc=$rc)"
rm -f "$repo/src/bad.ts"

# .only( and lowered CONSTRAINTS.md must exit 1
cat > "$repo/src/only.test.ts" <<'EOF'
it.only('focused', () => { expect(1).toBe(1); });
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed it.only (rc=$rc)"
rm -f "$repo/src/only.test.ts"

cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 60% | test | CI |
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed CONSTRAINTS.md lowering (rc=$rc)"
echo "  floor-guard.sh: PASS"

echo "=== 2. quality-gate.sh ==="
cat > "$tmp/semgrep-pass.json" <<'EOF'
{"results":[{"extra":{"severity":"WARNING"}}],"errors":[],"paths":{"scanned":["src/a.ts"]}}
EOF
cat > "$tmp/semgrep-fail.json" <<'EOF'
{"results":[{"extra":{"severity":"HIGH"}}],"errors":[],"paths":{"scanned":["src/a.ts"]}}
EOF
cat > "$tmp/semgrep-err.json" <<'EOF'
{"results":[],"errors":[{"message":"bad config"}],"paths":{"scanned":["src/a.ts"]}}
EOF
cat > "$tmp/axe-obj-pass.json" <<'EOF'
{"url":"http://localhost:3000/","violations":[{"impact":"moderate"}]}
EOF
cat > "$tmp/axe-file-pass.json" <<'EOF'
{"url":"file:///tmp/index.html","violations":[]}
EOF
cat > "$tmp/axe-arr-fail.json" <<'EOF'
[{"url":"https://example.com","violations":[{"impact":"serious"}]}]
EOF

parsers=("python3")
if command -v jq >/dev/null 2>&1; then
  parsers=("jq" "python3")
fi

for p in "${parsers[@]}"; do
  QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" semgrep "$tmp/semgrep-pass.json" >/dev/null || fail "semgrep pass failed ($p)"
  rc=0; QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" semgrep "$tmp/semgrep-fail.json" >/dev/null 2>&1 || rc=$?
  [ "$rc" -eq 1 ] || fail "semgrep fail expected 1 got $rc ($p)"
  rc=0; QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" semgrep "$tmp/semgrep-err.json" >/dev/null 2>&1 || rc=$?
  [ "$rc" -eq 2 ] || fail "semgrep err expected 2 got $rc ($p)"
  QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" axe "$tmp/axe-obj-pass.json" >/dev/null || fail "axe single object failed ($p)"
  QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" axe "$tmp/axe-file-pass.json" >/dev/null || fail "axe file:// URL failed ($p)"
  rc=0; QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" axe "$tmp/axe-arr-fail.json" >/dev/null 2>&1 || rc=$?
  [ "$rc" -eq 1 ] || fail "axe array fail expected 1 got $rc ($p)"
done
echo "  quality-gate.sh (${parsers[*]}): PASS"

echo "=== 3. plan execution scripts (-C DIR, extract-task-brief, task-start, task-done, build-review-diff) ==="
plan_repo="$tmp/plan-repo"
mkdir -p "$plan_repo/docs/plans"
git -C "$plan_repo" init -b main >/dev/null
git -C "$plan_repo" config user.email "test@example.com"
git -C "$plan_repo" config user.name "Test"
echo "v1" > "$plan_repo/README.md"
git -C "$plan_repo" add .
git -C "$plan_repo" commit -m "base" >/dev/null

plan_file="$plan_repo/docs/plans/feature.md"
cat > "$plan_file" <<'EOF'
# Feature Plan

### Task 1: First Task
Implement thing 1.

~~~~markdown
```
### Task 99: Inside Fenced Example
```
~~~~

### Task 2: Second Task
Implement thing 2.

#### Implementation Notes
Sub-heading inside Task 2 stays in brief.

## Testing Strategy
Trailing section must NOT appear in Task 2 brief.
EOF

start_out=$(bash "$scripts_dir/task-start.sh" -C "$plan_repo" "$plan_file" 1)
brief_path=$(printf '%s\n' "$start_out" | sed -n 's/^brief: //p')
base_sha=$(printf '%s\n' "$start_out" | sed -n 's/^base: //p')
[ -f "$brief_path" ] || fail "task-start did not create brief"
[ -n "$base_sha" ] || fail "task-start missing base sha"
grep -q "Task 99" "$brief_path" || fail "extract-task-brief mishandled ~~~~ fence around backticks"

brief2="$tmp/task2-brief.md"
bash "$scripts_dir/extract-task-brief.sh" -C "$plan_repo" "$plan_file" 2 "$brief2" >/dev/null
grep -q "Sub-heading inside Task 2" "$brief2" || fail "extract-task-brief dropped deeper sub-heading inside Task 2"
if grep -q "Testing Strategy" "$brief2"; then
  fail "extract-task-brief leaked trailing ## Testing Strategy into Task 2 brief"
fi

# Failing command must exit non-zero and NOT write ledger
rc=0
bash "$scripts_dir/task-done.sh" -C "$plan_repo" "$plan_file" 1 "$base_sha" -- false >/dev/null 2>&1 || rc=$?
[ "$rc" -ne 0 ] || fail "task-done should fail on failing test"
ws_dir=$(bash "$scripts_dir/plan-workspace.sh" -C "$plan_repo" "$plan_file")
[ ! -f "$ws_dir/progress.md" ] || fail "task-done wrote ledger on failing test"

# Passing command records ledger (including safe shell quoting for ' $ * ? < >) + build-review-diff includes untracked file
echo "new code" > "$plan_repo/new.txt"
bash "$scripts_dir/task-done.sh" -C "$plan_repo" "$plan_file" 1 "$base_sha" -- printf "%s\n" "ok 'quoted' \$var *?<> passed" >/dev/null
grep -q "Task 1: complete" "$ws_dir/progress.md" || fail "task-done missing ledger entry"
grep -Fq "'ok '\''quoted'\'' \$var *?<> passed'" "$ws_dir/progress.md" || fail "task-done did not safely quote metacharacters in ledger"
diff_out=$(bash "$scripts_dir/build-review-diff.sh" -C "$plan_repo" "$plan_file" "$base_sha" HEAD)
diff_pkg=$(printf '%s\n' "$diff_out" | sed -n 's/^wrote \(.*\): [0-9][0-9]* commit(s).*$/\1/p')
[ -f "$diff_pkg" ] || fail "build-review-diff did not print valid file path: $diff_out"
grep -q "new.txt" "$diff_pkg" || fail "build-review-diff missed untracked new.txt"
echo "  plan execution scripts: PASS"

echo "=== 4. find-test-polluter.sh ==="
poll_repo="$tmp/poll-repo"
mkdir -p "$poll_repo/tests"
for i in 1 2 3 4 5; do
  if [ "$i" -eq 4 ]; then
    printf '#!/usr/bin/env bash\ntouch .tmp-state\n' > "$poll_repo/tests/t${i}.test.sh"
  else
    printf '#!/usr/bin/env bash\nexit 0\n' > "$poll_repo/tests/t${i}.test.sh"
  fi
done

# Unsafe .git target refused
rc=0
(cd "$poll_repo" && bash "$scripts_dir/find-test-polluter.sh" --runner "bash" '.git' 'tests/*.test.sh') >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 2 ] || fail "find-test-polluter accepted unsafe .git target (rc=$rc)"

# Binary bisection with -C DIR and interpreter flags (--runner "bash -e") finds tests/t4.test.sh
rc=0
out=$(bash "$scripts_dir/find-test-polluter.sh" -C "$poll_repo" --runner "bash -e" '.tmp-state' 'tests/*.test.sh' 2>&1) || rc=$?
[ "$rc" -eq 1 ] || fail "find-test-polluter expected exit 1 on polluter (rc=$rc)"
printf '%s\n' "$out" | grep -q "t4.test.sh" || fail "find-test-polluter failed to identify t4.test.sh with bash -e: $out"

# Pre-existing pollution target must exit 2
rc=0
bash "$scripts_dir/find-test-polluter.sh" -C "$poll_repo" --runner "bash" '.tmp-state' 'tests/*.test.sh' >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 2 ] || fail "find-test-polluter did not fail fast on pre-existing artifact (rc=$rc)"
rm -f "$poll_repo/.tmp-state"

# Go-style exact package deduplication: "my dir" vs "dir" must both be passed cleanly
go_repo="$tmp/go-poll-repo"
mkdir -p "$go_repo/my dir" "$go_repo/dir"
: > "$go_repo/my dir/a_test.go"
: > "$go_repo/dir/b_test.go"
cat > "$tmp/go" <<'EOF'
#!/usr/bin/env bash
shift || true
for pkg in "$@"; do
  printf '%s\n' "$pkg" >> .seen-pkgs
  if [ "$pkg" = "./dir" ]; then
    touch .tmp-go-state
  fi
done
EOF
chmod +x "$tmp/go"
rc=0
out=$(PATH="$tmp:$PATH" bash "$scripts_dir/find-test-polluter.sh" -C "$go_repo" --runner "go test" '.tmp-go-state' '*/*_test.go' 2>&1) || rc=$?
[ "$rc" -eq 1 ] || fail "find-test-polluter go test exact pkg match failed (rc=$rc): $out"
printf '%s\n' "$out" | grep -q "./dir/b_test.go" || fail "find-test-polluter missed ./dir/b_test.go: $out"

# Multi-file / self-cleaning pollution must exit non-zero (never false PASS)
multi_repo="$tmp/multi-poll-repo"
mkdir -p "$multi_repo/tests"
cat > "$multi_repo/tests/a.test.sh" <<'EOF'
#!/usr/bin/env bash
touch .step1
EOF
cat > "$multi_repo/tests/b.test.sh" <<'EOF'
#!/usr/bin/env bash
if [ -f .step1 ]; then
  touch .tmp-multi
else
  rm -f .step1
fi
EOF
# Use a wrapper runner where a+b together trigger .tmp-multi, while running singly does not
cat > "$tmp/multi-runner.sh" <<'EOF'
#!/usr/bin/env bash
if [ $# -ge 2 ]; then
  touch .tmp-multi
fi
EOF
chmod +x "$tmp/multi-runner.sh"
rc=0
out=$(bash "$scripts_dir/find-test-polluter.sh" -C "$multi_repo" --runner "$tmp/multi-runner.sh" '.tmp-multi' 'tests/*.test.sh' 2>&1) || rc=$?
[ "$rc" -eq 1 ] || fail "find-test-polluter returned 0 on multi-file pollution (rc=$rc): $out"
echo "  find-test-polluter.sh: PASS"

echo "=== 5. link-to-project.sh ==="
link_proj="$tmp/linked-proj"
mkdir -p "$link_proj"

bash "$scripts_dir/link-to-project.sh" "$link_proj" >/dev/null || fail "link-to-project initial link failed"
[ -L "$link_proj/.agents/skills" ] || fail ".agents/skills is not a symlink"
[ -L "$link_proj/.agents/scripts" ] || fail ".agents/scripts is not a symlink"
[ -f "$link_proj/.agents/skills/04-eng-universal-engineering-standards/SKILL.md" ] || fail "symlinked engineering standards SKILL.md not reachable"
[ -f "$link_proj/.agents/skills/03-plan-execution/SKILL.md" ] || fail "symlinked plan execution SKILL.md not reachable"
[ ! -e "$link_proj/.agents/AGENTS.md" ] || fail "link-to-project should not create .agents/AGENTS.md"

# Idempotent re-run succeeds
bash "$scripts_dir/link-to-project.sh" "$link_proj" >/dev/null || fail "link-to-project idempotent re-run failed"

# --unlink cleanly removes symlinks without affecting source skills
bash "$scripts_dir/link-to-project.sh" --unlink "$link_proj" >/dev/null || fail "link-to-project --unlink failed"
[ ! -e "$link_proj/.agents/skills" ] && [ ! -L "$link_proj/.agents/skills" ] || fail "skills symlink still present after --unlink"
[ ! -e "$link_proj/.agents/scripts" ] && [ ! -L "$link_proj/.agents/scripts" ] || fail "scripts symlink still present after --unlink"
[ -f "$scripts_dir/../skills/04-eng-universal-engineering-standards/SKILL.md" ] || fail "source skill deleted by --unlink!"

# Test obscura-absent vs. obscura-present PATH detection (must remain non-blocking exit 0)
out_absent=$(PATH="/usr/bin:/bin" bash "$scripts_dir/link-to-project.sh" "$link_proj") || fail "link-to-project failed when obscura absent"
printf '%s\n' "$out_absent" | grep -q 'not found on \$PATH' || fail "missing obscura notice when absent: $out_absent"
mkdir -p "$tmp/bin"
printf '#!/usr/bin/env bash\nexit 0\n' > "$tmp/bin/obscura"
chmod +x "$tmp/bin/obscura"
out_present=$(PATH="$tmp/bin:/usr/bin:/bin" bash "$scripts_dir/link-to-project.sh" "$link_proj") || fail "link-to-project failed when obscura present"
printf '%s\n' "$out_present" | grep -q 'obscura detected at' || fail "missing obscura detected message when present: $out_present"
bash "$scripts_dir/link-to-project.sh" --unlink "$link_proj" >/dev/null || fail "link-to-project cleanup --unlink failed"
echo "  link-to-project.sh: PASS"

echo "test-scripts: ALL PASSED"
