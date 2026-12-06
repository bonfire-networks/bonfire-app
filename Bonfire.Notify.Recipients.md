# `Bonfire.Notify.Recipients`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/recipients.ex#L1)

Who a notification is for: the people a fan-out job names, and by which of their feeds.

The write path resolves its recipients while addressing an activity, so a job carries their ids
(job args hold references, never structs or rendered content) and this only loads them back. Feed ids are carried too
for the paths that never had people to begin with, a circle's notifications or the admin feeds, and
are resolved the long way round, through `Character`.

Which feed a recipient was reached by is kept alongside them, because `:inbox` means a DM and DMs
are delivered differently (no body in the payload, the thread as the URL, higher urgency).
Deriving that from the verb instead would rest on the inbox-is-DM-only convention rather than on
what actually happened.

# `for_job`

The recipients a fan-out job names, as `[{user, :notifications | :inbox}]`.

`recipients` are what the write path already resolved (`[%{"user_id" => id, "feed" => "inbox"}]`),
`feed_ids` are the feeds it didn't. Both in ONE query: people named by id and people found by
feed differ only in how they were addressed, and a recipient reached both ways appears once, taking
the class the job stated over the one the feed implies.

Settings are loaded for the user AND their account, since a preference can be set at either scope
and reading one without the other silently ignores account-level choices.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
