# Design brief — Claude Design handoff

## Objective

Design Reverie, a premium 16:9 television discovery experience whose background is a living visual interpretation of spoken taste. Deliver connected mockups and implementation annotations tomorrow. This file is the brief; no mockups have yet been generated.

Hero promise: “Find what you want to feel.” Brand name REVERIE is provisional. The audience should recognize streaming conventions but see an original product. Every depicted protagonist is synthetic. Subtle humor belongs in editorial rows, not error messages.

## Visual system (rehearsal baseline)

Canvas 1920×1080 and check at 1280×720. Safe inset 5%. Near-black background #090B12, warm foreground #F5F2EC, muted #A9AFBF, cool accent #B7C5FF and restrained amber #E8BA78. Use a locally available/system sans for mockups; any downloaded font requires an explicit license record. Display title 64–88px, hero prompt 40–48px, body 28–32px, metadata 24px at 1080p. Scale coherently rather than fixing pixel values across displays.

Full-bleed imagery with a bottom/side gradient makes text readable. Three recommendation cards receive equal attention; first result may be slightly emphasized without hiding alternatives. Taste chips appear briefly after updates, no persistent technical sidebar. Mic control stays discoverable. Focus treatment is high-contrast outline plus modest scale, never color alone.

## Deliverables

All 12 screens in [inventory](SCREEN_INVENTORY.md), their permission/loading/error variants, a connected remote/keyboard flow, component states, spacing/type/color tokens, motion annotations and a small asset reference sheet. Export static 16:9 boards plus the editable design link. Produce exact keyboard focus order and back behavior; do not provide only attractive screenshots.

## Prompt for Claude Design

Create the full Reverie TV mockup set from this brief, SCREEN_INVENTORY, MOTION_AND_TV_UX and COPY_DECK. Use the approved synthetic catalog references when available. Show Home, Listening, Transcript, Taste Formation, Clarification, Live Imagination, Refinement, Results, Detail, Dream CTA, Fullscreen Dream and Diagnostics. Design the state transitions, mic denied, provider delay, fewer results and stream lost variants. Use clearly labelled placeholder art until fal assets exist. Keep browser implementation constraints realistic. No mobile-first layout, chat sidebar, fake match probabilities or pre-rendered video labelled live. Deliver boards, tokens, components, focus map and unresolved design decisions.

## Acceptance

Read at couch distance, complete using arrows/Enter/Back, content remains legible over bright footage, reduced-motion state remains understandable, results and Dream CTA need no mouse hover. Sergio approves visual direction in one short review; fix readability before decorative polish.
