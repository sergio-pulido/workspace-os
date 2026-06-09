# Workspace OS Tasks

Updated: 2026-04-02

## P0 — Root Doc And Routing Hygiene

| ID | Status | Task | Done When |
|---|---|---|---|
| W-001 | DONE | Add root `PLAN.md` and `TASKS.md` | Both files exist at the workspace root and describe workspace-shell scope rather than product-specific work |
| W-002 | DONE | Link root planning docs from `README.md` | `README.md` points readers to `PLAN.md`, `TASKS.md`, routing, and conventions docs |
| W-003 | DONE | Include root planning docs in `make doctor` | `make doctor` fails if `PLAN.md` or `TASKS.md` is missing |
| W-004 | TODO | Audit remaining active root-facing docs for stale canonical repo references | No active control doc points at retired canonical names or ownership boundaries |

## P1 — Reference And Catalog Maintenance

| ID | Status | Task | Done When |
|---|---|---|---|
| W-005 | TODO | Clarify whether `refs/` entries are expected as symlinks, local clones, or either | Root docs describe `refs/` behavior without ambiguity |
| W-006 | TODO | Keep `catalog/repos.yaml` aligned with actual workspace buckets and active repos | Inventory reflects the real workspace layout |
| W-007 | TODO | Review `catalog/repo-commands.yaml` for still-valid commands and paths | Suggested commands are runnable and current |

## P2 — Workspace Shell Hardening

| ID | Status | Task | Done When |
|---|---|---|---|
| W-008 | TODO | Add a lightweight doc-consistency check for canonical names across root control docs | Reorg-related naming drift is caught quickly |
| W-009 | TODO | Keep `docs/workspace/` architecture and migration material synchronized with the current workspace shape | Workspace docs match the actual structure and ownership model |
| W-010 | TODO | Keep bucket `README.md` files useful for routing and expectations | Each bucket explains what belongs there and any edit-scope caveats |

## Suggested Execution Order
1. W-004
2. W-005 -> W-007
3. W-008 -> W-010
