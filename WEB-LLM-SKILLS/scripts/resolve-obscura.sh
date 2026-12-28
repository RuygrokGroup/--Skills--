#!/usr/bin/env bash
# Print only a verified executable on stdout. Diagnostics go to stderr.
set -euo pipefail
case "${1:-}" in
  --help|-h) echo "usage: resolve-obscura.sh"; exit 0 ;;
  "") ;;
  *) exit 2 ;;
esac

# Bound even a hung --version on macOS installations without GNU timeout.
obscura_probe() {
  local pid attempt
  "$@" </dev/null 2>/dev/null &
  pid=$!
  for ((attempt=0; attempt<100; attempt++)); do
    if ! kill -0 "$pid" 2>/dev/null; then wait "$pid"; return; fi
    sleep 0.05
  done
  kill -KILL "$pid" 2>/dev/null || :
  wait "$pid" 2>/dev/null || :
  return 1
}

check_obscura() {
  local exe=$1 origin=$2 version result worker
  if [[ ! -f $exe || ! -x $exe ]]; then
    echo "Warning: Obscura is not executable at $exe"
    return 1
  fi
  if ! version=$(obscura_probe "$exe" --version) || [[ $version != 'obscura '[0-9]* ]]; then
    echo "Warning: Obscura version check failed at $exe"
    return 1
  fi
  worker="$(dirname "$exe")/obscura-worker"
  if [[ -f $worker && -x $worker ]]; then
    echo "Obscura worker executable: $worker"
  elif [[ $origin == bundle ]]; then
    echo "Warning: missing or non-executable bundled obscura-worker at $worker"
    return 1
  else
    echo "Warning: no adjacent obscura-worker at $worker. Checking CLI rendering only."
  fi
  if ! result=$(obscura_probe "$exe" fetch 'data:text/html,%3Cp%3Eobscura-ready%3C/p%3E' --dump text --quiet --timeout 3 --wait 0) || [[ $result != obscura-ready ]]; then
    echo "Warning: Obscura smoke test failed at $exe"
    return 1
  fi
  echo "$version at $exe - offline DOM smoke test passed."
}

here=$(cd "$(dirname "$0")" && pwd -P)
hint=${here%/*}/.web-llm-skills.obscura
bundle=${OBSCURA_BUNDLED_PATH:-}
fallback_kind=bundle
if [[ -z $bundle && -f $hint && ! -L $hint ]]; then
  # Read the verified location as data, never as shell instructions.
  if { IFS= read -r kind && IFS= read -r saved; } < "$hint" &&
     [[ ( $kind == path || $kind == bundle ) && $saved == /*/obscura ]]; then
    bundle=$saved
    fallback_kind=$kind
  fi
fi
if [[ -z $bundle && ${here%/*} == */WEB-LLM-SKILLS ]]; then
  bundle=${here%/*/*}/--resources--/core-tools/obscura/obscura
fi
found=$(type -P obscura || :)
if [[ -n $found ]]; then
  origin=path
  if [[ $found -ef $bundle ]]; then
    found=$bundle
    origin=$fallback_kind
  fi
  if check_obscura "$found" "$origin" >&2; then
    echo "Obscura ready on PATH." >&2
    printf '%s\n' "$found"
    exit 0
  fi
else
  echo 'Warning: obscura not found on $PATH.' >&2
fi
if [[ -e $bundle && ! $found -ef $bundle ]] && check_obscura "$bundle" "$fallback_kind" >&2; then
  if [[ $fallback_kind == bundle ]]; then
    echo "Using bundled core-tools fallback." >&2
  else
    echo "Using saved Obscura CLI path." >&2
  fi
  printf '%s\n' "$bundle"
  exit 0
fi
echo "Warning: Obscura unavailable. Use a full browser or curl when appropriate." >&2
exit 1
