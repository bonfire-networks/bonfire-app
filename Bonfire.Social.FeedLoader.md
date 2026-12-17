# `Bonfire.Social.FeedLoader`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_loader.ex#L1)

Determines the appropriate filters, joins, and/or preloads for feed queries based.

Entrypoint for `Bonfire.Social.Feeds` and `Bonfire.Social.FeedActivities`, and `Bonfire.Social.Activities`.

# `contextual_preloads_from_filters`

# `count`

Returns the number of distinct activities a feed with the given filters and options selects.

It builds the query as `feed_filtered/3` does (the same base, filters and boundaries, but no pagination), so the count matches the rows the feed pages through.

Limitations: pass filters already prepared by `prepare_filters_and_opts/3` if they carry `object_types` or default exclusions, as `feed_filtered/3` does itself. It is as expensive as the feed query, as there is no cached count. It counts activities, not distinct objects.

## Examples

    > count(filters, current_user: me)
    10

# `count_subjects`

Returns the count of distinct subjects in a feed based on given filters and options.

## Examples

    > count_subjects(filters, opts)
    3

# `default_feed_name`

# `default_media_sort_window_days`

The time window (in days) a popularity or count sort of media gets when none was asked for (the aggregate reads every activity in it).

# `default_time_limit`

How many days back a feed goes when no time limit is asked for (0 for all time): the viewer's choice in `opts`, else the instance's, else 30.

# `feed`

```elixir
@spec feed(map() | atom() | String.t(), Keyword.t()) :: map()
```

# `feed`

Gets a feed based on filters and options.

## Parameters
- `name_or_filters` - A map of filter parameters (see `FeedFilters` for the list of supported filters) or a feed name atom/string if no other filters are needed
- `opts` - Options that aren't filter-related

## Examples

    iex> %{edges: _, page_info: %Paginator.PageInfo{}} = feed(:explore)

    iex> %{edges: _, page_info: %Paginator.PageInfo{}} = feed(%{feed_name: :explore})

    > feed("feed123", [])
    %{edges: [%{activity: %{}}], page_info: %Paginator.PageInfo{}}

# `feed_contains?`

# `feed_contains_single?`

# `feed_filtered`

A page of a feed: named, by feed id(s), or from a query, with its filters.

Given `paginate: [before: cursor]` (and no `after`), it returns the page just newer than the cursor, the one nearest it, still in reverse-chronological order: it queries ascending `after` the cursor and reverses the page. The paginator's own `before` reverses the ORDER BY but not the dedup's `DISTINCT ON (activity.id DESC)`, which would return the newest page instead of the adjacent one. Ascending keeps DISTINCT and ORDER BY aligned so the index scan stops at the limit, same as a normal "load more". Continue toward the newest activity with `page_info.start_cursor`.

# `feed_ids_and_opts`

Gets feed ids and options for the given feed or list of feeds.

# TODO: this should be replaced by feed presets
## Examples

    > feed_ids_and_opts(feed_name, opts)
    {feed_ids, opts}

    > feed_ids_and_opts({feed_name, feed_id}, opts)

    > feed_ids_and_opts(:my, [current_user: me])
    {["feed_id1", "feed_id2"], [exclude_activity_types: [:flag, :boost, :follow]]}

    > feed_ids_and_opts({:notifications, "feed_id3"}, [current_user: me])
    {"feed_id3", [include_flags: true, exclude_activity_types: false, show_objects_only_once: false, preload: [:notifications]]}

# `feed_many_paginated`

Returns paginated results for the given query.

## Examples

    > feed_many_paginated(query, opts)
    %{edges: edges, page_info: page_info}

# `feed_name_or_default`

# `feed_paginated`

Returns a page of feed activities (reverse chronological) + pagination metadata

TODO: consolidate with `feed/2`?

## Examples

    iex> %{edges: _, page_info: %{}} = feed_paginated([], [])

    iex> query = Ecto.Query.from(f in Bonfire.Data.Social.FeedPublish)
    iex> %{edges: _, page_info: %{}} = feed_paginated([], base_query: query)

# `feed_postloaded`

Fetches a feed (with SQL-level preloads from the preset) and then runs postloads on the already-loaded edges via `Activities.activity_preloads/3`. This hits the object branch of `activity_preloads`, which applies `filter_by_keywords` and any other in-memory postprocessing.

Preloads and postloads default to those derived from the preset filters via `contextual_preloads_from_filters/2`. Pass `preload:` or `postload:` opts to override.

# `filter_already_preloaded`

# `map_activity_preloads`

Maps high-level preload keys to their corresponding detailed preload lists.

## Examples

    # Single preload key
    iex> map_activity_preloads([:feed]) |> Enum.sort()
    [
      :with_creator,
      :with_media,
      :with_object_more,
      :with_replied,
      :with_subject
    ]

    # Multiple preload keys
    iex> map_activity_preloads([:feed, :notifications]) |> Enum.sort()
    [:notifications, :with_creator, :with_media, :with_object_more, :with_replied, :with_subject]

    # With :all key it includes all defined preloads
    iex> map_activity_preloads([:all]) |> Enum.sort()
    [
      :maybe_with_labelled,
      :quote_tags,
      :tags,
      :with_creator,
      :with_media,
      :with_object_more,
      :with_parent,
      :with_post_content,
      :with_replied,
      :with_reply_to,
      :with_seen,
      :with_subject,
      :with_verb
    ]

    # With unknown key
    iex> map_activity_preloads([:unknown_key])
    [:unknown_key]

    # Empty list returns empty list
    iex> map_activity_preloads([])
    []

    # Removes duplicates when preload lists overlap
    iex> map_activity_preloads([:posts, :posts_with_thread]) |> Enum.sort()
    [:posts_with_thread, :with_post_content, :with_subject]

# `matches_filter?`

Match feed filters against rule criteria.

## Examples

    iex> matches_filter?(%{types: "*"}, %{types: "post"})
    true

    iex> matches_filter?(%{types: ["post", "comment"]}, %{types: ["comment", "reaction"]})
    true

    iex> matches_filter?(%{types: "post"}, %{types: ["comment", "post"]})
    true

    iex> matches_filter?(%{types: :post}, %{types: ["comment", "post"]})
    true

    iex> matches_filter?(%{types: "post"}, %{types: [:comment, :post]})
    true

    iex> matches_filter?(%{types: ["post"]}, %{types: "post"})
    true

    iex> matches_filter?(%{types: "post"}, %{types: "comment"})
    false

    iex> matches_filter?(%{types: :post}, %{types: "post"})
    true

# `max_sort_window_days`

The widest time window (in days) a popularity-sorted feed gets: asked for none, it gets this, so the UI offers nothing older once there.

# `maybe_filter`

Applies a map of feed filters to a query shaped like a feed's (`FeedActivities.base_query/1`), through every module that can turn a filter into query terms.

Public so a filter can be applied somewhere other than a whole feed: a notification category used as a condition runs its own filters inside a correlated subquery of this shape (`Bonfire.Social.Notifications.query_filters_for/2`).

# `my_feed`

Gets a user's home feed, a combination of all feeds the user is subscribed to.

# TODO: should just be an alias to `feed(:my, opts)`

## Examples

    > Bonfire.Social.FeedActivities.my_feed([current_user: %{id: "user123"}])
    %{edges: [%{activity: %{}}], page_info: %{}}

    > Bonfire.Social.FeedActivities.my_feed([current_user: %{id: "user123"}], ["feed_id1", "feed_id2"])
    %{edges: [%{activity: %{}}], page_info: %{}}

# `nomad`

Runs `action` as the `current_user` in `opts` through `Bonfire.Federate.ActivityPub.Nomad`: `:feed_contains?` as `feed_contains?/3` does, for the post we hold at `uri` (never fetched: what we never received is in no feed of ours), or through the Mastodon API of a user from elsewhere with a token for it (`mastodon_api_token`, their home feed being `:my`).

# `parameterize_filters`

Parameterizes the filters by replacing parameterized values with values from `opts`.

## Examples

    # 1: Parameterizing a simple filter
    iex> parameterize_filters(%{}, %{subjects: [:me]}, current_user: %{id: "alice"})
    %{subjects: [%{id: "alice"}]}

    # 2: Parameterizing multiple filters
    iex> parameterize_filters(%{}, %{subjects: [:me], tags: [:tags]}, current_user: %{id: "alice"}, tags: "elixir")
    %{subjects: [%{id: "alice"}], tags: ["elixir"]}

    # 3: Parameterizing with undefined options
    iex> parameterize_filters(%{}, %{subjects: :me}, current_user: nil)
    %{subjects: nil}

    # 4: Handling filters that don't require parameterization
    iex> parameterize_filters(%{activity_types: ["like"]}, %{}, current_user: "bob")
    %{activity_types: ["like"]}

# `preload_presets`

# `preloads_by_context_rules`

# `preloads_from_filters`

Computes the list of preloads to apply based on the provided filters.
Returns a list of preload atoms.

Uses rules defined in configuration rather than code.

Multiple rules can match and their preloads will be merged, with exclusions applied last.

## Examples

    iex> filters = %{feed_name: "remote"}
    iex> preloads_from_filters(filters) |> Enum.sort()
    [:quote_tags, :with_creator, :with_media, :with_object_more, :with_object_peered, :with_parent, :with_replied, :with_reply_to, :with_subject, :with_thread_post]

    iex> filters = %{subjects: ["alice"]}
    iex> preloads_from_filters(filters) |> Enum.sort()
    [:quote_tags, :with_creator, :with_media, :with_object_more, :with_object_peered, :with_parent, :with_replied, :with_reply_to, :with_thread_post]

    iex> filters = %{feed_name: "unknown"}
    iex> preloads_from_filters(filters) |> Enum.sort()
    [:quote_tags, :with_creator, :with_media, :with_object_more, :with_object_peered, :with_parent, :with_replied, :with_reply_to, :with_subject, :with_thread_post]

# `preloads_from_filters_rules`

# `prepare_feed_filters`

# `prepare_feed_preset_and_filters`

# `prepare_filters_and_opts`

Converts socket, assigns, or options to feed options.

## Examples

    > assigns = %{exclude_activity_types: [:flag, :boost]}
    > to_feed_options(filters, assigns)
    [exclude_activity_types: [:flag, :boost, :follow]]

# `preset_feed_filters`

```elixir
@spec preset_feed_filters(String.t(), map()) :: {:ok, map()} | {:error, atom()}
```

Gets an aliased feed's filters by name, with optional parameters.

## Examples

    # 1: Retrieve a preset feed without parameters
    iex> {:ok, %{origin: :local}} = preset_feed_filters(:local, [])

    # 1: Retrieve a preset feed without parameters
    iex> {:ok, %{origin: :local}} =preset_feed_filters(:local, [])

    # 2: Retrieve a preset feed with parameters
    iex> {:ok, %{subjects: ["alice"]}} = preset_feed_filters(:user_activities, [by: "alice"])

    # 3: Feed not found (error case)
    iex> preset_feed_filters("unknown_feed", [])
    {:error, :not_found}

    # 4: Preset feed with parameterized filters (`settings: nil` is a user with no settings stored yet)
    iex> {:ok, %{activity_types: [:like], subjects: [%{id: "alice"}]}} = preset_feed_filters(:likes, current_user: %{id: "alice", settings: nil})

    # 5: Feed with `current_user_required` should check for current user
    iex> {:ok, %{activity_types: [:flag]}} = preset_feed_filters(:my_flags, current_user: %{id: "alice", settings: nil})

    # 6: Feed with `current_user_required` and no current user
    iex> preset_feed_filters(:my_flags, [])
    {:error, :unauthorized}
    # ** (Bonfire.Fail.Auth) You need to log in first.

    # 7: Custom feed with additional parameters
    iex> {:ok, %{activity_types: [:follow], objects: ["alice"]}} = preset_feed_filters(:user_followers, [by: "alice"])

# `query`

Return a boundarised query for a feed

# `query_object_extras_boundarised`

add assocs needed in lists of objects

# `replace_parameters`

Replaces parameters in the filter value with the actual values from `opts`.

## Examples

    # Replacing a `me` parameter with the current user
    iex> replace_parameters(:me, %{}, current_user: %{id: "alice"})
    %{id: "alice"}

    # Replacing a `:current_user` parameter with the current user only if available
    iex> replace_parameters(:current_user, %{}, current_user: nil)
    nil

    # Replacing a `by` parameter with the a value from the filters
    iex> replace_parameters(:by, %{by: %{id: "alice"}}, [])
    %{id: "alice"}

    # Replacing a `by` parameter with the a value from the opts
    iex> replace_parameters(:by, %{}, by: %{id: "alice"})
    %{id: "alice"}

    # (Currently disabled:) Replacing a `:by` parameter with the current user as a fallback
    # iex> replace_parameters(:by, %{}, current_user: %{id: "alice"})
    # %{id: "alice"}

    # Failing with `:current_user_required` parameter if we have no current user
    iex> replace_parameters(:current_user_required, %{}, current_user: nil)
    ** (Bonfire.Fail.Auth) You need to log in first.

    # Handling a parameter that is in the opts
    iex> replace_parameters(:type, %{}, type: "post")
    "post"

    # Handling a parameter that is in the filters
    iex> replace_parameters(:type, %{type: "post"}, [])
    "post"

    # Handling a parameter that is in the filters with string key
    iex> replace_parameters(:type, %{"type"=> "post"}, [])
    "post"

    # # Handling a string key parameter that is in the filters
    # iex> replace_parameters("type", %{type: "post"}, [])
    # "post"

    # # Handling a string key parameter that is in the opts - FIXME
    # iex> replace_parameters("type", %{}, type: "post")
    # "post"

    # Handling a parameter that is not in the opts
    iex> replace_parameters(:unknown, %{}, current_user: "bob")
    :unknown

# `return_feed_contains_match`

# `skip_types_default`

# `skip_verbs_default`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
