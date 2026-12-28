"""Regression cases for false passes, false positives and planning errors."""
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

SCRIPTS = Path(sys.argv.pop(1)).resolve()


class GuardTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory(prefix="web guards ")
        self.addCleanup(tmp.cleanup)
        self.repo = Path(tmp.name)

    def invoke(self, *args, expected=0, **env):
        result = subprocess.run(args, cwd=self.repo, env=dict(os.environ, **env),
                                text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                timeout=5)
        self.assertEqual(result.returncode, expected, (args, result.stdout[:500]))
        return result.stdout

    def git_setup(self):
        self.invoke("git", "init", "-b", "main")
        self.invoke("git", "-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid",
                    "commit", "--allow-empty", "-m", "fixture")

    def test_report_parity(self):
        axe = {"url": "https://example.org", "violations": []}
        semgrep = {"results": [], "errors": [], "paths": {"scanned": ["main.js"]}}
        for kind, clean, bad in [
            ("axe", axe, dict(axe, violations=[{"impact": "critical"}])),
            ("semgrep", semgrep, dict(semgrep, results=[{"extra": {"severity": "ERROR"}}])),
        ]:
            for report, expected in [
                (json.dumps(clean), 0), (json.dumps(bad), 1),
                (json.dumps(clean) + "\n" + json.dumps(bad), 2),
                (json.dumps(bad) + json.dumps(clean), 2),
                ("", 2), ("{", 2), ("[]", 2), ("null", 2),
                (json.dumps(dict(clean, url="http://bad host", paths={"scanned": [None]})), 2),
            ]:
                (self.repo / "report").write_text(report)
                for parser in ("python3", "jq"):
                    if shutil.which(parser):
                        with self.subTest(kind=kind, parser=parser, report=report):
                            self.invoke("bash", SCRIPTS/"quality-gate.sh", kind, "report",
                                        QUALITY_GATE_JSON_PARSER=parser, expected=expected)

    def test_runner_errors(self):
        (self.repo / "test.sh").write_text("echo runner-diagnostic; exit 3")
        for mode in ([], ["--linear"]):
            for runner in ("bash", "nonexistent-fixture-runner"):
                with self.subTest(mode=mode, runner=runner):
                    output = self.invoke("bash", SCRIPTS/"find-test-polluter.sh", *mode,
                                         "--runner", runner, ".state", "*.sh", expected=2)
                    self.assertNotIn("[PASS]", output)
                    self.assertIn("runner", output.lower())
                    if runner == "bash":
                        self.assertIn("runner-diagnostic", output)
        self.invoke("bash", SCRIPTS/"find-test-polluter.sh", ".state", "*.missing", expected=2)

    def test_production_and_test_methods(self):
        self.git_setup()
        (self.repo / "service.ts").write_text("rows.skip(10); query.only('name');")
        guard = ["bash", SCRIPTS/"floor-guard.sh"]
        self.invoke(*guard)
        for name, text in [("a.test.ts", "it.only('x', f)"), ("a.spec.ts", "test.skip('x', f)"),
                           ("test_x.py", "@pytest.mark.skip"), ("service.ts", "// @ts-ignore"),
                           ("other.js", "describe.skip('x', f)")]:
            (self.repo / name).write_text(text)
            self.invoke(*guard, expected=1)
            (self.repo / name).unlink()

    def test_redacted_scan(self):
        scan = ["bash", SCRIPTS/"scan-source.sh"]
        (self.repo / "app.ts").write_text("export const n = 42;")
        self.invoke(*scan)
        (self.repo / "app.ts").write_text("api_key = 'sensitive-fixture'; console.log('private');")
        result = self.invoke(*scan, expected=1)
        self.assertIn("app.ts", result)
        self.assertNotIn("sensitive-fixture", result)
        self.assertNotIn("private", result)
        fake = self.repo / "grep"
        fake.write_text("#!/bin/sh\necho private >&2\nexit 2\n")
        fake.chmod(0o755)
        result = self.invoke(*scan, expected=2, PATH=str(self.repo)+":"+os.environ["PATH"])
        self.assertNotIn("private", result)

    def test_relative_plan_commands(self):
        self.git_setup()
        (self.repo / "tools").symlink_to(SCRIPTS)
        (self.repo / "nested").mkdir()
        (self.repo / "nested/check.md").write_text("## Task 1: Begin\nRun checks.\n")
        self.invoke("bash", "tools/task-start.sh", "-C", "nested", "check.md", "1")
        self.invoke("bash", "tools/task-done.sh", "-C", "nested", "check.md", "1", "HEAD", "--", "true")
        self.assertIn("Task 1: complete", (self.repo/".agent-plans/check/progress.md").read_text())

    def test_validator_detects_invalid_yaml_and_mirror_drift(self):
        validate = ["bash", Path(__file__).resolve().with_name("verify-skills.sh")]
        clone = self.repo / "WEB-LLM-SKILLS"
        shutil.copytree(SCRIPTS.parent, clone)
        self.invoke(*validate, clone)
        skill = clone / "skills/plan-execution/SKILL.md"
        original = skill.read_text()
        for broken in (original.replace("metadata:", "metadata: ["),
                       original.replace("metadata:", "wrong-key:"),
                       original.replace("metadata:", "metadata:\n  invocation: proactive-model")):
            skill.write_text(broken)
            with self.subTest(header=broken[:240]):
                self.invoke(*validate, clone, expected=1)
        skill.write_text(original)
        mirror = clone / "skills/ui-ui-visual-polish/references/product-page-default.md"
        mirror.write_text(mirror.read_text() + "\nDrift.\n")
        self.invoke(*validate, clone, expected=1)

    def test_workspace_collision_limit(self):
        self.git_setup()
        plan = self.repo / "docs/check.md"
        plan.parent.mkdir()
        plan.touch()
        for i in range(100):
            slug = ["check", "check-docs"][i] if i < 2 else f"check-docs-{i}"
            directory = self.repo / ".agent-plans" / slug
            directory.mkdir(parents=True)
            (directory / "plan-path").write_text("different plan")
        self.invoke("bash", SCRIPTS/"plan-workspace.sh", plan, expected=2)

    def test_workspace_error_is_bounded(self):
        self.git_setup()
        (self.repo / "check.md").touch()
        (self.repo / ".agent-plans").write_text("not a directory")
        self.invoke("bash", SCRIPTS/"plan-workspace.sh", "check.md", expected=2)


if __name__ == "__main__":
    unittest.main(verbosity=2)
