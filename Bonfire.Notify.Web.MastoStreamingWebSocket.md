# `Bonfire.Notify.Web.MastoStreamingWebSocket`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/web/masto_streaming/masto_streaming_websocket.ex#L1)

Raw WebSocket transport implementing Mastodon's streaming API at `/api/v1/streaming`.

Unlike Phoenix Channels, Mastodon clients send/receive plain JSON frames:

    Client → Server: {"type":"subscribe","stream":"user"}
    Server → Client: {"stream":["user"],"event":"update","payload":"{...}"}

This module implements `Phoenix.Socket.Transport` directly, handling OAuth
token validation on connect, PubSub subscription management, and event
formatting via `Bonfire.Notify.MastoStreaming.EventFormatter`.

## Auth methods (in priority order)

1. `access_token` query param (legacy)
2. `Sec-WebSocket-Protocol` header (Ice Cubes and other clients send the raw token as the subprotocol)

## Supported stream types

- `"user"` — home timeline + notifications for the authenticated user
- `"user:notification"` — notifications only
- `"public"` — public/guest feed (all federated public posts)
- `"public:local"` — local instance feed
- `"public:media"` / `"public:local:media"` — media variants (same topics for now)
- `"public:remote"` / `"public:remote:media"` — remote/federated feed
- `"direct"` — DMs (inbox feed)
- `"hashtag"` — per-hashtag stream (requires `tag` param, stub)
- `"hashtag:local"` — local hashtag variant (stub)
- `"list"` — per-list stream (requires `list` param, stub)

# `to_stream_array`

Convert a subscription key to the Mastodon stream array format.

Per spec, stream arrays use separate elements for parameters:
- `"user"` → `["user"]`
- `"hashtag:elixir"` → `["hashtag", "elixir"]`
- `"list:42"` → `["list", "42"]`
- `"public:local"` → `["public:local"]` (colon is part of stream name, not a param)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
