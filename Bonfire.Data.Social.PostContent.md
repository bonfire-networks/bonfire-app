# `Bonfire.Data.Social.PostContent`
[🔗](https://github.com/bonfire-networks/bonfire_data_social/blob/main/lib/post_content.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Data.Social.PostContent{
  __meta__: Ecto.Schema.Metadata.t(),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  created: Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil,
  creator: Ecto.Schema.has_one(any()) | nil,
  hashtags: [any()] | nil,
  html_body: String.t() | nil,
  id: Needle.UID.t() | nil,
  mentions: [any()] | nil,
  name: String.t() | nil,
  named: Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  summary: String.t() | nil,
  translation: map() | nil,
  translations: any() | nil,
  urls: [any()] | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `name` (`String.t() | nil`)
- `summary` (`String.t() | nil`)
- `html_body` (`String.t() | nil`)
- `translations` (`any() | nil`)
- `translation` (`map() | nil`)
- `created` (`Ecto.Schema.has_one(Bonfire.Data.Social.Created.t()) | nil`)
- `creator` (`Ecto.Schema.has_one(any()) | nil`)
- `named` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Named.t()) | nil`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `hashtags` (`list(any()) | nil`)
- `mentions` (`list(any()) | nil`)
- `urls` (`list(any()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

# `translations_fields_changeset`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
