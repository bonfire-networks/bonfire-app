# `Bonfire.Ghost.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/web/live_handler.ex#L1)

Routes `phx-click="Bonfire.Ghost:..."` events for the Ghost settings page.

Also hosts the data-loading helpers shared between `update/2` (initial mount)
and `refresh`/`sync_tiers` (reload after an action) on
`Bonfire.Ghost.Web.GhostSettingsLive`.

# `handle_event`

# `load_ghost_data`

Loads Ghost settings, tiers, and members into the socket in one pass.
Called from `GhostSettingsLive.update/2` and from the refresh/sync handlers above.

The three Ghost API calls are independent and each takes ~200ms, so we run
them concurrently and apply the results sequentially.

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
