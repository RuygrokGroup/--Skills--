#!/usr/bin/env bash
# Print only a verified executable on stdout. Diagnostics go to stderr.
set -euo pipefail
case "${1:-}" in
  --help|-h) echo "usage: resolve-obscura.sh"; exit 0 ;;
  ""|--check-copy) ;;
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

check_local_browser() {
  local dir=$1 origin=bundle
  [[ -d $dir && ! -L $dir && -f $dir/obscura && ! -L $dir/obscura && ! -L $dir/obscura-worker ]] || return 1
  if [[ -f $dir/standalone ]]; then origin=path; fi
  check_obscura "$dir/obscura" "$origin" >&2 || return 1
  printf '%s\n' "$dir/obscura"
}

if [[ ${1:-} == --check-copy ]]; then
  check_local_browser "${2:?missing local browser directory}"
  exit 0
fi

here=$(cd "$(dirname "$0")" && pwd -P)
bundle=${OBSCURA_BUNDLED_PATH:-}
if [[ -z $bundle && ${here%/*} == */WEB-LLM-SKILLS ]]; then
  bundle=${here%/*/*}/--resources--/core-tools/obscura/obscura
fi
found=$(type -P obscura || :)
if [[ -n $found ]]; then
  origin=path
  if [[ $found -ef $bundle ]]; then
    found=$bundle
    origin=bundle
  fi
  if check_obscura "$found" "$origin" >&2; then
    echo "Obscura ready on PATH." >&2
    printf '%s\n' "$found"
    exit 0
  fi
fi
if [[ -e $bundle && ! $found -ef $bundle ]] && check_obscura "$bundle" bundle >&2; then
  echo "Using bundled core-tools fallback." >&2
  printf '%s\n' "$bundle"
  exit 0
fi
if check_local_browser "${here%/*}/.web-llm-skills-local"; then
  echo "Using project-local Obscura." >&2
  exit 0
fi
if [[ -z $found ]]; then echo 'Warning: obscura not found on $PATH.' >&2; fi
echo "Warning: Obscura unavailable. Use a full browser or curl when appropriate." >&2
exit 1
