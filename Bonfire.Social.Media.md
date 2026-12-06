# `Bonfire.Social.Media`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/media.ex#L2)

Provides aggregated trending links grouped by URL with engagement metrics.

Uses MediaFeedLoader to query with Media as the primary object, which solves
filter issues that occur when media joins break time_limit/activity_type filters.

# `build_media_aggregated_query`

Wraps a qualifying activities query with media aggregation.

Takes the prepared/filtered/paginated activities subquery and aggregates by media URL.
Returns proper Media structs with virtual fields populated.
Only calculates expensive engagement metrics when needed for sorting.

# `candidate_media_ids_query`

The newest media (by id, in the feed's order and after its cursor) that match the feed's media filters, limited to as many as one read looks at, as a query of their ids. `nil` for a metric sort, which orders by what the activities add up to, and when there are no media filters or `Bonfire.Files.FeedFilters` is not there to build them.

The `limit:` and `offset:` query options replace how many it takes and skip the first ones, to see whether any more come after those one read looks at.

# `list_trending_paginated`

Returns trending links in paginated format compatible with FeedLive.

Delegates to FeedLoader which uses the deferred join infrastructure with media aggregation.

Returns `%{edges: [...], page_info: %{}}` structure.
Each edge wraps a trending link with `:trending_link` type marker for rendering.

## Options
- `:limit` - Number of items per page (default: 20)
- `:time_limit` - Days to look back (default: 7)
- `:sort_by` - Sort order (:date_created for chronological, default is popularity)
- `:paginate` - Standard Bonfire pagination options (after, before, limit)

# `more_candidate_media?`

Whether more candidate media come after those one read looks at, so a short page may still have media beyond them.

# `pagination_opts`

Paginator opts for a media feed, matching its order: the metric then the Media id for a metric sort, else the Media id. They replace the caller's cursor fields, which callers derive from `sort_by` for activity feeds.

# `per_media_multiply_limit`

How many candidate media a date-sorted media feed reads per row of the page: the activities of that many of the newest media (by id) are looked at, instead of every activity in the time window.

A page that comes back short from them is retried with twice as many (see `Bonfire.Social.FeedLoader`), so this only trades how often that happens against how much one read costs. Ten pages' worth keeps a page of twenty media to the activities of two hundred, and is rarely short for a type most media have. Set with the `per_media_multiply_limit` option or the `[Bonfire.Social.Media, :per_media_multiply_limit]` config.

# `preload_newest_activity`

# `restrict_to_candidate_media`

Limits a query with a `media` binding to the activities of the candidate media. Leaves it as it is when there are none (see `candidate_media_ids_query/3`).

# `trending_links`

Returns trending links grouped by URL with aggregated metrics.

Returns a list of maps with:
- `media` - The first Media object for this URL (contains metadata for preview)
- `path` - The URL
- `boost_count` - Sum of boost counts across all activities sharing this link
- `object_count` - Total number of times the link was shared
# - `sharers` - List of user structs who shared this link (for avatars)
# - `share_activity_ids` - List of activity IDs that shared this link
# - `unique_sharers` - Count of unique users who shared this link

## Options
- `:time_limit` - Time window in days to consider activities (default: 7)
- `:limit` - Maximum number of links to return (default: 5)
- `:exclude_activity_types` - Activity types to exclude (default: [:reply, :boost])

## Examples

    trending_links(limit: 10)
    #=> [%{media: %Bonfire.Files.Media{}, path: "https://...", boost_count: 42, unique_sharers: 5}]

# `warm_cache`

Warms the trending links cache by pre-computing results.

Call this from an Oban cron job to ensure fresh cached data is available.
Returns {:ok, count} with number of links cached, or {:error, reason}.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
