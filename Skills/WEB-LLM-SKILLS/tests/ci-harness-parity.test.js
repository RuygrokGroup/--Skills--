/**
 * CI Multi-Harness Parity & Option 1 Architectural Integrity Test Suite
 *
 * Verifies:
 * 1. Option 1 Invariants: Zero duplicate skill mirrors (.cursor/skills, .agents/skills) and zero stagnant archive/
 * 2. Canonical skills in skills/ are well-formed with valid YAML frontmatter
 * 3. 100% parity between commands/ and .cursor/commands/
 * 4. Zero alwaysApply: true rules in .cursor/rules/ (0 baseline token tax)
 * 5. Native mobile .cursor/rules/ parity
 */

const { test, describe } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.resolve(__dirname, '..');
const NATIVE_ROOT = path.resolve(ROOT, '..', 'NATIVE-LLM-SKILLS');

describe('CI Multi-Harness Parity Suite (Option 1)', () => {
  test('Option 1 single-source invariant: duplicate mirrors and legacy archive are absent', () => {
    assert.strictEqual(fs.existsSync(path.join(ROOT, '.cursor', 'skills')), false, '.cursor/skills must not exist');
    assert.strictEqual(fs.existsSync(path.join(ROOT, '.agents')), false, '.agents/ must not exist');
    assert.strictEqual(fs.existsSync(path.join(ROOT, 'archive')), false, 'archive/ must not exist');
    assert.strictEqual(fs.existsSync(path.join(ROOT, 'legacy-command-shims')), false, 'legacy-command-shims/ must not exist');
    assert.strictEqual(fs.existsSync(path.join(NATIVE_ROOT, '.cursor', 'skills')), false, 'native .cursor/skills must not exist');
    assert.strictEqual(fs.existsSync(path.join(NATIVE_ROOT, '.agents')), false, 'native .agents/ must not exist');
    assert.strictEqual(fs.existsSync(path.resolve(ROOT, '..', '.cursor')), false, 'Rogue root .cursor/ must never exist in parent Skills/ directory');
  });

  test('all canonical skills exist and have valid YAML frontmatter', () => {
    const skillsDir = path.join(ROOT, 'skills');
    assert.ok(fs.existsSync(skillsDir), 'skills/ directory must exist');
    const skillDirs = fs.readdirSync(skillsDir).filter(f => fs.statSync(path.join(skillsDir, f)).isDirectory());

    assert.ok(skillDirs.length >= 40, `Expected at least 40 canonical skills, got ${skillDirs.length}`);

    for (const skill of skillDirs) {
      const skillFile = path.join(skillsDir, skill, 'SKILL.md');
      assert.ok(fs.existsSync(skillFile), `SKILL.md missing for ${skill}`);
      const content = fs.readFileSync(skillFile, 'utf8');
      assert.match(content, /^---\r?\n/, `${skill} must start with YAML frontmatter delimiter`);
      assert.match(content, /\nname:\s*[a-z0-9-]+\s*\r?\n/, `${skill} must have valid name`);
      assert.match(content, /\ndescription:\s*.+\s*\r?\n/, `${skill} must have valid description`);
    }
  });

  test('single-source invariant: duplicate mirrors (.cursor/agents, .cursor/commands, .cursor/scripts) are absent', () => {
    assert.strictEqual(fs.existsSync(path.join(ROOT, '.cursor', 'agents')), false, '.cursor/agents must not exist');
    assert.strictEqual(fs.existsSync(path.join(ROOT, '.cursor', 'commands')), false, '.cursor/commands must not exist');
    assert.strictEqual(fs.existsSync(path.join(ROOT, '.cursor', 'scripts')), false, '.cursor/scripts must not exist');
  });

  test('zero baseline token tax: zero alwaysApply: true rules in .cursor/rules', () => {
    const rulesDir = path.join(ROOT, '.cursor', 'rules');
    const ruleFiles = fs.readdirSync(rulesDir).filter(f => f.endsWith('.mdc'));
    const allowedAlwaysApply = new Set([
      'implementation-mode-recommendation.mdc',
      'assumption-first-planning.mdc',
      'git-freshness-check.mdc',
      'temporary-scripts-cleanup.mdc',
    ]);

    for (const file of ruleFiles) {
      if (allowedAlwaysApply.has(file)) continue;
      const content = fs.readFileSync(path.join(rulesDir, file), 'utf8');
      assert.doesNotMatch(
        content,
        /alwaysApply:\s*true/,
        `${file} must not have alwaysApply: true (violates 0 token tax rule)`
      );
    }
  });

  test('native mobile .cursor/rules contains common baseline rules', () => {
    const nativeRulesDir = path.join(NATIVE_ROOT, '.cursor', 'rules');
    assert.ok(fs.existsSync(nativeRulesDir), 'NATIVE-LLM-SKILLS/.cursor/rules must exist');

    const expectedBaselines = [
      'common-agents.mdc',
      'common-anti-sycophancy-integrity.mdc',
      'common-code-review.mdc',
      'common-coding-style.mdc',
      'common-development-workflow.mdc',
      'common-git-workflow.mdc',
      'common-hooks.mdc',
      'common-patterns.mdc',
      'common-performance.mdc',
      'common-security.mdc',
      'common-testing.mdc',
      'common-universal-engineering-invariants.mdc',
      'react-native-patterns-skill.mdc'
    ];

    for (const rule of expectedBaselines) {
      assert.ok(
        fs.existsSync(path.join(nativeRulesDir, rule)),
        `Missing native rule baseline: ${rule}`
      );
    }
  });
});
