# `Bonfire.InviteLink`
[🔗](https://github.com/bonfire-networks/bonfire_invite_links/blob/main/lib/invite_link_schema.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.InviteLink{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  max_days_valid: integer() | nil,
  max_uses: integer() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `max_uses` (`integer() | nil`)
- `max_days_valid` (`integer() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
