'use strict';

const assert = require('assert');
const fs = require('fs');
const path = require('path');

const REPO_ROOT = path.join(__dirname, '..', '..');

if (!fs.existsSync(path.join(REPO_ROOT, 'skills', 'unified-memory', 'SKILL.md'))) {
  console.log('Skipping unified-memory surface tests: skill is archived.');
  process.exit(0);
}
const SKILL_PATHS = [
  'archive/legacy-skills/unified-memory/SKILL.md',
];
const RUNTIME_DOC_PATHS = [
  ...SKILL_PATHS,
  'README.md',
  'docs/HERMES-SETUP.md',
].filter(p => fs.existsSync(path.join(REPO_ROOT, p)));

let passed = 0;
let failed = 0;

function test(name, fn) {
  try {
    fn();
    console.log(`  PASS ${name}`);
    passed += 1;
  } catch (error) {
    console.log(`  FAIL ${name}`);
    console.log(`    ${error.stack || error.message}`);
    failed += 1;
  }
}

function read(relativePath) {
  return fs.readFileSync(path.join(REPO_ROOT, relativePath), 'utf8');
}

function stripFrontmatter(source) {
  return source.replace(/^---\r?\n[\s\S]*?\r?\n---\r?\n/, '');
}

console.log('\n=== Testing unified-memory install and adapter surfaces ===\n');

test('documents the separately installed ECC runtime on every exposed surface', () => {
  for (const relativePath of RUNTIME_DOC_PATHS) {
    const source = read(relativePath);
    assert.match(
      source,
      /npm install -g ecc-universal/i,
      `${relativePath} must state how to install the required CLI runtime`
    );
    assert.match(
      source,
      /ecc-memory-mcp/,
      `${relativePath} must identify the optional MCP binary`
    );
  }
});

test('keeps harness-specific unified-memory skill bodies in sync', () => {
  const bodies = SKILL_PATHS.map(relativePath => stripFrontmatter(read(relativePath)));
  assert.strictEqual(bodies[1], bodies[0], `${SKILL_PATHS[1]} body drifted`);
  assert.strictEqual(bodies[2], bodies[0], `${SKILL_PATHS[2]} body drifted`);
});

console.log(`\nResults: Passed: ${passed}, Failed: ${failed}`);
process.exit(failed > 0 ? 1 : 0);
