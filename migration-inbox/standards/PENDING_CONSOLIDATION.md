# Standards Pending Consolidation

This folder is a tracked snapshot of legacy standards material copied from the deprecated top-level:
- `/Users/nectios/nekotori/dev/standards`

It exists so the root `standards/` folder can be retired later without losing the remaining review-worthy material.

## Already consolidated into `engineering-os-v1`

The following categories are already partially or fully canonicalized there:
- selected `it-os/v3` governance and agentic standards
- CI templates
- project state / decisions template patterns

## Still pending full review

### `it-os/v1`
These files still need explicit keep/merge/archive decisions:
- `AI_DESIGN.md`
- `BACKEND_DESIGN.md`
- `CICD_DESIGN.md`
- `DATA_DESIGN.md`
- `ENGINEERING_EXCELLENCE.md`
- `FRONTEND_DESIGN.md`
- `INFRA_DESIGN.md`
- `MASTER_STACK.md`
- `PRODUCT_DESIGN.md`
- `SECURITY_DESIGN.md`
- `TESTING_DESIGN.md`

### `it-os/v3`
These files still need explicit keep/merge/archive decisions:
- `AI_DESIGN.md`
- `BACKEND_DESIGN.md`
- `CICD_DESIGN.md`
- `DATA_DESIGN.md`
- `FRONTEND_DESIGN.md`
- `INFRA_DESIGN.md`
- `MCP_DESIGN.md`
- `PLATFORM_ENGINEERING_DESIGN.md`
- `PRODUCT_DESIGN.md`
- `SECURITY_DESIGN.md`
- `SUPPLY_CHAIN_SECURITY_DESIGN.md`
- `TESTING_DESIGN.md`

### `best-practices`
This looks more like a reference implementation / exploratory monorepo than a pure standards pack.
It should be mined selectively rather than copied wholesale into canon.

## Rule

When a document becomes canonical:
1. rewrite or merge it into `engineering-os-v1`
2. record the new canonical path
3. remove it from this pending list
