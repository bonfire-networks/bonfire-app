# `Bonfire.Gatherings.Event`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/schemas/event.ex#L1)

A native Event. A `Needle.Virtual` (a DB view over the shared pointers table, filtered by `table_id`) with no columns of its own: every field lives in a reusable mixin (`post_content` for name, summary and body, `time_span` for when, `primary_geolocation` for where, and so on), so deleting it through its pointer keeps it restorable.

Its associations are injected via `config :bonfire_gatherings, Bonfire.Gatherings.Event, code: …` in `config/bonfire_data.exs`.

# `changeset`

Casts the event's own mixins: when (`time_span`, with a beginning required), where (`primary_geolocation`, optional) and its links (`extra_info`, see `web_urls/1`). Name, summary and body go through `Bonfire.Social.PostContents`, as for a post.

# `delete`

# `get`

# `maybe_virtual_event?`

Whether the event takes place online, so it may be shown in the viewer's time zone: it has an online address (a hybrid event too), or its place is named by, or has the address of, a link (eg. a link typed in the create form's place field, or on an older or federated event). Reads the event's `extra_info` and `primary_geolocation` (with its `geolocation`) as loaded; it loads nothing.

# `put`

# `url_keys`

The stored keys of the links `web_urls/1` keeps.

# `web_urls`

The links among `info` (an `extra_info` map, with atom or string keys) that may be kept: the external participation URL and the online address, each only if it is an `http` or `https` URL with a host. Returns them with string keys; anything else is left out.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
