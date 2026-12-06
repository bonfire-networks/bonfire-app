# `Bonfire.Ghost.Sync.Tiers`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/sync/tiers.ex#L1)

Syncs Ghost membership tiers into Bonfire circles.

For each Ghost tier we ensure a **circle** named `ghost_tier:<slug>` exists at instance scope. Members are added to it later by `Bonfire.Ghost.Sync.Members`. Its `extra_info.summary` is `"Ghost tier: <display_name>"`; `extra_info.info` keeps the slug, Ghost tier id, and display name for diffing on re-sync.

This module deliberately does **not** create roles, ACLs, or grants. Admins compose those themselves using these circles as subjects — same as any other circle in Bonfire's boundaries system.

Re-running the sync is idempotent: it only creates missing circles, refreshes the circle's display-name metadata when it drifts from Ghost, and marks any orphaned `ghost_tier:*` circles (tier removed upstream) by appending "(archived)" to their summary — nothing is ever deleted.

See `Bonfire.Ghost.AdminAPI.list_tiers/2` for the upstream Ghost API.

# `sync_summary`

```elixir
@type sync_summary() :: %{
  created: non_neg_integer(),
  updated: non_neg_integer(),
  unchanged: non_neg_integer(),
  archived: non_neg_integer(),
  errors: [{String.t(), term()}]
}
```

# `sync_all`

```elixir
@spec sync_all(keyword()) :: {:ok, sync_summary(), [map()]} | {:error, term()}
```

Fetches tiers from Ghost and reconciles them with local circles.

Returns `{:ok, summary, tiers}` on success (the raw Ghost tier payloads are returned so the caller can refresh its UI state without re-fetching) or `{:error, reason}` if the upstream Ghost call fails.

The Ghost fetch uses `include: "benefits,monthly_price,yearly_price"` — the richer payload needed to render the tier cards in the settings UI — so the returned list is safe to drop straight into the page.

# `sync_tiers`

```elixir
@spec sync_tiers([map()], keyword()) :: sync_summary()
```

Reconciles a pre-fetched list of Ghost tier payloads with local circles.

Exposed primarily for tests — production code goes through `sync_all/1`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
