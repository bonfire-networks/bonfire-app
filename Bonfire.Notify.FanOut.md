# `Bonfire.Notify.FanOut`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/fan_out.ex#L1)

Deciding who is still worth notifying, once an activity's recipients are known.

Two things can have changed between publishing and delivering, which is why this is checked in the job rather than at write time: the object's boundary (a grant revoked in between must not be delivered) and whether the person has already seen it (they were looking at the feed while the job
waited). Both are one query for the whole batch.

`Seen` is account-keyed, so reading something as one persona counts for all of them, which is deliberate.

The boundary check is `Boundaries.permitted_users/3`, one query for all recipients, rather than a per-recipient `can?/3` or `load_pointers/2`, which would be one query each. It reads the same `Summary` view a feed's own filter does (`Boundaries.Queries.query_with_summary/2`), with the same circle expansion and the same negative precedence, so it sees what the reader would see in their feed. Blocks included: hiding or locking an object writes `:can_only_read`/`:cannot_participate_or_more` grants on its ACL, and blocking a person puts them in stereotype circles whose grants are in that view too.

# `notify`

Notifies everyone an activity reached: resolves them, drops whoever it no longer applies to, and enqueues one delivery per device.

Runs here and now by default, so whoever caused the notification learns if it fails, and returns `{:ok, %{deliveries: n}}` or an error tuple to report. Callers run it after their transaction commits, which for the Epic is `Bonfire.Social.Acts.LivePush` (it skips itself when the epic has errors, so a failed insert never reaches this).

`async: true` hands it to `Bonfire.Notify.Worker` instead, which runs this same function inside a job: durable, retried, and capped by the queue rather than competing with requests. That is what an instance-wide broadcast wants, and any caller with no post-commit place to run from.

Takes the notified feeds and, where the write path already resolved them, the recipients, as `%{feeds: [feed_id], recipients: [%{user_id:, feed:}]}`.

# `still_to_notify`

Narrows `[{user, feed}]` recipients to those who can still see the activity's object and haven't seen it.

Takes the activity so the object and its id are read once for the whole batch.

# `targets`

Where to deliver an activity, as one descriptor per recipient and target.

A target is a device or address, so someone with two browsers and a phone is three of them, and
someone with none is none: that is the point at which "who to notify" becomes "what to send
where", and it is the last thing the fan-out decides before writing `deliver` jobs.

One query per channel and distinct experience, and one preference read per recipient against
settings that are already loaded. Recipients are grouped by what the activity was for each of
them, which is usually one or two groups (the person named in a post, and everybody who got it
another way), so this stays a fixed small number of queries rather than one per recipient.

Which channels exist is `Bonfire.Notify.Channel.configured/0` rather than a branch per channel
here, so a channel an instance hasn't configured costs no query and adding one is a config entry.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
