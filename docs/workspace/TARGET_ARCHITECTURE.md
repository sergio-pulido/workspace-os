# Target Architecture

## Goal

Reduce the current ad-hoc `~/nekotori/dev` sprawl into a clear 3-repo system:

1. `workspace-os` — workspace shell and shared ancestor context
2. `delivery-foundry` — canonical delivery standards, templates, scaffolds, and policies
3. `agent-harness-kit` — canonical executable agent runtime, skills, prompts, adapters, and integrations

## Current `dev/` observations

The current root mixes several concerns:

### Workspace shell concerns
- `AGENTS.md`
- `README.md`
- `WORKSPACE_AGENT_ROUTING.md`
- `WORKSPACE_CONVENTIONS.md`
- `.codex/`
- `SESSION_PROMPT.md`
- `GEMINI.md`
- `ANTIGRAVITY.md`
- `Makefile`
- workspace `.code-workspace` files

### Historical canonical repo concerns in the old `dev/` root
- `delivery-foundry/`
- `tools/agent-harness-kit/`
- `tools/agent-development-os/`
- `standards/`
- `templates/`

### Live workspace buckets
- `clients/`
- `products/`
- `experiments/`
- `oss/`
- `external/`
- `infra/`
- `tools/`
- `runs/`
- `archive/`
- `active/`

### Anomalies to normalize
- top-level singleton repos such as `alodai/`, `areti-platform/`, and `samplevo-platform/`
- duplicated domain names both at the root and inside `products/`
- cross-repo reports living in a top-level `docs/` folder instead of a workspace-only home

## Target responsibility split

### `workspace-os`
Owns:
- root `AGENTS.md`
- workspace routing and conventions
- root `.codex/`
- workspace adapters like `SESSION_PROMPT.md`, `GEMINI.md`, `ANTIGRAVITY.md`
- bucket skeletons
- cross-repo reports
- workspace catalog metadata
- local bootstrap scripts

Does not own:
- general standards canon
- runtime agent canon
- child repo contents

### `delivery-foundry`
Owns:
- delivery and engineering standards
- development workflow standards
- templates and scaffold blueprints
- repo and workspace blueprint definitions
- material merged from `agent-development-os`, `standards/`, and generic `templates/`
- legacy provenance/reference imports pending normalization into first-class canon

### `agent-harness-kit`
Owns:
- `.agents/skills`
- `.pi/`
- provider mirrors/adapters
- runtime prompts and extensions
- agent sync/bootstrap logic that is harness-specific

## Workspace repo layout

```text
workspace-os/
  AGENTS.md
  README.md
  WORKSPACE_AGENT_ROUTING.md
  WORKSPACE_CONVENTIONS.md
  .codex/
  docs/
    reports/
    workspace/
  refs/
  scripts/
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

## Bucket rule

Each bucket is tracked only as a shell:
- `README.md`
- `.gitignore`
- `.gitkeep`

Actual child repo contents are ignored by this repository.

## Canonical references inside the workspace

The workspace may expose local convenience links:
- `refs/delivery-foundry`
- `refs/agent-harness-kit`
- `.agents`

These are local conveniences, not canonical ownership changes.
