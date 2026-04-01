# runs

Ephemeral run outputs, logs, and generated artifacts live here. The workspace repo tracks only the shell of this bucket.

## Tracking rule

- The folder itself is tracked by `workspace-os`.
- Child contents are gitignored by `workspace-os`.
- Each real repo or artifact set inside this bucket owns its own lifecycle.
