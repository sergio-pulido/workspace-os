# Future standalone repository blueprint

No repository is created by this document. Proposed private name: `reverie-rehearsal`; competition name: `reverie` (availability TBD). Local rehearsal sibling: `../reverie-rehearsal/`; clean timed rebuild sibling: `../reverie-rebuild-01/`. Public repository begins only at kickoff.

## Proposed structure

- apps/tv: React/TypeScript view, focus system, media and microphone controls.
- apps/server: Node session API, auth gate, event channel and provider relays.
- packages/core: generic preference state, constraints, candidate ranking contracts.
- packages/cinema: configured taxonomy, catalog adapter, editorial metadata.
- packages/providers: isolated Nebius, SLNG and fal adapters.
- assets/catalog: approved media and manifest; larger files may use documented owned storage.
- evals: fixtures, expected predicates, dated results and reproducible runner.
- tests: core invariants, adapter contract fixtures, focused E2E smoke.
- docs: scope, architecture, provenance, runbook and decisions copied as permitted preparation material.
- README.md, AGENTS.md, LICENSE, .env.example, lockfile, THIRD_PARTY_NOTICES.md.

Use a small pnpm workspace, without a build orchestrator unless needed. A single source of runtime schemas must serve server and client. One node process is sufficient for rehearsal. Versions are pinned during scaffold, after the provider probe confirms hosting compatibility.

## Script contract to implement

`pnpm install --frozen-lockfile`, `pnpm dev`, `pnpm typecheck`, `pnpm lint`, `pnpm test`, `pnpm build`, `pnpm test:e2e`, `pnpm eval:fixtures`. These are future commands, not commands available or run in this prep workspace. README must state exact Node/pnpm versions, environment variables, demo access and fixture/live modes.

## Publication boundary

Only public-safe specs, original new event code and approved assets enter the competition repo. Do not copy private account notes, local absolute paths, Alodai references containing internal business detail, keys, rehearsal logs with personal data or screenshots of account dashboards. Add provenance categories: prepared before event, authored during event, third-party dependency.

## Later Alodai integration

Expose session creation, preference update, candidate results and typed events. Keep cinema config replaceable. Propose a manifest describing version, capabilities, permissions, configuration schema, UI slots and install/uninstall behavior after the event. Do not publish a speculative manifest as already compatible with Alodai.
