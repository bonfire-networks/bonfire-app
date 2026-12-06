# `ActivityPub.Federator.HTTP.RateLimit`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/http/rate_limit.ex#L1)

Rate limit middleware for Tesla using Hammer 7.

Based on `TeslaExtra.RateLimit` and `TeslaExtra.RetryAfter`

# `snooze_seconds`

How long to snooze an Oban job for, in SECONDS, given Hammer's retry-after in milliseconds.

Capped at one rate-limit window, since waiting longer than the window cannot help. Its own function because `call/3` is compiled out under `:test`, and this is the arithmetic worth pinning: `{:snooze, n}` takes seconds while Hammer answers in milliseconds, and multiplying instead of dividing postponed a rate-limited delivery by up to 115 days.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
