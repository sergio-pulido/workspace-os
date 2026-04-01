# Universal Session Prompt

Read and obey, in order:

## Workspace level
1. `AGENTS.md`
2. `WORKSPACE_AGENT_ROUTING.md`
3. `WORKSPACE_CONVENTIONS.md`
4. `.codex/*`

## Then target repo level
1. `<target>/AGENTS.md`
2. `<target>/docs/standards-index.md`
3. `<target>/docs/specs/*`
4. `<target>/docs/decisions/*`
5. `<target>/.codex/*`
6. `<target>/README.md`

Use the workspace shell and the target repo local rules.
Do not invent scope, architecture, or features outside the approved docs.

At the end, always report:
- target repo
- files changed
- commands run
- pass/fail results
- known gaps
- next steps
- final status: Done / Partial / Blocked
