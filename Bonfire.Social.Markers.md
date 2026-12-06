# `Bonfire.Social.Markers`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/markers.ex#L1)

Reading positions (markers) per account and feed, shared between the web UI
and the Mastodon-compatible markers API (`/api/v1/markers`).

Markers are last-write-wins (a position, not a high-water mark) and
`version`/`updated_at` are real row values, as Mastodon clients expect.
Accounts that have never saved a marker fall back to deriving one from their
Seen edges (e.g. populated by `mark_all_seen` in the web UI).

# `clear_reading_position`

Clear the server-side reading position cursor for a Bonfire feed.

Note that with the marker row gone, the Mastodon API falls back to a
Seen-derived position (same as for accounts that never saved one).

# `get`

Get markers for the given Mastodon timelines.

# `get_reading_position`

Get the server-side reading position cursor for a Bonfire feed.

Pass `max_age_seconds: n` or `max_age_days: n` to ignore positions that haven't moved within that period (used by feed resume so a long-stale marker doesn't hijack the feed; the marker itself is kept, e.g. for Mastodon clients).

# `get_resumable_reading_position`

```elixir
@spec get_resumable_reading_position(any(), atom() | String.t()) :: String.t() | nil
```

Get a reading position only when it is recent enough to resume the web feed.

# `save`

Save a Mastodon timeline reading position.

# `save_reading_position`

Save the server-side reading position cursor for a Bonfire feed.

# `timeline_feed_name`

Canonical Mastodon timeline → Bonfire feed name mapping (e.g. `home` ↔ `my`).

# `valid_timelines`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
