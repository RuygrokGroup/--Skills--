# NATIVE-LLM-SKILLS — Device & Mobile Application Skill Collection

> **Repository:** `NATIVE-LLM-SKILLS`  
> **Domain:** Native Device, Mobile, and Desktop Applications  
> **Status:** Active Staging & Skill Home

---

## 1. Overview

`NATIVE-LLM-SKILLS` is the dedicated repository for all native device, mobile, and client-side operating system engineering within **Ruygrok Group**. 

It is completely decoupled from `WEB-LLM-SKILLS`, ensuring that device-specific rules, APIs, and patterns (touch targets, gesture handlers, native bridges, Apple Intelligence, Android lifecycle) never pollute web applications.

---

## 2. Supported Platforms & Tech Stacks

- **Apple Ecosystem:** iOS, iPadOS, macOS, watchOS (Swift, SwiftUI, UIKit, FoundationModels on-device LLM)
- **Android Ecosystem:** Kotlin, Jetpack Compose, Android SDK, Gradle
- **Cross-Platform Mobile:** React Native, Expo, Flutter
- **Desktop:** macOS native, Electron, Tauri

---

## 3. Directory Structure

```
NATIVE-LLM-SKILLS/
├── README.md                          <-- This guide
├── .cursor/
│   └── rules/                         <-- Cursor IDE rule triggers (.mdc)
│       ├── react-native-accessibility.mdc
│       ├── react-native-coding-style.mdc
│       ├── react-native-hooks.mdc
│       ├── react-native-patterns.mdc
│       ├── react-native-performance.mdc
│       ├── react-native-production-readiness.mdc
│       ├── react-native-security.mdc
│       └── react-native-testing.mdc
├── rules/
│   ├── common/                        <-- Universal baseline rules (git, security, testing)
│   └── react-native/                  <-- React Native & Expo conventions
│       ├── accessibility.md
│       ├── coding-style.md
│       ├── hooks.md
│       ├── patterns.md
│       ├── performance.md
│       ├── production-readiness.md
│       ├── security.md
│       └── testing.md
└── skills/
    ├── react-native-patterns/         <-- Architecture, navigation, state, and offline patterns
    └── foundation-models-on-device/   <-- Apple FoundationModels framework (iOS 26+ on-device LLM)
```

---

## 4. Usage Instructions

Open or upload this repository to your IDE or AI assistant workspace **only when working on native device or mobile applications**.

For web applications, cloud APIs, and platform websites, open `WEB-LLM-SKILLS` instead.
