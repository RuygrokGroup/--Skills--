/**
 * Tests for scripts/hooks/diff-scoped-floor-guard.js
 */

const assert = require('assert');
const fs = require('fs');
const os = require('os');
const path = require('path');
const { spawnSync } = require('child_process');

const hook = require('../../scripts/hooks/diff-scoped-floor-guard');

function test(name, fn) {
  try {
    fn();
    console.log(`  ✓ ${name}`);
    return true;
  } catch (err) {
    console.log(`  ✗ ${name}`);
    console.log(`    Error: ${err.message}`);
    return false;
  }
}

function inTempRepo(fn) {
  const prevCwd = process.cwd();
  const repoDir = fs.mkdtempSync(path.join(os.tmpdir(), 'diff-floor-guard-'));

  try {
    spawnSync('git', ['init'], { cwd: repoDir, stdio: 'pipe', encoding: 'utf8' });
    spawnSync('git', ['config', 'user.name', 'Test'], { cwd: repoDir, stdio: 'pipe', encoding: 'utf8' });
    spawnSync('git', ['config', 'user.email', 'test@example.com'], { cwd: repoDir, stdio: 'pipe', encoding: 'utf8' });
    process.chdir(repoDir);
    return fn(repoDir);
  } finally {
    process.chdir(prevCwd);
    fs.rmSync(repoDir, { recursive: true, force: true });
  }
}

console.log('\nDiff-Scoped Floor Guard Hook Tests\n===================================\n');

test('isTestFile identifies various test file patterns correctly', () => {
  assert.strictEqual(hook.isTestFile('src/auth.test.ts'), true);
  assert.strictEqual(hook.isTestFile('src/auth.spec.js'), true);
  assert.strictEqual(hook.isTestFile('pkg/auth/auth_test.go'), true);
  assert.strictEqual(hook.isTestFile('tests/test_api.py'), true);
  assert.strictEqual(hook.isTestFile('src/__tests__/utils.ts'), true);
  assert.strictEqual(hook.isTestFile('src/auth.ts'), false);
  assert.strictEqual(hook.isTestFile('src/testing-utils.ts'), false);
});

test('allows non-commit bash commands', () => {
  const payload = JSON.stringify({ tool_input: { command: 'ls -la' } });
  const result = hook.evaluate(payload);
  assert.strictEqual(result.exitCode, 0);
});

test('blocks commit when a test file is deleted without override', () => {
  inTempRepo(dir => {
    // Initial commit with a test file
    fs.writeFileSync(path.join(dir, 'app.test.ts'), 'test("x", () => {});');
    spawnSync('git', ['add', 'app.test.ts'], { stdio: 'pipe' });
    spawnSync('git', ['commit', '-m', 'feat: initial test'], { stdio: 'pipe' });

    // Delete the test file and stage deletion
    fs.rmSync(path.join(dir, 'app.test.ts'));
    spawnSync('git', ['add', 'app.test.ts'], { stdio: 'pipe' });

    const payload = JSON.stringify({ tool_input: { command: 'git commit -m "refactor: remove test"' } });
    const result = hook.evaluate(payload);
    assert.strictEqual(result.exitCode, 2, 'Should block test deletion');
    assert.ok(result.stderr.includes('strictly forbids silent test deletion'));
  });
});

test('allows test deletion when override token is present in commit message', () => {
  inTempRepo(dir => {
    fs.writeFileSync(path.join(dir, 'app.test.ts'), 'test("x", () => {});');
    spawnSync('git', ['add', 'app.test.ts'], { stdio: 'pipe' });
    spawnSync('git', ['commit', '-m', 'feat: initial test'], { stdio: 'pipe' });

    fs.rmSync(path.join(dir, 'app.test.ts'));
    spawnSync('git', ['add', 'app.test.ts'], { stdio: 'pipe' });

    const payload = JSON.stringify({ tool_input: { command: 'git commit -m "refactor: remove test (test-removal-approved)"' } });
    const result = hook.evaluate(payload);
    assert.strictEqual(result.exitCode, 0, 'Should allow test deletion with override');
  });
});
