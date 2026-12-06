# `Bonfire.API.MastoCompat.Mappers.PreviewCard`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/preview_card.ex#L2)

Maps Bonfire Media objects (trending links) to Mastodon PreviewCard format.

Per the Mastodon API spec, a PreviewCard represents a rich preview card
generated from a link included in a status.

## Required Fields

- `url` (string) - Location of linked resource
- `title` (string) - Title of linked resource
- `description` (string) - Description of preview
- `type` (string) - Type of preview card: "link", "photo", "video", "rich"

## Optional Fields

- `author_name` (string) - Author of the original resource
- `author_url` (string) - Link to the author
- `provider_name` (string) - Provider of the original resource
- `provider_url` (string) - Link to the provider
- `html` (string) - HTML to be used for generating preview card
- `width` (integer) - Width of preview in pixels
- `height` (integer) - Height of preview in pixels
- `image` (string, nullable) - Preview thumbnail URL
- `embed_url` (string) - Used for photo embeds
- `blurhash` (string, nullable) - Blurhash for the image
- `history` (array) - Usage statistics for trending links

# `from_media`

Transform a Bonfire Media struct (from trending links) to a Mastodon PreviewCard.

# `link?`

Whether media describes a webpage rather than an attached file.

    iex> Bonfire.API.MastoCompat.Mappers.PreviewCard.link?(%{media_type: "website"})
    true

    iex> Bonfire.API.MastoCompat.Mappers.PreviewCard.link?(%{media_type: "event"})
    true

    iex> Bonfire.API.MastoCompat.Mappers.PreviewCard.link?(%{media_type: "image/png"})
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
