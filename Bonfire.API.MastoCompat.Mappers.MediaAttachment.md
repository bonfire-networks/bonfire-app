# `Bonfire.API.MastoCompat.Mappers.MediaAttachment`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/media_attachment.ex#L2)

Maps Bonfire Media objects to Mastodon MediaAttachment format.

# `from_media`

# `from_media_list`

# `normalize_duration`

Converts media durations to numeric seconds for Mastodon clients. Unknown or invalid durations are omitted rather than exposed as strings.

Calendar years and months are not accepted because their duration in seconds is ambiguous.

## Examples

    iex> normalize_duration("PT253.47S")
    253.47

    iex> normalize_duration("PT1H2M3S")
    3723.0

    iex> normalize_duration("12.5")
    12.5

    iex> normalize_duration("unknown")
    nil

---

*Consult [api-reference.md](api-reference.md) for complete listing*
