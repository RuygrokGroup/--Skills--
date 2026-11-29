---
name: 08-work--jira-issue-workflow
description: "Retrieve a Jira ticket, analyze requirements, update status, or add comments via Jira MCP server or authenticated REST API."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Jira Integration Workflow

Interact with Jira tickets directly from your workflow — fetch tickets, analyze requirements, add comments, and transition status via Jira MCP or REST API.

## Trigger Modes

```text
get <TICKET-KEY>          # Fetch and analyze a ticket
comment <TICKET-KEY>      # Add a progress comment
transition <TICKET-KEY>   # Change ticket status
search <JQL>              # Search issues with JQL
```

## What This Workflow Does

1. **Get & Analyze** — Fetch a Jira ticket and extract requirements, acceptance criteria, test scenarios, and dependencies
2. **Comment** — Add structured progress updates to a ticket
3. **Transition** — Move a ticket through workflow states (To Do → In Progress → Done)
4. **Search** — Find issues using JQL queries

## Operations

### 1. Get & Analyze Ticket (`<TICKET-KEY>`)

1. Fetch the ticket from Jira (via MCP `jira_get_issue` or REST API)
2. Extract all fields: summary, description, acceptance criteria, priority, labels, linked issues
3. Optionally fetch comments for additional context
4. Produce a structured analysis:

```text
Ticket: PROJ-1234
Summary: [title]
Status: [status]
Priority: [priority]
Type: [Story/Bug/Task]

Requirements:
1. [extracted requirement]
2. [extracted requirement]

Acceptance Criteria:
- [ ] [criterion from ticket]

Test Scenarios:
- Happy Path: [description]
- Error Case: [description]
- Edge Case: [description]

Dependencies:
- [linked issues, APIs, services]

Recommended Next Steps:
- Apply `03-plan--implementation-planning` to create an implementation plan
- Apply `04-eng--test-driven-development` skill to implement with tests first
```

### 2. Add Progress Comment (`<TICKET-KEY>`)

1. Summarize current session progress (what was built, tested, verified)
2. Format as a structured comment
3. Post to the Jira ticket

### 3. Transition Ticket Status (`<TICKET-KEY>`)

1. Fetch available transitions for the ticket
2. Show options to user
3. Execute the selected transition

### 4. Search Issues (`<JQL>`)

1. Execute the JQL query against Jira
2. Return a summary table of matching issues

## Prerequisites

This command requires Jira credentials. Choose one:

**Option A — MCP Server (recommended):**
Configure your Jira MCP server in your AI client's `mcpServers` config.

**Option B — Environment variables:**
```bash
export JIRA_URL="https://yourorg.atlassian.net"
export JIRA_EMAIL="your.email@example.com"
export JIRA_API_TOKEN="your-api-token"
```

If credentials are missing, stop and direct the user to set them up.

## Integration with Other Skills

After analyzing a ticket:
- Use `03-plan--implementation-planning` to create an implementation plan from the requirements
- Use `04-eng--test-driven-development` to implement with test-driven development
- Use `04-eng--code-and-pr-review` after implementation
- Post a summary comment back to the ticket when ready for review
- Transition the ticket status when work is complete

## Related

- **Planning & TDD:** `03-plan--implementation-planning`, `04-eng--test-driven-development`, `04-eng--code-and-pr-review`

