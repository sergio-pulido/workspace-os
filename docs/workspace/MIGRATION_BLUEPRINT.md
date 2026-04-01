# Migration Blueprint

## Objective

Move from the current mixed `~/nekotori/dev` root into a clean 3-repo system:
- `workspace-os`
- `engineering-os-v1`
- `agent-harness-kit`

## Status

The temporary `migration-inbox/` phase is complete.
The current workspace target layout uses direct consolidation plus archive paths instead of a standing inbox bucket.

Completed outcomes in the current workspace:
- `migration-inbox/` retired from active workspace structure
- useful standards content relocated into `engineering-os-v1`
- useful starter structures relocated into `engineering-os-v1` or `agent-harness-kit`
- reference-only upstream repos split into `external/`
- workspace inventory formalized under `catalog/`

## Non-goals

- do not physically move all existing repos in one risky step
- do not overwrite child repositories
- do not create a fourth canonical source of truth

## Canonical ownership decisions

| Source today | Target owner | Action |
| --- | --- | --- |
| `dev/AGENTS.md` | `workspace-os` | move/adapt |
| `dev/README.md` | `workspace-os` | move/adapt |
| `dev/WORKSPACE_AGENT_ROUTING.md` | `workspace-os` | move/adapt |
| `dev/WORKSPACE_CONVENTIONS.md` | `workspace-os` | move/adapt |
| `dev/.codex/*` | `workspace-os` | move/adapt |
| `dev/SESSION_PROMPT.md` | `workspace-os` | move/adapt |
| `dev/GEMINI.md` | `workspace-os` | move/adapt |
| `dev/ANTIGRAVITY.md` | `workspace-os` | move/adapt |
| `dev/docs/reports/*` | `workspace-os/docs/reports/` | move |
| `tools/agent-development-os/*` | `engineering-os-v1` | merge selectively |
| `standards/it-os/*` | `engineering-os-v1` | merge selectively |
| `standards/ci-templates/*` | `engineering-os-v1` | merge/selective relocate |
| generic material from `templates/` | `engineering-os-v1` | evaluate and merge where truly canonical |
| runtime `.agents`, `.pi`, skills, prompts, adapters | `agent-harness-kit` | keep canonical |

## Phase plan

### Phase 1 — Scaffold the workspace repo
- create `workspace-os`
- add workspace control docs
- add bucket shells
- add bootstrap script and doctor checks

### Phase 2 — Move workspace-level docs
- move cross-repo reports from `dev/docs/reports/` into `workspace-os/docs/reports/`
- move remaining workspace-only root guidance into `workspace-os`
- consolidate any remaining legacy material directly into canonical repos or archive it
- keep old paths temporarily as references until the new root is validated

### Phase 3 — Consolidate standards
- merge `agent-development-os` material into `engineering-os-v1`
- merge valuable material from `standards/` into `engineering-os-v1`
- reduce duplicates in `templates/` by moving canonical versions into `engineering-os-v1`
- mark old sources deprecated once absorbed

### Phase 4 — Normalize live repo placement
- move or symlink stray root repos into a bucketed home
- examples to review: `alodai/`, `areti-platform/`, `samplevo-platform/`
- eliminate duplicate root-vs-bucket copies after confirming which one is authoritative

### Phase 5 — Adopt the new workspace root
- open `workspace-os` as the default IDE root
- use `make bootstrap` to create convenience links
- keep child repos as independent git repos inside their bucket folders

## Current anomalies to resolve explicitly

### Duplicated product names
Current root includes both top-level and bucketed variants for:
- `alodai`
- `areti-platform`
- `samplevo-platform`

These should be reviewed and normalized into a single canonical location per repo.

### Legacy standards sprawl
`standards/`, `templates/`, and `tools/agent-development-os/` overlap conceptually.
These should be folded into `engineering-os-v1` rather than kept as parallel authorities.

### Workspace reports location
Top-level `dev/docs/` should become workspace-scoped content under `workspace-os/docs/`.

## Recommended execution order from here

1. keep `catalog/` current as repos move or change role
2. continue promoting `engineering-os-v1/docs/standards/legacy/*` into first-class canonical standards when warranted
3. normalize legacy scaffold imports into official `engineering-os-v1` scaffolds or `scaffolds-next` assets
4. normalize stray repos into bucket folders
5. retire remaining old parallel control files from the ad-hoc `dev/` root once no workflow depends on them
