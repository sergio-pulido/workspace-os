# Migration Inbox

This folder is a tracked holding area for legacy material that has not yet been fully normalized into the 3-repo model.

Use it when you want to:
- remove deprecated top-level folders from `~/nekotori/dev`
- keep their important docs tracked somewhere safe
- consolidate them later into `engineering-os-v1`, `workspace-os`, or `agent-harness-kit`

## Rules

- only place review-worthy legacy material here
- avoid generated files, dependencies, caches, and vendor directories
- prefer docs, manifests, templates, and policy files
- when material becomes canonical, move or rewrite it into the correct repo and remove it from the inbox

## Current inboxes

- `standards/` — legacy standards snapshot pending full consolidation
