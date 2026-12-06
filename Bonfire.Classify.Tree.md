# `Bonfire.Classify.Tree`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/tree.ex#L1)

A mixin used to record parent/child relationships between categories (eg. a topic that belongs to a group) and between objects and categories (eg. a post was published in a topic)

# `t`

```elixir
@type t() :: %Bonfire.Classify.Tree{
  __meta__: Ecto.Schema.Metadata.t(),
  custodian: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  custodian_id: Needle.UID.t() | nil,
  direct_children_count: integer() | nil,
  id: Needle.UID.t() | nil,
  nested_children_count: integer() | nil,
  parent: Ecto.Schema.belongs_to(Bonfire.Classify.Category.t()) | nil,
  parent_id: Needle.UID.t() | nil,
  path: EctoMaterializedPath.UIDs.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `parent` (`Ecto.Schema.belongs_to(Category.t()) | nil`)
- `parent_id` (`Needle.UID.t() | nil`)
- `custodian` (`Ecto.Schema.belongs_to(Pointer.t()) | nil`)
- `custodian_id` (`Needle.UID.t() | nil`)
- `direct_children_count` (`integer() | nil`)
- `nested_children_count` (`integer() | nil`)
- `path` (`EctoMaterializedPath.UIDs.t() | nil`)

# `ancestor_ids`

# `ancestors`

# `arrange`

# `build_child`

# `changeset`

# `children`

# `delete`

# `depth`

# `descendants`

# `get`

# `make_child_of`

# `parent`

# `parent_id`

# `path`

# `path_ids`

# `put`

# `put_tree`

# `root`

# `root?`

# `root_id`

# `siblings`

# `subtree`

# `where_depth`

# `where_root_in`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
