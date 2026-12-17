# `Bonfire.Social.Import.Subscription`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/import/subscription.ex#L1)

A link kept in sync: a person's import of a file at a link, to be fetched again on a schedule (see `Bonfire.Social.Import.Subscriptions`). It is generic, for any import source that can be staged from a link.

A `Needle.Virtual` (a DB view over the shared pointers table, filtered by `table_id`) with no columns of its own: its owner is in the `Created` mixin, when it is next due in the `TimeSpan` mixin (`has_beginning`, indexed), and the rest in the `info` map of `ExtraInfo`: `"link"`, `"source"`, `"keys"` and `"options"` (what was picked), `"interval"` (minutes), `"etag"`, `"last_modified"` and `"last_fetched"`.

Its associations are injected via `config :bonfire_social, Bonfire.Social.Import.Subscription, code: …` in `config/bonfire_data.exs`.

# `changeset`

Casts the mixins: who owns it (`created`, with `creator_id`), when it is next due (`time_span`, with `has_beginning`) and what it holds (`extra_info`).

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
