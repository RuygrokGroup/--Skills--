---
name: pm2-setup
description: "Analyze a multi-service project and generate a portable PM2 ecosystem configuration (ecosystem.config.cjs), npm scripts, and runbook docs for detected frontend, backend, and Python services."
metadata:
  invocation: user-workflow
---

# PM2 Service Setup

Inspect a project to detect frontend, API, and worker processes and generate a portable PM2 `ecosystem.config.cjs`, optional Python process wrapper, npm convenience scripts, and runbook documentation.

## Workflow

1. Verify `pm2` availability (`pm2 --version`; instruct user or install `npm install -g pm2` if missing).
2. Scan project manifests (`package.json`, `pyproject.toml`, `go.mod`, `next.config.*`, `vite.config.*`, `nest-cli.json`) to detect services and default ports (`Next.js` `3000`, `Vite` `5173`, `NestJS`/`Fastify`/`Express` `3000`/`4000`, `FastAPI` `8000`, `Go` `8080`; port priority: user explicit > `.env` > framework config > script args > default).
3. Generate cross-platform configuration and optional `package.json` `pm2:*` scripts + `AGENTS.md`/`README.md` ops snippet.

---

## Portable Configuration Templates

### 1. `ecosystem.config.cjs` (Must use `.cjs` even in ESM repos)

```javascript
module.exports = {
  apps: [
    // Next.js / Vite frontend
    {
      name: 'web',
      cwd: './apps/web',
      script: 'node_modules/next/dist/bin/next',
      args: 'dev -p 3000',
      env: { NODE_ENV: 'development' }
    },
    // NestJS / Fastify API (TypeScript/Node)
    {
      name: 'api',
      cwd: './apps/api',
      script: 'npm',
      args: 'run dev',
      env: { NODE_ENV: 'development', PORT: 4000 }
    },
    // Python FastAPI service via portable wrapper
    {
      name: 'worker',
      cwd: './apps/worker',
      script: 'start.cjs',
      env: { PYTHONUNBUFFERED: '1' }
    }
  ]
};
```

> **Cross-Platform Interpreter Note:** Omit hardcoded Windows/OS binary paths (`C:/Program Files/...`) unless the user explicitly targets a custom runtime path — PM2 automatically uses the active `node` in `PATH` on macOS, Linux, and Windows.

### 2. Optional Python Wrapper (`{backend}/start.cjs`)

```javascript
const { spawn } = require('node:child_process');
const py = process.platform === 'win32' ? 'python' : 'python3';
const proc = spawn(
  py,
  ['-m', 'uvicorn', 'app.main:app', '--host', '0.0.0.0', '--port', '8000', '--reload'],
  { cwd: __dirname, stdio: 'inherit', windowsHide: true }
);
proc.on('close', (code) => process.exit(code ?? 0));
```

### 3. Optional `package.json` Convenience Scripts

```json
{
  "scripts": {
    "pm2:start": "pm2 start ecosystem.config.cjs && pm2 save",
    "pm2:stop": "pm2 stop all",
    "pm2:restart": "pm2 restart all",
    "pm2:logs": "pm2 logs",
    "pm2:status": "pm2 status"
  }
}
```

---

## Service Script Reference

| Framework | Script Entry | Default Args |
|---|---|---|
| Vite | `node_modules/vite/bin/vite.js` | `--port {port}` |
| Next.js | `node_modules/next/dist/bin/next` | `dev -p {port}` |
| NestJS | `npm` | `run start:dev` |
| Fastify / Express | `dist/server.js` or `src/server.js` | `—` |
| FastAPI (via `start.cjs`) | `start.cjs` | uvicorn reload on `{port}` |

---

## Post-Setup Documentation (`AGENTS.md` or `README.md`)

When requested, append or update a concise `## PM2 Services` table listing `{Port}`, `{Name}`, `{Type}`, plus standard CLI commands (`pm2 start ecosystem.config.cjs`, `pm2 status`, `pm2 logs`, `pm2 stop all`, `pm2 restart all`, `pm2 save`, `pm2 resurrect`). Never create harness-proprietary `.claude/` command folders or `CLAUDE.md` boilerplate unless explicitly requested.
