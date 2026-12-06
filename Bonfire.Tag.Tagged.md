# `Bonfire.Tag.Tagged`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/tagged.ex#L1)

A mixin used for associating tags with an object

# `t`

```elixir
@type t() :: %Bonfire.Tag.Tagged{
  __meta__: Ecto.Schema.Metadata.t(),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  count: integer() | nil,
  id: Needle.UID.t() | nil,
  inserted_at: DateTime.t() | nil,
  named: Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  tag: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  tag_id: Needle.UID.t() | nil,
  updated_at: DateTime.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `tag` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `tag_id` (`Needle.UID.t() | nil`)
- `count` (`integer() | nil`)
- `inserted_at` (`DateTime.t() | nil`)
- `updated_at` (`DateTime.t() | nil`)
- `named` (`Ecto.Schema.has_one(Named.t()) | nil`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)

# `all`

# `changeset`

# `delete`

# `get`

# `latest`

Get the latest tag added to a thing

# `preload_order`

Returns the default preload order for the `many_to_many :tags` association.

Orders by `inserted_at` on the join table (Tagged) so tags appear in the
order they were applied rather than the order the tags were first created.

Used as MFA in the association definition:
`preload_order: {Bonfire.Tag.Tagged, :preload_order, []}`

# `put`

# `q_with_tag`

List the things tagged with a certain tag

# `q_with_thing`

List the tags of a thing

# `q_with_type`

List by type of tagged thing

# `search_query`

# `thing_tags_clear`

# `thing_tags_insert`

# `thing_tags_remove`

# `with_tag`

# `with_thing`

# `with_type`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
