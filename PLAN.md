# Workspace OS Plan

Updated: 2026-04-02

## 1. Objective

`workspace-os` exists to provide a stable multi-repo workspace shell:
- clear routing from the workspace root to the real target repo
- shared root context for coding agents and IDE tools
- bucket structure for independent repositories
- lightweight inventory and cross-repo reporting

It is intentionally not the canonical source for:
- delivery standards and templates (`delivery-foundry`)
- runtime agent assets and harness behavior (`agent-harness-kit`)

## 2. How This Repo Works

This repository operates in four layers.

### Layer A — Root control surface
Root guidance files tell humans and agents how to behave when opened at the workspace root.

Primary files:
- `AGENTS.md`
- `README.md`
- `PLAN.md`
- `TASKS.md`
- `WORKSPACE_AGENT_ROUTING.md`
- `WORKSPACE_CONVENTIONS.md`
- `.codex/*`
- `SESSION_PROMPT.md`, `GEMINI.md`, `ANTIGRAVITY.md`

### Layer B — Workspace structure
Bucket folders provide predictable placement for child repos:
- `clients/`
- `products/`
- `experiments/`
- `oss/`
- `external/`
- `infra/`
- `tools/`
- `runs/`
- `active/`
- `archive/`

### Layer C — Workspace metadata
Machine-readable inventory and lightweight coordination live in:
- `catalog/repos.yaml`
- `catalog/owners.yaml`
- `catalog/active.yaml`
- `catalog/repo-commands.yaml`

### Layer D — Local canonical references
Optional convenience references inside the workspace point to the two canonical repos:
- `refs/delivery-foundry`
- `refs/agent-harness-kit`
- `.agents`

## 3. Current State Snapshot

As of 2026-04-02, the workspace shell includes:
- the bucketed workspace layout described in `README.md`
- workspace routing and convention docs at the root
- `.codex/` workspace-agent guidance
- `catalog/` inventory and ownership metadata
- `docs/workspace/` architecture and migration material
- `scripts/bootstrap-workspace.sh` and `make doctor`

Current active focus from `catalog/active.yaml`:
- workspace shell cleanup and routing hardening
- delivery standards consolidation in `delivery-foundry`
- clean separation between workspace shell and harness canon

## 4. Operating Constraints

This repo should remain:
- thin
- explicit
- mostly documentation and workspace glue
- safe for opening at the root without implying whole-workspace edit scope

This repo should avoid becoming:
- a second standards repository
- a second harness/runtime repository
- a dumping ground for project-specific truth

## 5. Near-Term Plan

### Phase 0 — Root doc completeness
Keep root control docs present and discoverable.

Deliverables:
- root `README.md`, `PLAN.md`, and `TASKS.md`
- root docs referenced from each other where useful
- `make doctor` validating their presence

Exit criteria:
- a new contributor or coding agent can understand workspace purpose and next steps from the root alone

### Phase 1 — Reference hygiene
Align root-facing references with the reorganized canonical repos.

Deliverables:
- remove stale canonical repo names from active control docs
- make `refs/` expectations unambiguous
- keep routing docs aligned with actual workspace structure

Exit criteria:
- no active workspace control doc points at retired canonical names

### Phase 2 — Catalog reliability
Keep inventory and routing metadata trustworthy.

Deliverables:
- maintain `catalog/*` as the current workspace map
- ensure bucket purpose and repo presence stay aligned with reality
- keep recommended commands current

Exit criteria:
- routing decisions can be made from `catalog/` without relying on tribal knowledge

### Phase 3 — Documentation discipline
Use this repo for workspace-only truth and move canonical material to the correct home.

Deliverables:
- keep workspace-only architecture and migration docs under `docs/workspace/`
- keep cross-repo reports under `docs/reports/`
- continue pushing standards/template canon into `delivery-foundry`
- continue keeping runtime canon in `agent-harness-kit`

Exit criteria:
- ownership boundaries remain clear and duplicates are minimized

## 6. Success Metrics

- Root routing docs are present and internally consistent.
- `make doctor` passes.
- Active control docs use the current canonical repo names.
- Workspace catalog reflects actual bucket and repo layout.
- Agents opened at the workspace root route into a target repo before making meaningful changes.
