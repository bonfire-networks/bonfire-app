# `Bonfire.Common.Repo.Utils`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/repo/repo_utils.ex#L2)

Helper functions for changesets

# `change_disabled`

```elixir
@spec change_disabled(Ecto.Changeset.t()) :: Ecto.Changeset.t()
```

Keeps disabled_at in accord with is_disabled

# `change_muted`

```elixir
@spec change_muted(Ecto.Changeset.t()) :: Ecto.Changeset.t()
```

Keeps muted_at in accord with is_muted

# `change_public`

```elixir
@spec change_public(Ecto.Changeset.t()) :: Ecto.Changeset.t()
```

Keeps published_at in accord with is_public

# `change_synced_timestamp`

```elixir
@spec change_synced_timestamp(Ecto.Changeset.t(), atom(), atom()) ::
  Ecto.Changeset.t()
```

If a changeset includes a change to `bool_field`, we ensure that the
`timestamp` field is updated if required. In the case of true, this
means setting it to now if it is null and in the case of false, this
means setting it to null if it is not null.

# `change_synced_timestamps`

```elixir
@spec change_synced_timestamps(Ecto.Changeset.t(), atom(), atom(), atom(), atom()) ::
  Ecto.Changeset.t()
```

If a changeset includes a change to `bool_field`, we change two
timestamps columns (representing activated and deactivated) so that
only one is set to a non-null value at a time.

# `match_admin`
*macro* 

# `validate_email`

```elixir
@spec validate_email(Ecto.Changeset.t(), atom()) :: Ecto.Changeset.t()
```

Validates an email for correctness

# `validate_email_domain`

```elixir
@spec validate_email_domain(Ecto.Changeset.t(), atom()) :: Ecto.Changeset.t()
```

# `validate_exactly_one`

# `validate_http_url`

```elixir
@spec validate_http_url(Ecto.Changeset.t(), atom()) :: Ecto.Changeset.t()
```

Validates that a URL uses HTTP(S) and has a correct format.

# `validate_not_expired`

```elixir
@spec validate_not_expired(Ecto.Changeset.t(), DateTime.t(), atom(), binary()) ::
  Ecto.Changeset.t()
```

Validates that the entity has not expired

---

*Consult [api-reference.md](api-reference.md) for complete listing*
