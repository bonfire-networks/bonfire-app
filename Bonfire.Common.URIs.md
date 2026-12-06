# `Bonfire.Common.URIs`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/uris.ex#L1)

URI/URL/path helpers

# `append_params_uri`

# `base_domain`

Returns the base domain from the given URI or endpoint.

    iex> base_domain(%URI{host: "example.com", port: 443})
    "example.com"

# `base_uri`

Returns the homepage URI (as struct) of the local instance.

    > %URI{scheme: "http", host: "localhost"} = base_uri(:my_endpoint)

# `base_url`

Return the homepage URL (as string) of the local instance

# `based_url`

TODOC

# `canonical_url`

Returns the canonical URL (i.e., the one used for ActivityPub federation) of an object.

## Examples

    iex> canonical_url(%{canonical_uri: "http://example.com"})
    "http://example.com"

    iex> canonical_url(%{canonical_url: "http://example.com"})
    "http://example.com"

    iex> canonical_url(%{"canonicalUrl" => "http://example.com"})
    "http://example.com"

    iex> canonical_url(%{peered: %{canonical_uri: "http://example.com"}})
    "http://example.com"

    iex> canonical_url(%{character: %{canonical_uri: "http://example.com"}})
    "http://example.com"

    iex> canonical_url(%{character: %{peered: %{canonical_uri: "http://example.com"}}})
    "http://example.com"

    iex> canonical_url(%{path: "http://example.com"})
    "http://example.com"

# `check_is_local?`

# `display_url`

Removes the scheme from a URL to get the display URL.

    iex> display_url("https://example.com/path")
    "example.com/path"

    iex> display_url("http://example.com/path")
    "example.com/path"

    iex> display_url("/path")
    "/path"

# `fallback`

# `fallback`

# `fallback`

# `handle_or_url?`

Whether a search query is a URL or a fediverse handle, so worth looking up on the fediverse rather than only searching for as words. A handle is typed with any of the prefixes used everywhere that reads one (`@` for people, `!`, `&` or `+` for groups), or with none when it is shaped like `name@host.tld`.

## Examples

    iex> handle_or_url?("https://lemmy.local/c/cooks")
    true

    iex> handle_or_url?("http://lemmy.local/c/cooks")
    true

    iex> handle_or_url?("@dave@mocked.local")
    true

    iex> handle_or_url?("!cooks@lemmy.local")
    true

    iex> handle_or_url?("&cooks@bonfire.local")
    true

    iex> handle_or_url?("+recipes@bonfire.local")
    true

    iex> handle_or_url?("cooks@lemmy.local")
    true

    iex> handle_or_url?("cooks@localhost")
    false

    iex> handle_or_url?("cooking club")
    false

    iex> handle_or_url?("me @ lemmy.local")
    false

# `localise_ap_path`

Rewrites a local AP path to its in-app equivalent based on the actor/object type in the path, via binary prefix matching (single dispatch, no repeated scans). Unrecognised paths pass through unchanged.

## Examples

    iex> localise_ap_path("/pub/actors/alice")
    "/character/alice"

    iex> localise_ap_path("/pub/person/01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    "/user/01J3MQ2Q4RVB1WTE3KT1D8ZNX1"

    iex> localise_ap_path("/pub/organization/01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    "/user/01J3MQ2Q4RVB1WTE3KT1D8ZNX1"

    iex> localise_ap_path("/pub/group/01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    "/group/01J3MQ2Q4RVB1WTE3KT1D8ZNX1"

    iex> localise_ap_path("/pub/objects/01J3MQ2Q4RVB1WTE3KT1D8ZNX1")
    "/discussion/01J3MQ2Q4RVB1WTE3KT1D8ZNX1"

    iex> localise_ap_path("/something/else")
    "/something/else"

# `looks_like_url?`

Whether a free-text name (eg. of a place) looks like a web address: it has a scheme (`scheme://`), starts with `www.`, or is a single word (no spaces) containing a dot.

## Examples

    iex> true == looks_like_url?("https://meet.jit.si/abc")
    iex> true == looks_like_url?("zoom.us/j/123")
    iex> false == looks_like_url?("St. Mary's Hall")
    iex> false == looks_like_url?("The Mansion, Totnes")

# `maybe_generate_canonical_url`

Generates the canonical ActivityPub URL for a local actor or object struct.

NEW local actors (created after the instance's recorded `:ulid_actor_ids_since` cutoff, auto-recorded at the first boot with this feature by `Bonfire.Common.Settings.IdCutoffs`) federate with a ULID-based actor id (`/pub/person/<ULID>`, `/pub/group/<ULID>`, `/pub/organization/<ULID>`) instead of `/pub/actors/<username>`. Existing actors, and everything when no cutoff is recorded (e.g. in tests unless primed), keep their username URL. WebFinger still advertises `acct:<username>@host` since that handle comes from `preferredUsername`, not the id.

`opts` is threaded through so `shared_user?/2` can honour `preload_if_needed`, the same lazy-preload pattern the `canonical_url` clauses use for `:peered`.

# `normalise_for_comparison`

Builds a normalised COMPARISON key for a URL, so different renderings of the same resource compare equal. Strips tracking params + fragment, strips a trailing slash (except root), and downcases.

Comparison-only: the result is NOT a dereferenceable URL (it downcases the whole URL, including the path, since fedi username/tag case is not significant for identity in practice). Passes non-binaries
through.

## Examples

    iex> Bonfire.Common.URIs.normalise_for_comparison("https://Example.com/@Bob/?utm_source=x#frag")
    "https://example.com/@bob"

    iex> Bonfire.Common.URIs.normalise_for_comparison("https://example.com/@bob")
    "https://example.com/@bob"

    iex> Bonfire.Common.URIs.normalise_for_comparison(nil)
    nil

# `normalise_local_links`

Normalizes local AP (ActivityPub) links in user content to their in-app equivalents, based on format.

## Examples

    > normalise_local_links("<a href=\"http://localhost:4000/pub/actors/foo\">Actor</a>", :html)
    "<a href=\"/character/foo\">Actor</a>"

# `path`

Returns the path (URL on the local instance) for the given object/struct (eg. a User), view or schema module, or path name (atom defined in routes), along with optional arguments.

Returns the path (URL on the local instance) for the given object/struct (e.g., a User), view or schema module, or path name (atom defined in routes), along with optional arguments.

## Examples

    > path(:user, [1], [])
    "/users/1"

    > path(User, [1], [])
    "/users/1"

    > path(%{id: "1"}, :show, [])
    "/users/1/show"

    > path(%{id: "1"}, [some: :args], [])
    "/users/1/some_args"

    > path("12345", [some: :args], [])
    nil

# `path_by_id`

# `permalink`

Gets the permalink for an object.

TODO: dedup with `canonical_url/2` ?

## Examples

    iex> permalink(%{canonical_uri: "https://example.com/object/123"})
    "https://example.com/object/123"

# `remote_canonical_url`

# `safe_link?`

Whether an address an admin typed for a link is safe to save and render: a web address (`http://` or `https://`, see `url_only?/1`), or a path on this instance (`/about`, but not `//elsewhere`). Backslashes, spaces and control characters are refused: browsers read `\` as `/` and drop tabs, so `/\evil.com` would leave the instance.

    iex> safe_link?("https://example.org/news")
    true

    iex> safe_link?("/about")
    true

    iex> safe_link?("//example.org")
    false

    iex> safe_link?("/\\evil.com")
    false

    iex> safe_link?("/\t/evil.com")
    false

    iex> safe_link?("http://")
    false

    iex> safe_link?("javascript:alert(1)")
    false

# `shared_user?`

True if the given User is an organisation/shared account, i.e. it carries a loaded `shared_user` mixin. If the assoc isn't loaded yet, loads it on demand (unless `preload_if_needed: false`), the same lazy pattern the `canonical_url` clauses use for `:peered`, so callers don't have to remember to preload it.

# `static_path`

Generates a static path based on the given path and endpoint module.

    > static_path("/assets/image.png")
    "/assets/image.png"

# `strip_tracking_params`

Strips analytics/tracking query params (`utm_*`, `fbclid`, `gclid`, …) and the `#fragment` from a URL, so links that differ only by campaign/click tracking normalise to the same value. Used to key and look up media by URL without minting a separate object per tracked variant. The non-`utm_` param list is configurable via `config :bonfire_common, :tracking_params`.

# `strip_trailing_slash`

Removes a trailing slash from the URL's path (except the root `/`), keeping the rest of the URL (query included) intact. 

Used to build a slash-normalized LOOKUP key so `/post` and `/post/` collapse, WITHOUT normalising the stored identity `path` (so genuinely-different pages stay apart).

# `unescape_handle_prefix`

Turns the router's escaped user (`/%40name`) and group (`/%2Bname`) path prefixes back into `/@name` and `/+name`.

# `url_only?`

Whether a text is nothing but an http(s) URL, eg. a title that is just its link. Stricter than `valid_url?/1`, which takes any scheme-less text with a dot in it as a domain, which a sentence can be.

## Examples

    iex> url_only?(" https://example.com/page ")
    true

    iex> url_only?("Info session in The Netherlands.")
    false

    iex> url_only?("see https://example.com/page")
    false

# `url_path`

Returns the full URL (including domain and path) for a given object, module, or path name.

    > url_path(:user, [1])
    "http://localhost:4000/discussion/user/1"

# `valid_url?`

Validates a URI string and returns a boolean.

## Examples

    iex> true == validate_uri("http://example.com")

    iex> false == validate_uri("invalid_uri")

# `validate_uri`

Validates a URI string and returns a tuple.

## Examples

    iex> {:ok, %URI{scheme: "http", host: "example.com"}} = validate_uri("http://example.com")

    iex> {:error, %URI{scheme: nil, host: nil}} = validate_uri("invalid_uri")

# `versioned_static_path`

Like `static_path/2`, but guaranteed to change when the file does.

In prod `static_path/2` already returns a content-hashed filename from `phx.digest`'s cache manifest. Outside prod there is no manifest (`cache_static_manifest` is only configured there), so the path comes back unchanged and a browser can keep serving a stale copy. That matters most for the bundles loaded through a dynamic `import()`, which the ES module registry caches by URL.

Use this for built assets that are fetched by URL. Plain `static_path/2` stays right for everything else, notably images rendered many times per page, which should not each pay a `File.stat`.

    > versioned_static_path("/assets/console_terminal.js")
    "/assets/console_terminal.js?v=123456789"

# `web_link`

The `http(s)` link to open for a name that `looks_like_url?/1` (`https://` is added to one with no scheme), or `nil` if it is not one or has another scheme.

## Examples

    iex> "https://zoom.us/j/123" == web_link("zoom.us/j/123")
    iex> "http://a.b/c" == web_link("http://a.b/c")
    iex> nil == web_link("ftp://a.b/c")
    iex> nil == web_link("Online")

---

*Consult [api-reference.md](api-reference.md) for complete listing*
