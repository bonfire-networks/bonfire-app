# `Bonfire.Ghost.AdminAPI`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/ghost/admin_api.ex#L1)

Ghost Admin API client.

The Admin API provides full access to Ghost data including members,
posts (draft/scheduled), users, and more. Authentication uses JWT tokens
generated from an Admin API key.

## Admin API Key Format

Admin API keys have the format `id:secret` where:
- `id` is used as the JWT `kid` header
- `secret` is hex-encoded and used to sign the JWT

See: https://docs.ghost.org/admin-api/

# `client`

Creates a new Req client configured for the Ghost Admin API.

## Parameters

  * `base_url` - Your Ghost blog URL (e.g., "https://myblog.ghost.io")
  * `admin_api_key` - Admin API key in format "id:secret"

## Examples

    iex> {:ok, client} = Bonfire.Ghost.AdminAPI.client("https://myblog.ghost.io", "abc123:def456...")
    {:ok, %Req.Request{...}}

# `escape_nql_string`

Escapes a value for use inside a single-quoted Ghost NQL string literal.

Backslash must be escaped before the quote, or the backslash rule would double the one the
quote rule just added. See https://ghost.org/docs/content-api/#filtering

## Examples

    iex> Bonfire.Ghost.AdminAPI.escape_nql_string("o'brien@example.com")
    "o\\'brien@example.com"

    iex> Bonfire.Ghost.AdminAPI.escape_nql_string("plain@example.com")
    "plain@example.com"

# `generate_token`

Generates a JWT token for Ghost Admin API authentication.

The token is short-lived (5 minutes) and should be generated fresh for each request
or batch of requests.

# `get_member`

Gets a single member by ID.

## Options

  * `:include` - Related data to include (e.g., "labels,newsletters,subscriptions")

## Examples

    iex> Bonfire.Ghost.AdminAPI.get_member(client, "member-id-here")
    {:ok, %{"members" => [%{...}]}}

# `get_member_by_email`

Gets a member by email address.

`email` is escaped before being interpolated into the NQL filter — on the gated-login
path it is raw, unvalidated user input (the login-email providers run on the submitted
form field before any changeset validation), so an unescaped quote would let a caller
break out of the string literal and alter the query.

## Examples

    iex> Bonfire.Ghost.AdminAPI.get_member_by_email(client, "user@example.com")
    {:ok, %{"members" => [%{...}]}}

# `get_user`

Gets a Ghost staff user by their Ghost user ID.

Returns the user map including `email` and `name`.

# `get_user_by_email`

Gets a staff user by email address, returned in the same shape as `list_users/2`
(`{:ok, %{"users" => [user]}}`, or an empty list when nobody matches).

An NQL `email:` filter is attempted first as a fast path, but it is NOT authoritative:
observed against a real Ghost, `/users/?filter=email:'…'` matches nothing even for a
plain address on an active staff record (and `+`, NQL's AND operator, cannot be expressed
in it at all). A staffer wrongly reported as "not found" is told to buy a subscription
instead of being signed in, so **any** miss or error falls through to walking the staff
pages and matching locally — which is also case-insensitive.

The scan is capped at `20` pages of `100`. On an
instance with hundreds of contributors an unrecognised address therefore costs a handful
of requests; the sign-in form is rate-limited, which keeps that bounded.

Suspended and locked staff are intentionally still returned; `staff_active?/1` is what
decides whether they may be provisioned, so callers can tell "no such staff" apart from
"staff, but offboarded".

## Examples

    iex> Bonfire.Ghost.AdminAPI.get_user_by_email(client, "editor@example.com")
    {:ok, %{"users" => [%{...}]}}

# `list_members`

Lists members from the Ghost blog.

## Options

  * `:limit` - Number of members to return (default: 15, max: varies by Ghost version)
  * `:page` - Page number for pagination
  * `:filter` - Ghost filter string (e.g., "status:paid", "subscribed:true")
  * `:order` - Sort order (e.g., "created_at desc")
  * `:include` - Related data to include (e.g., "labels,newsletters")

## Examples

    iex> Bonfire.Ghost.AdminAPI.list_members(client, limit: 50)
    {:ok, %{"members" => [...], "meta" => %{...}}}

    iex> Bonfire.Ghost.AdminAPI.list_members(client, filter: "status:paid")
    {:ok, %{"members" => [...], "meta" => %{...}}}

# `list_newsletters`

Lists newsletters configured on the Ghost site.

## Examples

    iex> Bonfire.Ghost.AdminAPI.list_newsletters(client)
    {:ok, %{"newsletters" => [...]}}

# `list_posts`

Lists posts via the Admin API.

Unlike the Content API, the Admin endpoint returns the full `html` body for **gated** (members/paid) posts too — but only when `formats: "html"` is requested (the Admin API defaults to lexical/mobiledoc). Used by the historical article backfill so imported gated articles aren't truncated.

## Options

  * `:limit`   - posts per page (default: 50)
  * `:page`    - page number
  * `:formats` - content formats to include (default: "html")
  * `:include` - related data (default: "tags,authors")
  * `:filter`  - Ghost filter string (e.g. "status:published") — the Admin API
    returns drafts/scheduled posts too unless filtered

## Examples

    iex> Bonfire.Ghost.AdminAPI.list_posts(client, page: 1, filter: "status:published")
    {:ok, %{"posts" => [...], "meta" => %{...}}}

# `list_tiers`

Lists all tiers (membership levels) available on the Ghost site.

## Examples

    iex> Bonfire.Ghost.AdminAPI.list_tiers(client)
    {:ok, %{"tiers" => [...]}}

# `list_users`

Lists staff users (owner/admin/editor/author/contributor) from the Ghost blog.

Staff are a separate Ghost entity from members — they never appear in `/members/`
and Ghost emits no webhooks for them.

## Options

  * `:limit` - Number of users to return
  * `:page` - Page number for pagination
  * `:filter` - Ghost filter string (e.g., "email:'a@b.c'")
  * `:order` - Sort order (e.g., "created_at asc")
  * `:include` - Related data to include (e.g., "roles")

## Examples

    iex> Bonfire.Ghost.AdminAPI.list_users(client, limit: 50)
    {:ok, %{"users" => [...], "meta" => %{...}}}

# `signin_staff_filter`

NQL filter fragment matching staff who may be granted a Bonfire account — everything except suspended (`inactive`). Ghost's admin-context `/users/` browse returns suspended staff by default, so a query used to grant access must exclude them explicitly.

# `staff_active?`

Whether the staffer can authenticate against Ghost itself (i.e. has a usable Ghost password). Not the sign-in gate — see `staff_may_sign_in?/1`.

## Examples

    iex> Bonfire.Ghost.AdminAPI.staff_active?(%{"status" => "active"})
    true

    iex> Bonfire.Ghost.AdminAPI.staff_active?(%{"status" => "locked"})
    false

# `staff_may_sign_in?`

Whether a Ghost staff payload may be granted a Bonfire account.

Bonfire signs people in with its own magic link and never touches Ghost credentials, so `"locked"` (imported, no Ghost password set) is NOT a reason to refuse — those are ordinary contributors who have simply never logged into Ghost. Only suspension (`"inactive"`) withholds access. Fails closed: a missing or unknown `"status"` counts as not allowed.

## Examples

    iex> Bonfire.Ghost.AdminAPI.staff_may_sign_in?(%{"status" => "active"})
    true

    iex> Bonfire.Ghost.AdminAPI.staff_may_sign_in?(%{"status" => "locked"})
    true

    iex> Bonfire.Ghost.AdminAPI.staff_may_sign_in?(%{"status" => "inactive"})
    false

    iex> Bonfire.Ghost.AdminAPI.staff_may_sign_in?(%{})
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
