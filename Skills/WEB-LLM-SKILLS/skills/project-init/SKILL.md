---
name: project-init
description: "Detect a repository's language, framework, database, and UI stack and generate a dry-run onboarding & skills activation plan without mutating files until approved."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Project Onboarding & Stack Mapping (`project-init`)

Inspect an existing project repository, detect its technical stack from real configuration manifests, and produce a clean, reviewable onboarding plan mapping the matching skills from this collection.

---

## Safety Rules

1. **Dry-Run First:** Never overwrite existing project rules, IDE configs (`.cursor/`, `.claude/`, `.gemini/`, `CONSTRAINTS.md`), or manifests without presenting the concrete diff and obtaining explicit approval.
2. **Evidence-Only Detection:** Report stack findings strictly from files actually verified on disk.

---

## Step 1: Inspect Stack Signals

Read the target repository root for concrete stack manifests:
- **Package Manager & Node/TS:** `package.json`, `pnpm-lock.yaml`, `bun.lockb` / `bun.lock`, `yarn.lock`, `package-lock.json`, `tsconfig.json`
- **Frontend & UI:** `next.config.*`, `vite.config.*`, `tailwind.config.*`, `@playwright/test`
- **Backend & Services:** `NestFactory` / `fastify` (`package.json`), `pyproject.toml` / `fastapi`, `go.mod`, `Cargo.toml`
- **Data & Infra:** `drizzle.config.*`, `prisma/`, SQL migrations, `redis` dependencies, `Dockerfile`, `docker-compose.yml`, `wrangler.toml` / `wrangler.jsonc`

---

## Step 2: Map Detected Stack to Recommended Skills

Present only the relevant subset from `skills/`:

| Detected Signal | Recommended Canonical Skills |
| :--- | :--- |
| **Any Repository (Universal Core)** | `coding-standards`, `writing-plans`, `tdd-workflow`, `verification-loop`, `code-review`, `security-review` |
| **Frontend / Web UI** | `frontend-architecture`, `responsive-design-system`, `design-taste-frontend` *(user workflow)*, `website-seo-system`, `e2e-testing` |
| **Backend Services & REST APIs** | `backend-patterns`, `api-design`, `docs-lookup` |
| **Relational Databases & SQL** | `database-patterns`, `docs-lookup` |
| **MCP Servers** | `mcp-builder` |
| **Office Docs & PDF (Standalone Collection)** | `docx`, `xlsx`, `pptx`, `pdf` (reside in `TOOLING-LLM-SKILLS/skills/`, not `WEB-LLM-SKILLS/skills/`) |

---

## Step 3: Optional Repo Guidance Starter & Report

If the user explicitly requests a minimal starter instruction file (`CONSTRAINTS.md` or IDE rule pointer), draft a compact summary showing exact detected build, typecheck, lint, and test commands from `package.json` / `Makefile` / `Cargo.toml` / `pyproject.toml`, plus which `@skills/<name>/SKILL.md` skills apply—and await approval before writing.
