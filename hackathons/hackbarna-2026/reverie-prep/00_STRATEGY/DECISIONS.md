# Decisions — canonical ledger

Frozen means the agent can implement without reopening the decision. It does not mean implemented or verified.

| ID | Decision | Status | Reason / consequence |
|---|---|---|---|
| D01 | Reverie working name | Provisional name, frozen for rehearsal | Avoid blocking design; name clearance TBD |
| D02 | Voice-first TV discovery with living visual feedback | Frozen | One compelling end-to-end story |
| D03 | SLNG voice, Nebius intelligence, fal imagination | Frozen roles | Exact model/SDK selection requires probes |
| D04 | Dream It expands the current live stream | Frozen | Continuity, low transition latency, no new-film promise |
| D05 | Generic typed kernel plus cinema config | Frozen | Reuse without Alodai runtime coupling |
| D06 | Stateless app process with bounded in-memory sessions | Rehearsal default | One instance, explicit reset on restart; no DB |
| D07 | React/TypeScript TV app with a small Node server | Rehearsal default | Same-origin HTTP/events/WebSocket relay; choose pinned versions during scaffold |
| D08 | One Nebius state/question/direction bundle per final turn; rank separately on results | Frozen default | Avoid ranking while preferences are still forming; validate before commit |
| D09 | Hard filter → Nebius scoring → deterministic sort | Frozen | Model meaningfully ranks; constraints cannot be overridden |
| D10 | No probability-style match badges | Frozen | Prefer grounded labels and exact constraint chips |
| D11 | Six premium / three anchors / one hero; 24 total target | Frozen plan | Asset production order favors demo |
| D12 | Fresh public implementation at kickoff | Frozen | No Alodai or rehearsal runtime copying |
| D13 | Private full rehearsal followed by independent <6h rebuild | Frozen | Expose feasibility before event |
| D14 | Local root is /Users/nectios/workspace-os | Frozen | Existing canonical root; /workspace-os does not exist |
| D15 | New standalone code license: MIT proposed | TBD before public repo | Dependency and asset terms checked separately |
| D16 | Session audio not stored by our app | Frozen | Transient forwarding; provider retention still to check |
| D17 | English UI/demo, English and Spanish input tests | Frozen for rehearsal | Keep the demo consistent without assuming STT language support |
| D18 | Global/Nebius, then fal/Devin; Titan/SLNG fit; no Vonage | Frozen | User priorities |
| D19 | Three result cards unless fewer pass filters | Frozen | Honesty beats decorative completeness |
| D20 | Plan kickoff at later published time, 11:30 | Provisional timing | Official pages disagree; organizer confirmation needed |

## Changes

2026-09-15: v1 assembled from current user request and source review. No runtime code or repos created. Earlier ideas involving TMDB, optional voice/Director, famous-film parodies and unsupported low-romance inference are superseded.

For a new decision record date, evidence, alternatives, choice, effect on tests/assets/pitch, and owner. Keep implementation reality in [project state](../docs/PROJECT_STATE.md), not in this ledger.

2026-09-15 consistency review: D08/D09 use a separate on-demand ranking call after committing the latest state. A single prefiltered decision call would miss candidates made eligible by a newly relaxed constraint. Accept the extra results-stage latency to preserve correctness; visuals start without waiting for ranking.
