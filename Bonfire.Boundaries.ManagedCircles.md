# `Bonfire.Boundaries.ManagedCircles`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/managed_circles.ex#L1)

Instance circles that an outside source owns by name prefix, for example one circle per Ghost tier (`ghost_tier:<slug>`) or per paid membership (`membership:<slug>`).

Every function takes the source's prefix. A circle is the source's when its name starts with that prefix, so one source never changes the circles of another source, or circles an admin made by hand.

- `get_or_create/4` makes the circle for a slug, or refreshes its summary and info.
- `archive_missing/2` marks the circles whose slug is no longer offered.
- `reconcile/4` and `revoke_all/2` set a user's circles of the prefix to match a list of slugs, or to none.

Nothing is ever deleted: an archived circle keeps its members' history and its place in boundaries, and gets " (archived)" added to its summary.

# `diff`

```elixir
@type diff() :: %{added: non_neg_integer(), removed: non_neg_integer()}
```

# `get_or_create_state`

```elixir
@type get_or_create_state() :: :created | :updated | :unchanged
```

# `archive_missing`

```elixir
@spec archive_missing(String.t(), [String.t()]) :: [
  {String.t(), {:ok, atom()} | {:error, term()}}
]
```

Marks every circle of the prefix whose slug is not in `active_slugs` by adding " (archived)" to its summary.

Returns one `{slug, result}` per circle of the prefix that is not active, where result is `{:ok, :archived}`, `{:ok, :unchanged}` (already marked) or `{:error, reason}`.

# `circle_map`

```elixir
@spec circle_map(String.t(), [String.t()]) :: %{required(String.t()) =&gt; String.t()}
```

Resolves the circles for `slugs` in one query, as a `%{slug => circle_id}` map. Slugs with no circle are left out.

Pass the result as `circle_map:` to `reconcile/4` so a run over many users does not repeat the lookup per user.

# `current`

```elixir
@spec current(struct(), String.t()) :: [struct()]
```

The instance circles of the prefix that the user is in.

# `get_or_create`

```elixir
@spec get_or_create(String.t(), String.t(), String.t(), map()) ::
  {:ok, struct(), get_or_create_state()} | {:error, term()}
```

Makes sure the instance circle `prefix <> slug` exists with the given summary and info.

`info` is a map with atom keys: `Circles.create/2` drops string keys whose atom is not yet registered, so literal atom keys written by the caller are the safe form.

Returns `{:ok, circle, :created | :updated | :unchanged}`. Calling it again with the same arguments changes nothing.

# `reconcile`

```elixir
@spec reconcile(struct(), String.t(), [String.t()], keyword()) :: {:ok, diff()}
```

Sets the user's circles of the prefix to exactly those for `slugs`: adds the missing ones and removes the others. The user's circles outside the prefix are not touched.

Slugs with no circle yet are skipped. Options: `:circle_map`, the result of `circle_map/2`.

# `revoke_all`

```elixir
@spec revoke_all(struct(), String.t()) :: {:ok, non_neg_integer()}
```

Removes the user from every circle of the prefix. The user and their account are kept. Returns `{:ok, removed_count}`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
