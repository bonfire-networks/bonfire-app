# `Bonfire.InviteLink`
[🔗](https://github.com/bonfire-networks/bonfire_invite_links/blob/main/lib/schemas/invite_link_schema.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.InviteLink{
  __meta__: Ecto.Schema.Metadata.t(),
  created: Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil,
  creator: Ecto.Schema.has_one(any()) | nil,
  id: Needle.UID.t() | nil,
  max_days_valid: integer() | nil,
  max_uses: integer() | nil,
  object: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  object_id: Needle.UID.t() | nil,
  with_read: boolean() | nil,
  with_signup: boolean() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `max_uses` (`integer() | nil`)
- `max_days_valid` (`integer() | nil`)
- `object` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `object_id` (`Needle.UID.t() | nil`)
- `with_signup` (`boolean() | nil`)
- `with_read` (`boolean() | nil`)
- `created` (`Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil`)
- `creator` (`Ecto.Schema.has_one(any()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

# `put_maker_and_object`

Sets who made the link and the group or event it is for (nil for an invite to the instance). Neither is cast, as they aren't the form's to say.

# `put_with_read`

Sets whether whoever has the link can read what it is for. Not cast either.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
