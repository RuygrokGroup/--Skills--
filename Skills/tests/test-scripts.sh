#!/usr/bin/env bash
# test-scripts.sh — Isolated fixture regression suite for engineering scripts (*.sh).
# Runs strictly inside a temporary /tmp directory and leaves no workspace artifacts behind.
#
# Usage:
#   bash tests/test-scripts.sh                     # Runs tests against WEB-LLM-SKILLS/scripts
#   bash tests/test-scripts.sh /path/to/scripts    # Runs tests against custom scripts directory
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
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

echo "=== 1. floor-guard.sh ==="
repo="$tmp/fg-repo"
mkdir -p "$repo/src" "$repo/docs"
git -C "$repo" init -b main >/dev/null
git -C "$repo" config user.email "test@example.com"
git -C "$repo" config user.name "Test"
cat > "$repo/CONSTRAINTS.md" <<'EOF'
# Constraints
| Dimension | Rule | Checked by | Runs at |
|---|---|---|---|
| Coverage | Changed lines >= 80% | test | CI |
EOF
cat > "$repo/src/app.ts" <<'EOF'
export const ok = 1;
EOF
cat > "$repo/src/app.test.ts" <<'EOF'
expect(1).toBe(1);
EOF
git -C "$repo" add .
git -C "$repo" commit -m "init" >/dev/null

# Clean main repo without origin/main should auto-detect main
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null || fail "floor-guard clean repo failed"

# Markdown docs mentioning TODO / eslint-disable must NOT trigger false positives
cat > "$repo/docs/notes.md" <<'EOF'
TODO: document why eslint-disable is banned.
EOF
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null || fail "floor-guard flagged prose in .md"

# Code suppression, .only(, Rust #[allow, or lowered CONSTRAINTS.md must exit 1
cat > "$repo/src/bad.ts" <<'EOF'
// @ts-ignore
export const x = 1;
EOF
rc=0
(cd "$repo" && bash "$scripts_dir/floor-guard.sh") >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 1 ] || fail "floor-guard missed @ts-ignore (rc=$rc)"
rm -f "$repo/src/bad.ts"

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
  rc=0; QUALITY_GATE_JSON_PARSER="$p" bash "$scripts_dir/quality-gate.sh" axe "$tmp/axe-arr-fail.json" >/dev/null 2>&1 || rc=$?
  [ "$rc" -eq 1 ] || fail "axe array fail expected 1 got $rc ($p)"
done
echo "  quality-gate.sh (${parsers[*]}): PASS"

echo "=== 3. plan execution scripts (-C DIR, task-start, task-done, build-review-diff) ==="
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
EOF

start_out=$(bash "$scripts_dir/task-start.sh" -C "$plan_repo" "$plan_file" 1)
brief_path=$(printf '%s\n' "$start_out" | sed -n 's/^brief: //p')
base_sha=$(printf '%s\n' "$start_out" | sed -n 's/^base: //p')
[ -f "$brief_path" ] || fail "task-start did not create brief"
[ -n "$base_sha" ] || fail "task-start missing base sha"

# Failing command must exit non-zero and NOT write ledger
rc=0
bash "$scripts_dir/task-done.sh" -C "$plan_repo" "$plan_file" 1 "$base_sha" -- false >/dev/null 2>&1 || rc=$?
[ "$rc" -ne 0 ] || fail "task-done should fail on failing test"
ws_dir=$(bash "$scripts_dir/plan-workspace.sh" -C "$plan_repo" "$plan_file")
[ ! -f "$ws_dir/progress.md" ] || fail "task-done wrote ledger on failing test"

# Passing command records ledger + build-review-diff includes untracked file
echo "new code" > "$plan_repo/new.txt"
bash "$scripts_dir/task-done.sh" -C "$plan_repo" "$plan_file" 1 "$base_sha" -- echo "1/1 passed" >/dev/null
grep -q "Task 1: complete" "$ws_dir/progress.md" || fail "task-done missing ledger entry"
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

# Binary bisection finds tests/t4.test.sh
rc=0
out=$(cd "$poll_repo" && bash "$scripts_dir/find-test-polluter.sh" --runner "bash" '.tmp-state' 'tests/*.test.sh' 2>&1) || rc=$?
[ "$rc" -eq 1 ] || fail "find-test-polluter expected exit 1 on polluter (rc=$rc)"
printf '%s\n' "$out" | grep -q "t4.test.sh" || fail "find-test-polluter failed to identify t4.test.sh: $out"

# Pre-existing pollution target must exit 2
rc=0
(cd "$poll_repo" && bash "$scripts_dir/find-test-polluter.sh" --runner "bash" '.tmp-state' 'tests/*.test.sh') >/dev/null 2>&1 || rc=$?
[ "$rc" -eq 2 ] || fail "find-test-polluter did not fail fast on pre-existing artifact (rc=$rc)"
echo "  find-test-polluter.sh: PASS"

echo "test-scripts: ALL PASSED"
