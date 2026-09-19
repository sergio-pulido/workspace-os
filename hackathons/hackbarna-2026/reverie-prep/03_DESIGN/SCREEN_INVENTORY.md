# Screen inventory

These are experience states, not twelve mandatory routes. One screen shell and a small overlay system can implement most of them.

| ID | State | Required elements | Entry / primary action / exit |
|---|---|---|---|
| S01 | Home | Hero, curated row, Speak, synthetic catalog label | Fresh session / Speak / permission |
| S02 | Listening | Mic-active indicator, Stop, waveform if real data | Permission granted / finish speech / transcript |
| S03 | Transcript | Partial/final distinction, editable correction affordance | Speech / confirm final automatically / reasoning |
| S04 | Taste formation | Brief taste chips, loading acknowledgement | Valid first state / continue / question |
| S05 | Clarification | One question, Speak, Skip, Show choices | Decision / answer / reasoning |
| S06 | Live imagination | Running latent movie, discreet live status | First frame / refine / same canvas |
| S07 | Refinement | Updated chips, shaping status, retained context | New final turn / continue / results |
| S08 | Results | Three cards, why-fit, runtime, Dream CTA | Ranking / inspect / detail or Dream |
| S09 | Movie detail | Synopsis, content notes, synthetic disclosure, back | Select card / preview if exists / return focus |
| S10 | Dream CTA | “Still not quite right? Dream it.” | Results footer / Dream / fullscreen |
| S11 | Fullscreen dream | Same media, exit hint, mute state | Dream / Back / results |
| S12 | Diagnostics P1 | Version/timings/mode, redacted errors | Operator shortcut / inspect / prior state |

## Required variants

S02: denied permission, disconnected microphone, silence. S04/S05: malformed response, timeout, correction, skip. S06/S11: delayed frames, blocked autoplay, reconnect, stopped stream, labelled recording fallback. S08: zero/one/two results and no trailer. S09: missing media and safe fallback.

## Components

App shell, CinematicBackdrop, VoiceControl, TranscriptLine, TasteChipGroup, ClarificationPrompt, CandidateCard, ResultsRow, DetailOverlay, DreamControl, StatusNotice, FocusRing. Names are implementation suggestions; acceptance depends on behavior, not exact naming.

## Annotation template

For each board record viewport, state, data fixture, focused element, next focus on every arrow, Enter action, Back action, loading/error handling, contrast overlay, motion duration and asset IDs. Mark whether the visual is a real asset or placeholder. Missing focus annotation means the board is not implementation-ready.
