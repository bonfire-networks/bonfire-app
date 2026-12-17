# `Bonfire.Social.FeedFilters`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/feeds/feed_filters.ex#L1)

# `t`

```elixir
@type t() :: %Bonfire.Social.FeedFilters{
  activity_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  creators: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  dedup_by_like_or_boost: boolean() | nil,
  dedup_by_thread: boolean() | nil,
  dedup_replies_by_parent: boolean() | nil,
  exclude_activity_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_category_contexts: boolean() | nil,
  exclude_creators: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_followed_by: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_group_activities: boolean() | nil,
  exclude_interacted: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_media_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_notification_categories:
    Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_object_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_objects: Bonfire.Social.FeedFilters.StringList.t() | nil,
  exclude_reply_to_creators: Bonfire.Social.FeedFilters.StringList.t() | nil,
  exclude_subject_circles: Bonfire.Social.FeedFilters.StringList.t() | nil,
  exclude_subject_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_subjects: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  exclude_tags: Bonfire.Social.FeedFilters.StringList.t() | nil,
  exclude_threads: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  feed_ids: Bonfire.Social.FeedFilters.StringList.t() | nil,
  feed_name: Bonfire.Social.FeedFilters.Atom.t() | nil,
  happening_from: DateTime.t() | nil,
  happening_until: DateTime.t() | nil,
  in_groups: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  media_has_file: boolean() | nil,
  media_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  nearby: map() | nil,
  notification_categories:
    Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  object_categories: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  object_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  objects: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  origin: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  reply_to_creators: Bonfire.Social.FeedFilters.StringList.t() | nil,
  request_status: [:pending | :accepted | :ignored] | nil,
  show_objects_only_once: boolean() | nil,
  sort_by:
    (nil
     | false
     | :date_created
     | :reply_count
     | :boost_count
     | :like_count
     | :latest_reply
     | :popularity_score
     | :object_count
     | :last_used
     | :starts_at
     | :upcoming_first)
    | nil,
  sort_order: (:asc | :desc) | nil,
  subject_circles: Bonfire.Social.FeedFilters.StringList.t() | nil,
  subject_known_since_days: integer() | nil,
  subject_types: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  subjects: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  tags: Bonfire.Social.FeedFilters.StringOrGroupsList.t() | nil,
  time_limit: integer() | nil,
  time_limit_before: integer() | nil,
  time_span:
    (:upcoming | :current | :past | :past_and_current | :current_and_upcoming)
    | nil,
  visibility: Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil,
  within_bounds: map() | nil
}
```

## Fields

- `feed_name` (`Bonfire.Social.FeedFilters.Atom.t() | nil`)
- `feed_ids` (`StringList.t() | nil`)
- `activity_types` (`AtomOrStringList.t() | nil`)
- `exclude_activity_types` (`AtomOrStringList.t() | nil`)
- `subjects` (`AtomOrStringList.t() | nil`)
- `exclude_subjects` (`AtomOrStringList.t() | nil`)
- `subject_circles` (`StringList.t() | nil`)
- `exclude_subject_circles` (`StringList.t() | nil`)
- `subject_types` (`AtomOrStringList.t() | nil`)
- `exclude_subject_types` (`AtomOrStringList.t() | nil`)
- `exclude_group_activities` (`boolean() | nil`)
- `exclude_category_contexts` (`boolean() | nil`)
- `notification_categories` (`AtomOrStringList.t() | nil`)
- `exclude_notification_categories` (`AtomOrStringList.t() | nil`)
- `subject_known_since_days` (`integer() | nil`)
- `request_status` (`list(:pending | :accepted | :ignored) | nil`)
- `objects` (`AtomOrStringList.t() | nil`)
- `exclude_objects` (`StringList.t() | nil`)
- `object_types` (`AtomOrStringList.t() | nil`)
- `exclude_object_types` (`AtomOrStringList.t() | nil`)
- `object_categories` (`AtomOrStringList.t() | nil`)
- `creators` (`AtomOrStringList.t() | nil`)
- `exclude_creators` (`AtomOrStringList.t() | nil`)
- `reply_to_creators` (`StringList.t() | nil`)
- `exclude_reply_to_creators` (`StringList.t() | nil`)
- `origin` (`AtomOrStringList.t() | nil`)
- `exclude_interacted` (`AtomOrStringList.t() | nil`)
- `exclude_threads` (`AtomOrStringList.t() | nil`)
- `exclude_followed_by` (`AtomOrStringList.t() | nil`)
- `visibility` (`AtomOrStringList.t() | nil`)
- `time_limit` (`integer() | nil`)
- `time_limit_before` (`integer() | nil`)
- `time_span` (`(:upcoming | :current | :past | :past_and_current | :current_and_upcoming) | nil`)
- `happening_from` (`DateTime.t() | nil`)
- `happening_until` (`DateTime.t() | nil`)
- `sort_order` (`(:asc | :desc) | nil`)
- `sort_by` (`(nil
 | false
 | :date_created
 | :reply_count
 | :boost_count
 | :like_count
 | :latest_reply
 | :popularity_score
 | :object_count
 | :last_used
 | :starts_at
 | :upcoming_first)
| nil`)
- `show_objects_only_once` (`boolean() | nil`)
- `dedup_by_like_or_boost` (`boolean() | nil`)
- `dedup_by_thread` (`boolean() | nil`)
- `dedup_replies_by_parent` (`boolean() | nil`)
- `in_groups` (`Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil`)
- `media_types` (`Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil`)
- `exclude_media_types` (`Bonfire.Social.FeedFilters.AtomOrStringList.t() | nil`)
- `media_has_file` (`boolean() | nil`)
- `nearby` (`map() | nil`)
- `within_bounds` (`map() | nil`)
- `tags` (`Bonfire.Social.FeedFilters.StringOrGroupsList.t() | nil`)
- `exclude_tags` (`Bonfire.Social.FeedFilters.StringList.t() | nil`)

# `changeset`

Creates a changeset for feed filters.

## Examples

    iex> #Ecto.Changeset<changes: %{feed_name: :explore, object_types: ["post"]}, errors: [], valid?: true> = changeset(%{feed_name: "explore", object_types: ["post"]})

# `delete`

# `get`

# `happening_dates`

The filters for things happening from the start of one day to the end of another (the advanced dates), in a time zone, in UTC. Either day can be left out (`nil` or `""`), for "from" or "until" alone; a date that doesn't parse counts as left out.

Midnight in Auckland (UTC+13 in December) is 11:00 UTC the day before:

    iex> happening_dates("2026-12-24", "2026-12-26", "Pacific/Auckland")
    %{happening_from: ~U[2026-12-23 11:00:00Z], happening_until: ~U[2026-12-26 11:00:00Z]}

    iex> happening_dates("2026-12-24", "", "Etc/UTC")
    %{happening_from: ~U[2026-12-24 00:00:00Z], happening_until: nil}

    iex> happening_dates(nil, "not a date", "Etc/UTC")
    %{happening_from: nil, happening_until: nil}

# `happening_presets`

The presets `happening_range/3` knows, in the order a menu offers them.

# `happening_range`

The filters for things happening during a period (a preset of `happening_presets/0`), in a time zone: `happening_from` its start and `happening_until` its end, in UTC, so a festival that started before the weekend is in "this weekend". Weeks start on Monday; the weekend is Saturday and Sunday (on a Sunday, the one that day ends). An unknown time zone counts as UTC.

A Wednesday afternoon in London (UTC in November):

    iex> happening_range(:today, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-25 00:00:00Z], happening_until: ~U[2026-11-26 00:00:00Z]}

    iex> happening_range(:tomorrow, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-26 00:00:00Z], happening_until: ~U[2026-11-27 00:00:00Z]}

    iex> happening_range(:this_weekend, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-28 00:00:00Z], happening_until: ~U[2026-11-30 00:00:00Z]}

    iex> happening_range(:this_week, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-23 00:00:00Z], happening_until: ~U[2026-11-30 00:00:00Z]}

    iex> happening_range(:next_week, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-30 00:00:00Z], happening_until: ~U[2026-12-07 00:00:00Z]}

    iex> happening_range(:this_month, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-01 00:00:00Z], happening_until: ~U[2026-12-01 00:00:00Z]}

    iex> happening_range(:next_month, ~U[2026-11-25 15:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-12-01 00:00:00Z], happening_until: ~U[2027-01-01 00:00:00Z]}

The same moment is already Thursday in Auckland (UTC+13), whose day starts at 11:00 UTC:

    iex> happening_range(:today, ~U[2026-11-25 15:00:00Z], "Pacific/Auckland")
    %{happening_from: ~U[2026-11-25 11:00:00Z], happening_until: ~U[2026-11-26 11:00:00Z]}

On a Sunday, this weekend is the one ending that day:

    iex> happening_range(:this_weekend, ~U[2026-11-29 10:00:00Z], "Europe/London")
    %{happening_from: ~U[2026-11-28 00:00:00Z], happening_until: ~U[2026-11-30 00:00:00Z]}

    iex> happening_range(:today, ~U[2026-11-25 15:00:00Z], "Not/A_Zone")
    %{happening_from: ~U[2026-11-25 00:00:00Z], happening_until: ~U[2026-11-26 00:00:00Z]}

# `known_time_zone`

`time_zone` when the time zone database (Tzdata) knows it, else `"Etc/UTC"`, so a day is then a UTC day rather than an error. Postgres has zone data of its own, so a zone that passes here may still be unknown to it: convert to the zone in Elixir, not with `AT TIME ZONE` in a query.

    iex> known_time_zone("Europe/Rome")
    "Europe/Rome"

    iex> known_time_zone("Not/A_Zone")
    "Etc/UTC"

    iex> known_time_zone(nil)
    "Etc/UTC"

# `normalise_instance_domain`

Reduces a user-typed instance reference to a bare domain for the `:origin` filter.

    iex> normalise_instance_domain("https://Mastodon.social/about")
    "mastodon.social"
    iex> normalise_instance_domain("@gancio.org")
    "gancio.org"
    iex> normalise_instance_domain("not-a-domain")
    nil

# `put`

# `supported_filters`

The filter keys this struct accepts, which is every field it has, including the ones an extension declared in config.

Derived rather than listed, since it is extensible.

# `validate`

Creates a changeset and validates the data, returning either validated filters or errors.

## Examples

    iex> {:ok, %FeedFilters{feed_name: :explore, object_types: [:post]}} = 
    ...> validate(%{feed_name: :explore, object_types: "post"})
    
    iex> {:ok, %FeedFilters{feed_name: :explore, object_types: [:post]}} = 
    ...> validate(%{feed_name: "explore", object_types: ["post"]})

    iex> {:ok, %FeedFilters{feed_name: :explore, object_types: [:post]}} = 
    ...> validate(%{"feed_name"=> "explore", "object_types"=> "post"})

    iex> {:ok, %FeedFilters{feed_name: nil, object_types: [:post]}} = 
    ...> validate(%{feed_name: nil, object_types: :post})

    iex> {:ok, %FeedFilters{object_types: [:post]}} = 
    ...> validate(%{object_types: "post"})

    iex> {:ok, %FeedFilters{feed_name: :custom}} = 
    ...> validate(%{feed_name: "my_custom_feed"}) 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
