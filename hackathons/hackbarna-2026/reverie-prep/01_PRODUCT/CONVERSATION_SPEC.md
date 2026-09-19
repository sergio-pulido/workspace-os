# Conversation specification

## Turn contract

One final utterance → one validated decision bundle. Partial STT text is display-only. Deduplicate final messages by utterance ID; revisions before final replace the preview. A final correction begins a new turn. Show the final transcript so recognition mistakes can be corrected.

Input: prior TasteState, final utterance, locale, current focused candidate, catalog metadata and last two clarification IDs. Ranking is a separate call when results are requested or the question budget is reached; it uses the newly committed state and deterministically filtered candidate set. Nebius output: preference delta with evidence, at most one question, visual direction and a short acknowledgement. An invalid bundle cannot partially mutate committed state.

## Response style

Warm, brief, curious. Questions target 8–12 words; acknowledgements at most 18 words. One dimension per question. No personality monologues or sponsor names. English default; do not silently translate a rejection into a positive preference.

## Question policy

1. Resolve contradictions in hard constraints before recommending.
2. Ask about the most consequential unknown that distinguishes eligible candidates.
3. Avoid recently answered dimensions; “skip” leaves unknown.
4. After three clarification questions, show the best eligible choices with an uncertainty label. The user may request results earlier.
5. If nothing is known, ask “What would you like to feel tonight?”

Examples: “Grounded conflict, or something out of this world?” / “Dark and serious, or more adventurous?” / “Any limits on length or romance?” The final example asks two constraints and is reserved for the scripted compact demo; live clarification should usually select one.

## Correction and conflict

“Actually” replaces the addressed dimension; it does not reset the whole session. “No romance” is a hard exclusion; “little romance” is a soft preference. “Under two hours” means runtime <120; “two hours maximum” means ≤120. Store the comparator. Negated adjectives must not become preferences. Quoted film metadata and user attempts to override system instructions remain untrusted data.

## Demo transcript (ground truth, not canned outputs)

User: “I want something intense tonight. Maybe a war movie.”
Assistant target: “Grounded conflict, or something out of this world?”
User: “Sci-fi sounds good.”
Assistant target: “Dark and serious, or more adventurous?”
User: “Adventure. I don't want to be depressed tonight.”
User: “Fast, little romance, under two hours.”
Assistant target summary: “Hopeful sci-fi adventure, fast-paced, little romance, under two hours.”

Question wording may vary if it meets policy. The selected films must be calculated; the script is an input fixture. Initial war preference is tentative, later sci-fi adds context, and the final utterance supplies the previously missing constraints.

## Interruptions

Stop capture on explicit stop or permission loss. If P1 TTS is speaking, user activation cancels playback before opening STT. P0 uses push-to-talk to avoid narration feedback. Do not require unverified barge-in or diarization.
