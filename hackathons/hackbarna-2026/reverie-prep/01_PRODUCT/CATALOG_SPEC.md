# Synthetic catalog contract

## Candidate vs cinema metadata

The kernel accepts Candidate: id, label, dimensions, attributes, contentFlags, assetRefs. Movie metadata extends this through configuration: title, tagline, synopsis, genres, runtimeMinutes, fictionalReleaseYear and synthetic=true. A separate adapter translates catalog fields to the kernel. No film title or genre literal belongs in kernel logic.

Required metadata: stable lowercase kebab-case ID, unique title, one-sentence tagline, 35–60 word synopsis at production time, at least one configured genre, positive integer fictional runtime, complete relevant content flags and reviewed taste vector. Do not show invented critic ratings or claim a fictional age rating is an official certification. Use editorial content notes.

Required P0 media for six complete films: fal-generated poster and backdrop with manifest references, alt text and provenance status approved. Premium trailers are P1. Missing trailers use stills without a play icon. A detail page says “Fictional film · Synthetic catalog.” No full film playback claim.

## Discovery

Eligibility applies hard constraints and rejected IDs before ranking. Every ranked candidate must exist in the current immutable catalog snapshot. Recommendation response carries catalogVersion and stateVersion. Reject stale results instead of flashing them over a newer correction.

Show three cards when at least three qualify. For one or two, show that count and a specific optional relaxation. For zero, show “Nothing fits every limit yet” and ask which limit may change. Never silently relax runtime or exclusions.

## Production gate

Review title collisions before publication, confirm assets match descriptions, validate every reference, and run queries that select contrasting genres—not just the scripted sci-fi set. Six entries cover the golden path plus comedy, romance and western counterexamples. Catalog growth to 24 uses the same schema; do not introduce an external API or database.

See [catalog plan](../04_CONTENT/MOVIE_CATALOG_PLAN.md) and [manifest](../04_CONTENT/ASSET_MANIFEST_SPEC.md).
