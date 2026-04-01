# infra

Infrastructure, deployment, automation, and platform repositories live here. Each child project should remain its own git repository. This workspace repo tracks only the folder shell.

## Tracking rule

- The folder itself is tracked by `workspace-os`.
- Child contents are gitignored by `workspace-os`.
- Each real repo or artifact set inside this bucket owns its own lifecycle.
