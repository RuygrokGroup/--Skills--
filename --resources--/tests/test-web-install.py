"""Exercise both Web installers in disposable projects, including mixed installs."""
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

SCRIPTS = Path(sys.argv.pop(1)).resolve()
INSTALLERS = (
    ("copy-agents.sh", "--uninstall", ".agents", "AGENTS.md"),
    ("link-claude.sh", "--unlink", ".claude", "CLAUDE.md"),
)
BEGIN = b"<!-- WEB-LLM-SKILLS:begin -->"
END = b"<!-- WEB-LLM-SKILLS:end -->"


class InstallTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory(prefix="web skills ")
        self.addCleanup(temp.cleanup)
        self.base = Path(temp.name)
        self.project = self.base / "my project"
        self.project.mkdir()
        self.cli = self.base / "bin" / "obscura"
        self.bundle = self.base / "fallback" / "obscura"
        self.env = dict(os.environ, PATH=f"{self.cli.parent}:/usr/bin:/bin",
                        OBSCURA_BUNDLED_PATH=str(self.bundle))

    def install(self, spec, remove=False, success=True):
        script, flag, _, _ = spec
        command = ["bash", str(SCRIPTS / script)] + ([flag] if remove else [])
        proc = subprocess.run(command, cwd=self.project, env=self.env, text=True,
                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=15)
        self.assertEqual(proc.returncode == 0, success, proc.stdout)
        return proc.stdout

    def test_coexistence_and_cleanup(self):
        for spec in INSTALLERS:
            _, _, folder, filename = spec
            self.install(spec)
            root = self.project / filename
            content = root.read_bytes()
            self.assertIn(BEGIN, content)
            self.assertIn(END, content)
            self.assertIn(f"{folder}/skills/".encode(), content)
            self.assertIn((SCRIPTS.parent / "templates" / filename).read_bytes(), content)
            self.assertFalse((self.project / folder / filename).exists())
            self.assertFalse((self.project / "GEMINI.md").exists())
            self.install(spec)
            self.assertEqual(content, root.read_bytes())
        self.install(INSTALLERS[0], remove=True)
        self.assertFalse((self.project / "AGENTS.md").exists())
        self.assertEqual(content, root.read_bytes())
        self.install(INSTALLERS[1], remove=True)
        self.assertEqual(list(self.project.iterdir()), [])

    def test_only_the_selected_guide_changes(self):
        for spec, other in (INSTALLERS, INSTALLERS[::-1]):
            untouched = self.project / other[-1]
            untouched.write_bytes(b"Other tool's instructions")
            self.install(spec)
            self.assertEqual(untouched.read_bytes(), b"Other tool's instructions")
            self.install(spec, remove=True)
            self.assertEqual(untouched.read_bytes(), b"Other tool's instructions")
            untouched.unlink()

    def test_uninstall_checks_both_destinations_before_removal(self):
        for spec in INSTALLERS:
            self.install(spec)
            directory = self.project / spec[2]
            scripts = directory / "scripts"
            saved = directory / "saved"
            scripts.rename(saved)
            scripts.write_text("unrelated")
            self.install(spec, remove=True, success=False)
            self.assertTrue((directory / "skills").is_dir())
            self.assertTrue((self.project / spec[-1]).is_file())
            scripts.unlink()
            saved.rename(scripts)
            self.install(spec, remove=True)

    def test_existing_instructions_round_trip(self):
        for spec in INSTALLERS:
            root = self.project / spec[-1]
            for initial in (b"local rules", b"# Project\r\n\r\n", "Keep this: caf\u00e9\n\n".encode()):
                root.write_bytes(initial)
                root.chmod(0o640)
                self.install(spec)
                first = root.read_bytes()
                self.assertTrue(first.startswith(initial))
                self.assertEqual(root.stat().st_mode & 0o777, 0o640)
                self.assertEqual(first.count(END), 1)
                self.install(spec)
                self.assertEqual(root.read_bytes(), first)
                self.install(spec, remove=True)
                self.assertEqual(root.read_bytes(), initial)
            tail = b"\n# Later notes\nDo not change this."
            root.write_bytes(initial + BEGIN + b"\nstale\n" + END + b"\n" + tail)
            self.install(spec)
            self.assertNotIn(b"stale", root.read_bytes())
            self.assertTrue(root.read_bytes().endswith(tail))
            self.install(spec, remove=True)
            self.assertEqual(root.read_bytes(), initial + tail)

    def test_unsafe_targets_and_broken_markers(self):
        for spec in INSTALLERS:
            root = self.project / spec[-1]
            for data in (BEGIN, END, END + b"\n" + BEGIN, (BEGIN + b"\n" + END + b"\n") * 2,
                         BEGIN + b"\nuser notes\n" + END + b" unexpected"):
                root.write_bytes(data)
                for remove in (False, True):
                    self.assertIn("marker", self.install(spec, remove, success=False))
                    self.assertEqual(root.read_bytes(), data)
                    self.assertFalse((self.project / spec[2]).exists())
            root.unlink()
            target = self.base / "outside"
            target.write_text("private")
            root.symlink_to(target)
            self.install(spec, success=False)
            self.assertTrue(root.is_symlink())
            self.assertEqual(target.read_text(), "private")
            root.unlink()
            hidden = self.project / spec[2]
            hidden.symlink_to(self.base)
            self.install(spec, success=False)
            self.assertFalse(root.exists())
            hidden.unlink()

    def test_unmanaged_resources_survive(self):
        for spec in INSTALLERS:
            folder = self.project / spec[2]
            local = folder / "skills" / "my-team" / "SKILL.md"
            tool = folder / "scripts" / "my-command.sh"
            for f in (local, tool):
                f.parent.mkdir(parents=True)
                f.write_text("owned by project")
            for remove in (True, False, False, True):
                self.install(spec, remove=remove)
                for f in (local, tool):
                    self.assertEqual(f.read_text(), "owned by project")

    def test_collisions_and_foreign_symlinks(self):
        for spec in INSTALLERS:
            folder = self.project / spec[2]
            folder.mkdir()
            skills = folder / "skills"
            skills.symlink_to(self.base)
            for remove in (False, True):
                self.install(spec, remove=remove, success=False)
                self.assertEqual(os.readlink(skills), str(self.base))
            skills.unlink()
            file = skills / "plan-execution" / "SKILL.md"
            file.parent.mkdir(parents=True)
            file.write_text("project-specific")
            self.install(spec, success=False)
            self.assertEqual(file.read_text(), "project-specific")
            self.assertFalse((self.project / spec[-1]).exists())

    def test_stale_managed_files_only(self):
        spec = INSTALLERS[0]
        self.install(spec)
        base = self.project / spec[2]
        manifest = base / ".web-llm-skills.manifest"
        with manifest.open("a") as fh:
            fh.write("scripts/retired.sh\nskills/retired/SKILL.md\n")
        old = base / "skills/retired"
        old.mkdir()
        (old / "SKILL.md").touch()
        (old / "project.md").write_text("local")
        (base / "scripts/retired.sh").touch()
        self.install(spec)
        self.assertFalse((old / "SKILL.md").exists())
        self.assertFalse((base / "scripts/retired.sh").exists())
        self.assertEqual((old / "project.md").read_text(), "local")

    def test_invalid_manifest_and_changed_link(self):
        for spec in INSTALLERS:
            self.install(spec)
            base = self.project / spec[2]
            manifest = base / ".web-llm-skills.manifest"
            original = manifest.read_bytes()
            manifest.write_bytes(original + b"scripts/../../outside.sh\n")
            self.install(spec, remove=True, success=False)
            self.assertTrue((base / "skills/plan-execution/SKILL.md").exists())
            manifest.write_bytes(original)
            tool = base / "scripts/task-start.sh"
            tool.unlink()
            tool.symlink_to(self.base)
            self.install(spec, success=False)
            self.install(spec, remove=True, success=False)
            self.assertEqual(os.readlink(tool), str(self.base))

    def test_legacy_copy_requires_explicit_adoption(self):
        spec = INSTALLERS[0]
        self.install(spec)
        base = self.project / spec[2]
        (base / ".web-llm-skills.manifest").unlink()
        user = base / "scripts/mine.sh"
        user.write_text("keep")
        self.install(spec, success=False)
        subprocess.run(["bash", SCRIPTS/spec[0], "--adopt-legacy"], cwd=self.project,
                       env=self.env, check=True, capture_output=True)
        self.install(spec, remove=True)
        self.assertEqual(user.read_text(), "keep")

    def test_migrate_legacy_claude_links(self):
        spec = INSTALLERS[1]
        base = self.project / spec[2]
        base.mkdir()
        for name in ("skills", "scripts"):
            (base / name).symlink_to(SCRIPTS.parent / name)
        self.install(spec)
        self.assertFalse((base / "skills").is_symlink())
        self.assertTrue((base / "skills/plan-execution").is_symlink())
        self.install(spec, remove=True)
        self.assertFalse(base.exists())

    def test_rollback_on_late_failure(self):
        # Force the last rename (guide) to fail after resource changes.
        self.cli.parent.mkdir()
        wrapper = self.cli.parent / "mv"
        wrapper.write_text("""#!/bin/bash
case "${!#}" in */AGENTS.md|*/CLAUDE.md) exit 19 ;; esac
exec /bin/mv "$@"
""")
        wrapper.chmod(0o755)
        for spec in INSTALLERS:
            self.install(spec, success=False)
            self.assertEqual(list(self.project.iterdir()), [])

    def test_failed_refresh_restores_old_resources(self):
        spec = INSTALLERS[0]
        self.install(spec)
        base = self.project / spec[2]
        managed = base / "skills/plan-execution/SKILL.md"
        managed.write_text("previous installed version")
        root = self.project / spec[-1]
        root.write_bytes(BEGIN + b"\nold guidance\n" + END + b"\n")
        previous = {p.relative_to(self.project): p.read_bytes()
                    for p in self.project.rglob("*") if p.is_file()}
        self.cli.parent.mkdir()
        wrapper = self.cli.parent / "mv"
        wrapper.write_text("""#!/bin/bash
case "${!#}" in */AGENTS.md) exit 19 ;; esac
exec /bin/mv "$@"
""")
        wrapper.chmod(0o755)
        for remove in (False, True):
            if remove:
                # Keep a local suffix so uninstall needs to replace the guide.
                root.write_bytes(previous[Path(spec[-1])] + b"Local notes")
                previous[Path(spec[-1])] = root.read_bytes()
            self.install(spec, remove=remove, success=False)
            self.assertEqual(previous, {p.relative_to(self.project): p.read_bytes()
                                        for p in self.project.rglob("*") if p.is_file()})
            self.assertFalse((self.project / ".web-llm-skills.install").exists())

    def test_path_only_cli_without_worker(self):
        self.fake_cli(self.cli)
        self.cli.with_name("obscura-worker").unlink()
        spec = INSTALLERS[0]
        self.assertIn("smoke test passed", self.install(spec))
        script = self.project / spec[2] / "scripts/resolve-obscura.sh"
        result = subprocess.run(["bash", script], env={"PATH": "/usr/bin:/bin"},
                                capture_output=True, text=True, timeout=15)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(Path(result.stdout.strip()).resolve(), (script.parents[1]/".web-llm-skills-local/obscura").resolve())

    def test_runtime_browser_fallback(self):
        subprocess.run(["git", "init", "-q"], cwd=self.project, check=True)
        for spec in INSTALLERS:
            self.fake_cli(self.bundle)
            self.install(spec)
            root = self.project / spec[2]
            runtime = root / ".web-llm-skills-local"
            self.bundle.unlink()
            self.bundle.with_name("obscura-worker").unlink()
            script = self.project / spec[2] / "scripts/resolve-obscura.sh"
            for broken in (False, True):
                if broken:
                    self.fake_cli(self.cli, "echo wrong")
                env = dict(self.env)
                del env["OBSCURA_BUNDLED_PATH"]
                result = subprocess.run(["bash", str(script)], env=env, cwd=self.base,
                                        capture_output=True, text=True, timeout=15)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertEqual(Path(result.stdout.strip()).resolve(), (runtime/"obscura").resolve())
                if broken:
                    self.cli.unlink()

            for name in ("obscura", "obscura-worker", ".gitignore"):
                resource = runtime / name
                self.assertTrue(resource.is_file() and not resource.is_symlink())
                subprocess.run(["git", "check-ignore", "-q", resource.relative_to(self.project)],
                               cwd=self.project, check=True)
            self.assertFalse((root / ".web-llm-skills.obscura").exists())
            self.install(spec, remove=True)
            self.assertFalse(runtime.exists())

    def test_migrate_managed_machine_hint(self):
        self.fake_cli(self.bundle)
        for spec in INSTALLERS:
            self.install(spec)
            root = self.project / spec[2]
            manifest = root / ".web-llm-skills.manifest"
            hint = root / ".web-llm-skills.obscura"
            hint.write_text("bundle\n/Users/example/obscura\n")
            with manifest.open("a") as f:
                f.write(hint.name + "\n")
            self.install(spec)
            self.assertFalse(hint.exists())
            self.assertNotIn(hint.name, manifest.read_text())

    @staticmethod
    def fake_cli(path, fetch="echo obscura-ready"):
        path.parent.mkdir(exist_ok=True)
        path.write_text(f"""#!/bin/sh
case "$1" in
  --version) echo 'obscura 9.1' ;;
  fetch) case "$2" in data:text/html,*) {fetch} ;; *) exit 2 ;; esac ;;
  *) exit 1 ;;
esac
""")
        path.chmod(0o755)
        worker = path.with_name("obscura-worker")
        worker.touch()
        worker.chmod(0o755)

    def test_audit(self):
        for spec in INSTALLERS:
            self.fake_cli(self.cli)
            self.fake_cli(self.bundle)
            report = self.install(spec)
            self.assertIn("obscura 9.1", report)
            self.assertIn("smoke test passed", report)
            self.assertNotIn("bundled core-tools fallback", report)
            self.fake_cli(self.cli, "echo wrong")
            report = self.install(spec)
            self.assertIn("smoke test failed", report)
            self.assertIn("bundled core-tools fallback", report)
            self.cli.unlink()
            self.bundle.with_name("obscura-worker").unlink()
            report = self.install(spec)
            self.assertIn("obscura-worker", report)
            self.assertNotIn("smoke test passed", report)
            self.cli.symlink_to(self.bundle)
            report = self.install(spec)
            self.assertNotIn("Obscura ready on PATH", report)
            self.cli.unlink()
            self.fake_cli(self.bundle)
            self.bundle.write_text("#!/bin/sh\nexit 1\n")
            report = self.install(spec)
            self.assertIn("version check failed", report)
            self.assertIn("unavailable", report)
            self.assertTrue((self.project / spec[-1]).is_file())


if __name__ == "__main__":
    unittest.main(verbosity=2)
