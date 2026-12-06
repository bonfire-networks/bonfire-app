# `Bonfire.Me.Characters`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/characters.ex#L1)

Shared helpers for character types (such as User or Category)

Context for `Bonfire.Data.Identity.Character` mixin, which has these fields:
- username
- username_hash: hashed username (used for preserving uniqueness incl. deleted usernames)
- outbox: Feed of activities by the user
- inbox: Feed of messages and other activities for the user
- notifications: Feed of notifications for the user

# `alt_actor_url_form`

Rewrites a fedi actor's AP-form URL (`/users/user`) to its web form (`/@user`), at the path root only, so a `/users/user` tag href also matches a `/@user` content anchor. Only this direction is safe: the reverse can't be assumed, since not every instance uses `/users/`. Returns nil when the path isn't a root `/users/...`.

## Examples

    iex> alt_actor_url_form("https://example.com/users/bob")
    "https://example.com/@bob"

    iex> alt_actor_url_form("https://example.com/@bob")
    nil

    iex> alt_actor_url_form("https://example.com/ap/users/123")
    nil

    iex> alt_actor_url_form(nil)
    nil

# `by_username`

Retrieves a character by username.

## Examples

    > by_username("username")
    %Bonfire.Data.Identity.Character{}

# `by_username!`

# `by_username_q`

# `by_usernames`

Retrieves multiple characters by usernames.

## Examples

    > by_usernames(["username1", "username2"])
    [%Bonfire.Data.Identity.Character{}, %Bonfire.Data.Identity.Character{}]

# `changeset`

# `character_mention_prefix`

Returns the appropriate mention prefix for a character type.

## Examples

    iex> character_mention_prefix(%Bonfire.Data.Identity.User{})
    "@"

# `character_url`

Returns the canonical URL for a character.

## Examples

    > character_url(%Bonfire.Data.Identity.Character{username: "username", peered: nil})
    "http://example.com/character/username"

# `clean_username`

Cleans a username by replacing forbidden characters with underscores.

## Examples

    iex> clean_username("invalid username!")
    "invalid_username"

# `display_username`

Displays a username with optional domain and prefix.

## Examples

    iex> display_username("username")
    "@username"

    iex> display_username("username", true, true, "@") == "@username@" <> Bonfire.Common.URIs.base_domain()
    true

# `get`

Retrieves multiple characters by IDs.

## Examples

    > get("id_or_username")
    %Bonfire.Data.Identity.Character{}

    > get(["id1", "id2"])
    {:ok, [%Bonfire.Data.Identity.Character{}, %Bonfire.Data.Identity.Character{}]}

# `hash_available?`

Checks if a username hash is available.

## Examples

    iex> hash_available?("hash")
    true

# `hash_delete`

Deletes a character by username hash.

## Examples

    > hash_delete("hash")

# `indexing_object_format`

# `mark_as`

Marks a character's (or character-holder's, e.g. a User's) locality so `is_local?/1` can
classify it without a DB round-trip.

Sets `:peered` to what a query preload would return: `nil` for `:local` (local actors have no
`Peered` row), or the preloaded `Peered` row for `:remote`/`:activity_pub` (so the
peer/instance/canonical_uri info is available downstream). Use this at any source that
loads/creates a character whose locality is already known (the session user, local fixtures, a
remote actor just fetched/created), so `Boundaries.Queries` can pick the `:local` vs
`:activity_pub` circle without an N+1 preload.

# `q_by_id`

# `remote_changeset`

# `schema_module`

# `unicode_usernames?`

Whether local usernames may contain letters from any script, set with the `UNICODE_USERNAMES` env var.

# `update`

Updates a character with the given attributes.

## Examples

    > update(%Bonfire.Data.Identity.Character{}, %{field: "value"})
    {:ok, %Bonfire.Data.Identity.Character{}}

# `username_available?`

Checks if a username is available.

## Examples

    iex> username_available?("non_existing_username")
    true

---

*Consult [api-reference.md](api-reference.md) for complete listing*
