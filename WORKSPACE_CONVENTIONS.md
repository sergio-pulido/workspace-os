# WORKSPACE_CONVENTIONS.md

## Purpose

This file defines structural conventions for a reusable multi-repo development workspace.

It exists to reduce entropy, not to create ceremony.

## Root taxonomy

### `catalog/`
Machine-readable workspace inventory and lightweight metadata.

### `clients/`
Client-specific repositories and implementations.

### `products/`
Internal or owned product repositories.

### `experiments/`
Short-lived or exploratory work.

### `oss/`
Open-source projects and forks that may be actively patched, contributed to, or used as live targets.

### `external/`
Reference-only upstream clones, imported samples, and other repos that are primarily for reading, comparison, or extraction.

### `infra/`
Infrastructure, automation, deployment, and platform repos.

### `tools/`
Developer tooling and internal utilities.

### `runs/`
Ephemeral run outputs, logs, and audit artifacts.

### `active/`
Short, human-maintained pointers for currently active work.

### `archive/`
Workspace-level archival bucket for retired material.

## Naming conventions

- prefer explicit project names
- avoid vague names like `new-app`, `temp`, `misc`, `final2`
- use stable folder names for long-lived repos
- keep client namespace clear when a project belongs to a client

## Repo expectations

Each serious repo should ideally contain:
- `README.md`
- `AGENTS.md`
- `.codex/` when agent-driven work is expected
- `docs/specs/` for meaningful feature work
- `docs/decisions/` for important architecture decisions
- reproducible install/build/test commands

Reference repos inside `external/` are the exception:
- they may not follow local conventions
- they are not assumed to be normal edit targets
- prefer reading them over modifying them unless the task explicitly says otherwise

## Bucket ownership rule

This workspace repo tracks the **bucket structure**, not the contents of the child repos.

That means:
- bucket folders are committed
- bucket `README.md` and `.gitignore` are committed
- child repos stay independent
- bucket contents are ignored by this repo

## Canonical ownership

- standards, templates, and scaffolds belong in `engineering-os-v1`
- agent runtime assets belong in `agent-harness-kit`
- workspace-only glue, inventory, routing, and reports belong here
