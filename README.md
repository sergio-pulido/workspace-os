# Workspace OS

A reproducible multi-repo developer workspace.

This repository is the **workspace shell** you open in Cursor, Windsurf, VS Code, Antigravity, Codex, and similar tools when you want shared context across many repositories.

It is **not** the canonical source of engineering standards or agent runtime logic.

See also:
- `PLAN.md` — workspace-shell objective, scope, and near-term plan
- `TASKS.md` — current workspace-shell follow-up tasks
- `WORKSPACE_AGENT_ROUTING.md` — routing rules for agents operating from the workspace root
- `WORKSPACE_CONVENTIONS.md` — bucket taxonomy and ownership conventions

## The 3-repo model

### 1. `workspace-os` (this repo)
Owns:
- workspace-level `AGENTS.md`
- shared IDE/root context
- bucket structure like `clients/`, `products/`, `experiments/`, `oss/`, `external/`, `infra/`, `tools/`, and `runs/`
- workspace conventions and routing rules
- cross-repo reports and workspace architecture docs
- machine-readable workspace inventory in `catalog/` (`repos.yaml`, `owners.yaml`, `active.yaml`, `repo-commands.yaml`)
- local helper scripts and bootstrap glue

### 2. `delivery-foundry`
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
- Each real project under `clients/`, `products/`, `experiments/`, `oss/`, `external/`, `infra/`, or `tools/` remains its own git repository.
- `oss/` is for open-source repos you may actively fork, patch, or contribute to.
- `external/` is for upstream/reference clones that are usually **read-only unless a task explicitly requires changes**.
- Bucket folders are tracked here, but their contents are gitignored by this repo.
- Standards and templates should live in `delivery-foundry`.
- Runtime agent assets should live in `agent-harness-kit`.

## Reference resolution

Preferred local references live directly in this workspace:

- `refs/delivery-foundry`
- `refs/agent-harness-kit`
- `.agents`

If those local references are missing, the bootstrap script can try to create them from sibling checkouts such as:

- `../delivery-foundry`
- `../tools/agent-harness-kit`

## Directory layout

```text
workspace-os/
  AGENTS.md
  README.md
  PLAN.md
  TASKS.md
  WORKSPACE_AGENT_ROUTING.md
  WORKSPACE_CONVENTIONS.md
  .codex/
  docs/
  scripts/
  refs/
  catalog/
  active/
  archive/
  clients/
  products/
  experiments/
  oss/
  external/
  infra/
  tools/
  runs/
```

## Tracked vs ignored

Tracked here:
- bucket folders themselves
- bucket `README.md`, `.gitignore`, `.gitkeep`
- workspace docs, prompts, scripts, root guidance, and planning docs
- `catalog/repos.yaml` and companion workspace inventory files (`owners.yaml`, `active.yaml`, `repo-commands.yaml`)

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

## Consolidation status

This repo replaces the old ad-hoc `dev/` root control layer.

- useful execution and standards material from `agent-development-os` should be folded into `delivery-foundry`
- harness-specific runtime material should stay in `agent-harness-kit`
- cross-repo reports belong under `docs/reports/`
- the temporary `migration-inbox/` phase is retired; unresolved legacy material should be consolidated into canonical repos or archived

See:
- `docs/workspace/TARGET_ARCHITECTURE.md`
- `docs/workspace/MIGRATION_BLUEPRINT.md`
- `catalog/repos.yaml`
- `catalog/owners.yaml`
- `catalog/active.yaml`
- `catalog/repo-commands.yaml`
