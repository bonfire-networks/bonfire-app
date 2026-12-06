# `Bonfire.Notify.MastoStreaming.EventFormatter`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/web/masto_streaming/event_formatter.ex#L1)

Formats PubSub activity data into Mastodon WebSocket streaming JSON frames.

A status or a notification is read through GraphQL with the published activity as root
(`Bonfire.API.MastoCompat.Helpers.run_published/4`), with the selection the timeline and the
notification list use, then mapped by the same mappers, so a streamed entity is what a fetched
one is. A conversation's sender is read by id through GraphQL (`Bonfire.API.MastoCompat.Accounts.by_ids/3`).

## Wire format (per Mastodon WebSocket spec)

    {"stream":["user"],"event":"update","payload":"{"id":...}"}

The `payload` field is double-encoded JSON (a JSON string containing JSON).

# `format_conversation`

Format a conversation event using the Mastodon Conversation entity shape.

Accepts either a bare `thread_id` or a `%{thread_id:, activity:}` map (as
broadcast by `Bonfire.Social.LivePush`). When the message activity is present,
the `last_status` and the participating `account` are populated from it.

Returns `{:ok, json_string}`.

# `format_delete`

Format a delete event. Returns `{:ok, id_string}`.

# `format_notification`

Format an activity as a Mastodon `notification` event.

Returns `{:ok, json_string}` or `:skip` if the activity can't be mapped.

# `format_update`

Format an activity as a Mastodon `update` event (status JSON).

Read through GraphQL with the activity as root (`published_status/2`).

Returns `{:ok, json_string}` or `:skip` if the activity can't be mapped.

# `to_ws_frame`

Build a complete Mastodon WebSocket JSON frame.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
