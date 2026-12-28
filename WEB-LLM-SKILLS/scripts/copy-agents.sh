#!/usr/bin/env bash
# copy-agents.sh -- Copy WEB-LLM-SKILLS directly into any target project under .agents/.
# Creates standalone local copies (no symlinks) for Antigravity and Codex, skipping .DS_Store.
# Refresh and remove only files recorded by this installer.
#
# Usage:
#   bash scripts/copy-agents.sh [target-project-dir]
#   bash scripts/copy-agents.sh --uninstall [target-project-dir]
#   (defaults to the current working directory when omitted)
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
usage: copy-agents.sh [OPTIONS] [target-project-dir]

Installs project-root AGENTS.md guidance and checks Obscura (optional).

Arguments:
  target-project-dir  Target project directory (defaults to current directory '.')

Options:
  --adopt-legacy  Replace matching files from a pre-manifest Web installation
  --uninstall  Remove managed copies and the managed AGENTS.md section
  -h, --help   Show this help message
EOF
}

adopt=0
uninstall_mode=0
target_dir=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --adopt-legacy) adopt=1; shift ;;
    --uninstall) uninstall_mode=1; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "copy-agents: unknown option: $1" >&2; usage; exit 2 ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "copy-agents: unexpected extra argument: $1" >&2
        usage
        exit 2
      fi
      target_dir="$1"
      shift
      ;;
  esac
done

if [[ -z "$target_dir" ]]; then
  target_dir="."
fi

if [[ ! -d "$target_dir" ]]; then
  echo "copy-agents: target directory does not exist: $target_dir" >&2
  exit 1
fi

here=$(cd "$(dirname "$0")" && pwd -P)
repo_root=$(cd "$here/.." && pwd -P)
target_abs=$(cd "$target_dir" && pwd -P)
source "$here/lib/install.bash"
install_collection copy .agents AGENTS.md "$uninstall_mode"
