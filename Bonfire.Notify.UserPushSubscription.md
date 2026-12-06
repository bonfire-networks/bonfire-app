# `Bonfire.Notify.UserPushSubscription`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data/user_push_subscription.ex#L1)

One person's subscription to one device: a multimixin linking a user (Pointer) to a `Bonfire.Notify.PushDevice`.

This is where ownership and preferences live, which is what lets several people share a device (a browser two accounts are logged into, a phone someone switches personas on) without any of them taking it from the others. A row carries that person's own `alerts`/`policy` for that device, and `access_token_id` when a Mastodon client created it.

Same pattern as `Bonfire.Data.Social.FeedPublish`.

# `t`

```elixir
@type t() :: %Bonfire.Notify.UserPushSubscription{
  __meta__: Ecto.Schema.Metadata.t(),
  access_token_id: Ecto.UUID.t() | nil,
  alerts: map() | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  policy: String.t() | nil,
  push_device: Ecto.Schema.belongs_to(Bonfire.Notify.PushDevice.t()) | nil,
  push_device_id: binary() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `push_device` (`Ecto.Schema.belongs_to(PushDevice.t()) | nil`)
- `push_device_id` (`binary() | nil`)
- `alerts` (`map() | nil`)
- `policy` (`String.t() | nil`)
- `access_token_id` (`Ecto.UUID.t() | nil`)

# `any_active?`

Whether this person could be reached by a push at all, on any device.

One indexed existence check, for callers that only want the yes or no: whether to offer turning notifications on, or whether there is any point assembling something. Across every transport, since the question is whether anything reaches them rather than which client it is.

# `changeset`

# `delete`

# `effective_policy`

What audience rule applies, resolving an unset one.

Nobody having chosen reads as `all`, which is what Mastodon's API documents as its default.

# `find`

One person's subscription to one device, without its device loaded.

Named `find` rather than `get`, and `unsubscribe` rather than `delete`, because a schema module here also implements `Access` for its struct: `get/2`, `get/3`, `fetch/2`, `pop/2` and `delete/2` are generated, and a definition of ours under one of those names is quietly replaced rather than rejected. That failure looks like a lookup that finds nothing.

# `get`

# `policies`

The audience rules a subscription can carry, which are Mastodon's.

# `put`

# `unsubscribe`

Unsubscribes a user from a device, leaving the device for anyone else who uses it.

# `unsubscribe_all`

Unsubscribes a user from every device, leaving the devices themselves alone.

# `unsubscribe_by_access_token`

Drops whatever subscription an OAuth authorisation had, leaving the device alone.

Mastodon's contract is one push subscription per access token, and its POST replaces rather than adds, so a client subscribing a second device with the same token means "reach me here instead". Without this the unique index on the token would turn that legal call into an error.

# `upsert`

Subscribes a user to a device, or updates what they have already said about it.

Never touches that person's *other* subscriptions, and never anyone else's to the same device: subscribing on one device leaves the rest alone, which is both the Mastodon push API's rule and what makes a shared device safe.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
