# Definition of Done

A task is not done unless:

- requirements are satisfied
- code follows repo structure
- tests or evals relevant to the change exist
- docs are updated where needed
- validation commands were actually run
- affected apps or packages typecheck
- affected apps or packages build successfully
- relevant tests pass
- known blocking errors are zero
- rollout or safety concerns are stated if applicable

## Delivery status labels

### Done
All required verification passed.

### Partial
Some implementation is complete, but one or more required verification steps failed or could not be run.

### Blocked
The task cannot be completed due to missing information, broken environment, dependency issues, or unresolved repository constraints.
