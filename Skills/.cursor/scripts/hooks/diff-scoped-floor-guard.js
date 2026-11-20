#!/usr/bin/env node
/**
 * PreToolUse Hook: Diff-Scoped Floor Guard
 *
 * Implements Addy Osmani's Diff-Scoped Floor Guard invariants:
 * 1. Blocks silent deletion of test files (*.test.ts, *.spec.ts, *_test.go, test_*.py)
 * 2. Flags unapproved compiler suppressions (@ts-ignore, eslint-disable) in staged diffs
 *
 * Exit codes:
 *   0 - Success / Allowed
 *   2 - Blocked (Floor guard invariant violated)
 */

'use strict';

const { spawnSync } = require('child_process');

function isTestFile(filePath) {
  return (
    /\.(test|spec)\.[a-zA-Z0-9]+$/i.test(filePath) ||
    /_test\.go$/i.test(filePath) ||
    /(?:^|[\\/])test_[^\\/]+\.py$/i.test(filePath) ||
    /[\\/]__tests__[\\/]/.test(filePath)
  );
}

function getDeletedStagedFiles() {
  const result = spawnSync('git', ['diff', '--cached', '--name-only', '--diff-filter=D'], {
    encoding: 'utf8',
    stdio: ['pipe', 'pipe', 'pipe']
  });
  if (result.status !== 0) return [];
  return result.stdout.trim().split('\n').filter(Boolean);
}

function getStagedDiff() {
  const result = spawnSync('git', ['diff', '--cached', '-U0'], {
    encoding: 'utf8',
    stdio: ['pipe', 'pipe', 'pipe']
  });
  if (result.status !== 0) return '';
  return result.stdout || '';
}

function evaluate(rawInput) {
  let command = '';
  try {
    const input = JSON.parse(rawInput);
    command = input.tool_input?.command || '';
  } catch {
    command = String(rawInput || '');
  }

  // Only run on git commit commands
  if (!command.includes('git commit') || command.includes('--amend')) {
    return { output: rawInput, exitCode: 0, stderr: '' };
  }

  // Check if user explicitly provided override flag in commit message
  const hasOverride = /test-(?:removal|override)-approved/i.test(command);

  // 1. Check for deleted test files
  const deletedFiles = getDeletedStagedFiles();
  const deletedTestFiles = deletedFiles.filter(isTestFile);

  if (deletedTestFiles.length > 0 && !hasOverride) {
    const errorMsg =
      `\n[Diff-Scoped Floor Guard] ERROR: Commit blocked!\n` +
      `Attempted to delete test file(s):\n` +
      deletedTestFiles.map(f => `  - ${f}`).join('\n') +
      `\nThe Diff-Scoped Floor Guard strictly forbids silent test deletion to prevent regression masking.\n` +
      `If intentional, include "test-removal-approved" in your commit message.\n`;

    return {
      output: rawInput,
      exitCode: 2,
      stderr: errorMsg
    };
  }

  // 2. Check for newly introduced suppressions in added lines
  const stagedDiff = getStagedDiff();
  const addedLines = stagedDiff
    .split('\n')
    .filter(line => line.startsWith('+') && !line.startsWith('+++'));

  const suppressionPatterns = [
    { pattern: /@ts-ignore/, name: '@ts-ignore' },
    { pattern: /@ts-nocheck/, name: '@ts-nocheck' },
    { pattern: /eslint-disable(?:-next-line)?/, name: 'eslint-disable' }
  ];

  const violations = [];
  for (const line of addedLines) {
    for (const { pattern, name } of suppressionPatterns) {
      if (pattern.test(line)) {
        violations.push({ line: line.trim(), name });
      }
    }
  }

  if (violations.length > 0 && !hasOverride) {
    const warnMsg =
      `\n[Diff-Scoped Floor Guard] WARNING: Type/lint suppressions detected in staged diff:\n` +
      violations.slice(0, 5).map(v => `  - ${v.name}: ${v.line}`).join('\n') +
      `\nFloor guard policy: Resolve root cause rather than suppressing compiler checks.\n`;

    // Warn but allow unless in strict CI mode
    return {
      output: rawInput,
      exitCode: 0,
      stderr: warnMsg
    };
  }

  return { output: rawInput, exitCode: 0, stderr: '' };
}

function run(rawInput) {
  const result = evaluate(rawInput);
  return {
    stdout: result.output,
    exitCode: result.exitCode,
    stderr: result.stderr
  };
}

module.exports = { run, evaluate, isTestFile };
