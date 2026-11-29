#!/usr/bin/env bash
# find-test-polluter.sh — Bisection script to find which test creates unwanted files/state.
# Usage: find-test-polluter.sh [--runner "CMD"] <file_or_dir_to_check> <test_pattern>
# Example: find-test-polluter.sh '.git' 'src/**/*.test.ts'
#          find-test-polluter.sh --runner "pytest" '.tmp-state' 'tests/**/test_*.py'
set -euo pipefail

runner="${TEST_RUNNER:-}"
while [ $# -gt 0 ]; do
  case "$1" in
    --runner)
      [ $# -ge 2 ] || { echo "find-test-polluter: --runner requires a command" >&2; exit 2; }
      runner=$2
      shift 2
      ;;
    --runner=*)
      runner=${1#--runner=}
      shift
      ;;
    -h|--help)
      echo "Usage: find-test-polluter.sh [--runner \"CMD\"] <file_or_dir_to_check> <test_pattern>" >&2
      exit 2
      ;;
    --)
      shift
      break
      ;;
    -*)
      echo "find-test-polluter: unknown option: $1" >&2
      exit 2
      ;;
    *)
      break
      ;;
  esac
done

if [ $# -ne 2 ]; then
  echo "Usage: find-test-polluter.sh [--runner \"CMD\"] <file_or_dir_to_check> <test_pattern>" >&2
  echo "Example: find-test-polluter.sh '.git' 'src/**/*.test.ts'" >&2
  exit 2
fi

POLLUTION_CHECK=$1
TEST_PATTERN=${2#./}

detect_runner() {
  if [ -f "pnpm-lock.yaml" ]; then
    echo "pnpm test"
  elif [ -f "yarn.lock" ]; then
    echo "yarn test"
  elif [ -f "bun.lockb" ] || [ -f "bun.lock" ]; then
    echo "bun test"
  elif [ -f "package.json" ]; then
    echo "npm test --"
  elif [ -f "pyproject.toml" ] || [ -f "pytest.ini" ] || [ -f "setup.cfg" ]; then
    echo "pytest"
  elif [ -f "go.mod" ]; then
    echo "go test"
  elif [ -f "Cargo.toml" ]; then
    echo "cargo test"
  else
    echo "npm test"
  fi
}

if [ -z "$runner" ]; then
  runner=$(detect_runner)
fi

echo "[SEARCH] Searching for test that creates: $POLLUTION_CHECK"
echo "Test pattern: $TEST_PATTERN"
echo "Test runner:  $runner"
echo ""

# find -path can't match '**/' against zero directory levels, so collapse
# '**/' as an alternate branch to cover top-level files under the base dir.
COLLAPSED_PATTERN=${TEST_PATTERN//\*\*\//}
TEST_FILES=()
while IFS= read -r -d '' f; do
  TEST_FILES+=("$f")
done < <(find . -type f \( -path "./$TEST_PATTERN" -o -path "./$COLLAPSED_PATTERN" \) -print0 | sort -zu)

TOTAL=${#TEST_FILES[@]}
echo "Found $TOTAL test files"
echo ""

if [ "$TOTAL" -eq 0 ]; then
  echo "[PASS] No matching test files found."
  exit 0
fi

COUNT=0
for TEST_FILE in "${TEST_FILES[@]}"; do
  COUNT=$((COUNT + 1))

  if [ -e "$POLLUTION_CHECK" ]; then
    echo "[WARNING] Pollution already exists before test $COUNT/$TOTAL"
    echo "   Skipping: $TEST_FILE"
    continue
  fi

  echo "[$COUNT/$TOTAL] Testing: $TEST_FILE"

  sh -c "$runner \"\$1\"" _ "$TEST_FILE" > /dev/null 2>&1 || true

  if [ -e "$POLLUTION_CHECK" ]; then
    echo ""
    echo "[TARGET] FOUND POLLUTER!"
    echo "   Test: $TEST_FILE"
    echo "   Created: $POLLUTION_CHECK"
    echo ""
    echo "Pollution details:"
    ls -la "$POLLUTION_CHECK"
    echo ""
    echo "To investigate:"
    echo "  $runner \"$TEST_FILE\"    # Run just this test"
    echo "  cat \"$TEST_FILE\"        # Review test code"
    exit 1
  fi
done

echo ""
echo "[PASS] No polluter found - all tests clean!"
exit 0
