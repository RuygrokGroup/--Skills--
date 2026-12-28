#!/usr/bin/env bash
# verify-skills.sh — Universal structural, frontmatter, link, and budget integrity validator.
# Validates WEB-LLM-SKILLS, NATIVE-LLM-SKILLS, TOOLING-LLM-SKILLS, or any specific target directory.
# Web QA parses YAML with PyYAML or Ruby standard-library Psych.
#
# Usage:
#   bash ./--resources--/tests/verify-skills.sh              # Validates all skill collections at root
#   bash ./--resources--/tests/verify-skills.sh all          # Validates all skill collections at root
#   bash ./--resources--/tests/verify-skills.sh WEB-LLM-SKILLS       # Validates only WEB-LLM-SKILLS
#   bash ./--resources--/tests/verify-skills.sh NATIVE-LLM-SKILLS    # Validates only NATIVE-LLM-SKILLS
#   bash ./--resources--/tests/verify-skills.sh TOOLING-LLM-SKILLS   # Validates only TOOLING-LLM-SKILLS
#   bash ./--resources--/tests/verify-skills.sh /path/to/collection  # Validates custom target directory
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
target="${1:-all}"

python3 - "$root" "$target" <<'PY'
import glob
import json
import shutil
import subprocess
from pathlib import Path
import os
import re
import sys

skills_root = sys.argv[1]
target_arg = sys.argv[2]

# Determine which collections to audit
known_collections = ["WEB-LLM-SKILLS", "NATIVE-LLM-SKILLS", "TOOLING-LLM-SKILLS"]

if target_arg in ("all", "", "."):
    targets = [os.path.join(skills_root, c) for c in known_collections if os.path.isdir(os.path.join(skills_root, c))]
    if not targets:
        print(f"verify-skills: ERROR: No skill collections found under {skills_root}", file=sys.stderr)
        sys.exit(1)
else:
    # Target can be a named folder or a path
    if os.path.isabs(target_arg):
        cand = target_arg
    else:
        cand = os.path.join(skills_root, target_arg)
        if not os.path.isdir(cand):
            cand = os.path.abspath(target_arg)
    if not os.path.isdir(cand):
        print(f"verify-skills: ERROR: Target directory not found: {target_arg}", file=sys.stderr)
        sys.exit(1)
    targets = [cand]

def parse_web_headers(headers):
    """Use one safe parser per batch. Neither parser is needed at installation."""
    try:
        import yaml
    except ImportError:
        if not shutil.which("ruby"):
            raise SystemExit("Web QA needs Ruby with YAML or Python with PyYAML")
        program = """
          JSON.parse(STDIN.read).each do |name, header|
            document = begin
              YAML.safe_load(header)
            rescue Psych::Exception
              nil
            end
            puts JSON.generate([name, document])
          end
        """
        result = subprocess.run(["ruby", "-ryaml", "-rjson", "-e", program],
                                input=json.dumps(headers), text=True, capture_output=True, check=True)
        return dict(json.loads(line) for line in result.stdout.splitlines())
    parsed = {}
    for name, header in headers.items():
        try:
            parsed[name] = yaml.safe_load(header)
        except yaml.YAMLError:
            parsed[name] = None
    return parsed


total_errors = 0
total_skills = 0

for coll_path in targets:
    coll_name = os.path.basename(coll_path)
    skills_dir = os.path.join(coll_path, "skills")
    print(f"\n=== Validating Collection: {coll_name} ===")

    if not os.path.isdir(skills_dir):
        print(f"  [SKIP] No skills/ directory found under {coll_path}")
        continue

    skill_dirs = sorted(
        d for d in os.listdir(skills_dir)
        if os.path.isdir(os.path.join(skills_dir, d)) and not d.startswith(".")
    )

    if not skill_dirs:
        print(f"  [FAIL] No skill folders found under {skills_dir}", file=sys.stderr)
        total_errors += 1
        continue

    coll_errors = []
    proactive = []
    on_demand = []
    user_workflow = []

    if coll_name == "WEB-LLM-SKILLS":
        headers = {}
        for folder in skill_dirs:
            path = Path(skills_dir, folder, "SKILL.md")
            if path.is_file():
                match = re.match(r"^---\n(.*?)^---[ \t]*$", path.read_text(encoding="utf-8"), re.S | re.M)
                headers[folder] = match.group(1) if match else ""
        parsed = parse_web_headers(headers)

    for folder in skill_dirs:
        skill_path = os.path.join(skills_dir, folder)
        skill_md = os.path.join(skill_path, "SKILL.md")
        if not os.path.isfile(skill_md):
            coll_errors.append(f"Missing SKILL.md in skills/{folder}")
            continue

        with open(skill_md, "r", encoding="utf-8", newline="") as fh:
            text = fh.read()

        if "\r\n" in text:
            coll_errors.append(f"CRLF line endings in skills/{folder}/SKILL.md")

        parts = text.split("---", 2)
        if len(parts) < 3 or not text.startswith("---"):
            coll_errors.append(f"Missing YAML frontmatter in skills/{folder}/SKILL.md")
            continue

        fm = parts[1]
        m_name = re.search(r"^name:\s*(.+)$", fm, re.M)
        if not m_name or m_name.group(1).strip().strip("\"'") != folder:
            coll_errors.append(f"Frontmatter name mismatch in skills/{folder}/SKILL.md")
        if not re.match(r"^[a-z0-9]+(-[a-z0-9]+)*$", folder) or len(folder) > 64:
            coll_errors.append(f"Invalid skill folder name '{folder}' (must be <=64 lowercase alphanumeric chars joined by single hyphens)")

        # Invocation metadata checking (required on WEB-LLM-SKILLS, checked if present elsewhere)
        m_inv = re.search(r"^\s+invocation:\s*(.+)$", fm, re.M)
        inv = m_inv.group(1).strip().strip("\"'") if m_inv else ""
        has_disable = bool(re.search(r"^disable-model-invocation:\s*true\s*$", fm, re.M))

        if coll_name == "WEB-LLM-SKILLS":
            doc = parsed.get(folder)
            if not isinstance(doc, dict) or not isinstance(doc.get("metadata"), dict):
                coll_errors.append(f"{folder}: invalid YAML or missing metadata mapping")
                continue
            if doc.get("name") != folder or not isinstance(doc.get("description"), str):
                coll_errors.append(f"{folder}: invalid YAML name or description")
                continue
            # Safe loaders may silently take the last occurrence of a duplicate key.
            for key in ("name", "description", "metadata", "invocation"):
                if len(re.findall(rf"^[ \t]*{key}:", headers[folder], re.M)) != 1:
                    coll_errors.append(f"{folder}: missing or duplicate {key} field")
            inv = doc["metadata"].get("invocation")
            has_disable = has_disable or bool(doc.get("disable-model-invocation", False))

        if coll_name == "WEB-LLM-SKILLS" and has_disable:
            coll_errors.append(f"{folder}: WEB-LLM-SKILLS uses routerless invocation and must not set disable-model-invocation: true")

        if inv == "proactive-model":
            if has_disable:
                coll_errors.append(f"{folder}: proactive-model must not set disable-model-invocation: true")
            proactive.append(folder)
        elif inv == "on-demand":
            on_demand.append(folder)
        elif inv == "user-workflow":
            user_workflow.append(folder)
        elif coll_name == "WEB-LLM-SKILLS":
            coll_errors.append(f"{folder}: invalid or missing metadata.invocation '{inv}'")

        # Word & Line Budgets and root-file hygiene for WEB-LLM-SKILLS
        lines = len(text.splitlines())
        words = len(text.split())
        if coll_name == "WEB-LLM-SKILLS":
            # Web uses single-line descriptions so task cues stay visible in compact listings.
            description = doc["description"]
            if "\n" in description or not re.search(r"^description:[ \t]*[^\n]*Use ", fm, re.M):
                coll_errors.append(f"{folder}: use a single-line description")
            if not description.startswith(("Use when ", "Use before ", "Use after ")):
                coll_errors.append(f"{folder}: start the description with a task trigger")
            if len(description) > 350:
                print(f"  [WARN] {folder}: consider shortening the {len(description)} character description")
            if len(description) > 1024:
                coll_errors.append(f"{folder}: description exceeds 1024 characters")
            if folder == "eng-browser-e2e-testing" and "Obscura" not in description:
                coll_errors.append("Browser skill must advertise Obscura")
            if lines > 300:
                coll_errors.append(f"{folder}/SKILL.md exceeds 300 lines ({lines})")
            if words > 1650:
                coll_errors.append(f"{folder}/SKILL.md exceeds 1650 words ({words})")
            for entry in sorted(os.listdir(skill_path)):
                if entry.startswith("."):
                    continue
                full_entry = os.path.join(skill_path, entry)
                if os.path.isfile(full_entry) and entry != "SKILL.md":
                    coll_errors.append(f"Stray root file in skills/{folder}/{entry} (move docs to references/)")

    # Specific checks for WEB-LLM-SKILLS governance
    if coll_name == "WEB-LLM-SKILLS":
        if len(proactive) > 8:
            coll_errors.append(f"Too many proactive-model skills ({len(proactive)} > 8): {proactive}")

        for mirror in Path(skills_dir).glob("*/references/*.md"):
            contents = mirror.read_text(encoding="utf-8")
            if mirror.parent.parent.name not in ("ui-ui-visual-polish", "ui-conversion-landing-pages"):
                continue
            if mirror.name in ("anti-ai-tells-contract.md", "product-page-default.md"):
                source = Path(skills_dir, "ui-brand-website-craft", "references", mirror.name)
                body = re.sub(r"^<!-- Mirror of [^\n]+ -->\n\n", "", contents)
                if not source.is_file() or body != source.read_text(encoding="utf-8"):
                    coll_errors.append(f"Shared UI reference differs from source: {mirror}")

        for file in Path(coll_path, "scripts").rglob("*"):
            if file.suffix in (".sh", ".bash") and subprocess.run(["bash", "-n", file]).returncode:
                coll_errors.append(f"Invalid Bash syntax: {file}")

        for filename, directory in [("AGENTS.md", ".agents"), ("CLAUDE.md", ".claude")]:
            path = os.path.join(coll_path, "templates", filename)
            if not os.path.isfile(path):
                coll_errors.append(f"Missing {filename} template")
                continue
            with open(path, encoding="utf-8") as fh:
                guidance = fh.read()
            if len(guidance.split()) > 150 or f"{directory}/skills/" not in guidance:
                coll_errors.append(f"{filename}: check word count and skills path")
            for skill in proactive + ["eng-browser-e2e-testing"]:
                if f"`{skill}`" not in guidance or skill not in skill_dirs:
                    coll_errors.append(f"{filename}: missing or unknown skill {skill}")
            if "Obscura first" not in guidance:
                coll_errors.append(f"{filename}: missing Obscura preference")

        count = len(skill_dirs)
        readme_path = os.path.join(coll_path, "README.md")
        if os.path.isfile(readme_path):
            with open(readme_path, "r", encoding="utf-8") as fh:
                readme_text = fh.read()
            for pat in [rf"all {count} skills", rf"{count} skills, 1-level", rf"{count} Canonical Skills"]:
                if not re.search(pat, readme_text):
                    coll_errors.append(f"README.md missing expected count pattern '{pat}'")
            for folder in skill_dirs:
                if f"({os.path.join('skills', folder, 'SKILL.md')})" not in readme_text:
                    coll_errors.append(f"README.md missing directory link for {folder}")

        # ASCII-safety & LaTeX math check across WEB-LLM-SKILLS text files
        # (Arabic/RTL script examples in ui-ui-visual-polish/references/{rtl,signs}.md are allowed)
        rtl_allow = {
            "skills/ui-ui-visual-polish/references/rtl.md",
            "skills/ui-ui-visual-polish/references/signs.md",
        }
        for root_dir, dirs, files in os.walk(coll_path):
            dirs[:] = [d for d in dirs if not d.startswith(".")]
            for fn in sorted(files):
                if fn.startswith("."):
                    continue
                if not fn.endswith((".md", ".sh", ".bash", ".json")):
                    continue
                fp = os.path.join(root_dir, fn)
                rel_fp = os.path.relpath(fp, coll_path).replace(os.sep, "/")
                with open(fp, "r", encoding="utf-8") as tfh:
                    file_text = tfh.read()
                bad_chars = []
                for ch in file_text:
                    cp = ord(ch)
                    if cp > 127:
                        if rel_fp in rtl_allow and ((0x0600 <= cp <= 0x06FF) or cp in (0x00AB, 0x00BB)):
                            continue
                        bad_chars.append(ch)
                        break
                if bad_chars:
                    coll_errors.append(f"Disallowed non-ASCII character {repr(bad_chars[0])} detected in {rel_fp}")
                if re.search(r"\$(?:\\to|\\ge|\\le|\\approx|\\times|>30\\%)\$", file_text):
                    coll_errors.append(f"LaTeX math marker detected in {rel_fp}")

    # Verify all relative markdown links and forbid cross-skill ../ escapes
    md_files = sorted(glob.glob(os.path.join(coll_path, "**", "*.md"), recursive=True))
    for md in md_files:
        with open(md, "r", encoding="utf-8") as fh:
            content = fh.read()
        stripped = re.sub(r"```.*?```", "", content, flags=re.S)
        rel_md = os.path.relpath(md, coll_path)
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
                # If target is literal placeholder like [target](target) in 3P docs, flag as warning or skip
                if target == "target" and "skill-creator" in md:
                    continue
                coll_errors.append(f"Broken link in {rel_md}: {target}")
            elif skill_root is not None:
                if os.path.commonpath([skill_root, resolved]) != skill_root:
                    coll_errors.append(f"Cross-skill relative escape in {rel_md}: {target}")

    if coll_errors:
        print(f"  [FAIL] {coll_name}: {len(coll_errors)} issue(s) detected:", file=sys.stderr)
        for err in coll_errors:
            print(f"    - {err}", file=sys.stderr)
        total_errors += len(coll_errors)
    else:
        msg = f"  [PASS] {coll_name}: {len(skill_dirs)} skill(s) verified clean"
        if coll_name == "WEB-LLM-SKILLS":
            msg += f" ({len(proactive)} proactive, {len(on_demand)} on-demand, {len(user_workflow)} user-workflow; 0 broken links)"
        print(msg)

    total_skills += len(skill_dirs)

print(f"\n==========================================")
if total_errors > 0:
    print(f"VERIFICATION FAILED: {total_errors} total issue(s) across audited collections.", file=sys.stderr)
    sys.exit(1)
else:
    print(f"VERIFICATION SUCCESS: All audited collections ({total_skills} total skills) passed 100% clean.")
    sys.exit(0)
PY
