#!/usr/bin/env bash
# link-to-project.sh -- Link WEB-LLM-SKILLS dynamically into any target project under .agents/.
# Creates live symbolic links so edits in WEB-LLM-SKILLS propagate across projects with zero drift.
#
# Usage:
#   bash scripts/link-to-project.sh <target-project-dir>
#   bash scripts/link-to-project.sh --unlink <target-project-dir>
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
usage: link-to-project.sh [OPTIONS] <target-project-dir>

Options:
  --unlink    Remove the .agents/skills and .agents/scripts symlinks cleanly
  -h, --help  Show this help message
EOF
}

unlink_mode=0
target_dir=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --unlink) unlink_mode=1; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "link-to-project: unknown option: $1" >&2; usage; exit 2 ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "link-to-project: unexpected extra argument: $1" >&2
        usage
        exit 2
      fi
      target_dir="$1"
      shift
      ;;
  esac
done

if [[ -z "$target_dir" ]]; then
  echo "link-to-project: missing <target-project-dir>" >&2
  usage
  exit 2
fi

if [[ ! -d "$target_dir" ]]; then
  echo "link-to-project: target directory does not exist: $target_dir" >&2
  exit 1
fi

here=$(cd "$(dirname "$0")" && pwd)
repo_root=$(cd "$here/.." && pwd)
skills_src="$repo_root/skills"
scripts_src="$repo_root/scripts"

if [[ ! -d "$skills_src" ]]; then
  echo "link-to-project: source skills/ directory not found at $skills_src" >&2
  exit 1
fi

target_abs=$(cd "$target_dir" && pwd)
agents_dir="$target_abs/.agents"
skills_link="$agents_dir/skills"
scripts_link="$agents_dir/scripts"

if [[ "$unlink_mode" -eq 1 ]]; then
  if [[ -L "$skills_link" ]]; then
    rm "$skills_link"
    echo "link-to-project: removed symlink $skills_link"
  elif [[ -e "$skills_link" ]]; then
    echo "link-to-project: refusing to remove non-symlink $skills_link" >&2
    exit 1
  else
    echo "link-to-project: no symlink found at $skills_link"
  fi

  if [[ -L "$scripts_link" ]]; then
    rm "$scripts_link"
    echo "link-to-project: removed symlink $scripts_link"
  elif [[ -e "$scripts_link" ]]; then
    echo "link-to-project: refusing to remove non-symlink $scripts_link" >&2
    exit 1
  fi

  # Remove .agents/ only if completely empty
  if [[ -d "$agents_dir" ]] && [[ -z "$(ls -A "$agents_dir")" ]]; then
    rmdir "$agents_dir"
  fi
  exit 0
fi

mkdir -p "$agents_dir"

if [[ -L "$skills_link" ]]; then
  rm "$skills_link"
elif [[ -e "$skills_link" ]]; then
  echo "link-to-project: error: $skills_link exists and is not a symlink; refusing to overwrite." >&2
  exit 1
fi

ln -s "$skills_src" "$skills_link"
echo "link-to-project: linked $skills_link -> $skills_src"

if [[ ! -d "$scripts_src" ]]; then
  echo "link-to-project: warning: source scripts/ directory not found at $scripts_src" >&2
else
  if [[ -L "$scripts_link" ]]; then
    rm "$scripts_link"
  elif [[ -e "$scripts_link" ]]; then
    echo "link-to-project: error: $scripts_link exists and is not a symlink; refusing to overwrite." >&2
    exit 1
  fi
  ln -s "$scripts_src" "$scripts_link"
  echo "link-to-project: linked $scripts_link -> $scripts_src"
fi

# Prefer $PATH; fall back to the workspace-bundled binary under --resources--/core-tools/obscura.
bundled_obscura="$(cd "$repo_root/.." && pwd)/--resources--/core-tools/obscura/obscura"
if obscura_path=$(command -v obscura 2>/dev/null); then
  echo "link-to-project: obscura detected at $obscura_path (Tier-1 headless browser ready)."
elif [[ -x "$bundled_obscura" ]]; then
  echo "link-to-project: obscura detected at $bundled_obscura (bundled core-tools fallback; Tier-1 ready)."
  echo "link-to-project: tip: keep that directory on \$PATH (e.g. ~/.zshrc) so shells and agents resolve 'obscura' without an absolute path."
else
  echo "link-to-project: note: optional Tier-1 browser 'obscura' not found on \$PATH or in --resources--/core-tools/obscura (skills fall back to Playwright/curl)."
  echo "link-to-project: install via prebuilt release (https://github.com/h4ckf0r0day/obscura/releases) or: cargo install --git https://github.com/h4ckf0r0day/obscura.git -p obscura-cli --bins"
fi
