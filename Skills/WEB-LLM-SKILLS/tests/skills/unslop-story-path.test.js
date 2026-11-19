'use strict';
/**
 * Test suite for unslop story-path.mjs security traversal prevention.
 * Compatible with repo test runner (tests/run-all.js).
 */

const assert = require('assert');
const fs = require('fs');
const os = require('os');
const path = require('path');

let passed = 0;
let failed = 0;

function test(name, fn) {
  try {
    fn();
    console.log(`  ✓ ${name}`);
    passed += 1;
  } catch (error) {
    console.log(`  ✗ ${name}`);
    console.log(`    ${error.message}`);
    failed += 1;
  }
}

async function runTests() {
  console.log('\nUnslop Story Path Security Tests');
  console.log('=================================');

  // Dynamic import of ESM module
  const { resolveStoryFile } = await import('../../skills/unslop/scripts/story-path.mjs');

  const base = fs.realpathSync(fs.mkdtempSync(path.join(os.tmpdir(), 'unslop-story-path-')));
  const root = path.join(base, 'site');
  const sibling = path.join(base, 'site-private');
  fs.mkdirSync(path.join(root, 'sub'), { recursive: true });
  fs.mkdirSync(sibling, { recursive: true });
  fs.writeFileSync(path.join(root, 'asset.txt'), 'asset');
  fs.writeFileSync(path.join(root, 'sub', 'inner.txt'), 'inner');
  fs.writeFileSync(path.join(sibling, 'secret.txt'), 'secret');
  fs.symlinkSync(path.join(sibling, 'secret.txt'), path.join(root, 'link-out'));
  fs.symlinkSync(path.join(root, 'asset.txt'), path.join(root, 'link-in'));

  test('serves a file directly under root', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/asset.txt'), path.join(root, 'asset.txt'));
  });

  test('serves a nested file under root', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/sub/inner.txt'), path.join(root, 'sub', 'inner.txt'));
  });

  test('serves a path that normalizes back inside root', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/sub/../asset.txt'), path.join(root, 'asset.txt'));
  });

  test('rejects a missing file', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/nope.txt'), null);
  });

  test('rejects the root itself, which is a directory, not a file', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/'), null);
  });

  test('rejects a sibling directory whose name starts with the root\'s', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/../site-private/secret.txt'), null);
  });

  test('rejects a deeper escape through a nested path', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/sub/../../site-private/secret.txt'), null);
  });

  test('rejects a symlink inside root that points outside it', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/link-out'), null);
  });

  test('serves a symlink inside root that points inside it', () => {
    assert.strictEqual(resolveStoryFile(root, '/__story/link-in'), path.join(root, 'asset.txt'));
  });

  console.log(`\nPassed: ${passed}`);
  console.log(`Failed: ${failed}`);

  if (failed > 0) {
    process.exit(1);
  }
}

runTests().catch(err => {
  console.error(err);
  process.exit(1);
});
