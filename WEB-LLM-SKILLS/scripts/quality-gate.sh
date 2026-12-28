#!/usr/bin/env bash
# quality-gate.sh -- enforce blocking severity thresholds on Semgrep / axe-core JSON reports.
# Exit 0: below threshold; 1: blocking findings; 2: unusable report or invocation.
# Uses jq when available, falling back to python3 stdlib json (zero Node.js).
set -euo pipefail

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  echo "usage: quality-gate.sh <semgrep|axe> <report.json>"
  exit 0
fi

if [ $# -ne 2 ]; then
  echo "quality-gate: usage: quality-gate.sh <semgrep|axe> <report.json>" >&2
  exit 2
fi

tool=$1
file=$2

case "$tool" in
  semgrep|axe) ;;
  *)
    echo "quality-gate: usage: quality-gate.sh <semgrep|axe> <report.json>" >&2
    exit 2
    ;;
esac

if [ ! -f "$file" ] || [ ! -r "$file" ]; then
  echo "quality-gate: unreadable, incomplete, or unsupported report; check the scanner output" >&2
  exit 2
fi

run_jq() {
  local filter
  if [ "$tool" = "semgrep" ]; then
    filter='
      if (type == "object")
         and (.results | type == "array")
         and (.errors | type == "array" and length == 0)
         and (.paths | type == "object")
         and (.paths.scanned | type == "array" and length > 0 and all(type == "string" and length > 0))
      then
        (.results | map(.extra.severity // null)) as $levels |
        if ($levels | all(type == "string" and (. as $l | ["INFO","WARNING","ERROR","LOW","MEDIUM","HIGH","CRITICAL"] | index($l) != null))) then
          ($levels | map(select(. == "ERROR" or . == "HIGH" or . == "CRITICAL")) | length) as $b |
          "\($levels | length) \($b)"
        else
          error("Unknown severity")
        end
      else
        error("Incomplete scan")
      end
    '
  else
    filter='
      (if type == "object" then [.] else . end) as $pages |
      if ($pages | type == "array") and ($pages | length > 0)
         and ($pages | all(
           (type == "object")
           and (.violations | type == "array")
           and (.url | type == "string" and test("^(https?://[^/?#[:space:]]+[^[:space:]]*|file://[^[:space:]]+)\\z"; "i"))
         ))
      then
        ([$pages[].violations[] | (.impact // null)]) as $levels |
        if ($levels | all(type == "string" and (. as $l | ["minor","moderate","serious","critical"] | index($l) != null))) then
          ($levels | map(select(. == "serious" or . == "critical")) | length) as $b |
          "\($levels | length) \($b)"
        else
          error("Unknown severity")
        end
      else
        error("Incomplete scan")
      end
    '
  fi
  # Slurp only to check cardinality. An axe page array is one document.
  jq -ser 'if length == 1 then .[0] else error("Expected one report") end | '"$filter" < "$file" 2>/dev/null
}

run_python() {
  python3 - "$tool" "$file" <<'PY' 2>/dev/null
import json
import sys
import re

tool, path = sys.argv[1], sys.argv[2]
with open(path, "r", encoding="utf-8") as fh:
    report = json.load(fh)

if tool == "semgrep":
    if (
        not isinstance(report, dict)
        or not isinstance(report.get("results"), list)
        or not isinstance(report.get("errors"), list)
        or len(report["errors"]) != 0
        or not isinstance(report.get("paths"), dict)
        or not isinstance(report["paths"].get("scanned"), list)
        or len(report["paths"]["scanned"]) == 0
        or not all(isinstance(p, str) and p for p in report["paths"]["scanned"])
    ):
        raise ValueError("Incomplete scan")
    levels = [
        (f.get("extra") or {}).get("severity") if isinstance(f, dict) else None
        for f in report["results"]
    ]
    allowed = {"INFO", "WARNING", "ERROR", "LOW", "MEDIUM", "HIGH", "CRITICAL"}
    blocking = {"ERROR", "HIGH", "CRITICAL"}
else:
    pages = [report] if isinstance(report, dict) else report
    if not isinstance(pages, list) or len(pages) == 0:
        raise ValueError("Incomplete scan")
    for page in pages:
        if not isinstance(page, dict) or not isinstance(page.get("violations"), list):
            raise ValueError("Incomplete scan")
        url = page.get("url")
        if not isinstance(url, str):
            raise ValueError("Incomplete scan")
        if not re.fullmatch(r"(https?://[^/?#\s]+\S*|file://\S+)", url, re.I):
            raise ValueError("Incomplete scan")
    levels = [
        v.get("impact") if isinstance(v, dict) else None
        for page in pages
        for v in page["violations"]
    ]
    allowed = {"minor", "moderate", "serious", "critical"}
    blocking = {"serious", "critical"}

if any(level not in allowed for level in levels):
    raise ValueError("Unknown severity")

count = sum(1 for level in levels if level in blocking)
print(f"{len(levels)} {count}")
PY
}

parser="${QUALITY_GATE_JSON_PARSER:-}"
if [ -z "$parser" ]; then
  if command -v jq >/dev/null 2>&1; then
    parser="jq"
  elif command -v python3 >/dev/null 2>&1; then
    parser="python3"
  else
    echo "quality-gate: neither jq nor python3 is installed" >&2
    exit 2
  fi
fi

counts=""
case "$parser" in
  jq)      counts=$(run_jq) || counts="" ;;
  python3) counts=$(run_python) || counts="" ;;
  *)
    echo "quality-gate: unsupported parser: $parser" >&2
    exit 2
    ;;
esac

count_format='^[0-9]+ [0-9]+$'
if [[ ! $counts =~ $count_format ]]; then
  echo "quality-gate: unreadable, incomplete, or unsupported report; check the scanner output" >&2
  exit 2
fi

total=${counts%% *}
blocking=${counts#* }
echo "${tool}: ${total} findings, ${blocking} blocking"
if [[ $blocking != 0 ]]; then
  exit 1
fi
exit 0
