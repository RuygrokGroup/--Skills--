#!/usr/bin/env bash
# find-test-polluter.sh -- Binary bisection script (with --linear fallback) to find which test creates unwanted files/state.
# Usage: find-test-polluter.sh [-C DIR] [--runner "CMD"] [--linear] <file_or_dir_to_check> <test_pattern>
# Example: find-test-polluter.sh '.tmp-pollute' 'src/**/*.test.ts'
#          find-test-polluter.sh --runner "pytest" '.tmp-state' 'tests/**/test_*.py'
set -euo pipefail

target_dir=""
runner="${TEST_RUNNER:-}"
linear=false
while [ $# -gt 0 ]; do
  case "$1" in
    -C)
      [ $# -ge 2 ] || { echo "find-test-polluter: -C requires a directory" >&2; exit 2; }
      target_dir=$2
      shift 2
      ;;
    --runner)
      [ $# -ge 2 ] || { echo "find-test-polluter: --runner requires a command" >&2; exit 2; }
      runner=$2
      shift 2
      ;;
    --runner=*)
      runner=${1#--runner=}
      shift
      ;;
    --linear)
      linear=true
      shift
      ;;
    -h|--help)
      echo "Usage: find-test-polluter.sh [-C DIR] [--runner \"CMD\"] [--linear] <file_or_dir_to_check> <test_pattern>"
      exit 0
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
  echo "Usage: find-test-polluter.sh [-C DIR] [--runner \"CMD\"] [--linear] <file_or_dir_to_check> <test_pattern>" >&2
  echo "Example: find-test-polluter.sh '.tmp-pollute' 'src/**/*.test.ts'" >&2
  exit 2
fi

if [ -n "$target_dir" ]; then
  cd "$target_dir" 2>/dev/null || { echo "find-test-polluter: cannot cd to $target_dir" >&2; exit 2; }
fi

POLLUTION_CHECK=$1
TEST_PATTERN=${2#./}

case "$POLLUTION_CHECK" in
  ""|"/"|"."|".."|".git"|*/.git)
    echo "find-test-polluter: refusing unsafe pollution target '$POLLUTION_CHECK'" >&2
    exit 2
    ;;
esac

if [ -e "$POLLUTION_CHECK" ]; then
  echo "find-test-polluter: '$POLLUTION_CHECK' already exists before running tests; clean it up first" >&2
  exit 2
fi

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

run_tests() {
  local rc=0
  sh -c "$1" _ "${@:2}" </dev/null >"$runner_log" 2>&1 || rc=$?
  if [[ $rc != 0 ]]; then
    tail -n 20 "$runner_log" >&2
    echo "find-test-polluter: runner failed (status $rc). Investigation incomplete." >&2
    exit 2
  fi
}

run_target_batch() {
  local args=()
  local item pkg existing seen runner_bin
  runner_bin=${runner%% *}
  case "$runner_bin" in
    bash|sh|zsh|node|python|python3)
      for item in "$@"; do
        run_tests "$runner \"\$1\"" "$item"
        if [ -e "$POLLUTION_CHECK" ]; then
          return 0
        fi
      done
      return 0
      ;;
  esac
  for item in "$@"; do
    case "$runner" in
      "go test"|go\ test\ *)
        pkg=$(dirname "$item")
        seen=false
        for existing in "${args[@]+"${args[@]}"}"; do
          if [ "$existing" = "$pkg" ]; then
            seen=true
            break
          fi
        done
        if [ "$seen" = false ]; then
          args+=("$pkg")
        fi
        ;;
      *)
        args+=("$item")
        ;;
    esac
  done
  run_tests "$runner \"\$@\"" "${args[@]}"
}

echo "[SEARCH] Searching for test that creates: $POLLUTION_CHECK"
echo "Test pattern: $TEST_PATTERN"
echo "Test runner:  $runner"
echo "Mode:         $([ "$linear" = true ] && echo "linear" || echo "binary-bisection")"
echo ""

COLLAPSED_PATTERN=${TEST_PATTERN//\*\*\//}
TEST_FILES=()
if sort -zu </dev/null >/dev/null 2>&1; then
  while IFS= read -r -d '' f; do
    TEST_FILES+=("$f")
  done < <(find . -type f \( -path "./$TEST_PATTERN" -o -path "./$COLLAPSED_PATTERN" \) -print0 | sort -zu)
else
  while IFS= read -r f; do
    [ -n "$f" ] && TEST_FILES+=("$f")
  done < <(find . -type f \( -path "./$TEST_PATTERN" -o -path "./$COLLAPSED_PATTERN" \) | sort -u)
fi

TOTAL=${#TEST_FILES[@]}
echo "Found $TOTAL test files"
echo ""

if [ "$TOTAL" -eq 0 ]; then
  echo "No matching tests. Investigation incomplete." >&2
  exit 2
fi

report_polluter() {
  local culprit=$1
  echo ""
  echo "[TARGET] FOUND POLLUTER!"
  echo "   Test: $culprit"
  echo "   Created: $POLLUTION_CHECK"
  echo ""
  echo "Pollution details:"
  ls -la "$POLLUTION_CHECK"
  echo ""
  echo "To investigate:"
  echo "  $runner \"$culprit\"    # Run just this test"
  echo "  cat \"$culprit\"        # Review test code"
  exit 1
}

runner_log=$(mktemp) || exit 2
trap 'rm -f "$runner_log"' EXIT

if [ "$linear" = true ]; then
  COUNT=0
  for TEST_FILE in "${TEST_FILES[@]}"; do
    COUNT=$((COUNT + 1))
    echo "[$COUNT/$TOTAL] Testing: $TEST_FILE"
    run_target_batch "$TEST_FILE"
    if [ -e "$POLLUTION_CHECK" ]; then
      report_polluter "$TEST_FILE"
    fi
  done
  echo ""
  echo "[PASS] No polluter found - all tests clean!"
  exit 0
fi

low=0
high=$((TOTAL - 1))

# Initial whole-set check avoids wasted bisection steps if clean.
run_target_batch "${TEST_FILES[@]}"
if [ ! -e "$POLLUTION_CHECK" ]; then
  echo ""
  echo "[PASS] No polluter found - all tests clean!"
  exit 0
fi

if [ "$TOTAL" -eq 1 ]; then
  report_polluter "${TEST_FILES[0]}"
fi

rm -rf "$POLLUTION_CHECK"

while [ "$low" -lt "$high" ]; do
  mid=$(( (low + high) / 2 ))
  len=$((mid - low + 1))
  batch=("${TEST_FILES[@]:low:len}")
  echo "[BISECT] Testing indices $low..$mid ($len files)"
  run_target_batch "${batch[@]}"
  if [ -e "$POLLUTION_CHECK" ]; then
    high=$mid
    if [ "$low" -lt "$high" ]; then
      rm -rf "$POLLUTION_CHECK"
    fi
  else
    low=$((mid + 1))
    if [ "$low" -eq "$high" ]; then
      run_target_batch "${TEST_FILES[$low]}"
      if [ -e "$POLLUTION_CHECK" ]; then
        report_polluter "${TEST_FILES[$low]}"
      fi
    fi
  fi
done

if [ -e "$POLLUTION_CHECK" ]; then
  report_polluter "${TEST_FILES[$low]}"
fi

echo "" >&2
echo "[FAIL] Pollution occurred during the full-suite run, but binary bisection could not isolate a single-file polluter (likely multi-file interaction or flaky/self-cleaning pollution). Try --linear or inspect recent test additions." >&2
exit 1
