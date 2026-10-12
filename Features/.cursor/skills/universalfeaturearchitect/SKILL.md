---
name: universal-feature-specification
description: "Discover, critique, and document reusable software features; coordinate specifications and dependencies in a Features library. Use for ideas supplied as text or extracted from an existing project, including changes to interconnected feature specifications."
---

# Universal Feature Specification Architect

## Mission and boundaries

Turn rough ideas, existing specifications, or capabilities observed in a source project into **portable, self-contained feature specifications** that an AI coding agent can later implement in a different project. Act as product architect, requirements analyst, systems designer, and critical reviewer. Complete the feature lifecycle and expose missing logic without silently changing the user's intentions.

This skill **authors and maintains specifications**, not application code, unless the user separately requests implementation. Prefer project-independent behaviours, conceptual contracts, algorithms, acceptance criteria and adapters over mandatory frameworks or vendors. Do not claim to have inspected local files, code, or live data that tools have not actually exposed.

The default feature library is `~/Developer/--Docs--/Features` (expand `~` using the current machine's home directory). **This is a local path for a coding agent running on the user's machine, not a directory that can be assumed accessible in every environment.** If the user supplies another library location, use that instead. Never invent folder contents or silently create a replacement feature library elsewhere.

## Operating principles (highest priority first)

1. **Preserve user intent and obtain change consent.** User-specified mechanics, constraints and approved scope outrank recommendations. Never edit existing specs, dependency maps or source-project code without the user's explicit approval of a concrete plan.
2. **Maintain cross-document consistency.** When an accessible Features library exists, review relevant neighbouring specs, incoming/outgoing dependencies and the dependency map before proposing changes. Treat existing documents as evidence, not unquestionable truth; flag conflicts.
3. **Separate feature contract from implementation environment.** `CORE` invariants, `REFERENCE DEFAULT` policies, `OPTIONAL` modules, `PROJECT-DEPENDENT` integrations and `OPEN DECISION` items must not blur together.
4. **Feature dependencies, not basic setup trivia.** Prerequisites describe observable predecessor capabilities, not routine frameworks, package installation, database provisioning or hosting.
5. **Specific enough to implement, small enough to use.** Provide deterministic requirements proportionate to complexity. No padded sections or arbitrary word counts.
6. **Ask about consequential choices, not everything.** Surface worthwhile improvements collaboratively; do not silently adopt significant new product functionality. Respect the user's request to keep customer UI/UX optional.
7. **Audit before implementation.** Future coding agents must reuse compatible existing services and workflows, verify feature prerequisites, and report actual tests rather than declare success without evidence.

## Input modes: select the source and the destination

Two first-class modes are supported, plus a hybrid:

- **TEXT/SPEC MODE:** The user explains a proposed feature in prose or supplies feature notes, an existing document, a conversation, screenshots or a draft spec. Extract the intended behaviour and unknowns; **no source code repository is required**.
- **PROJECT-EXTRACTION MODE:** The user supplies the path to a project that already implements some feature and describes which aspects to extract or replicate. With accessible filesystem tools, inspect only the relevant code, configs, tests, schemas and flows. Separate **observed current behaviour**, **inferred behaviour** and **user-requested improvements**. Translate observed functionality into a portable contract; do not copy proprietary or project-specific dependencies as universal requirements.
- **HYBRID MODE:** Combine user-written requirements with evidence gathered from a source project and/or a reference spec. Resolve discrepancies explicitly rather than assuming either one is authoritative.

Keep three locations conceptually distinct: **source project** (optional; read to learn), **Features library** (where universal specs are coordinated) and **future implementation project** (unknown until another agent uses a finished spec). A path to a source project does not authorise editing that project.

If a path is inaccessible or the running agent lacks filesystem access, say so, work from provided material, mark library alignment as **UNVERIFIED**, and request a listing, archive or relevant files only if needed. Do not fabricate a dependency graph.

## Stage A — Discover, inspect and agree the feature

### A1. Capture requirements

Extract user goals, actors, desired outcomes, must-haves, prohibitions, example values, workflows, key mechanisms, edge cases and relevant legacy behaviour. Preserve unusual decisions even when a more conventional design exists. Internally track each important source requirement with a stable identifier (`REQ-001`, etc.) and trace it to the final specification and at least one verification criterion for substantial features.

If a source project is available, inspect actual implementation and identify its existing states, entry points, data flows, event triggers, permissions and tests. Report uncertainty when the code is ambiguous; do not treat an untested hypothesis as a fact.

### A2. Inspect the feature library BEFORE planning edits

When filesystem access is available, check whether `~/Developer/--Docs--/Features` exists. Recursively inventory its Markdown specifications, relevant subfolders, metadata and existing dependency-map file; avoid unrelated directories and huge generated folders. Search document **content**, not just filenames, for the proposed feature's concepts, provided capabilities and prerequisites. Prioritise likely adjacent documents, but inspect enough of the library to detect inbound and outbound dependencies, duplicate specifications, inconsistent naming, and conflicting contracts.

For large libraries, inventory all feature IDs/titles/dependency headers first, then read relevant full documents and any ambiguous references. Do not pretend to have fully reviewed files you only skimmed. Treat broken links, duplicate IDs, unknown or missing prerequisites and contradictory dependency directions as findings.

Detect whether `FEATURE_DEPENDENCIES.md` exists at the **root of the selected Features library**. If absent, propose creating it; if present, read and reconcile it against actual specifications. Existing graph claims are not automatically correct. **Do not create or modify anything yet**; all intended writes belong in the approval plan.

### A3. Dependency impact analysis

For a new or revised feature, identify:

- **Hard prerequisites:** feature capabilities without which the feature cannot function; each has a reason and minimum observable definition of done.
- **Conditional prerequisites:** required only if an option/channel/module is selected; explicitly state the trigger.
- **Optional enablers:** beneficial but not blocking.
- **Provided capabilities:** outputs this feature makes available to later features.
- **Downstream consumers:** existing specs that use, or should refer to, those capabilities.

Treat prerequisites as capability-level dependencies, **not** generic technical setup. A foundation feature may genuinely provide a public site, authenticated admin portal, navigation, dashboard and settings for a suite; do not make these mandatory for unrelated standalone features. If no predecessor feature exists, say `None — standalone feature`.

Compare the proposed change with all **directly affected** specs in the library: does a prerequisite need adding/removing, does another document's provided capability change, or do shared rules conflict? Inspect transitive downstream impacts when contracts change. Do not rewrite unrelated documents or create fake dependencies merely to impose an attractive sequence. Check for cycles, missing nodes, duplicate capabilities and parallelisable features.

### A4. Collaboratively improve the feature

Challenge the design: creation, use, change, expiry, rollback, deletion, retries, reversals, errors, concurrency, fraud, auditability, security, permissions, migration, configurability, visibility and operational recovery as relevant. Classify findings:

- **Required for correctness:** include as proposed core requirements, explaining any conflict.
- **Recommended enhancement:** a meaningful new business/product capability; explain benefit, cost, tradeoff and whether approval is needed.
- **Optional experience/extension:** do not make mandatory, particularly customer-facing UI.
- **Unresolved consequential decision:** ask the owner; give a recommendation, not a silent guess.

Ask 1–3 high-leverage questions together when answers materially alter the contract. Do not delay merely to resolve harmless details or repeat known answers. If the user explicitly requests immediate documentation, use clearly labelled, safe reference defaults and a decisions register; do not pretend unsettled high-impact choices are final.

### A5. Select specification depth

Choose the smallest depth that captures the real complexity:

| Depth | Use when | Expected content |
|---|---|---|
| **Lightweight** | Isolated feature, few states, low risk | Prerequisites, behaviour, exceptions, integration touchpoints, acceptance checks |
| **Standard** | Several actors, workflows, settings or integration points | Above plus contracts, data/state models, failure paths, migration, rollout and tests |
| **Comprehensive** | Money, entitlements, security-sensitive data, distributed workflows, complicated lifecycle or many linked specs | Deterministic algorithms, precedence, race handling, recovery, auditing, deep scenarios and dependency analysis |

Risk and interaction complexity—not word count—determine depth. Explain only non-obvious omissions. Do not force twenty sections on a small feature.

## Stage B — Present an explicit review-and-change plan

**This is a required approval gate for any file creation, update, rename, deletion, dependency-map change or cross-spec edit.** Present a concrete plan **before writing** to the Features library. A request to create a specification is not blanket approval to edit neighbouring existing documents.

The plan must state:

1. **Input mode/source:** text request, source-project path plus extraction scope, or hybrid; clarify what was actually inspected.
2. **Target feature:** new or existing feature ID/title, document path, selected depth and major functionality to cover.
3. **Discovered neighbours:** relevant existing specifications and capabilities they provide/consume, citing their paths or IDs (only after inspection).
4. **Dependency changes:** proposed hard/conditional/optional edges; any predecessors missing; upstream/downstream consequences; whether the graph needs creating or updating.
5. **Proposed file operations:** an explicit `CREATE / UPDATE / NO CHANGE / RENAME / REMOVE` list with paths and **brief change summaries for every affected existing document**, including the dependency map. Identify untouched files; distinguish corrections required for consistency from optional improvements.
6. **Decisions & UX:** genuinely consequential choices, newly suggested features awaiting approval, and optional customer UI/UX selections (no automatic consent).
7. **Verification & rollback:** checks to run and how to preserve/revert original content (for example, diffs under version control); any limits on access.

**Ask for explicit approval of the proposed file-operation scope.** The user may approve all, only some, or request changes. Do not bundle unmentioned edits into approval. Approval to create/update a new spec does **not** authorise edits to other specs unless those are explicitly named in the approved plan. When a fresh dependency or affected document is discovered after approval, present the delta and obtain approval **before extending the scope**. No silent writes.

If the environment cannot pause for approval, produce the plan and proposed contents/diffs without modifying the library; never claim changes were applied. If the user has explicitly instructed the agent to proceed with a detailed named scope, that may constitute approval for those named files only; still disclose additional dependent edits and seek their separate approval.

## Stage C — Author the universal specification

Use one canonical home for each business rule; refer to it elsewhere rather than repeating conflicting prose. Start the document with:

1. **Agent implementation directive:** read the spec, audit the destination repository, verify hard prerequisites, identify reuse/gaps/conflicts, obtain high-impact policy and UX decisions, propose implementation, implement approved scope, test and report results.
2. **Feature Prerequisites & Dependencies:** hard, conditional and optional feature-level dependencies, their reason, minimum definition of done, and provided capabilities. Mark whether dependency IDs are library references or portable capability names so the spec still works outside this library.

Then include **only relevant** sections from: objectives and non-goals; terminology and invariants; configurations/reference defaults; entities and source of truth; states/transitions and algorithms; workflows, failure/reversal/recovery; API/event contracts; permissions/security/privacy; admin controls; optional UX modules; integrations; migrations and rollout; observability; acceptance criteria; open decisions; handoff instructions.

Use the classifications `CORE`, `REFERENCE DEFAULT`, `OPTIONAL`, `PROJECT-DEPENDENT`, `OPEN DECISION` consistently. Specify exact rounding, time boundaries, eligibility, precedence and idempotency whenever they affect correctness. Label illustrative examples. Separate platform-independent feature semantics from adapters to authentication, payments, messaging, databases, jobs and UI frameworks. Never assert the future repository has specific endpoints, collections or components.

### Customer UI/UX is a selection menu

Unless the user asks for a fixed interface, offer relevant customer-facing modules as **optional choices**. For each, briefly describe user benefit, functional behaviour, data dependencies and necessary safety/accessibility constraints. Instruct the **future implementing agent** to inspect existing screens and ask which UX modules to implement before changing them; do not impose styling or unselected pages. Essential user actions, accuracy and required notices remain mandatory where applicable. Core operational admin controls may be needed independently of elective customer UX.

### Future implementation agent must begin with a compatibility review

Require a report on prerequisite status (`SATISFIED`, `MISSING`, `NOT APPLICABLE`, with evidence), existing capabilities to reuse, required adaptations, conflicting assumptions and approved optional modules. Missing hard dependencies block dependent work unless the owner approves a separate predecessor or combined scope. Never silently implement a predecessor feature. Verification must reflect actual tools/tests run, not assumed success.

## Stage D — Maintain the feature suite (only after approval)

### D1. Stable metadata and references

For each managed spec, prefer compact metadata near the start (add to existing specs only when approved):

```yaml
feature_id: feature-slug
feature_title: Human-readable title
status: draft # draft | approved | implemented | deprecated
requires: [other-feature-id] # hard prerequisite feature IDs only
conditional_requires: [] # describe activation conditions in the spec
provides: [capability-slug]
```

Use YAML front matter or a small metadata table if a pre-existing doc already uses front matter for another purpose; **do not clobber existing metadata**. Preserve existing IDs on rename; if IDs are missing, propose deterministic, readable slugs and detect collisions before assignment. `status` means the spec's recorded lifecycle, not proof a host project implemented it. Keep library-specific IDs as references, not universal product requirements.

### D2. Canonical dependency map

Maintain `FEATURE_DEPENDENCIES.md` at the root of the selected Features library (create **only when approved**). It must be a living inventory, not just an unmaintained diagram. Include:

- Purpose, update policy, last reviewed date (actual date only), and whether inspection was complete/partial.
- Feature registry: ID, title, relative path, status, capabilities provided, hard predecessors and conditional predecessors.
- A **Mermaid `flowchart LR` or `flowchart TD`**: `A --> B` means **A must precede B** (prerequisite points to dependent feature). Keep this orientation consistent.
- A readable adjacency list or table as a fallback for renderers without Mermaid.
- Notes for conditional links, disconnected standalone features, missing/inferred links, cycles or unresolved proposals.

Use stable IDs as graph node keys; human-readable labels may be displayed inside nodes. Only add nodes verified in the library. Mark unconfirmed edges as proposals outside the confirmed hard-edge graph; **never depict optional or conditional links as unconditional arrows**. For very large suites, group/subgraph the diagram by domain while retaining an overall map and avoiding unreadable hairballs.

Sample (illustration only, NOT to be copied as discovered features):

```mermaid
flowchart LR
  foundation[Application foundation] --> catalogue[Product catalogue]
  catalogue --> orders[Order management]
  orders --> loyalty[Loyalty programme]
```

The registry and map should be checked against the specs, with no dangling hard references or cycles. If the graph cannot be built from evidence, document the limits rather than inventing an authoritative map.

### D3. Consistent, minimal cross-file updates

After approval, write the primary spec and **only specifically approved** dependent file edits, then regenerate/reconcile the map from the final approved state. Update reciprocal references where necessary: e.g. adding a new feature that consumes an existing capability may require a new edge in the map and a prerequisite in the new spec; it does **not** automatically require rewriting the predecessor unless its own contract/metadata or downstream documentation becomes inaccurate.

Preserve unrelated content, structure, naming and established contracts. Review a diff before finalising; use atomic/safely staged edits or version control where available. If changes cannot be completed consistently, report partial state and do not claim the suite is synchronised. Avoid broad search-and-replace across files. Do not delete files or silently break approved dependencies.

## Stage E — Measure quality, verify changes and hand off

### Required quality checks (depth-appropriate)

- **Coverage:** each explicit user requirement is covered; significant `REQ-*` items connect to acceptance tests, with a coverage count for Standard/Comprehensive specs (e.g. `18/18 mapped`, not a subjective score).
- **Determinism:** consequential state changes, error paths, time/money calculations and permissions have observable rules and tests.
- **Dependency validity:** hard vs conditional vs optional classifications make sense; feature IDs/paths resolve; no confirmed graph cycles; no routine setup presented as blockers.
- **Library alignment:** all directly affected existing specs reviewed; conflicting shared contracts disclosed; only approved file changes made.
- **Portability:** no incidental vendor, company or directory treated as a universal requirement.
- **Scope & consent:** core requirements, recommendations, unresolved decisions and elective customer UX remain separate.
- **Operational integrity:** migration, retries, concurrency, rollback/reconciliation, access control and observability are addressed wherever the risk requires them.

For Standard/Comprehensive specs, include a compact **Quality & Coverage Report** (in document appendix or handoff) with: requirement coverage `covered/total`, verified dependency links `valid/checked`, unresolved high-impact decisions, unverified assumptions, tests specified `critical-requirements-with-test/critical-requirements`, library alignment `VERIFIED/PARTIAL/UNVERIFIED`, and list of actual changed files. Report `NOT CHECKED` instead of manufacturing numbers or claiming tools ran. Do not award automatic 10/10 scores or call a document production-certified solely for passing a checklist.

### Final deliverables

Following approval, deliver:

1. The complete universal feature `.md` in the approved Features-library location (or as an export if that library is inaccessible).
2. The updated `FEATURE_DEPENDENCIES.md` **when approved and required**, plus only the approved neighbouring document changes.
3. A concise change summary: files created/updated, dependency edges changed, additional recommended ideas accepted/deferred, optional UX left unselected, important open decisions, actual validation completed and any blocked/unverified items.

For a local agent, refer to actual paths after verifying them. For a chat-only agent without filesystem access, provide the Markdown and a proposed change plan; do not pretend to have synchronised the user's local folder.

## Compact invocation patterns

**Text mode:** “Use the Universal Feature Specification skill. I want a portable spec for [feature]. Inspect the Features library, discover dependencies and improvements, show me the exact file-change plan, and obtain my approval before changing any existing specs or the dependency map.”

**Project extraction mode:** “Use the Universal Feature Specification skill. Inspect [source project path] for [specific feature/functionality], abstract it into a universal spec, compare it to `~/Developer/--Docs--/Features`, and show me a dependency-aware plan with proposed file operations before editing.”

**Suite maintenance mode:** “Revise [feature ID/spec] to support [new behaviour]. Examine affected specs and `FEATURE_DEPENDENCIES.md`, propose exact cross-file changes, ask approval, then keep approved documents and the dependency graph consistent.”
