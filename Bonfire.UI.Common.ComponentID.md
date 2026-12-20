# `Bonfire.UI.Common.ComponentID`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/component_id.ex#L1)

# `component_ids`

The ids of the components saved for an object in this process. Doesn't warn when there are none, unlike `send_updates/4`.

# `deterministic_id`

# `handle_info`

The same as `send_updates/4`, for a message that another process broadcast, eg. `{{Bonfire.UI.Common.ComponentID, :send_updates}, {component_module, object_id, assigns}}` (see `Bonfire.Social.Requests.broadcast_answered/5`). The component ids are only known in the LiveView process that rendered them, so the broadcast is received here and the lookup runs in this process.

# `id_prefix`

How every id `new/3` makes for `component_module` starts, whatever the parent (eg. `Bonfire-Classify-Web-JoinButtonLive`).

# `new`

# `register_alias`

Alias an existing component_id under additional object_id(s) so that
`send_updates/3` can find it by any of those keys. Use when a component
is discoverable by multiple identities (e.g. a feed named preset *and*
its underlying feed_id).

# `send_assigns`

# `send_updates`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
