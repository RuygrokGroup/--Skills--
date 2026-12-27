#!/usr/bin/env bash
# link-claude.sh -- Link WEB-LLM-SKILLS dynamically into any target project under .claude/.
# Creates live symbolic links so edits in WEB-LLM-SKILLS propagate across projects with zero drift.
#
# Usage:
#   bash scripts/link-claude.sh [target-project-dir]
#   bash scripts/link-claude.sh --unlink [target-project-dir]
#   (defaults to the current working directory when omitted)
set -euo pipefail

usage() {
  cat >&2 <<'EOF'
usage: link-claude.sh [OPTIONS] [target-project-dir]

Arguments:
  target-project-dir  Target project directory (defaults to current directory '.')

Options:
  --unlink    Remove the .claude/skills and .claude/scripts symlinks cleanly
  -h, --help  Show this help message
EOF
}

unlink_mode=0
target_dir=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --unlink) unlink_mode=1; shift ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "link-claude: unknown option: $1" >&2; usage; exit 2 ;;
    *)
      if [[ -n "$target_dir" ]]; then
        echo "link-claude: unexpected extra argument: $1" >&2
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
  echo "link-claude: target directory does not exist: $target_dir" >&2
  exit 1
fi

here=$(cd "$(dirname "$0")" && pwd -P)
repo_root=$(cd "$here/.." && pwd -P)
skills_src="$repo_root/skills"
scripts_src="$repo_root/scripts"

target_abs=$(cd "$target_dir" && pwd -P)
if [[ "$target_abs" == "$repo_root" || "$target_abs" == "$repo_root/"* ]]; then
  echo "link-claude: refusing to link inside WEB-LLM-SKILLS repository: $target_abs" >&2
  exit 1
fi

if [[ ! -d "$skills_src" ]]; then
  echo "link-claude: source skills/ directory not found at $skills_src" >&2
  exit 1
fi

claude_dir="$target_abs/.claude"
skills_link="$claude_dir/skills"
scripts_link="$claude_dir/scripts"

if [[ "$unlink_mode" -eq 1 ]]; then
  if [[ -L "$skills_link" ]]; then
    rm "$skills_link"
    echo "link-claude: removed symlink $skills_link"
  elif [[ -e "$skills_link" ]]; then
    echo "link-claude: refusing to remove non-symlink $skills_link" >&2
    exit 1
  else
    echo "link-claude: no symlink found at $skills_link"
  fi

  if [[ -L "$scripts_link" ]]; then
    rm "$scripts_link"
    echo "link-claude: removed symlink $scripts_link"
  elif [[ -e "$scripts_link" ]]; then
    echo "link-claude: refusing to remove non-symlink $scripts_link" >&2
    exit 1
  fi

  # Remove .claude/ only if completely empty
  if [[ -d "$claude_dir" ]] && [[ -z "$(ls -A "$claude_dir")" ]]; then
    rmdir "$claude_dir"
  fi
  exit 0
fi

mkdir -p "$claude_dir"

if [[ -L "$skills_link" ]]; then
  rm "$skills_link"
elif [[ -e "$skills_link" ]]; then
  echo "link-claude: error: $skills_link exists and is not a symlink; refusing to overwrite." >&2
  exit 1
fi

ln -s "$skills_src" "$skills_link"
echo "link-claude: linked $skills_link -> $skills_src"

if [[ ! -d "$scripts_src" ]]; then
  echo "link-claude: warning: source scripts/ directory not found at $scripts_src" >&2
else
  if [[ -L "$scripts_link" ]]; then
    rm "$scripts_link"
  elif [[ -e "$scripts_link" ]]; then
    echo "link-claude: error: $scripts_link exists and is not a symlink; refusing to overwrite." >&2
    exit 1
  fi
  ln -s "$scripts_src" "$scripts_link"
  echo "link-claude: linked $scripts_link -> $scripts_src"
fi

# Prefer $PATH; fall back to the workspace-bundled binary under --resources--/core-tools/obscura.
bundled_obscura="${OBSCURA_BUNDLED_PATH:-$(cd "$repo_root/.." && pwd -P)/--resources--/core-tools/obscura/obscura}"
if obscura_path=$(command -v obscura 2>/dev/null); then
  echo "link-claude: obscura detected at $obscura_path (Tier-1 headless browser ready)."
elif [[ -x "$bundled_obscura" ]]; then
  echo "link-claude: obscura detected at $bundled_obscura (bundled core-tools fallback; Tier-1 ready)."
  echo "link-claude: tip: keep that directory on \$PATH (e.g. ~/.zshrc) so shells and agents resolve 'obscura' without an absolute path."
else
  echo "link-claude: note: optional Tier-1 browser 'obscura' not found on \$PATH or in --resources--/core-tools/obscura (skills fall back to Playwright/curl)."
  echo "link-claude: install via prebuilt release (https://github.com/h4ckf0r0day/obscura/releases) or: cargo install --git https://github.com/h4ckf0r0day/obscura.git -p obscura-cli --bins"
fi
