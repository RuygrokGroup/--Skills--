---
name: 07-ops--open-source-release-audit
description: "Unified open-source lifecycle specialist. Handles clean repository staging, credential sanitization across common secret patterns, packaging hygiene, LICENSE/CONTRIBUTING authoring, and PASS/FAIL/WARN release readiness audits."
disable-model-invocation: true
metadata:
  invocation: user-workflow
---

# Open-Source Lifecycle Manager

Prepare private or internal repositories for clean, secure open-source releases without leaking secrets, internal endpoints, or proprietary history.

## 1. Clean Staging & Environment Scrubbing

1. Export/copy tracked source to a clean staging directory (`git archive` or filtered copy), stripping `.git/` history containing historical secrets, local `.env*` files, `node_modules`, build caches, and private internal fixtures.
2. Replace corporate domains, internal IP subnets (`10.*`, `192.168.*`, Tailscale/VPN hostnames), and proprietary tenant names with environment variables or `.example` placeholders.
3. Author `.env.example` documenting every required key with safe non-secret placeholder descriptions.

## 2. Independent Secret & Sanitization Audit

Run deterministic secret scans across all staged files before release:

```bash
# Common API key, private key, and credential prefix scan
grep -rnE "(sk-[A-Za-z0-9_-]{16,}|gh[pousr]_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]+|AIza[0-9A-Za-z_-]{35}|-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----|postgres(ql)?:\/\/[^:]+:[^@]+@)" .
```

If `gitleaks` or `trufflehog` is installed locally, also run `gitleaks detect --no-git --source .`.

Verify manually:
- Zero local `.npmrc` / `.pypirc` auth tokens, AWS credential files, GCP service-account JSONs, `.pem`/`.p12` certs, or JWT signing secrets exist anywhere in staged output or release tarballs.
- Any package manifest `files` allowlist excludes internal tests, scratch folders, or private fixtures (if using npm/PyPI).

## 3. Packaging & Documentation Checklist

- **`README.md`:** Clear problem statement, architecture summary, verified install & quickstart commands, config env table.
- **Licensing & Community:** Explicit OSI-approved `LICENSE` (MIT / Apache-2.0 matching dependency licenses), `CONTRIBUTING.md`, and `SECURITY.md` (vulnerability disclosure contact).
- **Agent & Repo Hygiene:** Keep project instructions portable (`README.md` / repo-level guidance files) without personal local paths (`/Users/...`, `C:/Users/...`).

## 4. Release Readiness Report (`PASS / FAIL / WARN`)

```text
OPEN-SOURCE RELEASE AUDIT: <repo-name>
Status: [PASS | FAIL | WARN]

[CRITICAL / FAIL] Leaked secret or private credential (<file>:<line>)
[WARN] Missing LICENSE / SECURITY.md / internal .example domain check (<file>)
[PASS] Clean working export; 0 secret pattern matches across N files
```
