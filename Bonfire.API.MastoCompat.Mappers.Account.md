# `Bonfire.API.MastoCompat.Mappers.Account`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/account.ex#L2)

Maps an account as GraphQL returns it (atom keys) to a Mastodon Account. Runs no query:
counts and `follow_requests_count` are what the query selected, 0 when none.

# `from_user`

Transform a GraphQL account into a Mastodon Account.

Returns nil if the input is nil, has no username, or is a struct (select the account in
GraphQL instead).

## Options

- `:include_source` - Add the reader's own `source` (with `follow_requests_count`)
- `:fallback_return` - Value to return on error (default: nil)

## Examples

    iex> from_user(%{id: "123", character: %{username: "alice"}})
    %{"id" => "123", "username" => "alice", ...}

    iex> from_user(nil)
    nil

---

*Consult [api-reference.md](api-reference.md) for complete listing*
