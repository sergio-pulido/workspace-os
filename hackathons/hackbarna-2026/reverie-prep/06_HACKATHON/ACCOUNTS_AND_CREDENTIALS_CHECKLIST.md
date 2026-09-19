# Accounts and credentials checklist

No credentials are stored here. No account balances or access were inspected in this task. Owner: Sergio; execution tomorrow before paid generation.

| Account | Known | To verify | Receipt |
|---|---|---|---|
| fal | User reports three accounts with $50 each from prior event | Actual remaining credit, expiry, model eligibility, current price, limits | Account alias + date + pass/fail only |
| Nebius | Required by direction | Token Factory access, model listing, key scopes, budget | Model ID, successful structured response |
| SLNG | Required voice layer | STT model, language, codec, WebSocket auth, quotas | Noisy microphone probe |
| Devin | Intended event teammate | Login, event entitlement, private rehearsal/public repo access | Small task and review link |
| GitHub | Repositories tomorrow/kickoff | Correct owner, private visibility, SSH/token permissions | Repository URL after creation |
| Claude Design | Mockups tomorrow | Access and artifact export workflow | Editable link plus local exports |
| Event | Attendance expected by user | Registration confirmation, rules, sponsor claim process | Dated confirmation reference |

## Handling

Keep secrets in the existing local secret mechanism and ignored environment files. `.env.example` contains names/descriptions only. Browser-exposed environment variables cannot hold provider keys. Redact screen recordings, logs and generated reports. Use least-privilege repo access for Devin and revoke temporary access after the event when no longer needed.

## Cost control

Verify one account at a time. Reported credits are not a pooled budget. Proposed rehearsal ceiling is $30 with $10 reserved for live tests; stop on unknown charges or insufficient balance. No automatic top-up, purchase, transfer or account cycling. Price verification happens before the first batch, and actual receipts update the ledger after it.

## Before public deployment

Confirm server-only keys, authenticated provider relay, session caps, allowed origins, fixed allowed models, operator gate and resource close. Validate an unauthorized request fails without incurring generation. Rotate any accidentally exposed key and remove it from published history through an explicit remediation workflow.
