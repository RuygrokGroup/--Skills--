# Ruygrok Group — LLM Skill Repositories

> **Root Workspace Directory:** `--Skills--/`  
> **Target Harnesses:** **Google Antigravity**, **Codex**, **Cursor IDE**, and **Claude Code**
> **Architecture:** Zero-Dependency, Domain-Isolated Skill Collections

---

## 1. Overview & Structure

This directory houses the unified, specialized LLM skill collections for **Ruygrok Group** software engineering. To eliminate prompt pollution, avoid rule collisions, and optimize context window budgets, capabilities are divided into completely decoupled, self-contained repositories:

```text
--Skills--/
├── README.md                      <-- Root directory architecture and workspace routing
├── --resources--/                 <-- Workspace QA, hooks, audits, and shared tools
│   ├── audits/                    <-- Audit prompts & harness audit skill
│   │   ├── Agent-Harness-Audit/   <-- Harness & model-routing audit skill
│   │   └── Skill-Audit.rtf        <-- Reference audit prompt
│   ├── hooks/                     <-- Session / prompt hook utilities
│   │   └── check-git-freshness.sh <-- Warn if local branch is behind upstream
│   ├── tests/                     <-- Universal QA suite (run-all, verify-skills, test-scripts)
│   ├── core-tools/                <-- Bundled Tier-1 tools (e.g. Obscura)
│   │   └── obscura/               <-- Prebuilt Obscura CLI + worker (macOS arm64)
│   └── additional-tools/          <-- Reserved for optional / extra tools
├── WEB-LLM-SKILLS/                <-- Platform Web Stack (Websites, Webapps, Cloud Backend) [36 skills]
├── NATIVE-LLM-SKILLS/             <-- Device Applications (iOS, Android, React Native, macOS)
└── TOOLING-LLM-SKILLS/            <-- Document, Office & Tooling Integrations (docx, pptx, xlsx, pdf, claude-api, mcp-builder, skill-creator, figma-mcp-design-system, jira-issue-workflow)
```

Run the workspace verification suite from the repository root (prefix `--resources--` with `./` so shells do not interpret `--` as a CLI option):
```bash
bash ./--resources--/tests/run-all.sh
```

[Web installers](WEB-LLM-SKILLS/README.md#quick-integration) maintain root `AGENTS.md` for the copy installation or `CLAUDE.md` for the Claude symlinks. Both audit Obscura and install a Git-ignored local copy for the agent without editing shell configuration. To use the bundled browser directly from this terminal, you can also add it to `$PATH` for the current session.
```bash
export PATH="/Users/alexanderruygrok/Developer/--Skills--/--resources--/core-tools/obscura:$PATH"
```

---

## 2. Domain Taxonomy

| Dimension | `WEB-LLM-SKILLS` | `NATIVE-LLM-SKILLS` | `TOOLING-LLM-SKILLS` |
| :--- | :--- | :--- | :--- |
| **Primary Domain** | **Platform Infrastructure & Web Engineering** | **Native Device & Mobile Applications** | **Document & API Tooling** |
| **Application Targets** | Websites (SSR/ISR) & Webapps (SPA), Cloud Services | iOS, Android, macOS, Mobile Device Applications | Office document automation, PDF processing, LLM SDKs |
| **Frontend Technologies** | Next.js 15+ App Router, React 19, Tailwind CSS, TypeScript | Swift, SwiftUI, Kotlin, Jetpack Compose, React Native, Expo | N/A |
| **Backend & Cloud** | NestJS on Fastify (AWS Lambda), Neon Postgres, Drizzle, Rust, Python, Go | Local SQLite, Cloudflare R2 Presigned URLs, On-Device AI models | Python OpenXML, defusedxml, PyPDF2/pdfplumber, Anthropic SDK |
| **Design Standards** | 1440x900 viewport math, trade palettes, 4px scale, Core Web Vitals | Platform Human Interface Guidelines (HIG), Material 3 | ECMA-376 / ISO-IEC 29500-4 schemas, corporate templates |
| **Status** | **Curated Production Core** (36 skills) | **Device Staging & Skill Home** | **Standalone Tooling Suite** (9 skills) |

---

## 3. Strict Operating Invariant (Workspace Usage)

> [!IMPORTANT]
> **Strict Isolation Law (100% Separate Libraries):**
> `WEB-LLM-SKILLS`, `NATIVE-LLM-SKILLS`, and `TOOLING-LLM-SKILLS` are **100% independent, unrelated libraries** with zero shared dependencies, zero shared tooling, and zero cross-references inside any library.
> Load **only the single relevant collection** in your IDE or AI coding environment depending on your active task:
> - Work on webapps, websites, cloud APIs, and full-stack software: open `WEB-LLM-SKILLS`.
> - Work on mobile and native device apps: open `NATIVE-LLM-SKILLS`.
> - Work on document generation, spreadsheet formulas, slide decks, PDFs, or Anthropic SDK/MCP tooling: reference `TOOLING-LLM-SKILLS`.
