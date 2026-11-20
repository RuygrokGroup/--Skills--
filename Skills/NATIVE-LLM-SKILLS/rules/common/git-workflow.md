# Git Workflow

## Repository Freshness Check (Session Initialization)

At the **start of a new conversation session** before performing repository file inspections or modifications:
1. Run `git fetch` (or `git remote update`) and check `git status -sb` (or `git rev-list --count HEAD..@{u}`).
2. If the current branch is behind remote: stop, notify the user that the working tree is stale, and ask whether to pull/rebase before continuing.
3. **Turn Suppression:** Do NOT repeat this check on subsequent chat messages within an ongoing conversation session once verified. Do NOT run for purely conceptual, architectural Q&A, or read-only discussions.

## Commit Message Format
```
<type>: <description>

<optional body>
```

Types: feat, fix, refactor, docs, test, chore, perf, ci

Note: To disable co-author attribution on commits, set `"includeCoAuthoredBy": false` in `~/.claude/settings.json` (Claude Code appends `Co-Authored-By` by default; ECC does not ship this setting).

## Pull Request Workflow

When creating PRs:
1. Analyze full commit history (not just latest commit)
2. Use `git diff [base-branch]...HEAD` to see all changes
3. Draft comprehensive PR summary
4. Include test plan with TODOs
5. Push with `-u` flag if new branch

> For the full development process (planning, TDD, code review) before git operations,
> see [development-workflow.md](./development-workflow.md).
