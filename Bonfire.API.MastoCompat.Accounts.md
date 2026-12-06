# `Bonfire.API.MastoCompat.Accounts`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/accounts.ex#L2)

Reads accounts by id through GraphQL (`characters(ids:)`), for mappers with no GraphQL parent
to select them in: reports, conversations, a boost's booster.

# `account?`

Whether `object` is something a Mastodon account is made from: a user, its character, or a group or topic. By schema, since `Types.object_type/1` answers `:group` for a group.

# `by_ids`

`%{id => account}` for the ids the reader may see, in one GraphQL run (none for an empty list). `counts: true` selects the counts.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
