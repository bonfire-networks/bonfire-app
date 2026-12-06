# `Bonfire.Search`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/search.ex#L5)

An extension for [Bonfire](https://bonfire.cafe/) to handle:

- Search indexing
- Ultra-fast search
- LiveView search UI

You can implement adapters for your prefered search backend. Currently adapters are included for:
- Database
- [Meili Search](https://www.meilisearch.com/) 

## Development & Deployment Documentation

This extension is meant to be used inside of a Bonfire app, so please refer to the main repo at: https://github.com/bonfire-networks/bonfire-app

## Copyright and License

Copyright (c) 2020 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `adapter`

Returns the configured search adapter module.
Defaults to DB Adapter if no adapter configured or if adapter is disabled.

# `feed_filters`

Extra `Bonfire.Social.FeedFilters` to apply DB-side when loading hits (`%{}` if none).

# `load_activities_for_search`

Load activities by object IDs using the standard feed pipeline.
Preserves the order of input IDs (Meilisearch relevance order).

# `maybe_boundarise`

# `maybe_index`

# `maybe_unindex`

# `merge_with_db_results`

Merges search-index hits with a direct DB query, DB matches first, deduped by ID.

Returns loaded pointer structs only: index-only IDs (which can be bare maps from
eg. Meilisearch) are loaded by ID, so the caller can safely preload the result
and stale index IDs drop out.

# `normalise_index`

# `normalize_filter_facets`

Filter facets as the adapters read them: string keys, and a type as its module name. So a caller can pass `index_type: Bonfire.Data.Social.Post` (a keyword list or a map with atom keys) rather than `%{"index_type" => "Bonfire.Data.Social.Post"}`, which still works.

    iex> Bonfire.Search.normalize_filter_facets(index_type: Bonfire.Data.Social.Post)
    %{"index_type" => "Bonfire.Data.Social.Post"}

    iex> Bonfire.Search.normalize_filter_facets(%{"index_type" => "Bonfire.Data.Social.Post"})
    %{"index_type" => "Bonfire.Data.Social.Post"}

# `prepare_hits`

# `public_boundary_name?`

Returns true if a boundary (a name, or a list of names) lets guests find the object (`:see`), meaning matching objects go in the `:public` search index. Read from the boundary presets' ACLs (`Bonfire.Boundaries.boundary_guest_discoverable?/1`), so a name picks the same index as the ACLs it applies.

## Examples

    iex> Bonfire.Search.public_boundary_name?("public")
    true

    iex> Bonfire.Search.public_boundary_name?("public_remote")
    true

    iex> Bonfire.Search.public_boundary_name?("public:preview")
    true

    iex> Bonfire.Search.public_boundary_name?("nonfederated")
    true

    iex> Bonfire.Search.public_boundary_name?("local:preview")
    false

    iex> Bonfire.Search.public_boundary_name?("mentions")
    false

    iex> Bonfire.Search.public_boundary_name?(["local", "public_remote"])
    true

    iex> Bonfire.Search.public_boundary_name?(["mentions"])
    false

    iex> Bonfire.Search.public_boundary_name?(nil)
    false

# `search`

Search with simplified options

# `search`

Main search function supporting facets and filtering

# `search_and_load`

Search and load results in one step, returning categorised activities and users.

For typed adapters (e.g. Meilisearch): uses `search_ids` + `load_activities_for_search`
+ `Users.by_ids` — the efficient path since type info is already in the hits.

For Sonic (ID-only hits, no type info): skips raw mode and uses `prepare_hits` so
results are loaded from DB before categorisation. User hits are identified by their
subject_id equalling object_id (set in `prepare_hits` for standalone objects).

# `search_by_type`

Type-specific search with optional facets.

For identity facets, index hits are merged with a direct DB query (see
`merge_with_db_results/4`). Pass `db_merge: false` to skip it, `raw: true` for
untransformed index hits.

# `search_categorised`

Search and return just IDs + metadata (no struct transformation).
Categorizes results into post IDs and user IDs for separate loading.

# `search_many_and_load`

Runs several searches for one term, eg. a typed bucket and the mixed one, and merges their hits by id before anything is loaded, so an object that more than one of them finds is loaded once. Then loads them as `search_and_load/4` does, in as few queries as their types need, not one load per search.

`searches` is a list of `{filter_facets, search_opts}`, each `search_opts` merged over `opts` for that search only (eg. its own `limit`). Hits keep the order of the searches, then of each search's hits. Page info and totals are those of the last search, which is the one a caller pages through.

# `start`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
