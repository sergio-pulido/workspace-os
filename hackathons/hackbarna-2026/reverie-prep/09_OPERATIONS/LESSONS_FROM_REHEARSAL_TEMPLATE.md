# Lessons from rehearsal — template

Copy into a new dated receipt; do not fill observations with hypothetical examples. Initial status: NOT RUN.

## Run identity

Run ID; date/timezone; private repo/commit; prep revision; machine/browser/display; network; provider model/SDK versions; initial balances/budget cap; start/end; elapsed; live/fixture/recorded mode.

## Outcome

P0 gates PASS/FAIL/NOT RUN; first full loop timestamp; number of complete sessions; failed sessions; first-frame and semantic direction latency; cost observed vs estimated; teardown confirmed or unknown.

## Observation table

| ID | Timestamp / reproduction | Expected | Observed | Evidence | Severity | Fix/spec owner | Retest |
|---|---|---|---|---|---|---|---|
| Fill after run | | | | | | | |

Severity: critical blocks P0 or exposes credentials/cost; high breaks a common path; medium slows/confuses; low is cosmetic. Separate provider limitation, app defect, bad prompt, missing metadata and design failure.

## Causal learning

For each major failure state the smallest supported explanation, alternate explanations, proposed correction and how the next test distinguishes them. Do not call an API slow from one busy-network sample. Do not blame the model for a missing catalog tag.

## Changes to preparation

List exact specs/prompts/designs/assets changed, decision IDs and new checks. Capture missing documentation that forced the builder to guess. If a fix only exists in code, the prep workspace is not ready for independent rebuild.

## Build economics

Elapsed vs active time; setup, coding, provider waiting, asset work, review and rework. Identify the five largest avoidable delays. State what to cut before the next run and what must remain P0.

## Next run

Fresh directory name; frozen input set; acceptance targets; owner; estimated cost; scheduled time. For a failed <6h rebuild, record the exact missing P0 pieces and prohibit changing the clock definition retrospectively.
