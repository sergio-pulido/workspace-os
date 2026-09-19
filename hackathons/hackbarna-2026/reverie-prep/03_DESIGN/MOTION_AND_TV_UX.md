# Motion and television UX

## Input model

Arrows move through visible interactive controls; Enter selects; Back/Escape closes the topmost overlay or exits Dream. A focused Speak button toggles push-to-talk. Space may mirror activation when focus is not in a text field. Microphone permission must be obtained through an explicit gesture. Pointer use is supported but never required.

Focus order: Home Speak → featured cards → editorial row; Results first card → second → third → Refine → Dream. Detail opens with Back/preview focus and restores the originating card on close. Fullscreen restores Dream CTA focus. Lists do not wrap unexpectedly. No action lives only behind hover.

## Readability

Use the 5% inset, large type, short lines and a stable lower-third scrim. Validate darkest and brightest planned backgrounds. Target at least 4.5:1 text contrast and 3:1 focus/UI boundaries; check rendered frames, not just flat token pairs. These are design targets to verify, not a certification. Do a human reading test at 2–3m on the actual display.

## Motion budget

Focus transitions 120–160ms. Overlay fades 180–240ms. Dream expansion 350–450ms if playback remains stable; otherwise a simple fade. Taste chips appear for approximately 2 seconds after a change. Do not animate background scene changes to imply the generator has responded before it has.

Reduced motion disables scale and spatial transitions, keeps short opacity changes and allows pausing decorative media. The generated stream may remain user-controlled; clearly expose Stop/Back. Only one optional trailer plays at a time, muted and focused. Pause all trailers during mic capture and Dream.

## Audio and platform reality

Start Director muted. Audio activation requires a user gesture and tested browser behavior. P1 TTS ducks or mutes other audio. Do not claim native Titan OS remote microphone integration: P0 is a browser running on a laptop/large display with keyboard/remote simulation. Real TV codec/WebRTC support is a separate test.

## QA checklist

Traverse every screen without mouse; verify focus after retry, results rerank and Back. Repeat at 720p. Check bright frames, permission denial, zoom, reduced motion and autoplay blocking. Ensure at most one live stream and one active microphone track exist after repeated entry/exit.
