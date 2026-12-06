# `Bonfire.Social.Feeds.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/live_handlers/feeds_live_handler.ex#L1)

# `actions_update_many`

Called by `update_many` on `ActionsLive`. The batch is grouped by `showing_within` through `Enums.map_grouped/3`, and each group runs once with its own cards, so each card gets the Boosts preload when its own `showing_within` allows it. A batch with one value runs as one group. The results come back in the order of the batch, as LiveView needs.

# `activity_preloads_tuple_from_filters`

# `activity_update_many`

Called by `update_many` on `ActivityLive`. The batch is grouped by `activity_preloads` through `Enums.map_grouped/3`, and each group runs once with its own cards, so each card gets the postloads its own assigns ask for (eg. a widget's and the feed's). A batch with one value runs as one group. The results come back in the order of the batch, as LiveView needs.

# `activity_with_object_from_assigns`

# `assign_feed`

# `clear_reading_position`

Forgets a feed's saved reading position: the stored marker, and the assigns that drive
resuming from it.

Callers own the policy of *when* that is allowed, because the gates legitimately differ: the
browser only reports a cleared position once nothing newer remains above it, whereas an
explicit jump to the top clears precisely because newer activities do remain.

# `extract_time_limit`

# `feed_assigns_maybe_async`

# `feed_assigns_non_live`

# `feed_default_assigns`

# `feed_default_assigns_from_preset`

# `feed_extra_preloads_list`

# `feed_live_update_many_preload_mode`

# `feed_preset_and_default_assigns`

Like `feed_default_assigns_from_preset/2` but also returns the (permitted) preset itself, for callers that need its filters or opts.

# `filter_value_matches?`

Compares two filter values ignoring atom-vs-string, list order, and the empty representations (nil/false/0/[]). A struct or map (eg. the reader's user, which a preset's `parameterized` filters put in `subjects`) compares by its id.

# `force_static?`

# `handle_event`

# `handle_info`

# `handle_params`

```elixir
@spec handle_params(any(), any(), any()) :: {:noreply, any()}
```

# `insert_feed`

```elixir
@spec insert_feed(any(), any(), any()) :: any()
```

# `live_activity_matches_filters?`

Best-effort check of a live-pushed (PubSub) activity against the feed's current filters,
so filtered feeds (e.g. the customize-feed widget's Focus preset) don't get unrelated
activities inserted at the top. Verb and subject dimensions are verified in memory;
object types are verified when they resolve to tables; dimensions that would need a
query (media types, circles, origin, tags...) are treated conservatively — but only
when they DEVIATE from the feed preset's own canonical filters: a preset-set value
(like the Local feed's `origin: :local`) is intrinsic to what gets published into that
feed in the first place, so it must not block its live updates.

# `mark_feed_seen_on_visit`

Used from a LiveView's `mount` / `handle_params` so visiting a page
(e.g. `/messages`, `/notifications`) clears its badge — same effect
as clicking the "Mark all as read" button.

No-op on dead views to avoid double-writing on the initial HTTP
render. Idempotent within a connection: tracks `:badge_cleared_for_feed`
in assigns so pagination / tab changes don't re-fire the work.

# `maybe_apply_reading_position`

```elixir
@spec maybe_apply_reading_position(term(), Keyword.t(), boolean()) ::
  {Keyword.t(), binary() | nil}
```

Applies a saved reading position to feed options when resuming a chronological feed.

Client-provided cursors are treated as untrusted and are only used when they
are valid Bonfire IDs. Server-side markers remain the fallback.

# `object_preloads`

# `override_filters`

The filter updates for switching one of the feed preferences' content switches (`WidgetCustomizeFeedLive.override_rows/2`): `key` is `"replies"`, `"boosts"` or `"group_activity"`, `on?` the new state. Empty when the switch already is in that state, or the key is unknown.

    iex> Bonfire.Social.Feeds.LiveHandler.override_filters("boosts", false, %{})
    %{exclude_activity_types: [:boost], activity_types: []}

    iex> Bonfire.Social.Feeds.LiveHandler.override_filters("boosts", true, %{})
    %{}

    iex> Bonfire.Social.Feeds.LiveHandler.override_filters("boosts", true, %{exclude_activity_types: [:boost, :reply]})
    %{exclude_activity_types: [:reply]}

    iex> Bonfire.Social.Feeds.LiveHandler.override_filters("unknown", false, %{})
    %{}

# `paginate_feed`

# `paginate_fetch_assign_default`

# `paginate_newer_feed`

Loads the page immediately newer than the current restored feed window.

The domain query returns reverse-chronological edges. They are reversed before insertion because LiveView inserts a list at position zero one item at a time, which reverses the list in the rendered stream.

# `paginate_opts`

# `preload_activity_and_object_assocs`

# `prepare_filters_assigns_preloads_posloads`

# `prepare_time_limit`

# `preset_canonical_filters`

The canonical filters a feed preset defines (empty map when there is no such permitted preset).

# `preview_extra_preloads`

What the component that previews `schema` also needs loaded on the object's own page (its optional `extra_preloads/0`), which feeds don't load.

# `put_hide_content`

Sets `hide_content` in each card's `object_boundary`: `true` when the card's own text (body, content warning, title) matches the viewer's filtered keywords (`Bonfire.Boundaries.BlockKeywords`), so `ActivityLive` shows a placeholder instead. Each card is decided once: here when its text is loaded, else in `do_preload_extras/2` once the postloads have loaded it.

Takes and returns `{assigns, socket}` pairs, as `Bonfire.Boundaries.LiveHandler.preload_boundaries/2` does.

# `remove_activity`

# `reply_to_activity`

# `restored_marker_present?`

```elixir
@spec restored_marker_present?(list(), String.t()) :: boolean()
```

Checks whether the saved reading-position marker is still present among the restored entries.

## Examples

    iex> Bonfire.Social.Feeds.LiveHandler.restored_marker_present?([%{id: "marker"}, %{id: "old"}], "marker")
    true

    iex> Bonfire.Social.Feeds.LiveHandler.restored_marker_present?([%{id: "old"}], "missing")
    false

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
