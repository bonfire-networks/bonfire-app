# `Bonfire.API.MastoCompat.Mappers.Tag`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/tag.ex#L2)

Maps Bonfire Hashtag objects to Mastodon Tag format.

Per the Mastodon API spec, a Tag represents a hashtag used within a status.

## Required Fields

- `name` (string) - The hashtag name (without #)
- `url` (string, uri) - URL to the hashtag timeline

## Optional Fields

- `history` (array) - Usage statistics (empty array - not implemented)
- `following` (boolean) - Whether the authenticated user is following this hashtag

# `from_featured_hashtag`

Transform a Bonfire Hashtag to a Mastodon FeaturedTag.

FeaturedTag has additional fields:
- `statuses_count` - Number of statuses with this hashtag by the user (not implemented)
- `last_status_at` - Date of last status with this hashtag (not implemented)

# `from_hashtag`

Transform a Bonfire Hashtag to a Mastodon Tag.

## Options

- `:following` - Whether the current user is following this hashtag (default: false)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
