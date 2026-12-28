# `Bonfire.UI.Social.FeedNavigation`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/components/feeds/feed_navigation.ex#L1)

Feed choices, labels, and paths shared by feed navigation and settings.

# `build_path`

Builds a feed URL, encoding custom names as a single path segment.

    iex> Bonfire.UI.Social.FeedNavigation.build_path("My feed")
    "/feed/My%20feed"

    iex> Bonfire.UI.Social.FeedNavigation.build_path(nil)
    "/feed"

# `customizable?`

Whether the instance lets people choose which feeds are in their navigation.

# `default_feed`

The user's saved default feed, resolved against `presets`.

# `get_name`

Resolves a feed label consistently for navigation and settings.

    iex> Bonfire.UI.Social.FeedNavigation.get_name(%{name: "Following"}, :my)
    "Following"

    iex> Bonfire.UI.Social.FeedNavigation.get_name(%{description: "Saved feed"}, :custom)
    "Saved feed"

    iex> Bonfire.UI.Social.FeedNavigation.get_name(%{}, :custom)
    "custom"

# `list_presets`

Lists permitted built-in and custom feeds that can be opened without additional parameters.

# `resolve_default`

Resolves a saved default against available presets, falling back when it is no longer available.

## Examples

    iex> Bonfire.UI.Social.FeedNavigation.resolve_default([my: %{}, custom: %{}], "custom")
    :custom

    iex> Bonfire.UI.Social.FeedNavigation.resolve_default([my: %{}], "deleted")
    :my

    iex> Bonfire.UI.Social.FeedNavigation.resolve_default([local: %{}], :my)
    :local

    iex> Bonfire.UI.Social.FeedNavigation.resolve_default([], :my)
    nil

# `select_options`

The options of a feed select: pinned feeds first, as `{slug, name}`.

# `sort_presets`

Applies saved navigation order, leaving new feeds after the saved entries.

    iex> Bonfire.UI.Social.FeedNavigation.sort_presets([local: %{}, my: %{}, new: %{}], ["my", "deleted", "local"])
    [my: %{}, local: %{}, new: %{}]

# `widget_feed`

The feed the widget shows: the one chosen for it, if still permitted, else the first permitted preset that isn't the user's default feed (which the Feeds link already opens), else the default. Uses the instance's order, not the user's, so arranging the tabs doesn't switch the feed shown.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
