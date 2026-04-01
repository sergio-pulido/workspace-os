# WORKSPACE_AGENT_ROUTING.md

## Purpose

This file tells coding agents how to behave when the IDE is opened at the workspace root.

The critical rule:
**do not behave as if the whole workspace were one repository.**

## Routing process

### Step 1 — Identify target
Always identify the target repo first.

Typical paths:
- `clients/<client>/<project>`
- `products/<product>`
- `infra/<project>`
- `experiments/<project>`
- `tools/<repo>`
- `oss/<repo>`
- `external/<repo>`

### Step 2 — Read local context
Once target is identified, read:
1. `<target>/AGENTS.md`
2. `<target>/docs/standards-index.md`
3. `<target>/docs/specs/*`
4. `<target>/docs/decisions/*`
5. `<target>/.codex/*`
6. `<target>/README.md`

### Step 3 — Use canonical references correctly
If you need general standards:
- read `refs/engineering-os-v1` or the sibling `../engineering-os-v1`

If you need runtime agent behavior:
- read `refs/agent-harness-kit` or the sibling `../tools/agent-harness-kit`

Do not copy those materials into the target repo unless the task explicitly requires an adapted local version.

### Step 4 — Work locally
Implementation, verification, and reporting should be scoped to the target repo unless the task explicitly requires coordinated cross-repo work.

For `external/<repo>`:
- treat it as reference-first
- avoid edits unless the task explicitly calls for them
- prefer extracting patterns or documenting findings instead of patching upstream code in place

### Step 5 — Report target explicitly
Every substantial task report must begin by naming the target repo.

## Cross-repo changes

Cross-repo work is allowed only when:
- the task explicitly requires it
- the dependency is real
- the scope is documented
- the blast radius is understood

Reuse patterns and standards.
Do not transplant product assumptions.
