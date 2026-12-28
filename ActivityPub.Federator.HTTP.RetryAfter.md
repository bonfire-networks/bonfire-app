# `ActivityPub.Federator.HTTP.RetryAfter`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/http/retry_after.ex#L1)

Takes into account the Retry-After header returned by the server when the rate limit is exceeded.

Inside an Oban job whose work runs in `ActivityPub.Federator.Worker.run_job/2` (as that of the federation workers does) a 429 raises `RateLimitSnooze`, which that function turns into `{:snooze, seconds}`: the job is rescheduled for as long as the remote asked, and since snoozing raises `max_attempts` alongside `attempt`, waiting costs no retry.

Elsewhere there is no job to reschedule, and the only way to honour a delay is to block the caller and its database connection with it, so the 429 goes back to the caller at once and the request is not repeated.

Only 429 is handled here. A 503 also carries `Retry-After` and is honoured in `APPublisher`, because it says the HOST is in trouble: absorbing it into a snooze would keep that from ever reaching the failure handling that records it.

Based on `TeslaExtra.RetryAfter`

# `retry_after_sec`

The `Retry-After` delay in seconds, or nil when the header is absent or gives an HTTP-date, which RFC 9110 also allows and we do not read.

Public because the publisher honours the same header on a 503, which it has to do itself: a 503 says the host is in trouble, so it has to reach the failure handling that records that, rather than being absorbed into a snooze here.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
