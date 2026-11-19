# NATIVE-LLM-SKILLS — Device & Mobile Application Skill Collection

> **Repository:** `NATIVE-LLM-SKILLS`  
> **Domain:** Native Device, Mobile, and Desktop Applications  
> **Target Harnesses:** **Google Antigravity**, **Cursor IDE**, and **Claude Code**  
> **Status:** Active Staging & Skill Home

---

## 1. Overview

`NATIVE-LLM-SKILLS` is the dedicated repository for all native device, mobile, and client-side operating system engineering within **Ruygrok Group**. 

It is completely decoupled from `WEB-LLM-SKILLS`, ensuring that device-specific rules, APIs, and patterns (touch targets, gesture handlers, native bridges, Apple Intelligence, Android lifecycle) never pollute web applications.

---

## 2. Active Scope & Tech Stacks

- **Cross-Platform Mobile:** React Native, Expo, React Navigation, Offline SQLite, Device Hardware APIs
- **On-Device AI & Native Craft:** Apple FoundationModels framework, Apple Liquid Glass Design system
- **Baseline Rigor:** Common engineering rules (strict TDD, verification loop, anti-sycophancy protocol, git workflow)
- **Staging Roadmap:** Dedicated expansion for pure native Swift/SwiftUI and Android Kotlin/Jetpack Compose suites

---

## 3. Directory Structure & Multi-Harness Layout

```
NATIVE-LLM-SKILLS/
├── README.md                          <-- This architecture guide
├── .gitignore                         <-- Git ignore rules for mobile/device files
├── .cursor/
│   └── rules/                         <-- Cursor IDE rule triggers (.mdc)
│       ├── common-*.mdc               <-- 11 shared baseline rules (anti-sycophancy, TDD, review, git)
│       ├── react-native-*.mdc         <-- React Native accessibility, style, hooks, perf, security
│       ├── foundation-models-on-device.mdc
│       ├── liquid-glass-design.mdc
│       └── react-native-patterns-skill.mdc
├── rules/
│   ├── common/                        <-- Standalone baseline rules (anti-sycophancy, testing, git)
│   └── react-native/                  <-- React Native & Expo conventions
│       ├── accessibility.md
│       ├── coding-style.md
│       ├── hooks.md
│       ├── patterns.md
│       ├── performance.md
│       ├── production-readiness.md
│       ├── security.md
│       └── testing.md
└── skills/                            <-- Canonical skill home (Claude Code & Antigravity)
    ├── foundation-models-on-device/   <-- Apple FoundationModels framework (iOS 26+ on-device LLM)
    ├── liquid-glass-design/           <-- Apple Liquid Glass Design system (iOS 26 SwiftUI/UIKit)
    └── react-native-patterns/         <-- React Native architecture, navigation, state, and offline
```

---

## 4. Usage Instructions

Open or upload this repository to your IDE or AI assistant workspace **only when working on native device or mobile applications**.

For web applications, cloud APIs, and platform websites, open `WEB-LLM-SKILLS` instead.
