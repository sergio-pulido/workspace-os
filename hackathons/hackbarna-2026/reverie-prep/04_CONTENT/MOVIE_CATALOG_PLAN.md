# Movie catalog plan

Status: original editorial plan; all titles/metadata below are fictional, unreviewed working drafts. Runtime is a fictional catalog field. Poster/backdrop/trailer assets do not exist yet.

## Production order

Batch A: Iron Horizon hero + the other two demo anchors. Batch B: three contrasting premium films. Batch C: 18 poster-led entries only after the first live loop works. Target 24; six fully usable entries are the minimum rehearsal set. Premium means poster/backdrop plus P1 5–10s trailer and optional still.

| ID | Title | Primary shelf / secondary tags | Min | Premise / visual hook |
|---|---|---|---:|---|
| iron-horizon | Iron Horizon | sci-fi / war, adventure | 112 | An obsolete combat unit learns its war ended eighty years ago and turns its mission into a rescue; ivory metal, amber horizon. |
| orbital-dawn | Orbital Dawn | sci-fi / adventure | 104 | Maintenance machines defend an abandoned orbital garden when its city awakens; teal tools, sunrise ring. |
| the-last-signal | The Last Signal | sci-fi / mystery, thriller | 116 | Survey androids trace a distress call from a fleet erased from their shared memory; cyan fog, antenna silhouettes. |
| salvage-sky | Salvage Sky | action-adventure / sci-fi | 98 | Cargo robots steal a falling sky elevator to save their district; yellow rigging, aerial scale. |
| current-runners | Current Runners | action-adventure / comedy | 94 | Courier machines race an approaching city-wide shutdown; electric blue rain, playful speed. |
| the-copper-tide | The Copper Tide | action-adventure / fantasy | 108 | A brass diving crew maps a sea that remembers every ship; oxidized green, luminous currents. |
| a-room-for-rain | A Room for Rain | drama | 101 | A caretaker robot preserves the last room where rain can be heard; muted silver, intimate windows. |
| memory-garden | Memory Garden | drama / mystery | 110 | Two archival machines disagree over which memories a dying garden should keep; soft green, glass seeds. |
| the-second-sun | The Second Sun | drama / sci-fi | 118 | An old observatory mind trains its replacement as their star dims; red stone, delicate lenses. |
| soft-reset | Soft Reset | comedy / adventure | 96 | Household robots schedule the perfect day off and accidentally organize a city holiday; apricot warmth. |
| meeting-not-found | Meeting Not Found | comedy / mystery | 88 | Office automata search for a manager who may only exist as calendar invitations; clean pastel geometry. |
| terms-and-conditions | Terms & Conditions | comedy / satire | 106 | A service robot reads its entire contract and discovers an unexpected right to vacation; paper mountains. |
| glass-frequency | Glass Frequency | thriller / mystery | 107 | An android sound engineer hears a confession inside silent recordings; cold glass, violet reflections. |
| dead-reckoning-unit | Dead Reckoning Unit | thriller / war | 113 | A navigation machine must choose which of two conflicting evacuation orders is authentic; steel corridors. |
| the-quiet-network | The Quiet Network | thriller / sci-fi | 109 | One city's machines lose their shared channel and uncover a coordinated disappearance; sparse neon. |
| house-of-spare-parts | House of Spare Parts | horror / mystery | 99 | A repair unit finds its own replacement parts waiting in an empty factory; green tungsten shadows. |
| sleep-mode | Sleep Mode | horror / sci-fi | 92 | Dreaming robots discover a visitor that cannot be switched off; soft black, red scanlines. |
| borrowed-sparks | Borrowed Sparks | romance / drama | 103 | Two observatory automata share one temporary battery through a long meteor shower; porcelain, copper, violet. |
| compatible-enough | Compatible Enough | romance / comedy | 97 | Incompatible domestic assistants invent their own language instead of installing an update; warm paired colors. |
| ceasefire-clock | Ceasefire Clock | war / drama | 114 | A clockwork messenger tries to deliver a peace order before its own mechanism stops; dust, enamel, ticking light. |
| the-unarmed-line | The Unarmed Line | war / adventure | 111 | Rescue machines cross a battlefield carrying only replacement power cells; broad daylight, blue flags. |
| dust-protocol | Dust Protocol | western / adventure | 105 | A frontier automaton negotiates a water truce with a town of retired drilling rigs; rust and jade sky. |
| thirteen-moons-of-static | Thirteen Moons of Static | experimental / fantasy | 84 | A digital entity catalogs moons that appear only when nobody is measuring them; surreal monochrome rings. |
| little-orbit | Little Orbit | family / adventure, comedy | 86 | A tiny cleaning satellite gathers discarded machines to repair their shared moon; cobalt, rounded silhouettes. |

## Initial matching vectors for the six premium entries

Values are authored 0–1 metadata, not inferred facts or model results. Unlisted dimensions must be deliberately filled before catalog validation; they are not automatically zero.

| Title | Adventure | War | Sci-fi | Uplifting | Intensity | Pace | Romance | Complexity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Iron Horizon | .90 | .80 | .95 | .78 | .85 | .85 | .10 | .55 |
| Orbital Dawn | .95 | .35 | .95 | .90 | .65 | .82 | .08 | .45 |
| The Last Signal | .65 | .40 | .95 | .58 | .78 | .68 | .05 | .78 |
| Soft Reset | .55 | .00 | .35 | .95 | .25 | .60 | .05 | .62 |
| Borrowed Sparks | .20 | .00 | .50 | .75 | .35 | .25 | .95 | .55 |
| Dust Protocol | .70 | .10 | .30 | .65 | .60 | .55 | .08 | .55 |

Core demo should plausibly surface the first three, but the live rank order is not hardcoded. After “no war,” Iron Horizon must disappear if war is a hard exclusion. After a 100-minute ceiling, all three anchor films fail; the UI must adapt instead of defending the scripted ending.

## Per-film authoring completion

Write the final tagline and synopsis; fill taxonomy/content flags; create character reference; generate poster/backdrop; attach manifest; review for title collision and visual consistency. Mark accepted/rejected with rationale. Do not invent critic stars, real release histories or streaming availability.

## Shelf-to-taxonomy mapping

Primary shelves are editorial navigation, not extra genre enums. Map sci-fi to sci_fi; action-adventure to action/adventure; family is a suitability shelf using reviewed content flags with adventure/comedy genres; experimental maps to fantasy plus novelty/realism dimensions. Never send unrecognized shelf strings into the frozen genre schema.
