# Internal API contracts v1

These routes and event names are **our proposed application contract**, not sponsor API endpoints. Implement only after reading the current adapter docs and pinning tested versions.

## Common envelope

Commands carry schemaVersion=1, sessionId, requestId, expectedStateVersion. Accepted commands return requestId and a resulting/pending stateVersion. Events carry eventId, sessionId, turnId where relevant, stateVersion, occurredAt and type. Errors carry code, safeMessage, retryable and requestId; no credentials or raw provider bodies.

| Interface | Input | Output / semantics |
|---|---|---|
| POST /api/sessions | locale, inputMode; authorized operator/session creation | sessionId, expiresAt, initial state; signed cookie |
| WS /api/sessions/:id/audio | Authenticated upgrade, selected verified audio format | Binary audio in; partial/final transcript events out; reject before auth |
| POST /api/sessions/:id/turns | turnId, transcript, expectedStateVersion, optional focusedCandidateId | 202 with requestId; asynchronous decision events |
| GET /api/sessions/:id/events | Cookie + last event cursor | SSE for app events; bounded replay or explicit reset |
| POST /api/sessions/:id/actions | results / rejectCandidate / dream / stopDream / reset | Validated state/action event; reject invalid IDs |
| DELETE /api/sessions/:id | session cookie | Idempotent close; mic/provider cleanup |
| GET /api/catalog | catalogVersion | Approved public metadata and relative asset references |

Browser text fallback uses the same turn contract but inputMode=text. Final STT events enter the same orchestrator server-side; the client must not resubmit them as new turns. Deduplicate by turnId. A concurrent command with stale expectedStateVersion gets a conflict response and current snapshot; never merge silently.

## Decision bundle

Contains preferenceDelta (dimension/value/confidence/evidence), constraintsDelta, acknowledgement, question or null, visualDirection, unresolved. Each evidence quote must be found in its source turn. Bound arrays, transcript length (2,000 characters) and prompt sizes. The catalog context count is at most catalog size. Invalid output gets one repair attempt; otherwise no commit.

## Ranking request/result

Only request rankings after the new state is committed and deterministic eligibility has been computed. Input: stateVersion, catalogVersion, eligible candidates and known preference evidence. Output: candidateId, utility (0–1), up to two short grounded reasons. A separate result validator rejects unknown/duplicate IDs, non-finite scores or unsupported reasons. Sort deterministically and select up to three. If ranking fails, the TasteState remains valid, while old cards cannot be presented as current; show retry or clearly labelled basic suggestions. Zero eligible candidates needs no model call. Ranking responses with a stale stateVersion are discarded.

## Events

transcript.partial, transcript.final, turn.processing, taste.updated, question.ready, recommendations.ready, direction.requested, direction.accepted, stream.ready, stream.delayed, stream.stopped, session.closed, error. “Accepted” is transport evidence; observed visual change is a separate rehearsal measurement. Do not invent provider acknowledgement fields; the fal adapter maps only fields verified from the pinned schema.

## Ordering and idempotency

Per-session final turns execute serially; pending speech corrections can supersede visual directions. Process a known turnId once and return its prior status on retransmission. Keep a bounded event ring for reconnect. Events from an older state never replace current results or direction. Closing a session cancels pending work and discards late output.

## Operational bounds

Initial defaults: one active speech capture and Director session per app session; maximum 12 accepted turns in working context; 2,000 characters per final utterance; 30 seconds per push-to-talk capture; 8-second model-call deadline; 2 minutes idle and 15 minutes total session lifetime. Bound speech bytes according to the verified codec/rate and reject mismatches. Maintain 100 application events for replay; an older cursor requests a fresh snapshot. Limit pending final turns to two and show busy status if exceeded. Apply a server-owned concurrency and spend gate before opening paid sessions; local defaults are not a claim of production-scale abuse protection.

## Adapter obligations

Nebius: select supported JSON mode, validate locally, deadline/usage receipt. SLNG: discover model, format, language, finality, auth and close semantics before wiring. fal: create/configure/direct/close operations with documented transport mapping. External references: [provider strategy](PROVIDER_STRATEGY.md). No production secrets in schema examples.
