# oss

Open-source repositories and forks that may be actively patched, explored, or contributed to live here. Each child project should remain its own git repository. This workspace repo tracks only the folder shell.

Reference-only upstream clones should live in `external/`, not here.

## Tracking rule

- The folder itself is tracked by `workspace-os`.
- Child contents are gitignored by `workspace-os`.
- Each real repo inside this bucket owns its own lifecycle.
