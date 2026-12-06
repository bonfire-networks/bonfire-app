# `Bonfire.Tag.FeedFilters`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/feed_filters.ex#L1)

Narrows a feed by what its objects are tagged with, given as ids, as hashtag names, or as a mix of both.

"Mentions of me" is this filter with the reader's id in it: a mention is stored as an ordinary `:create` carrying a Tagged row from the post to the person named, so nothing about the activity says it is a mention and only the tag does. The notifications Mentions chip and the audience rows about unsolicited mentions both pass an id here, and nothing needs a second predicate.

Lives here rather than in the feed loader because a Tagged row is this extension's. The key is declared as a field on `Bonfire.Social.FeedFilters` from this extension's config, and this module applies it; `Bonfire.Common.FeedFilterModule` explains why the two halves are declared in different places.

# `normalise_tag`

Cleans a user-typed hashtag for the `:tags` filter (strips `#`, rejects junk).

Keeps the case somebody typed and refuses what cannot be a hashtag, which is what an input needs; `Bonfire.Tag.Hashtag.normalize_name/1` is the other direction, canonicalising a name for matching and never refusing.

    iex> normalise_tag("#Bonfire ")
    "Bonfire"
    iex> normalise_tag("bad tag")
    nil

---

*Consult [api-reference.md](api-reference.md) for complete listing*
