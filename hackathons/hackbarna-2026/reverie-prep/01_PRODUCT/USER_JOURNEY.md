# User journey

## Golden path

| Beat | User intent/action | System response | Exit condition |
|---|---|---|---|
| Home | Arrive undecided | Cinematic catalog, hero, one prominent Speak action | Activate microphone |
| Permission | Allow microphone | Explicit browser permission and visible recording indicator | Capture starts or labelled recovery |
| First thought | “Something intense. Maybe a war movie.” | Live transcript preview, commit final speech once | Valid TasteState v1 |
| Imagine | Wait briefly | First latent movie frames; short taste chips | Stream running, never a pretend trailer |
| Clarify | Answer whether fictional is welcome | Update genres/setting, preserve intensity | Version 2 rendered/queued |
| Refine | “More adventure. Nothing depressing.” | Reduce bleakness, increase adventure; no invented romance preference | New visual direction visible |
| Constrain | “Fast, little romance, under two hours.” | Explicit pace/romance/runtime update | Candidates filtered and ranked |
| Choose | Inspect three cards | Grounded reason, runtime, optional focused trailer | Detail or refine |
| Dream | Select “Still not quite right? Dream it.” | Same live scene fills display | Fullscreen with visible exit affordance |
| Return | Back/Escape | Results restored; previously focused control selected | Continue or end session |

## Alternate paths

Skip a question: no invented answer; rank with current evidence and indicate uncertainty. Start over: clear state, close all provider sessions, reset focus. Say “No, the other one”: clarify referent unless focused candidate resolves it. No eligible movies: name the blocking constraints and ask which to relax. Session idle: warn before ending live generation; never charge indefinitely on an abandoned screen.

## Experience criteria

The user can explain why the recommendation changed. The screen remains readable while visuals move. Recording is never hidden. Input remains available while the stream catches up. A result is always tied to a specific TasteState version. Finishing discovery must not require opening a diagnostics panel or reading JSON.

## Instrumented journey

Record anonymous session/turn IDs, accepted state versions, stage timestamps and mode changes. Keep raw audio out of logs. A rehearsal observer marks the first frame visibly matching each correction, since a transport acknowledgement is not enough.
