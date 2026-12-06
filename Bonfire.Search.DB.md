# `Bonfire.Search.DB`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/adapters/db_adapter.ex#L1)

Database-based search adapter implementation.
Uses Ecto queries to search across tables directly in the database.

# `base_query`

# `child_specs`

# `create_index`

# `default_types`

# `delete`

# `index_exists`

# `list_facets`

# `list_searchable_fields`

# `prepare_for_tests`

# `put_documents`

# `reset_after_tests`

# `run_search_db`

# `search`

Main search implementation using database queries

# `search_by_type`

Type-specific search implementation.

Returns nil unless every requested type has a `search_query/2`, so callers run their own lookup rather than get partial or unfiltered results.

# `set_facets`

# `set_searchable_fields`

# `wait_for_task`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
