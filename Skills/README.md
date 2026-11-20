# Ruygrok Group — LLM Skill Repositories

> **Root Workspace Directory:** `Skills/`  
> **Target Harnesses:** **Google Antigravity**, **Cursor IDE**, and **Claude Code**  
> **Architecture:** Zero-Dependency, Domain-Isolated Skill Collections

---

## 1. Overview & Structure

This directory houses the unified, specialized LLM skill collections for **Ruygrok Group** software engineering. To eliminate prompt pollution, avoid rule collisions, and optimize context window budgets, capabilities are divided into two completely decoupled, self-contained repositories:

```
Skills/
├── README.md                      <-- Root directory architecture and workspace routing
├── WEB-LLM-SKILLS/                <-- Platform Web Stack (Websites, Webapps, Cloud Backend)
└── NATIVE-LLM-SKILLS/             <-- Device Applications (iOS, Android, React Native, macOS)
```

---

## 2. The Two Universes

| Dimension | `WEB-LLM-SKILLS` | `NATIVE-LLM-SKILLS` |
| :--- | :--- | :--- |
| **Primary Domain** | **Platform Infrastructure & Web Engineering** | **Native Device & Mobile Applications** |
| **Application Targets** | Websites (SSR/ISR) & Webapps (SPA), Cloud Services | iOS, Android, macOS, Mobile Device Applications |
| **Frontend Technologies** | Next.js 15+ App Router, React 19, Tailwind CSS, TypeScript | Swift, SwiftUI, Kotlin, Jetpack Compose, React Native, Expo, Flutter |
| **Backend & Cloud** | NestJS on Fastify (AWS Lambda), Neon Postgres, Drizzle, Rust, Python, Go, Cloudflare Workers & R2 | Local SQLite, Cloudflare R2 Presigned URLs, On-Device AI models |
| **Design Standards** | 1440x900 viewport math, trade palettes, 4px scale, Core Web Vitals (LCP, INP, CLS) | Platform Human Interface Guidelines (HIG), Material 3, native gestures |
| **Status** | **Curated & Tested Production Core** (23 agents, 34 commands, 43 skills, 47 rules) | **Device Staging & Skill Home** (React Native rules, on-device AI skills, Liquid Glass design) |

---

## 3. Strict Operating Invariant (Workspace Usage)

> [!IMPORTANT]
> **Strict Isolation Law (Never Upload Both):**
> Upload or open **either** `WEB-LLM-SKILLS` **or** `NATIVE-LLM-SKILLS` in your IDE or AI coding environment depending on your active task — **never load both simultaneously**.
>
> Both repositories are 100% self-contained and share **zero cross-repo dependencies, symlinks, or parent imports**. Opening them independently guarantees zero rule collisions (e.g. React Web DOM vs React Native StyleSheet) and maximum reasoning precision.
