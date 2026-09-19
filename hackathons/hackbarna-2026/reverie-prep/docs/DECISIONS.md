# Decision index

The canonical prep ledger is [00_STRATEGY/DECISIONS.md](../00_STRATEGY/DECISIONS.md). This file exists for workspace documentation conventions and must not become a second divergent ledger.

Key architecture choices: generic typed kernel plus cinema configuration (D05); one-instance ephemeral sessions (D06); minimal TypeScript client/server (D07); deterministic guardrails around model decisions (D08–D09); fresh public implementation at kickoff (D12); independent timed rebuild (D13); canonical local path (D14).

New implementation facts belong in PROJECT_STATE with evidence. Architecture changes should update the canonical decision ID, affected contracts and rebuild prompts together.
