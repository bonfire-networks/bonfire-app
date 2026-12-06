# `ActivityPub.Observer`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/testing/observer.ex#L1)

A seam for watching AP documents exactly as they arrive from remote instances, before any normalisation or verification.

Two places see wire-format JSON: the inbox (documents pushed to us) and the fetcher (documents we pulled). Both are worth observing for the same reason, everything downstream is normalised, so `ap_object.data` can't answer "what did they actually send us", and documents we REJECT never reach the database at all despite being the ones most worth studying.

The library provides only the hook. What to do with a document (record it as an interop fixture, count it, tap it into a debugging UI) is the host app's business:

    config :activity_pub, :document_observer, {MyApp.Interop, :capture}
    config :activity_pub, :document_observer, fn document, context -> ... end

The observer is called with the decoded document and a context map describing where it came from:

  * `%{source: :inbox, headers: %{"signature" => …, "user-agent" => …}}`
  * `%{source: :fetch, url: id, status: 200, headers: […]}`
  * `%{source: :delivery, url: inbox, status: 400, body: "…"}` — a document WE sent, with the receiver's answer

The `:delivery` source is the outgoing half, and it is the only one that records what a remote made of our payload. "Does X accept this shape" is otherwise unanswerable from our side: a 202 and a 400 look identical in `ap_object`, and the body is usually where the reason is (Lemmy's parse errors name the offending field).

Its return value is ignored and the document is passed through unchanged, including when the observer raises: observing must never break federation.

# `maybe_observe`

Hands `document` to the configured `:document_observer` (if any) and returns it unchanged.

# `maybe_observe_with`

Same, for a caller holding an observer of its own rather than the configured one.

For an observer that TEMPORARILY replaces the configured one and wants to pass documents on to it, so a test watching deliveries doesn't silence a capture run for its duration.

# `observing?`

Whether an observer is configured.

For callers that would have to do work SOLELY to observe, such as decoding an outgoing payload we
otherwise only ever hold as a JSON string.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
