# `Bonfire.API.MastoCompatible.InstanceAdapter`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/client_api/instance_adapter.ex#L1)

# `custom_emojis`

Returns custom emojis available on this instance.
GET /api/v1/custom_emojis

# `extended_description`

GET /api/v1/instance/extended_description: the code of conduct, rendered as /conduct renders it, or the same notice /conduct shows when the operators wrote none (masto-instance-about decision 4). Instance settings keep no timestamp, so `updated_at` is null.

# `rules`

The instance's community rules as Mastodon Rules, in the order /about shows them: numbered from 1, with the qualifier's label ("Not allowed") as the hint, or `""` for a rule without one (masto-instance-about decisions 1-3). Numbers change when an admin reorders the rules.

# `show`

# `show_v2`

# `streaming_mounted?`

Whether the endpoint mounts the Mastodon streaming socket (fixed when the endpoint compiles).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
