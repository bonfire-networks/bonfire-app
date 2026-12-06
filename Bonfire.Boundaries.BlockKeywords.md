# `Bonfire.Boundaries.BlockKeywords`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/block_keywords.ex#L1)

# `author_only_boundary_opts`

Boundary options for `Bonfire.Boundaries.Acls.cast/3` that leave an object to its author: the "private" preset (which has no ACLs of its own, and grants mentions nothing), nobody added, only the universal ACLs (`:object_default_boundaries`). An empty `boundary` would fall back to the default preset, public

# `block_keywords_lists`

The viewer's own two lists, compiled: `%{reject: compiled, warn: compiled}` (either `nil` when empty), or `nil` when there is nothing to match. `reject` hides a matching post completely, `warn` closes it behind a warning. Only the viewer's own settings count: the instance's lists (stored under the same key) decide what is accepted from other instances and what happens to local posts (`instance_verdict/1`), not what each person sees.

# `compile_keywords`

Compiles a list of keywords for `verdict/2`, or `nil` when there is nothing to match

# `instance_verdict`

What the instance's own two lists say about a local post's `fields` (HTML, matched as visible text, read once for both): `:reject` keeps it to its author, silently and for good; `:warn` publishes it as asked, marked sensitive with a warning (`warn_summary/0` when it has no summary of its own); `nil` leaves it alone. Checked once per action: on publish (`Bonfire.Boundaries.Acts.SetBoundaries`), on edit, and (`:reject` only) on a boundary change

# `keep_to_author`

Makes an existing object its author's only: removes every ACL on it, then sets `author_only_boundary_opts/0`

# `prepare`

Reads some content's fields (HTML) once, for `verdict/2` (`ActivityPub.MRF.KeywordMatcher.prepare/2`)

# `process_mrf_keyword`

Compiles the keywords to reject (`reject_compiled`) and to warn about (`warn_compiled`), leaving the lists themselves as they were typed. Called through the cache by `settings_loaded/2`, once per distinct value.

# `put_block_keywords_settings`

Stores a user's (or, with `scope: :instance`, the instance's) keywords exactly as given: `Settings.put/3` would turn eg. "2026" into a number and "Enum" into a module

# `put_warn_keywords_settings`

As `put_block_keywords_settings/2`, for the list of keywords to warn about

# `verdict`

What the lists from `block_keywords_lists/1` say about some content, given as fields or as read by `prepare/1`: `:reject` (hide it completely), `:warn` (close it behind a warning) or `nil`. `reject` wins when both match

# `warn_summary`

The warning given to a post that matches the instance's list to warn about and has no summary of its own: `[:activity_pub, :mrf_keyword, :warn_summary]` when set (also read by `ActivityPub.MRF.KeywordPolicy` for posts from other instances), else "Hidden by filters"

---

*Consult [api-reference.md](api-reference.md) for complete listing*
