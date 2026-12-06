# `Bonfire.API.MastoCompat.Mappers.Mention`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/mention.ex#L2)

Maps Bonfire Tag objects (with character associations) to Mastodon Mention format.

Per the Mastodon OpenAPI spec (mastodon-openapi.yaml lines 1862-1895), a Mention
represents a mention of a user within the content of a status.

## Required Fields (all required per spec)

- `id` (string) - The account id of the mentioned user
- `username` (string) - The username of the mentioned user
- `acct` (string) - The webfinger acct: URI (username for local, username@domain for remote)
- `url` (string, uri) - The location of the mentioned user's profile

## Usage

    # Transform a list of tags to mentions (filters out non-mentions)
    Mappers.Mention.from_tags(tags, current_user: user)

# `from_tags`

Transform a list of Bonfire tags to Mastodon Mention objects.

Filters to only include tags that represent user mentions (have a character association).
Excludes the current user from mentions if provided in opts.

## Options

- `:current_user` - The current user to exclude from mentions (optional)

## Examples

    iex> from_tags(tags, current_user: user)
    [%{"id" => "123", "username" => "alice", ...}]

---

*Consult [api-reference.md](api-reference.md) for complete listing*
