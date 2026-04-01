# catalog

Machine-readable workspace inventory lives here.

## Current files

- `repos.yaml` — curated list of present namespaces and repos by bucket
- `owners.yaml` — lightweight owner/steward definitions
- `active.yaml` — current focus areas and active maintenance tracks
- `repo-commands.yaml` — known bootstrap/inspect/verify commands for key repos

## Usage notes

- This catalog is a workspace aid, not product truth.
- `status: present` means the directory exists in the workspace.
- Ownership, build commands, and local contracts still live in each target repo.
- `repos.yaml` is the index and points to the companion catalog files.
