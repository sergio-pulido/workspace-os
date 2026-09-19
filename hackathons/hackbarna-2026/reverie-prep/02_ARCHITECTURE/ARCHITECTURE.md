# Architecture

Status: implementation-ready design, not code. Rehearsal default is a small TypeScript browser app plus a single Node server. Package versions and deployment host remain probe decisions.

## Data flow

Microphone → browser capture → authenticated same-origin speech relay → SLNG → final transcript → session orchestrator → Nebius decision bundle → schema/constraint validation → committed TasteState → live visual direction → TV UI. When results are needed, filter against that committed state, make a separate Nebius ranking call and paint validated results.

The server filters the local catalog before asking Nebius to rank. Do not prefilter against the old state: a new utterance may relax a constraint and make previously excluded candidates eligible. Director media reaches the browser through its verified transport; server-side credentials authorize the provider connection. The app's event channel carries state, questions, results and status—not video frames.

## Boundaries

- **core:** typed dimensions, constraint evaluation, versioned merge, candidate validation, stable sort. No browser, provider SDK or Alodai imports.
- **cinema:** taxonomy, synthetic records, editorial matching metadata and visual templates.
- **providers:** Nebius decision adapter, SLNG speech adapter, fal Director adapter. Their transport quirks stay here.
- **server:** session authorization, bounded queues, TTL, rate/budget caps, provider calls and safe error mapping.
- **TV app:** focus, microphone affordance, transcript, live media, cards, detail, Dream It.

One process, one instance and in-memory sessions are deliberate. No PostgreSQL, Redis, vector DB, new service mesh or Alodai production dependency. Restart loses sessions with a visible message. If deployment cannot support long-lived speech connections, change the host or use a provider-supported transport proven in the probe; don't hide the limitation.

## Security and lifecycle

Keys stay server-side; arbitrary proxy targets/model IDs are not client-selectable. Use a signed short-lived session cookie with same-origin checks, request validation and per-session provider limits. Demo session creation needs an operator access gate if publicly hosted. Rate limiting is process-local for the one-instance rehearsal. Never call it multi-instance protection.

Raw audio is transient; log IDs, versions, durations and typed errors. Avoid full transcript/provider payload logs by default. Permit synthetic fixture capture only when explicitly selected. Treat model output and catalog text as data, never executable instructions or HTML.

## Reuse path

After the event, keep this repository independently runnable. An external Alodai adapter can translate platform permissions/configuration into DiscoverySession calls and events. A future manifest may declare capabilities, schemas, UI slots, API dependencies, lifecycle and compatibility. That is a proposal; no existing Alodai extension protocol compatibility is claimed or implemented here.
