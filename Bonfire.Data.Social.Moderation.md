# `Bonfire.Data.Social.Moderation`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/moderation.ex#L1)

A record of one moderation action (a lock, a hide, a ban, …), for the moderation log.

Holds nothing of its own: its `Activity` says who acted (subject), the action (verb) and on what (object), its `named` mixin holds the reason, and its boundary and feed publishes decide who reads it and in which log. Not an `Edge`, since an `Edge` would repeat the subject and object and make each (subject, object) pair unique, whereas lock, unlock and lock again are three records.

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
