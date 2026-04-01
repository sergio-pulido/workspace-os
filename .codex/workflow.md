# Agent Workflow

1. Read workspace guidance
2. Identify the target repo
3. Read target repo local guidance
4. Inspect affected files and architecture
5. Implement the smallest correct solution
6. Add tests or evals proportionate to risk
7. Run real verification in the target repo
8. Fix failures
9. Re-run verification until stable or genuinely blocked
10. Update docs if needed
11. Return final structured report

## Verification order

When applicable:
1. dependency install
2. typecheck
3. lint
4. tests
5. build
6. startup/runtime smoke checks

## Completion rule

Do not mark the task as complete unless:
- the affected scope compiles
- relevant tests pass
- the affected build passes
- no known blocking errors remain
