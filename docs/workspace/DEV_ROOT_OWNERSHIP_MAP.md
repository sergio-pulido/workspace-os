# Current `dev/` Ownership Map

This map translates the current `~/nekotori/dev` root into the new 3-repo model.

## Canonical repos

| Current path | Future owner | Action |
| --- | --- | --- |
| `delivery-foundry/` | `delivery-foundry` | keep as canonical standards repo |
| `tools/agent-harness-kit/` | `agent-harness-kit` | keep as canonical harness repo |
| `workspace-os/` | `workspace-os` | keep as canonical workspace shell repo |

## Workspace shell files

| Current path | Future owner | Action |
| --- | --- | --- |
| `AGENTS.md` | `workspace-os` | move/adapt |
| `README.md` | `workspace-os` | move/adapt |
| `WORKSPACE_AGENT_ROUTING.md` | `workspace-os` | move/adapt |
| `WORKSPACE_CONVENTIONS.md` | `workspace-os` | move/adapt |
| `Makefile` | `workspace-os` | move/adapt |
| `.codex/` | `workspace-os` | move/adapt |
| `SESSION_PROMPT.md` | `workspace-os` | move/adapt |
| `GEMINI.md` | `workspace-os` | move/adapt |
| `ANTIGRAVITY.md` | `workspace-os` | move/adapt |
| `*.code-workspace` | `workspace-os` | move/adapt or regenerate locally |

## Workspace report and utility material

| Current path | Future owner | Action |
| --- | --- | --- |
| `docs/reports/` | `workspace-os/docs/reports/` | move |
| `_meta/` | split | merge durable docs/scripts into `workspace-os`, archive one-off artifacts |
| `structure.txt` | generated | do not treat as source; regenerate via `make structure` |

## Standards and blueprint sources

| Current path | Future owner | Action |
| --- | --- | --- |
| `tools/agent-development-os/` | `delivery-foundry` | merge selectively, then retire |
| `standards/it-os/` | `delivery-foundry` | merge selectively |
| `standards/ci-templates/` | `delivery-foundry` | relocate if still canonical |
| `standards/best-practices/` | `delivery-foundry` | mine for reusable standards, not as parallel truth |
| `templates/` | `delivery-foundry` | evaluate and merge truly reusable blueprints/templates |

## Live workspace buckets

These remain part of the `workspace-os` structure, but their contents stay untracked by the workspace repo.

| Current path | Future owner | Action |
| --- | --- | --- |
| `clients/` | `workspace-os` | keep as tracked shell, ignore contents |
| `products/` | `workspace-os` | keep as tracked shell, ignore contents |
| `experiments/` | `workspace-os` | keep as tracked shell, ignore contents |
| `oss/` | `workspace-os` | keep as tracked shell, ignore contents |
| `external/` | `workspace-os` | keep as tracked shell, ignore contents |
| `infra/` | `workspace-os` | keep as tracked shell, ignore contents |
| `tools/` | `workspace-os` | keep as tracked shell, ignore contents except child repos themselves manage their own git |
| `runs/` | `workspace-os` | keep as tracked shell, ignore contents |
| `active/` | `workspace-os` | keep as tracked shell |
| `archive/` | `workspace-os` | keep as tracked shell |

## Paths that need normalization

| Current path | Proposed home | Action |
| --- | --- | --- |
| `alodai/` | likely `products/alodai/` | choose one canonical location and remove duplicate root placement |
| `areti-platform/` | likely `products/areti-platform/` or `clients/...` | choose one canonical location and remove duplicate root placement |
| `samplevo-platform/` | likely `products/samplevo-platform/` or `clients/...` | choose one canonical location and remove duplicate root placement |

## Ambiguous or legacy paths

| Current path | Future owner | Action |
| --- | --- | --- |
| `.ai-workflow/` | split | move durable methodology into `delivery-foundry`, move runtime outputs into `workspace-os/runs` or archive |
| `clients/` plus top-level product duplicates | `workspace-os` buckets | normalize all repos into exactly one bucketed home |

## Rule of thumb

If it defines **how delivery and engineering should work**, it belongs in `delivery-foundry`.

If it defines **how agents actually run**, it belongs in `agent-harness-kit`.

If it defines **how the multi-repo workspace is organized and used**, it belongs in `workspace-os`.
