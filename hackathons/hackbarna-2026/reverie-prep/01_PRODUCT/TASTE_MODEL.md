# TasteState v1

Status: contract frozen for rehearsal. Generic kernel stores configured dimensions; this document defines the cinema configuration.

## Envelope

| Field | Rule |
|---|---|
| schemaVersion | Literal 1 |
| sessionId | Server-issued opaque ID |
| stateVersion | Integer starting at 0; advances once per accepted turn |
| lastTurnId | ID of the final utterance that caused this state |
| dimensions | Map of configured dimension keys to value/evidence records |
| constraints | Explicit hard predicates with field/operator/value and evidence |
| unresolved | Named unknowns and unresolved contradictions |
| rejectedCandidateIds | Valid catalog IDs rejected this session |
| questionHistory | Bounded IDs and addressed dimensions |

A dimension record contains value (0–1 or null), confidence (0–1), sourceTurnId, evidence quote and explicit/inferred flag. Null means unknown, not 0.5. Confidence is a heuristic about extracted evidence, not a calibrated probability of liking a film. Keep at most 12 accepted turns in working context; retain active constraints and their evidence when summarizing older turns.

## Cinema taxonomy

Genres: action, adventure, comedy, drama, horror, romance, sci_fi, thriller, war, western, mystery, fantasy. Genre value expresses affinity independently; genres do not sum to one.

Continuous axes (0 → 1): mood.uplifting (bleak → uplifting), mood.intensity (light → intense), mood.comfort (disturbing → comforting), humor (serious → funny), mood.hope (tragic → hopeful), pace (meditative → kinetic), scale (intimate → epic), realism (grounded → surreal), complexity (easy → cerebral), novelty (familiar → weird), romance (none → central).

Aesthetics: retro, futuristic, industrial, natural, minimalist, neon, gothic, military, space, urban. Use independent affinities. Realism means visual/narrative grounding, not whether a film exists; do not infer surreal simply because it is sci-fi.

## Constraints

Runtime has comparator lt/lte and positive minutes. Genre exclusions are exact tags. Content exclusions are explicit catalog content flags (gore, disturbing_horror, sexual_content). Unknown catalog metadata cannot pass a hard constraint requiring that metadata. “No romance” excludes a romance genre or central romance flag; “little romance” sets romance ≤0.2 as a soft target unless the user explicitly makes it mandatory.

## Merge rules

Only addressed dimensions change. Explicit corrections replace prior values/evidence. Inferred values cannot override explicit constraints. Ambiguous evidence produces unresolved questions, not arbitrary precision. A user may explicitly relax a constraint; the new evidence supersedes the previous predicate. Contradictory same-turn hard predicates stay unresolved until clarified.

Example: war≈0.6 (tentative) → add sci_fi≈0.8 → adventure≈0.8, uplifting≈0.8 → pace≈0.8, romance≈0.15, runtime lt120. These are fixture target bands, not validated model outputs. The exact values are less important than semantic direction and retained constraints.

## Ranking responsibilities

After a valid state bundle is committed, deterministic eligibility comes first. A separate Nebius ranking call receives only allowed candidates and returns 0–1 utility scores plus up to two evidence-grounded reasons. Sort descending, stable tie by candidate ID. Reasons cannot reference an unknown preference. A generic fallback uses confidence-weighted dimension similarity, dividing by the sum of weights for known dimensions only; if no dimensions are known, use curated order and label it exploratory. Fallback is visibly marked and is not evidence of Nebius ranking success.

## Invariants to test

No out-of-range numbers or unknown dimension keys; monotonic versions; no cross-session leakage; explicit hard exclusions survive unrelated corrections; duplicate turns do not advance state; no fabricated film IDs; scores are never displayed as likelihood percentages.
