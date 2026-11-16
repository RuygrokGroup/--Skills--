---
name: lean-build
description: Build narrow, complete feature slices with strict anti-overengineering constraints. Omit premature configuration, unrequested modes, and abstraction layers while ensuring coherent end-to-end integration.
metadata:
  origin: ECC / Caveman
---

# Lean Build Skill

The Lean Build skill enforces simplicity and prevents architectural bloat during feature implementation. AI agents frequently overengineer by adding speculative configuration options, premature abstraction layers, extra plugin modes, and generalized frameworks when asked for a specific feature. Lean Build ensures the delivered work is complete, narrow, and fits cleanly into the host architecture.

## When to Activate

Trigger this skill whenever:
- Implementing a new feature, endpoint, or product behavior
- Adding an integration slice across client and server
- Translating a product capability or user story into working code
- High risk of scope inflation, boilerplate proliferation, or unnecessary dependencies

## Negative Triggers (When NOT to Use)

- Fixing a bug (use `surgical-patch`)
- Restructuring existing code without adding features (use `safe-refactor`)
- Complex architectural system redesign (use `architect` or `planner`)

---

## The 5 Invariants of Lean Build

1. **Narrow Complete Outcome:** Deliver an end-to-end working path that fulfills 100% of the requested acceptance criteria, but zero speculative "future-proofing".
2. **Reuse Existing Seams:** Fit into the project's established conventions (existing database client, existing HTTP handler patterns, existing state management). Refactor only if the current structure makes clean integration impossible.
3. **No Speculative Abstractions:** Strictly omit:
   - Extra operational modes not explicitly requested
   - Generic provider interfaces where only one implementation exists
   - Complex configuration cascades, environment flag hierarchies, or plugin registries
   - Premature caching or optimization layers
4. **Coherent Vertical Slice:** Never dump all code into a single file or hack a local workaround to avoid touching responsible layers. Follow the existing architecture cleanly from API router $\rightarrow$ service $\rightarrow$ database/client.
5. **Hard Stop Condition:** Stop immediately when the targeted acceptance proof passes.

---

## Step-by-Step Lean Build Protocol

### Phase 1: Clarify Acceptance & Explicit Non-Goals
1. **Derive Core Invariants:** Write down the 2-4 observable behaviors that prove the feature works.
2. **List Explicit Non-Goals:** Explicitly declare what is *out of scope* (e.g. "No multi-tenant routing, no custom webhook retry engine, no theme customizer").

### Phase 2: Trace Responsible Layers
1. **Identify Entry & Storage:** Map the entry point (e.g. route handler) through the domain logic to data storage.
2. **Integrate Along Existing Interfaces:** Use existing models, schemas, and utilities rather than creating parallel helper libraries.

### Phase 3: Implement Minimal Coherent Slice
1. Write minimal code satisfying the contract.
2. Maintain immutability and validate inputs at boundaries.
3. Keep files focused (<400 lines) and functions small (<50 lines).

### Phase 4: Acceptance Proof & Stop
1. Run focused unit or integration test proving the new behavior.
2. Run build check to verify clean compilation.
3. Report the working route/interface and stop tool execution.

---

## Bad vs. Good Example

### [BAD]: Speculative Overengineering
```typescript
// Prompt: "Add an endpoint to send an SMS verification code"
// AI introduces a generic notification engine with multiple providers, pub/sub queues, and factory patterns
export interface NotificationProvider { ... }
export class NotificationManagerFactory { ... }
export class KafkaNotificationQueue { ... }
export class MultiRegionTwilioProvider implements NotificationProvider { ... }
```

### [GOOD]: Lean Build
```typescript
// Uses existing Twilio client and SMS service directly
export async function sendVerificationSms(to: string, code: string): Promise<{ success: boolean }> {
  validatePhoneNumber(to);
  const result = await twilioClient.messages.create({
    to,
    from: process.env.TWILIO_PHONE_NUMBER,
    body: `Your verification code is ${code}`,
  });
  return { success: !!result.sid };
}
```

---

## Lean Build Checklist
- [ ] Explicit non-goals identified before writing code
- [ ] No unrequested configuration options, flags, or provider abstractions
- [ ] Follows established codebase patterns and folder structures
- [ ] Passes focused unit/integration acceptance test
- [ ] Stopped execution as soon as acceptance criteria were satisfied
