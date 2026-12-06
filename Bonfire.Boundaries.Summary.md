# `Bonfire.Boundaries.Summary`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/summary.ex#L1)

View that facilities the querying of objects' boundaries. See `Bonfire.Boundaries.Queries` for how it is used.

# `base_summary_query`

An equivalent of the Summary view, but represented as an Ecto subquery instead of a SQL view (useful for debugging queries with more visibility into what's happening, or for testing changes to it before changing the view).

# `drop_views`

Executes the dropping of views for the given `view_type`.

# `migrate`

Migrates the module up or down.

`migrate(:up)` handles the migration process for the up direction. It calls the `migrate_functions/0` and `migrate_views/0` functions.

`migrate(:down)` handles the migration process for the down direction. It calls `migrate_views/0` and `migrate_functions/0`.

# `migrate_functions`

Migrates the custom SQL functions for permission calculation.

This function executes the creation or dropping of the `add_perms` and `agg_perms` functions.

# `migrate_views`

Migrates the summary view.

This function creates the summary view using the `@create_summary_view` SQL query, or drops it in down migrations.

# `refresh`

```elixir
@spec refresh() :: :ok | {:error, String.t()}
```

A function that refreshes a current version of the view,
defined in module.
Currently support only materialized views.

  iex> Catalog.refresh
  :ok

# `refresh_material_view`

Refreshes the materialized view.

This function is used to refresh the materialized view (only use if the view is materialized).

# `repo`

# `source`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
