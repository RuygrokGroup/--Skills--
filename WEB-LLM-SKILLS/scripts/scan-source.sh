#!/usr/bin/env bash
# Lightweight indicators only. Never print matching source text.
set -euo pipefail
case "${1:-}" in
  -h|--help) echo "usage: scan-source.sh [project-directory]"; exit 0 ;;
esac
if [[ $# -gt 1 ]] || ! cd "${1:-.}"; then exit 2; fi
result=0
scan_files() {
  local label=$1 pattern=$2 files rc=0
  shift 2
  files=$(grep -rlE --exclude-dir={node_modules,.git,dist,build,.next,target,__pycache__,vendor} \
      --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" \
      --include="*.py" --include="*.go" --include="*.rs" --include="*.java" \
      "$@" -e "$pattern" . 2>/dev/null) || rc=$?
  case $rc in
    0) printf '%s (check locally, values redacted)\n%s\n' "$label" "$files"
       if [[ $result == 0 ]]; then result=1; fi ;;
    1) echo "$label - no matches" ;;
    *) echo "$label - INCONCLUSIVE (grep status $rc)" >&2; result=2 ;;
  esac
}
scan_files 'Possible credentials' '(sk-[a-zA-Z0-9_-]{20,}|api[_-]?key[[:space:]]*[:=])' -i
scan_files 'Possible debug statements' '(console\.(log|debug)|debugger;|print\(|fmt\.Print|println!)' \
    --exclude-dir={tests,__tests__} --exclude="*.test.*" --exclude="*.spec.*"
exit "$result"
