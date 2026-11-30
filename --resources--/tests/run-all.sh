#!/usr/bin/env bash
# run-all.sh — Master test entrypoint for the Skills workspace.
# Runs structural/link verification and script regression tests.
#
# Usage:
#   bash ./--resources--/tests/run-all.sh                    # Test all collections + scripts
#   bash ./--resources--/tests/run-all.sh WEB-LLM-SKILLS     # Test only WEB-LLM-SKILLS + its scripts
#   bash ./--resources--/tests/run-all.sh NATIVE-LLM-SKILLS  # Test only NATIVE-LLM-SKILLS
#   bash ./--resources--/tests/run-all.sh TOOLING-LLM-SKILLS # Test only TOOLING-LLM-SKILLS
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
target="${1:-all}"

echo "=================================================="
echo "Skills Workspace QA Suite (Target: $target)"
echo "=================================================="

# 1. Structural, Link & Governance Verification
bash "$here/verify-skills.sh" "$target"

# 2. Script Regression Tests (if auditing all or WEB-LLM-SKILLS)
if [[ "$target" == "all" || "$target" == "WEB-LLM-SKILLS" || "$target" == "." ]]; then
  echo ""
  bash "$here/test-scripts.sh" "$root/WEB-LLM-SKILLS/scripts"
fi

echo ""
echo "=================================================="
echo "ALL SPECIFIED TESTS PASSED SUCCESSFULLY"
echo "=================================================="
