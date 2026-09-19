# Coding agent prompts

Use the task ID in the session title. Copy the relevant bounded prompt; these are future execution instructions, not actions already performed.

## Private scaffold

# [RV-02] Create the private Reverie rehearsal scaffold

Context: authorized private rehearsal repository, after RV-01 provider probes. Read REPO_BLUEPRINT, ARCHITECTURE, API_CONTRACTS and STATE_MACHINE. Implement the minimal TypeScript TV client/server and shared runtime schemas. Use tested SDK versions from receipts. Provide same-origin session authorization and server-only provider configuration. Do not copy Alodai runtime or add a database. Wire development/build/typecheck/lint/test commands and `.env.example` with placeholders. Verify a health/session request, invalid payload rejection and client startup. Deliver the exact commands/results, changed files and limitations. Branch `codex/rv-02-scaffold`; commits `[RV-02]`. Session title: `[RV-02] Private scaffold`.

## Core loop

# [RV-04] Implement voice-led preference discovery

Read TasteState, conversation spec, API contracts and fixtures T01–T20. Own the speech relay, Nebius extraction/clarification adapter and orchestrator; preserve shared contract ownership. Accept only final deduplicated turns. Validate before commit, retain unrelated constraints, and expose typed errors. Use real SLNG/Nebius in live mode and clearly labelled fixtures in test mode. Wire the TV controls and resulting question/state events. Prove T01–T04 live, T06/T08 constraints, duplicate final and reset during inference. Do not invent provider fields or leak keys. Deliver tests, redacted receipt and known latency. Branch `codex/rv-04-voice-discovery`; commits `[RV-04]`. Session title: `[RV-04] Voice discovery`.

## Live visual loop

# [RV-05] Wire the live Director experience

Read provider receipt, GENERATIVE_FEEDBACK_SPEC and STATE_MACHINE. Use the exact tested fal SDK contract. Create one authorized Director session, map versioned semantic directions, coalesce pending updates and close on reset/expiry. Wire media into a stable element. Dream It expands this same element; never restart a second stream or show a trailer as live. Verify two observed direction changes, rapid corrections, disconnect and three Dream entry/exit cycles. Deliver measured first-frame/update timings with observation method. Branch `codex/rv-05-live-director`; commits `[RV-05]`. Session title: `[RV-05] Live Director`.

## Independent rebuild

# [RV-10] Rebuild Reverie from specifications in an empty directory

Read the frozen prep export, approved design and asset manifests. This is a timed independent rebuild; no rehearsal or Alodai source code may be accessed/copied. Start the wall clock before scaffolding/dependency installation. Implement the full P0 and documented checks. Work in RV dependency order, preserve live-mode honesty and record interruptions. Stop and record a failed <6h gate if elapsed time reaches six hours before all P0 checks pass; preserve work and explain missing scope. Do not downgrade P0 to pass. Deliver commit, runtime proof, test receipt, elapsed time and missing-document lessons. Branch `codex/rv-10-clean-rebuild`; commits `[RV-10]`. Session title: `[RV-10] Clean rebuild`.

## Handoff template

Task ID; objective; read-first documents; allowed files; dependencies; non-goals; acceptance tests; cost/secret boundaries; required evidence; branch and commit convention. Fill every field before delegating. For RV-09 use DEVIN_TASKS directly.
