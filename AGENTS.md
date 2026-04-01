# AGENTS.md

## Scope

This file governs the entire `workspace-os/` repository and any child folders that do not define a more local `AGENTS.md`.

This workspace is a **multi-project operating shell**, not one giant application.

## Core operating rule

When the IDE is opened at the workspace root:
- first identify the target repo
- then read the target repo local context
- then implement inside that target
- then verify inside that target
- only then report completion

## Canonical sources

### Workspace shell
This repo owns:
- workspace routing
- workspace conventions
- shared ancestor context
- cross-repo docs and reports
- workspace catalog and inventory metadata

### Engineering standards
`engineering-os-v1` owns:
- standards
- templates
- policies
- scaffolds
- delivery and architecture guidance

### Agent runtime
`agent-harness-kit` owns:
- runtime skills
- prompts
- extensions
- `.agents`
- provider adapters and sync

Do not duplicate those canonical sources here unless the file is explicitly a workspace adapter or summary.

## Target repo selection rule

Before making meaningful changes, explicitly identify the target project directory.

Examples:
- `clients/<client>/<project>`
- `products/<product>`
- `infra/<project>`
- `experiments/<project>`
- `tools/<repo>`
- `oss/<repo>`
- `external/<repo>`

Then read local context in this order:
1. `<target>/AGENTS.md`
2. `<target>/docs/standards-index.md` if present
3. `<target>/docs/specs/*`
4. `<target>/docs/decisions/*`
5. `<target>/.codex/*`
6. `<target>/README.md`

## Local-over-global rule

Workspace rules provide:
- safety
- routing
- reporting
- verification expectations

Project rules provide:
- product truth
- scope
- architecture specifics
- rollout boundaries
- domain language

If they conflict:
- workspace-level safety and honesty rules still apply
- project-level implementation truth wins inside the target repo

## Global rules

### Mandatory
- Use spec-first workflow for non-trivial changes.
- Keep changes scoped to the target repo unless cross-repo work is explicitly required.
- Prefer explicit and boring architecture over novelty.
- Add tests or evals proportionate to risk.
- Update docs when contracts, architecture, or workflow change.
- Report only commands actually run.

### Forbidden
- Do not treat the entire workspace as one codebase.
- Do not silently make broad cross-repo changes.
- Do not invent scope where local docs already define it.
- Do not claim success without target-repo verification.
- Do not turn this workspace repo into a second standards repo or harness repo.

## Completion contract

No substantial task is complete unless it has been verified in the actual target repository.

Minimum required verification for non-trivial work, when applicable:
- dependency install
- typecheck
- lint
- tests
- build
- startup/runtime smoke checks

## Required reporting

At the end of substantial work, always report:
- target repo
- summary of changes
- files changed
- exact commands run
- pass/fail result of each command
- known gaps
- recommended next steps
- final status: Done / Partial / Blocked
