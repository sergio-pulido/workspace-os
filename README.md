# Workspace OS

A reproducible multi-repo developer workspace.

This repository is the **workspace shell** you open in Cursor, Windsurf, VS Code, Antigravity, Codex, and similar tools when you want shared context across many repositories.

It is **not** the canonical source of engineering standards or agent runtime logic.

## The 3-repo model

### 1. `workspace-os` (this repo)
Owns:
- workspace-level `AGENTS.md`
- shared IDE/root context
- bucket structure like `clients/`, `products/`, `experiments/`, `tools/`, `runs/`
- workspace conventions and routing rules
- cross-repo reports and migration docs
- local helper scripts and bootstrap glue

### 2. `engineering-os-v1`
Canonical source for:
- engineering and development standards
- policies
- templates
- scaffolds
- repo and workspace blueprints
- agent execution standards at the governance level

### 3. `agent-harness-kit`
Canonical source for:
- executable agent runtime
- `.agents/skills`
- `.pi/`
- prompts, extensions, adapters, eval hooks
- provider sync and runtime integration

## Design rules

- The workspace repo provides **context and structure**, not product truth.
- Each real project under `clients/`, `products/`, `experiments/`, `oss/`, `infra/`, or `tools/` remains its **own git repository**.
- Bucket folders are tracked here, but their contents are gitignored by this repo.
- Standards should live in `engineering-os-v1`.
- Runtime agent assets should live in `agent-harness-kit`.

## Expected sibling paths

By default the bootstrap script expects:

- `../engineering-os-v1`
- `../tools/agent-harness-kit`

It can then create local convenience symlinks:
- `refs/engineering-os-v1`
- `refs/agent-harness-kit`
- `.agents`

## Directory layout

```text
workspace-os/
  AGENTS.md
  README.md
  WORKSPACE_AGENT_ROUTING.md
  WORKSPACE_CONVENTIONS.md
  .codex/
  docs/
  migration-inbox/
  scripts/
  refs/
  active/
  archive/
  clients/
  products/
  experiments/
  oss/
  infra/
  tools/
  runs/
```

## Tracked vs ignored

Tracked here:
- bucket folders themselves
- bucket `README.md`, `.gitignore`, `.gitkeep`
- workspace docs, prompts, scripts, root guidance
- `migration-inbox/` snapshots for legacy material pending consolidation

Ignored here:
- actual repo contents inside the buckets
- run outputs
- local convenience symlinks like `.agents` and `refs/*`
- generated structure snapshots

## Bootstrap

```bash
./scripts/bootstrap-workspace.sh
make doctor
```

## Migration intent

This repo replaces the old ad-hoc `dev/` root control layer.

- useful execution and standards material from `agent-development-os` should be folded into `engineering-os-v1`
- harness-specific runtime material should stay in `agent-harness-kit`
- cross-repo reports belong under `docs/reports/`
- legacy source material pending review can live under `migration-inbox/`

See:
- `docs/workspace/TARGET_ARCHITECTURE.md`
- `docs/workspace/MIGRATION_BLUEPRINT.md`
