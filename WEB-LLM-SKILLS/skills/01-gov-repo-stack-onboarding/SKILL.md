---
name: 01-gov-repo-stack-onboarding
description: "Detect a repository's language, framework, database, and UI stack and generate a dry-run onboarding & skills activation plan without mutating files until approved."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Repository Stack Onboarding

Inspect an existing project repository, detect its technical stack from real configuration manifests, and produce a clean, reviewable onboarding plan mapping the matching skills from this collection.

---

## Safety Rules

1. **Dry-Run First:** Never overwrite existing project rules, IDE configs (`.cursor/`, `.gemini/`, `CONSTRAINTS.md`), or manifests without presenting the concrete diff and obtaining explicit approval.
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
| **Any Repository (Tier 1 Core Baselines)** | `01-gov-skill-router`, `04-eng-universal-engineering-standards`, `04-eng-test-driven-development`, `04-eng-root-cause-debugging`, `04-eng-pre-completion-verification`, `04-eng-code-and-pr-review`, `02-disc-official-docs-grounding` |
| **Frontend / Web UI** | `06-ui-webapp-frontend-architecture` & `06-ui-ui-visual-polish` *(for webapps)*, `06-ui-responsive-layout-system`, `06-ui-brand-website-craft` *(full brand/editorial sites only)*, `06-ui-technical-seo-and-cwv`, `04-eng-browser-e2e-testing` |
| **Backend Services & REST APIs** | `05-back-backend-service-patterns`, `05-back-rest-api-contracts`, `05-back-application-security-audit` |
| **Relational Databases & SQL** | `05-back-relational-database-engineering`, `05-back-zero-downtime-migrations`, `05-back-performance-and-profiling` |

---

## Step 3: Optional Repo Guidance Starter & Report

If the user explicitly requests a minimal starter instruction file (`CONSTRAINTS.md` or IDE rule pointer), draft a compact summary showing exact detected build, typecheck, lint, and test commands from `package.json` / `Makefile` / `Cargo.toml` / `pyproject.toml`, plus which `@skills/<name>/SKILL.md` skills apply—and await approval before writing.
