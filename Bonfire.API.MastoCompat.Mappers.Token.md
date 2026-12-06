# `Bonfire.API.MastoCompat.Mappers.Token`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/token.ex#L2)

Maps a Boruta OAuth access token (`Boruta.Ecto.Token`) to
`tokenInfo` entity returned by `/api/v1/tokens`.

# `from_oauth_token`

Build a `tokenInfo` map from a Boruta token.

The token's `:client` association is used for the nested `application` object
when loaded; the client secret is never exposed here.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
