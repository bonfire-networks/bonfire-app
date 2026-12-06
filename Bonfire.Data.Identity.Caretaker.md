# `Bonfire.Data.Identity.Caretaker`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/caretaker.ex#L1)

The entity responsible for something. In practice, it means that
something is deleted when its caretaker is deleted.

You can think of it as being like the creator, except:
a) You can give it away.
b) Objects can take care of arbitrary objects, such as e.g. custom
   ACLs created to permit people mentioned special permissions

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Caretaker{
  __meta__: Ecto.Schema.Metadata.t(),
  caretaker: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  caretaker_id: Needle.UID.t() | nil,
  character: Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil,
  id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  profile: Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil,
  user: Ecto.Schema.has_one(Bonfire.Data.Identity.User.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `caretaker` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `caretaker_id` (`Needle.UID.t() | nil`)
- `user` (`Ecto.Schema.has_one(Bonfire.Data.Identity.User.t()) | nil`)
- `character` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Character.t()) | nil`)
- `profile` (`Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
