# `Bonfire.Social.Moderations`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/moderations.ex#L1)

Records of moderation actions, for the moderation log.

Each record is a `Bonfire.Data.Social.Moderation` whose `Activity` says who acted, the action and on what, with the reason, if given, in its `named` mixin.

# `apply_now?`

Whether to apply such an action here at once as well, rather than once the group elsewhere has: `opts[:apply_now]`, else config (`[Bonfire.Social.Moderations, :apply_remote_moderation_now]`, waiting by default).

# `confirm`

The group applied it: the request on the record gets its `accepted_at`.

# `confirm_applied`

One of our moderators' activities on a group hosted elsewhere, relayed back by that group (`announced_by`, its AP id), so applied there: if its record is still waiting (`pending: true`), `apply` puts its effect in place here (given the record) and the request is confirmed. Returns the record, which the incoming activity is linked to.

Only the group the activity names may say so: the ids of what a moderator sent are public (a ban goes to Public, and the group relays it), so anyone could otherwise relay it back and have it applied. Without `announced_by` it is not a relay (a local client's own activity), and is applied as it was before.

# `may_undo?`

Whether `user`, who already has the standing to undo `verb` on `object` (eg. `Blocks.unlock/2`'s, through `:grant` or `:mediate`), may undo the one recorded: a moderator's action is not its author's to undo (a thread a moderator closed, reopened by its author editing it or unlocking it). So the object's own author may undo only what they did themselves, unless they are an admin (`:grant` on the instance); an instance moderator (`:mediate` on the instance) may undo it too, even on their own post; anyone else with the standing may undo it. Authorship is told apart this way because an author holds `:mediate` on their own object too. With no record (an action made before records) it may be undone as before.

# `moderating_elsewhere?`

Whether `user`, one of ours, is acting on `object` hosted on another instance, whose authority on it is there: then what they do is sent there, and recorded here as `pending: true`. Both with their locality loaded.

# `pending`

The request on a `pending: true` record, if it is still waiting for the group.

# `record`

Records that `subject` did `verb` to `object`, with `opts[:reason]` as the reason.

With `pending: true`, an action one of our moderators took on a group hosted elsewhere, which takes effect here only once the group has applied it: a request on the record, kept on this instance, whose dates say what became of it (`confirm/1`, `refuse/1`).

## Examples

    iex> Bonfire.Social.Moderations.record(moderator, :lock, post, reason: "off topic")
    {:ok, %Bonfire.Data.Social.Moderation{}}

# `record_of`

The record one of our own moderation activities points at (its stored AP object's `pointer_id`).

# `recorded_by`

Who made the latest moderation record of `verb` (eg. `:lock`) on `object`: its subject's id, or `nil` when there is none (eg. a lock made before records).

# `refuse`

The group refused it: the request on the record gets its `ignored_at`.

# `refuse_applied`

One of our moderators' activities on a group hosted elsewhere, which that group REFUSED (its `Reject` of it, from `rejected_by`, its AP id): the request on its record is refused, and `undo` takes its effect out here, in case it was applied at once (`apply_now:`), checking for itself whether there is anything to undo. Returns the record.

Only the group the activity names may refuse it, and only while it is waiting for the group: a `Reject` after the group applied it does nothing (undoing that takes an `Undo`), and neither does anyone else's.

# `summary`

The reason a moderation action federates with, as its `summary`: the one given, else the action's default (config `[Bonfire.Social.Moderations, :default_reasons, verb]`, falling back to the wording below).

Every moderator activity sends one, whether a lock, a removal, a hide or a block, because the threadiverse reads its presence as what makes it a moderation action: Lemmy treats a `Delete` without a `summary` as the author deleting their own post, and logs its own default reason for a mod action given none.

## Examples

    iex> Bonfire.Social.Moderations.summary("off topic", :lock)
    "off topic"

    iex> is_binary(Bonfire.Social.Moderations.summary(nil, :hide))
    true

---

*Consult [api-reference.md](api-reference.md) for complete listing*
