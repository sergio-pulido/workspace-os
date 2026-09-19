# Provider strategy and probe gates

## Evidence vs implementation

Public capability verified does not equal account access or working integration. All real account probes are NOT RUN as of 2026-09-15.

| Provider | Intended role | Public evidence | Required rehearsal probe |
|---|---|---|---|
| Nebius Token Factory | State extraction, question, ranking, direction | Model-dependent structured JSON documented | List accessible models; valid bundle; timeout; tokens/cost receipt |
| SLNG | P0 STT, P1 TTS | Speech APIs and model-specific WebSocket path documented | Exact model/locale/audio codec, partial/final behavior, noise, auth, teardown |
| fal | Synthetic assets and P0 Director | Director API documents WebRTC media/control; SDK is alpha | Key access, proxy auth, configure, two updates, observed latency, close/billing |
| Devin | Event coding teammate | Event links Devin entry workflow | Account/repo access, bounded task, PR review, evidence URL |
| Titan | Product context | Event TV challenge | Browser/display compatibility and mentor UX feedback; no Titan API assumed |

Sources: [Nebius](https://docs.tokenfactory.nebius.com/ai-models-inference/json), [SLNG](https://docs.slng.ai/websockets), [fal](https://fal.ai/models/minimax/h3-max/director/api). Use the [source register](../SOURCES.md) for event claims.

## Selection policy

Use one Nebius model for P0 if it passes structured extraction and ranking gates. Use one state/question/direction call per final turn, followed by a separate ranking call only when choices are requested; filtering uses the newly committed state. Compare two or three accessible models in P1; do not build model-routing complexity before measurements show a benefit. Pin exact model identifiers, package versions and tested date in a provider receipt. Never reuse historical model names merely because they appear in Alodai's July notes.

Director's alpha dependency must be locked to the tested version. Map only the current schema's messages. Authenticated proxy support must fit the chosen Node host; a Next.js example is not proof that a copied route works in every server. Resolve this at RV-01 before freezing the scaffold. Default to muted 16:9 and a conservative tested resolution; settings/limits remain probe results.

## Budget and retry posture

Reported fal credits: three accounts × $50, user-reported, balance/expiry/eligibility unverified. Do not treat these as one transferable $150 balance or rotate accounts to bypass limits. Use one authorized account per generation batch and keep receipts. Proposed rehearsal cap: $30 total equivalent, with $10 reserved for live checks; Sergio may replace this cap before execution. No spending occurs in this documentation task.

Verify current unit pricing before generation. The overview's promotional end date was September 14; do not budget with that expired promotion. Budget = generated seconds × current rate + static assets + retries. Close on idle, cap session duration, and never reconnect indefinitely.

## Exit gate

A provider is rehearsal-ready only with a dated successful probe, exact configuration, error case and cleanup result. If unavailable, record the failure and labelled local substitute; the live P0 remains incomplete.
