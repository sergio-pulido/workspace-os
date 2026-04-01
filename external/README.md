# external

Reference-only upstream clones, imported samples, and comparison repos live here. This bucket is for **reading, learning, diffing, and extraction**, not for routine in-place development.

If a repo becomes an active open-source fork or contribution target, move it to `oss/`.

## Tracking rule

- The folder itself is tracked by `workspace-os`.
- Child contents are gitignored by `workspace-os`.
- Each real repo inside this bucket owns its own lifecycle.
- Prefer not to modify these repos unless a task explicitly requires it.
