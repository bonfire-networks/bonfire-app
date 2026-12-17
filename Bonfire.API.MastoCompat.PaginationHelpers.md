# `Bonfire.API.MastoCompat.PaginationHelpers`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/rest/masto_compat/pagination_helpers.ex#L2)

Shared pagination utilities for Mastodon-compatible REST API adapters.

Provides consistent pagination handling across all Mastodon API endpoints:
- Limit validation with configurable defaults and maximums
- Cursor-based pagination parameter handling (max_id, since_id, min_id)
- Link header generation for Mastodon-compatible pagination

# `add_link_headers`

Add Mastodon-compatible Link headers for pagination.

Generates RFC 5988 Link headers with `next` and `prev` relations
using the page_info cursors from GraphQL responses.

## Options
- `:cursor_field` - Field format for cursor encoding (default: :id)

## Examples

    conn
    |> add_link_headers(%{}, page_info, items)
    # Sets Link header: <url?max_id=xyz>; rel="next", <url?min_id=abc>; rel="prev"

# `add_simple_link_headers`

Simplified Link headers for adapters that use item IDs as cursors.

Use this when cursors are simply object IDs rather than encoded Paginator cursors.

# `build_feed_params`

Build feed parameters from Mastodon-style params.

Converts Mastodon timeline parameters to Bonfire GraphQL format:
- Extracts and encodes pagination cursors (max_id, since_id, min_id)
- Determines limit with first/last based on cursor direction
- Atomizes pagination keys for GraphQL compatibility

## Options
- `:default_limit` - Default limit when not specified (default: 20)
- `:max_limit` - Maximum allowed limit (default: 40)

## Examples

    iex> build_feed_params(%{"limit" => "10", "max_id" => "abc"}, %{"feed_name" => "my"})
    %{filter: %{"feed_name" => "my", "time_limit" => 0}, after: "encoded...", first: 10}

# `build_pagination_opts`

Build pagination opts from Mastodon-style params (max_id, since_id, min_id).

Converts Mastodon cursor params to keyword list format for Bonfire queries.

## Examples

    iex> build_pagination_opts(%{"max_id" => "abc123"}, 20)
    [limit: 20, after: "abc123"]

    iex> build_pagination_opts(%{}, 40)
    [limit: 40]

# `cursor!`

Check a cursor that a Mastodon client sent as `max_id`, `min_id` or `since_id`, before it reaches a query.

Returns the cursor unchanged when it is an ID from this instance (a UID) or a cursor we encoded for a Link header (base64 of an Erlang term, starting with `g3`, URL-encoded or not). Anything else, such as an ID copied from another Mastodon server, is logged as a notice and raises `Bonfire.Fail` `:bad_request`, which the API answers as a JSON 400.

Limitations: it does not check that a UID belongs to the list being paged, so such a cursor answers a page, maybe an empty one. It checks only the `g3` prefix of an encoded cursor, not that it decodes; the feed path does that in `build_feed_params/3`.

    iex> cursor!("max_id", "01KQF70CN3DVTXVN6VWWPZ1B1J")
    "01KQF70CN3DVTXVN6VWWPZ1B1J"

# `encode_cursor`

Encode a plain ID as a cursor with a given field map.

## Examples

    iex> encode_cursor("abc123", %{id: "abc123"})
    {:ok, "base64_encoded_string"}

# `maybe_add_cursor`

Add cursor to opts if present in params.

Works with both keyword list opts and map opts.

## Examples

The cursor goes through `cursor!/2`, so a value that is not one of ours raises a 400.

    iex> maybe_add_cursor([limit: 20], %{"max_id" => "01KQF70CN3DVTXVN6VWWPZ1B1J"}, "max_id", :after)
    [after: "01KQF70CN3DVTXVN6VWWPZ1B1J", limit: 20]

    iex> maybe_add_cursor(%{limit: 20}, %{"max_id" => "01KQF70CN3DVTXVN6VWWPZ1B1J"}, "max_id", :after)
    %{limit: 20, after: "01KQF70CN3DVTXVN6VWWPZ1B1J"}

# `validate_limit`

Validate and normalize pagination limit.

## Options
- `:default` - Default limit when nil or invalid (default: 40)
- `:max` - Maximum allowed limit (default: 80)

## Examples

    iex> validate_limit(nil)
    40

    iex> validate_limit("20")
    20

    iex> validate_limit(100)
    80

    iex> validate_limit(nil, default: 20, max: 40)
    20

---

*Consult [api-reference.md](api-reference.md) for complete listing*
