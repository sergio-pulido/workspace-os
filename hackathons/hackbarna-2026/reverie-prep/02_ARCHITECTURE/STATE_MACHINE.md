# State machine

Model conversation and stream as parallel state regions; a slow renderer must not block speech or show fabricated completion.

## Discovery region

| State | Event / guard | Next | Effect |
|---|---|---|---|
| idle | Speak | requestingPermission | Request microphone |
| requestingPermission | granted | listening | Open verified speech path |
| requestingPermission | denied | recoverableError | Offer explicit text path |
| listening | partial | listening | Update preview only |
| listening | final, new turnId | reasoning | Stop capture; enqueue final |
| reasoning | bundle valid, version current | clarifying or ranking | Atomic state commit, direction dispatch |
| reasoning | invalid/timeout after repair | recoverableError | Keep last good state |
| clarifying | Speak | listening | Cancel TTS if enabled |
| clarifying | Show results | ranking | Rank known eligible candidates |
| results | Reject/refine | listening or reasoning | Record valid rejection or new utterance |
| results | Dream, stream running | dreaming | Expand same media element |
| results | Dream, stream not running | results | Offer retry; no false live claim |
| dreaming | Back | results | Restore previous focus |
| any | Reset | idle | Close providers, clear state, new session |
| any | Expiry/close | ended | Cancel pending work and release resources |

A committed state can enter a short **ranking** state: filter eligible candidates → call Nebius → validate IDs/scores/reasons → results. Zero candidates bypasses the model. On failure, offer retry or labelled basic suggestions; retain valid preferences. “Show results” from clarifying enters ranking, not immediate stale results. New speech interrupts/supersedes a pending ranking and late ranking output is discarded.

## Stream region

notStarted → connecting → running → delayed/disconnected → reconnecting → running or failed → closed.
Start after the first committed visual intent, not at page load. Each accepted preference update marks the requested version. Coalesce queued directions. After reconnect, configure from latest state and declare that continuity restarted. A Dream transition only changes presentation; it must not create a second provider session.

## Guards and races

Provider callbacks require the active session generation token; a reset invalidates all older callbacks. A late reasoning response cannot revive a closed session. One microphone owner and one live Director handle per session. Connection failure cannot automatically erase preferences. A newer transcript can arrive while video catches up, but only finalized, serialized turns commit state.

## Test traces

- Normal: idle → listening → reasoning → clarifying, repeated twice → results → dreaming → results → ended.
- Stale update: direction v2 arrives after v3 requested; UI retains v3 as desired and displays actual status honestly.
- Reset during reasoning: old response ignored, provider handles closed, new session v0.
- Reconnect: latest snapshot used once, previous result cards unchanged, no duplicate paid streams.
