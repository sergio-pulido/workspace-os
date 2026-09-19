# Failure modes and recovery

| Failure | Detection | User behavior | Engineering response / proof |
|---|---|---|---|
| Mic denied | Browser capture error | Explain permission; Retry or “Type instead” | No hidden recording; text mode labelled |
| No speech / noise | No final transcript after bounded capture | “I didn't catch that” | End capture; retry without state mutation |
| STT wrong | User sees final transcript and corrects | Replace meaning via new turn | Preserve earlier unrelated constraints |
| Invalid Nebius JSON | Schema validation fails | Short retry state | One repair attempt with validation errors, then keep last good state |
| Nebius timeout | 8s proposed deadline | Retry or labelled basic suggestions | Abort/discard late result; no fabricated LLM answer |
| Unknown candidate ID | Output not in allowed IDs | Keep prior results | Reject bundle; record redacted validation failure |
| No eligible titles | Deterministic filter empty | Ask to relax named constraint | No invalid filler cards |
| Director delayed | First-frame/direction timer | Delay hint while conversation remains usable | Keep newest pending direction only |
| Director disconnected | Transport state/error | Label stopped scene; Retry/catalog mode | Close stale handle; bounded fresh reconnect |
| Autoplay blocked | Playback promise rejection | “Press to start your scene” | User gesture; do not silently show blank video |
| TTS echo | Repeated recognition during playback | Push-to-talk control | Cancel TTS before capture; no automatic loop |
| Out-of-order events | Version/correlation mismatch | No visible regression | Discard stale events; log counts |
| Missing asset | Manifest/load failure | Designed neutral artwork fallback | Fail catalog production gate; never misattribute substitute |
| Credit/rate limit | Provider code / quota response | Clear unavailable state | Stop retry storm; no automatic account rotation |
| Network loss | Socket closure + request failures | Offline catalog mode labelled | Dispose transports; retry only on user action |
| Session expiry | 15m session cap or 2m idle target | Warn, then stop live generation | Release mic and stream; new session starts clean |
| Server restart | Session missing | “Session ended. Let's start again.” | No promise of persistence |

Retries: one automatic retry only for known transient safe operations. Avoid retrying session creation if outcome is uncertain until its handle/status is reconciled. Retry delay is bounded; user can stop at any time. Unknown exceptions surface through a typed error envelope.

All fallback demos must announce their mode. A recording is recovery evidence, never a live-success substitute. See [latency plan](../05_EVALS/LATENCY_PLAN.md) for separate transport and perception measurements.
