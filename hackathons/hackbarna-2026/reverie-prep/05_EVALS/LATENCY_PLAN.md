# Latency and cost plan

All numbers below are **targets to test**, not measured API performance.

| Segment | Timestamp definition | Initial target |
|---|---|---|
| Mic feedback | Activation to visible recording indicator | ≤150ms local UI |
| STT final | End of human speech to committed final transcript | p95 ≤1.5s |
| Decision | Final transcript to validated bundle | p95 ≤2.5s |
| Ranking | Eligible candidate request to validated ranking | p95 ≤2s |
| Results paint | Bundle commit to visible current cards | ≤250ms |
| First live frame | Director session request to first rendered frame | p95 ≤10s |
| Visual revision | Direction sent to first visibly aligned content | p95 ≤8s |
| Dream transition | Activate to fullscreen presentation | ≤500ms; same stream |
| End-to-end choice update | End of speech to current recommendation cards | p95 ≤6.5s when ranking is needed |

## Measurement method

Use monotonic clocks within each process; do not subtract unsynchronized browser/server clocks. Include correlation IDs to join durations. Record request receipt, decision start/end, state commit, direction dispatch/ack and frame arrival. A human marks semantic visual response from a timestamped screen capture; acknowledgement is not perception. Break down cold start, warm turn and reconnect.

Run at least ten complete rehearsal sessions, including cold sessions, then report counts and p50/p95 with the quantile method noted. With small samples p95 is unstable; list the worst case and all failures. Repeat on venue Wi-Fi/hotspot when available; local success is not venue proof.

## Contention controls

One state/question/direction bundle per final turn and a separate ranking call only when choices are needed; no per-token inference triggers. Send visual direction immediately after commit without waiting for P1 TTS. Keep static assets local/preloaded for the six main films. Decode only one focused trailer. Do not rebuild the video element on every state update. Queue at most the newest unsent direction.

## Budget observation

Record session duration, generated seconds, retries, image/trailer attempts, model token usage, observed charges and rate source/date. Keep intended spending separate from actual invoices. Reserve $10 of the proposed $30 rehearsal cap for live probes. Stop live sessions after 2 minutes idle or 15 minutes total by default; confirm provider billing cessation during close tests.

## Failure thresholds

At 8s first-frame wait show a delay hint; at 20s offer manual recovery. A model deadline starts at 8s with one bounded repair for invalid output. These thresholds prevent indefinite waiting but do not make the latency target pass. Tune only from dated rehearsal receipts.
