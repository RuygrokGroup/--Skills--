# Antigravity Setup and Usage Guide

Google's [Antigravity](https://antigravity.dev) is an AI coding IDE that uses a `.agent/` directory convention for configuration. ECC provides first-class support for Antigravity through its selective install system.

## Quick Start

```bash
# Install ECC with Antigravity target
./install.sh --target antigravity typescript

# Or with multiple language modules
./install.sh --target antigravity typescript python go
```

This installs ECC components into your project's `.agent/` directory, ready for Antigravity to pick up.

## How the Install Mapping Works

ECC remaps its component structure to match Antigravity's expected layout:

| ECC Source | Antigravity Destination | What It Contains |
|------------|------------------------|------------------|
| `rules/` | `.agent/rules/` | Language rules and coding standards (flattened) |
| `commands/` | `.agent/workflows/` | Slash commands become Antigravity workflows |
| `agents/` | `.agent/skills/` | Agent definitions become Antigravity skills |
| `skills/` | `.agent/skills/` | Canonical skills with native `SKILL.md` frontmatter |

> **Single-Source Invariant**: All skills use the modern `SKILL.md` frontmatter contract with zero duplicate mirrors or static `.agents/` shims. Antigravity discovers skills directly from their canonical `SKILL.md` definitions.

### Key Differences from Claude Code

- **Rules are flattened**: Claude Code nests rules under subdirectories (`rules/common/`, `rules/typescript/`). Antigravity expects a flat `rules/` directory — the installer handles this automatically.
- **Commands become workflows**: ECC's `/command` files land in `.agent/workflows/`, which is Antigravity's equivalent of slash commands.
- **Agents and skills map cleanly**: Agent definitions and canonical skills map to `.agent/skills/`, where Antigravity indexes them natively via `SKILL.md` frontmatter.

## Directory Structure After Install

```
your-project/
├── .agent/
│   ├── rules/
│   │   ├── coding-standards.md
│   │   ├── testing.md
│   │   ├── security.md
│   │   └── typescript.md          # language-specific rules
│   ├── workflows/
│   │   ├── plan.md
│   │   ├── code-review.md
│   │   ├── tdd.md
│   │   └── ...
│   ├── skills/
│   │   ├── planner/SKILL.md
│   │   ├── code-reviewer/SKILL.md
│   │   ├── tdd-workflow/SKILL.md
│   │   └── ...
│   └── ecc-install-state.json     # tracks what ECC installed
```

## Native `SKILL.md` Frontmatter Registration

Antigravity natively reads YAML frontmatter from `SKILL.md` at the root of each skill directory:

```yaml
---
name: api-design
description: REST API design patterns, OpenAPI schemas, status codes, and idempotency guarantees.
metadata:
  version: "1.0.0"
---
```

| Field | Purpose |
|-------|---------|
| `name` | Canonical skill identifier (kebab-case) used for tool routing |
| `description` | Comprehensive description of when the model should invoke or apply the skill |
| `metadata` | Optional versioning and source attribution |

## Managing Your Installation

### Check What's Installed

```bash
node scripts/list-installed.js --target antigravity
```

### Repair a Broken Install

```bash
# First, diagnose what's wrong
node scripts/doctor.js --target antigravity

# Then, restore missing or drifted files
node scripts/repair.js --target antigravity
```

### Uninstall

```bash
node scripts/uninstall.js --target antigravity
```

### Install State

The installer writes `.agent/ecc-install-state.json` to track which files ECC owns. This enables safe uninstall and repair — ECC will never touch files it didn't create.

## Adding Custom Skills for Antigravity

If you're contributing a new skill and want it available on Antigravity:

1. Create the skill under `skills/your-skill-name/SKILL.md` with valid YAML frontmatter (`name`, `description`).
2. If this skill also acts as a specialized agent role, add an agent definition at `agents/your-skill-name.md` — the installer maps this to `.agent/skills/` at runtime.
3. Test your skill definition using `node scripts/ci/validate-skills.js`.
4. Mention in your PR that you added Antigravity skill support.

> **Single-Source Invariant**: Do not create static `.agents/` or `openai.yaml` legacy shims. Antigravity discovers and registers skills directly from canonical `SKILL.md` definitions.

See [AGENTS.md](../AGENTS.md) for the full agent and contribution guide.

## Comparison with Other Targets

| Feature | Claude Code | Cursor | Codex | Antigravity |
|---------|-------------|--------|-------|-------------|
| Install target | `claude-home` | `cursor-project` | `codex-home` | `antigravity` |
| Config root | `~/.claude/` | `.cursor/` | `~/.codex/` | `.agent/` |
| Scope | User-level | Project-level | User-level | Project-level |
| Rules format | Nested dirs | Flat | Flat | Flat |
| Commands | `commands/` | N/A | N/A | `workflows/` |
| Agents/Skills | `agents/` | N/A | N/A | `skills/` |
| Install state | `ecc-install-state.json` | `ecc-install-state.json` | `ecc-install-state.json` | `ecc-install-state.json` |

## Troubleshooting

### Skills not loading in Antigravity

- Verify the `.agent/` directory exists in your project root (not home directory)
- Check that `ecc-install-state.json` was created — if missing, re-run the installer
- Ensure files have `.md` extension and valid frontmatter

### Rules not applying

- Rules must be in `.agent/rules/`, not nested in subdirectories
- Run `node scripts/doctor.js --target antigravity` to verify the install

### Workflows not available

- Antigravity looks for workflows in `.agent/workflows/`, not `commands/`
- If you manually copied ECC commands, rename the directory

## Related Resources

- [Selective Install Architecture](./SELECTIVE-INSTALL-ARCHITECTURE.md) — how the install system works under the hood
- [Selective Install Design](./SELECTIVE-INSTALL-DESIGN.md) — design decisions and target adapter contracts
- [AGENTS.md](../AGENTS.md) — operational guide for skills, agents, and workflows
