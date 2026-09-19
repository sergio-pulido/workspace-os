# Asset manifest specification

## Identity and fields

Each AssetRecord has assetId, movieId or latent-scene ID, kind (poster/backdrop/still/trailer/reference), version, relativePath or ownedPublicUrl, mimeType, width, height, durationSeconds for video, checksum, altText, status, provenance and rightsReview.

Provenance contains provider, exact model ID/version if exposed, promptVersion, promptText or private prompt reference, seed when supported, inputReferenceIds, request/receipt ID, generatedAt, accountAlias (never key/email), cost and currency if observed. Unknown values are null with a reason; do not fabricate seeds or cost estimates as paid amounts.

rightsReview: reference origin, selected model terms URL/date, permitted use notes, reviewer and outcome. status progresses planned → generated → reviewed → approved; rejected is terminal for that version. Editing an asset creates a new version and records the tool used.

## Naming and target formats

`movie-id__poster__v01.webp`, `movie-id__backdrop__v01.webp`, `movie-id__trailer__v01.mp4`. Target poster 2:3 at 1000×1500 or better; backdrop 16:9 at 1920×1080 or better, adapted to actual supported generation/export sizes. Trailer target 5–10 seconds, 16:9, browser-compatible encoding tested on the demo machine. These are desired delivery specs, not provider guarantees.

Keep source originals separate from optimized app assets. Generated art has no titles baked in; overlays stay editable. Public URLs must remain reachable for the event. Avoid temporary signed generation links as the only storage source.

## Validation

Every catalog asset reference resolves to an approved record. Movie IDs match the catalog. Width/height and duration come from file inspection. Checksums match delivered bytes. No private local path, key or account identifier appears in a public manifest. Placeholder art has provider=null and cannot be counted as fal artwork. Trailer absence is explicit null, not a broken path.

## Budget ledger

For each batch record intended count, attempt cap, actual accepted count, rejected count, measured charges and remaining verified budget. Use maximum two attempts per still in the first batch, then revise the prompt rather than brute-force generation. Reconcile receipts before the next batch.
