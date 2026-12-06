# `Bonfire.Social.ImportOps`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/import_ops.ex#L1)

The import ops for what `bonfire_social` owns: follows, likes, boosts and bookmarks, in the op role of `Bonfire.Common.ImportModule`. `Bonfire.Common.Import`'s worker hands each queued job to `perform_import/3`.

# `do_object_action`

Likes (`:like`) or boosts (`:boost`, or `:boost_imported_post` for the person's own post from their old account) an object found locally, without federating, with an id dated from `published` or the object's own date. Shared with the outbox import.

# `import_object_action`

Finds or fetches the object (by its id, or the `"id"` of an embedded object), then likes or boosts it as `user` with `do_object_action/4`, dated from `published` (or the activity's `"published"`). Shared with the outbox import, which boosts the person's own imported posts.

# `perform_import`

Imports one item, for the scope: called by `Bonfire.Common.Import`'s worker for each queued job of an op in `import_ops/0`.

## Examples

    iex> perform_import("follows_import", "identifier", current_user: user)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
