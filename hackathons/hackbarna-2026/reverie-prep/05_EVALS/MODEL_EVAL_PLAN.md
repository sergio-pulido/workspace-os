# Model evaluation plan

## Purpose

Select a Nebius configuration for the real workload: state extraction, retained constraints, useful clarification, grounded ranking and visual directions. Do not benchmark generic trivia or declare a provider faster from one call.

P0: run the golden path and invariant fixtures on one supported model. P1: compare two or three accessible Token Factory models with exactly the same prompt/schema/catalog. Model IDs, temperatures supported, token caps and prices are recorded at run time.

## Protocol

Use the 30 cases in [test conversations](TEST_CONVERSATIONS.md). Cases 01–20 are development; 21–30 are held out for final scoring. Freeze fixture version and expected predicates before comparing models. Evaluate extraction and ranking stages separately and the whole decision path together. Repeat each case three times per model, sequentially at a documented concurrency of one; separate cold start and warm runs. Report samples, failures and missing usage, not just averages. Freeze model selection after the comparison; changing prompts invalidates the held-out claim unless a new holdout is added.

## Metrics

- Valid bundle rate before/after one repair.
- Hard constraint extraction/retention accuracy; any invalid recommendation is a release blocker.
- Preference predicate pass rate on known dimensions; do not score invented exact decimals.
- Clarification quality: relevant, non-repeated, one-dimensional, short (human 0/1 rubric each).
- Ranking: allowed IDs, hard-filter safety, graded relevance 0–3 and NDCG@3 where enough eligible candidates exist. Human labels are assigned before looking at model identity.
- Direction fidelity: latest preferences represented, original synthetic cast, no contradicted exclusions (human rubric).
- p50/p95 bundle latency, total input/output tokens, measured or calculated cost with source rate/date, repair count.

## Selection rule

First require zero hard-constraint violations and all critical lifecycle tests passing. Among passing candidates choose the lowest latency that meets ≥90% semantic predicate accuracy and ≥95% first-pass schema validity in this small fixture set. These are proposed gates, not results. Cost breaks close ties; don't build separate routing unless it measurably improves the whole interaction.

## Reporting

Use a dated table with model/configuration, sample count, cold/warm treatment, quality, latency, cost and limitations. Record raw redacted fixture outputs. No live user audio. A one-model run supports “validated on our fixtures,” not “benchmarked three models” or general superiority. No Nebius performance claim is currently measured.
