# `ActivityPub.Object.MergePatch`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/object/merge_patch.ex#L1)

JSON Merge Patch ([RFC 7396](https://www.rfc-editor.org/rfc/rfc7396)) on decoded JSON: `create_merge_patch/2` gives what changed from one document to another, and `merge_patch/2` applies it.

A map is patched key by key, at any depth. A key the patch holds as `nil` is removed. Anything else (a list, a scalar, a value whose shape changed) is replaced whole: a list's positions are no identity, so it is never patched by element. As in the RFC, a key set to `null` cannot be told from one removed, so it comes back as no key.

Used to keep a received document as it arrived (so its proof or signature still verifies) with only what normalisation changed beside it.

# `create_merge_patch`

What changed from `from` to `to`, as a merge patch: each changed or added value at its path, each removed key as `nil`. `%{}` when nothing changed.

    iex> create_merge_patch(%{"a" => 1, "b" => %{"c" => 2, "d" => 3}}, %{"a" => 1, "b" => %{"c" => 4}})
    %{"b" => %{"c" => 4, "d" => nil}}

# `create_merge_patch`

As `create_merge_patch/2`, but each of the top-level `keep` keys that `to` has is in the patch whole, even when unchanged, so a query reading it from the patch alone finds it. A kept map holds what was taken out of it as `nil`, so it still merges back to `to`.

    iex> create_merge_patch(%{"id" => "x", "content" => "hi"}, %{"id" => "x", "content" => "hi"}, ["id"])
    %{"id" => "x"}

# `merge_patch`

`patch` applied to `target`, walking the patch only, so the cost grows with the patch rather than the document. A map patched onto something that is not a map starts from an empty one.

    iex> merge_patch(%{"a" => 1, "b" => %{"c" => 2, "d" => 3}}, %{"b" => %{"c" => 4, "d" => nil}})
    %{"a" => 1, "b" => %{"c" => 4}}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
