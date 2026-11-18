'use strict';
/**
 * Test suite for design-taste-frontend UTF-8 encoding integrity and system sanity.
 * Compatible with repo test runner (tests/run-all.js).
 */

const assert = require('assert');
const fs = require('fs');
const path = require('path');

let passed = 0;
let failed = 0;

function test(name, fn) {
  try {
    fn();
    console.log(`  [PASS] ${name}`);
    passed += 1;
  } catch (error) {
    console.log(`  [FAIL] ${name}`);
    console.log(`    ${error.message}`);
    failed += 1;
  }
}

async function runTests() {
  console.log('\nDesign Taste Frontend Integrity & Encoding Tests');
  console.log('================================================');

  const SKILL_DIR = path.join(__dirname, '../../skills/design-taste-frontend');
  const TEXT_EXTS = new Set(['.md', '.json', '.js', '.mjs', '.cjs', '.css', '.html', '.svg']);
  const MOJIBAKE_PATTERN = /\u00C3[\u0080-\u00BF]|\u00C2[\u0080-\u00BF]|\u00E2\u20AC|\uFFFD/;

  test('canonical SKILL.md exists and is non-empty', () => {
    const skillPath = path.join(SKILL_DIR, 'SKILL.md');
    assert.strictEqual(fs.existsSync(skillPath), true, 'SKILL.md must exist');
    const content = fs.readFileSync(skillPath, 'utf8');
    assert.strictEqual(content.length > 500, true, 'SKILL.md must have substantial content');
  });

  test('all text files in design-taste-frontend are clean UTF-8 without mojibake', () => {
    const bad = [];
    const walk = (dir) => {
      for (const name of fs.readdirSync(dir)) {
        if (name === '.git' || name === 'node_modules' || name === 'img') continue;
        const p = path.join(dir, name);
        const st = fs.statSync(p);
        if (st.isDirectory()) {
          walk(p);
          continue;
        }
        if (!TEXT_EXTS.has(path.extname(name).toLowerCase()) || st.size > 4e6) continue;
        const lines = fs.readFileSync(p, 'utf8').split('\n');
        lines.forEach((l, i) => {
          const m = l.match(MOJIBAKE_PATTERN);
          if (m) {
            bad.push(`${path.relative(SKILL_DIR, p)}:${i + 1}: "${l.slice(Math.max(0, m.index - 20), m.index + 20).trim()}"`);
          }
        });
      }
    };
    walk(SKILL_DIR);
    assert.strictEqual(bad.length, 0, `Detected double-encoded lines:\n${bad.slice(0, 10).join('\n')}`);
  });

  test('token databases palettes.json and type.json parse as valid JSON', () => {
    const palettesPath = path.join(SKILL_DIR, 'library', 'palettes.json');
    const typePath = path.join(SKILL_DIR, 'library', 'type.json');
    assert.strictEqual(fs.existsSync(palettesPath), true, 'palettes.json must exist');
    assert.strictEqual(fs.existsSync(typePath), true, 'type.json must exist');

    const palettes = JSON.parse(fs.readFileSync(palettesPath, 'utf8'));
    assert.strictEqual(typeof palettes, 'object', 'palettes must be an object');

    const types = JSON.parse(fs.readFileSync(typePath, 'utf8'));
    assert.strictEqual(typeof types, 'object', 'types must be an object');
  });

  test('core runtime systems starter.html, system.css, system.js exist', () => {
    const templatesDir = path.join(__dirname, '../../templates/design-taste-system');
    const assetDir = fs.existsSync(templatesDir) ? templatesDir : path.join(SKILL_DIR, 'assets');
    const starterPath = path.join(assetDir, 'starter.html');
    const systemCssPath = path.join(assetDir, 'system.css');
    const systemJsPath = path.join(assetDir, 'system.js');

    assert.strictEqual(fs.existsSync(starterPath), true, 'starter.html must exist');
    assert.strictEqual(fs.existsSync(systemCssPath), true, 'system.css must exist');
    assert.strictEqual(fs.existsSync(systemJsPath), true, 'system.js must exist');
  });

  test('all 22 reference guides exist in references/', () => {
    const refsDir = path.join(SKILL_DIR, 'references');
    assert.strictEqual(fs.existsSync(refsDir), true, 'references directory must exist');
    const files = fs.readdirSync(refsDir).filter(f => f.endsWith('.md'));
    assert.strictEqual(files.length >= 22, true, `Expected at least 22 reference guides, found ${files.length}`);
  });

  console.log(`\nResults: ${passed} passed, ${failed} failed\n`);
  if (failed > 0) process.exit(1);
}

runTests();
