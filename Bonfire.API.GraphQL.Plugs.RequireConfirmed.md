# `Bonfire.API.GraphQL.Plugs.RequireConfirmed`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/web/require_confirmed_plug.ex#L1)

Returns 403 if user email is not confirmed.

This plug enforces email confirmation for API endpoints. When a user has
a valid token but hasn't confirmed their email, this returns a 403 response with "Your login is missing a confirmed e-mail address".

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
