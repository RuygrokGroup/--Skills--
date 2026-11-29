#!/usr/bin/env bash
# verify-skills.sh — structural, frontmatter, link, count, and size-budget integrity check for WEB-LLM-SKILLS.
# Zero external dependencies (pure Bash + python3 stdlib).
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)

python3 - "$root" <<'PY'
import glob
import os
import re
import sys

root = sys.argv[1]
skills_dir = os.path.join(root, "skills")
errors = []

skill_dirs = sorted(
    d for d in os.listdir(skills_dir)
    if os.path.isdir(os.path.join(skills_dir, d)) and not d.startswith(".")
)

if not skill_dirs:
    errors.append("No skill directories found under skills/")

proactive = []
router_on_demand = []
user_workflow = []

for folder in skill_dirs:
    skill_md = os.path.join(skills_dir, folder, "SKILL.md")
    if not os.path.isfile(skill_md):
        errors.append(f"Missing SKILL.md in skills/{folder}")
        continue

    with open(skill_md, "r", encoding="utf-8") as fh:
        text = fh.read()

    if "\r\n" in text:
        errors.append(f"CRLF line endings in skills/{folder}/SKILL.md")

    parts = text.split("---", 2)
    if len(parts) < 3 or not text.startswith("---"):
        errors.append(f"Missing YAML frontmatter in skills/{folder}/SKILL.md")
        continue

    fm = parts[1]
    m_name = re.search(r"^name:\s*(.+)$", fm, re.M)
    if not m_name or m_name.group(1).strip().strip("\"'") != folder:
        errors.append(f"Frontmatter name mismatch in skills/{folder}/SKILL.md")

    m_inv = re.search(r"^\s+invocation:\s*(.+)$", fm, re.M)
    inv = m_inv.group(1).strip().strip("\"'") if m_inv else ""
    has_disable = bool(re.search(r"^disable-model-invocation:\s*true\s*$", fm, re.M))

    if inv == "proactive-model":
        if has_disable:
            errors.append(f"{folder}: proactive-model must not set disable-model-invocation: true")
        proactive.append(folder)
    elif inv == "router-on-demand":
        if not has_disable:
            errors.append(f"{folder}: router-on-demand must set disable-model-invocation: true")
        router_on_demand.append(folder)
    elif inv == "user-workflow":
        if not has_disable:
            errors.append(f"{folder}: user-workflow must set disable-model-invocation: true")
        user_workflow.append(folder)
    else:
        errors.append(f"{folder}: invalid or missing metadata.invocation '{inv}'")

    lines = len(text.splitlines())
    words = len(text.split())
    if lines > 300:
        errors.append(f"{folder}/SKILL.md exceeds 300 lines ({lines})")
    if words > 1800:
        errors.append(f"{folder}/SKILL.md exceeds 1800 words ({words})")

if len(proactive) > 8:
    errors.append(f"Too many proactive-model skills ({len(proactive)} > 8): {proactive}")

# Verify count parity across README.md and 01-gov--skill-router/SKILL.md
count = len(skill_dirs)
readme_path = os.path.join(root, "README.md")
with open(readme_path, "r", encoding="utf-8") as fh:
    readme_text = fh.read()

for pat in [rf"all {count} skills", rf"{count} skills, 1-level", rf"{count} Canonical Skills"]:
    if not re.search(pat, readme_text):
        errors.append(f"README.md missing expected count pattern '{pat}'")

for folder in skill_dirs:
    if f"({os.path.join('skills', folder, 'SKILL.md')})" not in readme_text:
        errors.append(f"README.md missing directory link for {folder}")

router_path = os.path.join(skills_dir, "01-gov--skill-router", "SKILL.md")
with open(router_path, "r", encoding="utf-8") as fh:
    router_text = fh.read()

if f"**{count}**" not in router_text or f"({count} Canonical Skills)" not in router_text:
    errors.append(f"01-gov--skill-router/SKILL.md count does not match {count}")

for folder in skill_dirs:
    if folder not in router_text:
        errors.append(f"01-gov--skill-router/SKILL.md does not list {folder}")

# Verify all relative markdown links and forbid cross-skill ../ escapes
md_files = [readme_path] + sorted(glob.glob(os.path.join(skills_dir, "**", "*.md"), recursive=True))
for md in md_files:
    with open(md, "r", encoding="utf-8") as fh:
        content = fh.read()
    # Strip fenced code blocks before scanning links
    stripped = re.sub(r"```.*?```", "", content, flags=re.S)
    rel_md = os.path.relpath(md, root)
    skill_root = None
    if rel_md.startswith("skills" + os.sep):
        parts_path = rel_md.split(os.sep)
        if len(parts_path) >= 2:
            skill_root = os.path.join(skills_dir, parts_path[1])

    for m in re.finditer(r"(?<!!)\[[^\]]+\]\(([^)#\s]+)(?:#[^)\s]+)?\)", stripped):
        target = m.group(1)
        if re.match(r"^[a-zA-Z]+://", target) or target.startswith("mailto:"):
            continue
        resolved = os.path.normpath(os.path.join(os.path.dirname(md), target))
        if not os.path.exists(resolved):
            errors.append(f"Broken link in {rel_md}: {target}")
        elif skill_root is not None:
            if os.path.commonpath([skill_root, resolved]) != skill_root:
                errors.append(f"Cross-skill relative escape in {rel_md}: {target}")

if errors:
    print(f"verify-skills: FAILED ({len(errors)} issue(s)):", file=sys.stderr)
    for err in errors:
        print(f"  - {err}", file=sys.stderr)
    sys.exit(1)

print(
    f"verify-skills: PASS ({count} skills: {len(proactive)} proactive, "
    f"{len(router_on_demand)} router-on-demand, {len(user_workflow)} user-workflow; 0 broken links)"
)
PY
