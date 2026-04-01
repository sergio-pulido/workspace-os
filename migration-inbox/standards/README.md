# standards — Deprecated

This folder is **deprecated as an active source of truth**.

It is no longer the canonical home for engineering standards.

## Canonical replacements

### Engineering and development standards
Use:
- `/Users/nectios/nekotori/dev/engineering-os-v1`

That repo now owns the canonical home for:
- engineering standards
- delivery workflow standards
- agentic systems governance
- templates
- recipes
- CI template snippets
- future scaffold and workspace blueprints

### Workspace shell guidance
Use:
- `/Users/nectios/nekotori/dev/workspace-os`

That repo owns:
- workspace routing
- workspace conventions
- cross-repo reports
- root multi-repo agent context

### Runtime agent assets
Use:
- `/Users/nectios/nekotori/dev/tools/agent-harness-kit`

That repo owns:
- executable agent skills
- prompts and extensions
- provider adapters and runtime sync logic

## What this folder used to contain

- `it-os/` historical standards packs
- `ci-templates/` CI snippet examples
- `best-practices/` a reference monorepo / standards exploration area

## Migration status

Selected material from this folder has already been consolidated into `engineering-os-v1`, especially from:
- `it-os/v3`
- `ci-templates/`
- parts of `best-practices/`

However, this folder still exists temporarily for migration review and provenance.

## Recommendation

- do not add new canonical standards here
- use it only as a legacy reference during migration
- archive or delete it after the remaining useful material has been reviewed
