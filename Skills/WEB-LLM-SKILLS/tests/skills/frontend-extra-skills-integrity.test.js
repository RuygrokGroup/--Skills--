/**
 * Integrity test suite for Frontend-Extra-Skills ingestion into WEB-LLM-SKILLS.
 * Verifies multi-harness parity, frontmatter validity, negative triggers,
 * breakpoint geometry, Core Web Vitals, Data Contract states, and Unicode safety.
 */

const { test, describe } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.resolve(__dirname, '../..');

const CANONICAL_SKILLS = [
  'responsive-design-system',
  'website-seo-system',
  'frontend-architecture',
];

function resolveSkillFile(skill, subpath = 'SKILL.md') {
  const activePath = path.join(ROOT, 'skills', skill, subpath);
  if (fs.existsSync(activePath)) return activePath;
  const legacyPath = path.join(ROOT, 'archive', 'legacy-skills', skill, subpath);
  if (fs.existsSync(legacyPath)) return legacyPath;
  return activePath;
}

function resolveCursorSkillFile(skill, subpath = 'SKILL.md') {
  const activePath = path.join(ROOT, '.cursor', 'skills', skill, subpath);
  if (fs.existsSync(activePath)) return activePath;
  const legacyPath = path.join(ROOT, 'archive', 'legacy-skills', skill, subpath);
  if (fs.existsSync(legacyPath)) return legacyPath;
  return activePath;
}

describe('Frontend-Extra-Skills Integrity Suite', () => {
  test('all canonical skills exist and have valid YAML frontmatter', () => {
    for (const skill of CANONICAL_SKILLS) {
      const filePath = resolveSkillFile(skill);
      assert.ok(fs.existsSync(filePath), `Canonical skill missing: ${filePath}`);
      const content = fs.readFileSync(filePath, 'utf8');

      assert.match(content, /^---\s*\n/, `${skill} must start with YAML frontmatter delimiter`);
      assert.match(content, /\nname:\s*[a-z0-9-]+\s*\n/, `${skill} must have valid name in frontmatter`);
      assert.match(content, /\ndescription:\s*.+\s*\n/, `${skill} must have description in frontmatter`);
      assert.match(content, /\nmetadata:\s*\n\s*origin:\s*.+\s*\n---/, `${skill} must have metadata.origin in frontmatter`);
    }
  });

  test('multi-harness parity: .cursor/rules and .cursor/skills mirrors exist', () => {
    for (const skill of CANONICAL_SKILLS) {
      const rulePath = path.join(ROOT, '.cursor', 'rules', `${skill}.mdc`);
      assert.ok(fs.existsSync(rulePath), `Cursor rule missing: ${rulePath}`);
      const ruleContent = fs.readFileSync(rulePath, 'utf8');
      assert.match(ruleContent, /^---\s*\ndescription:/, `${rulePath} must have Cursor frontmatter`);
      assert.match(ruleContent, /alwaysApply:\s*false/, `${rulePath} must have alwaysApply: false`);

      const cursorSkillPath = resolveCursorSkillFile(skill);
      assert.ok(fs.existsSync(cursorSkillPath), `Cursor native skill missing: ${cursorSkillPath}`);
      const cursorSkillContent = fs.readFileSync(cursorSkillPath, 'utf8');
      assert.match(cursorSkillContent, /^---\s*\nname:/, `${cursorSkillPath} must have frontmatter`);
      const canonicalContent = fs.readFileSync(resolveSkillFile(skill), 'utf8');
      assert.strictEqual(cursorSkillContent, canonicalContent, `${skill} Cursor native skill must be an exact mirror of canonical skill`);
    }
  });

  test('context isolation: strict negative triggers prevent backend/DB/infra invocation', () => {
    for (const skill of CANONICAL_SKILLS) {
      const filePath = resolveSkillFile(skill);
      const content = fs.readFileSync(filePath, 'utf8');
      assert.match(
        content,
        /DO NOT trigger for (backend|NestJS|database|Neon|Rust|Python)/i,
        `${skill} must contain explicit negative triggers isolating backend/DB/ML workloads`
      );
    }
  });

  test('responsive-design-system enforces exact 4-tier breakpoint geometry', () => {
    const filePath = resolveSkillFile('responsive-design-system');
    const content = fs.readFileSync(filePath, 'utf8');
    assert.match(content, /768px/, 'Must specify Mobile <= 768px');
    assert.match(content, /1024px/, 'Must specify Tablet 768px-1024px');
    assert.match(content, /1920px/, 'Must specify Laptop 1024px-1920px');
    assert.match(content, /1921px|>\s*1920px/, 'Must specify Desktop > 1920px');
    assert.match(content, /44x44px/, 'Must mandate minimum 44x44px touch targets');
    assert.match(content, /@container/, 'Must include container query guidelines');
  });

  test('website-seo-system enforces Next.js App Router & Core Web Vitals targets', () => {
    const filePath = resolveSkillFile('website-seo-system');
    const content = fs.readFileSync(filePath, 'utf8');
    assert.match(content, /generateMetadata/, 'Must include Next.js metadata API');
    assert.match(content, /app\/sitemap\.ts/, 'Must include sitemap.ts route handler');
    assert.match(content, /app\/robots\.ts/, 'Must include robots.ts route handler');
    assert.match(content, /LCP.*2\.5s/i, 'Must define LCP <= 2.5s');
    assert.match(content, /INP.*200ms/i, 'Must define INP <= 200ms');
    assert.match(content, /CLS.*0\.1/i, 'Must define CLS <= 0.1');
    assert.match(content, /gtag\.js/, 'Must mandate preserving direct gtag.js without GTM');
  });

  test('frontend-architecture enforces Next.js/Vite split, 5-state contract, and Zero-LocalStorage law', () => {
    const filePath = resolveSkillFile('frontend-architecture');
    const content = fs.readFileSync(filePath, 'utf8');
    assert.match(content, /Next\.js App Router/i, 'Must specify Next.js App Router');
    assert.match(content, /Websites/i, 'Must specify Websites');
    assert.match(content, /Vite React/i, 'Must specify Vite React');
    assert.match(content, /Webapps/i, 'Must specify Webapps');
    assert.match(content, /loading/, 'Must include loading state');
    assert.match(content, /empty/, 'Must include empty state');
    assert.match(content, /error/, 'Must include error state');
    assert.match(content, /ready/, 'Must include ready state');
    assert.match(content, /partial/, 'Must include partial state');
    assert.match(content, /Zero-LocalStorage Law/i, 'Must enforce Zero-LocalStorage Law');
    assert.match(content, /ZeroValueNumberInput|Zero-Value Number Input/i, 'Must include Zero-Value Number Input cycle');
  });

  test('cleanliness: zero personal absolute paths in ported files', () => {
    for (const skill of CANONICAL_SKILLS) {
      const files = [
        resolveSkillFile(skill),
        path.join(ROOT, '.cursor', 'rules', `${skill}.mdc`),
        resolveCursorSkillFile(skill),
      ];
      for (const file of files) {
        const content = fs.readFileSync(file, 'utf8');
        assert.doesNotMatch(content, /\/Users\/[a-zA-Z0-9_-]+/, `${file} must not contain personal absolute paths`);
      }
    }
  });
});
