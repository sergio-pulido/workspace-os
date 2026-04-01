Use the workspace as a developer operating system, not as one giant repo.

### First
Read:
- `AGENTS.md`
- `WORKSPACE_AGENT_ROUTING.md`
- `WORKSPACE_CONVENTIONS.md`
- `.codex/*`

### Then
Identify the target repo and read its local context:
- `<target>/AGENTS.md`
- `<target>/docs/standards-index.md`
- `<target>/docs/specs/*`
- `<target>/docs/decisions/*`
- `<target>/.codex/*`
- `<target>/README.md`

### Rules
- keep changes scoped to the target repo
- follow local product truth
- do not invent scope
- verify in the real target repo
- do not claim completion without proof

### Canonical references
- use `engineering-os-v1` for general standards, templates, and scaffolds
- use `agent-harness-kit` for runtime agent assets and `.agents`
- use this repo for workspace routing and shared ancestor context only

### Final report
Return:
- target repo
- summary of changes
- files changed
- commands run
- pass/fail result of each command
- known gaps
- next steps
- final status: Done / Partial / Blocked
