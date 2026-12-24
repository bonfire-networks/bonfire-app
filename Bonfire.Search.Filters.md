# `Bonfire.Search.Filters`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/filters.ex#L1)

Search tab rules and `/search` URL building. Filters apply to posts only, so only the Posts tab offers (and keeps) them.

URL params are cast by the feeds' own `Bonfire.Social.FeedFilters.changeset/2`, keeping only the keys search offers.

# `cast_filters`

Casts untrusted URL params with `FeedFilters.changeset/2` (its `changes`, so no struct defaults), keeping only the search filter keys.

    iex> Bonfire.Search.Filters.cast_filters(%{"object_types" => "article", "sort_by" => "like_count"})
    %{object_types: [:article]}

# `filtered_tab?`

True for the one tab that has filters (Posts).

# `groups_tab`

# `groups_tab?`

Whether there is a Groups tab: its results are group cards, which are in `bonfire_ui_groups`. Without it, groups are only in the All tab's strip.

# `hashtag_tab`

# `hashtag_url`

Builds a `/search/tag/` URL (the hashtag tab has no filters of its own).

    iex> Bonfire.Search.Filters.hashtag_url("#cats")
    "/search/tag/cats"

# `media_types`

# `object_types`

# `people_tab`

# `posts_tab`

# `sections`

# `tab_url`

Builds a `/search` URL preserving the query, index, optional type facet, and the filters (on the Posts tab).

    iex> Bonfire.Search.Filters.tab_url("cats", "public", %{origin: :local, sort_by: false}, "Bonfire.Data.Social.Post")
    "/search?facet[index_type]=Bonfire.Data.Social.Post&filters[origin]=local&index=public&s=cats"
    iex> Bonfire.Search.Filters.tab_url("cats", "public", %{origin: :local})
    "/search?index=public&s=cats"

# `type_facet`

The selected tab when it is a result-type facet (People / Groups / Posts), else nil (All).

    iex> Bonfire.Search.Filters.type_facet("Bonfire.Data.Social.Post")
    "Bonfire.Data.Social.Post"
    iex> Bonfire.Search.Filters.type_facet("Bonfire.Classify.Category")
    "Bonfire.Classify.Category"
    iex> Bonfire.Search.Filters.type_facet("hashtag")
    nil

# `typed_tab?`

True for tabs that list one result type in full (and paginate), as opposed to the All overview.

    iex> Bonfire.Search.Filters.typed_tab?("Bonfire.Classify.Category")
    true
    iex> Bonfire.Search.Filters.typed_tab?(nil)
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
