# `Bonfire.Notify.Digest`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/digest.ex#L1)

The email digest: one email per account, with what reached each of its personas in its window, in the kinds of notification they left to the digest.

A kind's Email setting is Off (`false`), Digest (unset) or Instant (`true`, emailed as it happened by `Bonfire.Notify.Email`), so only the Digest ones go in (`Bonfire.Notify.Preferences.digest_categories/1`), selected by the same `notification_categories:` filter the chips and switches use. An account with nothing waiting gets no email.

Each notification renders as an instant email renders it, in both parts (`Bonfire.Notify.EmailContent.activity_email/2`), inside `Bonfire.Notify.DigestEmail`: an intro, then a section per persona under a header naming them.

`send_now/2` is what the admin's "Send me a test digest" button calls. The schedule sends through `send_due/1` instead, from a job the fan-out queues (`schedule/2`) when a notification left to the digest arrives, so only accounts with something waiting ever get one.

When an account's last digest went out is a Seen edge from the account to the Message verb: one per account, replaced on each send, whose ULID id records when. The object is a fixed pointer because the digest is per account while every notifications feed is a persona's, and it never collides with the Seen edges sign-in writes (account to persona or to itself) or feed visits write (account to activity).

# `reschedule`

Moves this account's waiting digest to its new due time after its frequency changed, or cancels it for Never, keeping what it covers from. With none waiting there is nothing to move: the next notification queues one.

# `schedule`

Queues this account's digest for when it is next due, on the account's frequency: an interval after the last one, or an interval from now for a first. It covers from `since`, when the notification queuing it arrived. Nothing for Never, and nothing more while one is already waiting.

Takes the account, or its id.

# `send_due`

Sends this account the digest it is due and records it as sent, including when there was nothing to send, so the next one is due an interval from now.

It covers from `since`, when the notification that queued it arrived, or from the last digest if that is later. Anything earlier arrived while that kind was not left to the digest, or while the digest was Never, so it was either emailed already or not wanted. With neither (a job queued before `since` was recorded), from the first look-back.

# `send_now`

Sends this account its digest now, to its address. `{:ok, email}` once sent, `{:ok, :nothing}` when nothing is waiting, or an error.

Options: `since:` how far back to look (default a first digest's look-back), and `range:` (`:daily`, `:weekly` or `:monthly`) for what the subject says it covers (default the account's digest frequency).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
