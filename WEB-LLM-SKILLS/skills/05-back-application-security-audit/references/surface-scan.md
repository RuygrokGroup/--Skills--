# Agent, MCP & Repository Surface Security Scan

Audit agent configs, permissions, MCP integrations, and secret surfaces manually or alongside your repository security scanner.

---

## High-Confidence Active Surface Checklist

1. **Secrets & Credentials:** Scan source code, config files, scripts, and git-tracked templates for leaked tokens, private keys, connection strings, or inline credentials.
2. **Permissive Execution Boundaries:** Flag wildcard shell permissions, disabled TLS verification, or broad container privileges.
3. **MCP Servers & Headless Browser Agents:** Audit any MCP config defining shell execution, unrestricted filesystem write access, unpinned external `npx` packages, or unauthenticated remote transport. For headless browser tools (e.g. `obscura`), flag `--allow-private-network` (`OBSCURA_ALLOW_PRIVATE_NETWORK=1`) passed to untrusted/external URLs (SSRF bypass), non-loopback CDP/MCP binds without auth tokens, and unisolated `--storage-dir` cookie reuse across untrusted origins.
4. **Untrusted Content Ingestion:** Confirm agent skills, webhooks, fetched markdown/snapshots (`--dump markdown`, `browser_snapshot`), and document parsers treat external text as untrusted data rather than executable instructions.
5. **Dependencies:** Run `npm audit --audit-level=high`, `pip-audit`, `cargo audit`, or `govulncheck ./...` as applicable.

*(Separate benign documentation/template `.env.example` patterns into a lower-confidence inventory rather than mixing them with live critical findings.)*

## Audit Report Output Contract
1. Overall security summary & count by severity (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`)
2. Concrete critical/high findings with exact `file:line`, exploit impact, and exact fix
3. Prioritized remediation order + verification re-scan results after applying fixes
