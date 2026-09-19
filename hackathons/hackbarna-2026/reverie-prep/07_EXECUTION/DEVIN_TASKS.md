# Devin tasks — real teammate, isolated contribution

Status: ready to assign tomorrow for rehearsal and newly at kickoff for competition. No Devin task has been launched or completed in this documentation run. Event implementation must be fresh, even if the rehearsal taught us how to specify it.

## Preferred task: RV-09 asset manifest validator

Inputs: ASSET_MANIFEST_SPEC, final shared schema and catalog fixture. Ownership: validation utility, its focused tests and a short README section. Output: a command that checks IDs, references, required metadata, approved status, missing files and file dimensions where the installed runtime supports inspection. It must not call paid providers, download remote assets automatically or change manifests to hide failures.

Tests: valid fixture; duplicate ID; missing poster; incorrect movie reference; placeholder falsely marked fal; private path in public manifest. Return clear actionable failures with exit status. Do not invent rightsholder conclusions from file metadata.

Delivery: branch `codex/rv-09-asset-validation`, commits `[RV-09]`, diff, test output, assumptions and PR link. Sergio/the integrator reviews the behavior with one intentionally broken fixture before merge.

## Alternative task: eval result summary

If the validator is already complete, produce a deterministic summary of existing eval receipts: counts, schema failures, hard failures, p50/p95 and missing usage. No provider calls, no fabricated data, no UI overhaul. Match the frozen receipt schema, test empty/error/mixed samples and document the quantile convention.

## Timebox and acceptance

Send a specific task after contracts freeze; check once after 20–30 minutes. If blocked, supply missing schema or narrow scope. After 45 minutes, protect the core loop and retain contribution evidence even if not merged; do not claim an unmerged task as shipped. Never merge solely to obtain sponsor attribution.

## Evidence ledger

Record task URL, start/end, actual files authored, human changes, test results, review outcome and commit. Stage pitch may say “Devin built our validator” only when that is true and traceable. Do not expose private rehearsal repository contents to the competition agent.
