# `Bonfire.Social.Tags`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/tags.ex#L1)

Helpers for tagging things. Mostly wrappers around functions in `Bonfire.Tag` and `Bonfire.Classify` extensions.

This module provides functionality for processing tags, handling categories, and auto-boosting content.

# `announces_own_content?`

Whether a remote group announces what the users of its own server write in it. Mbin doesn't: such a post or comment goes out only as its author's `Create`, sent to the group's followers, and the group announces only what came from other servers. Asked of the server's nodeinfo, as `relays_to_origin?/1` is; a server whose software can't be told is taken to announce. Expects `character: [:peered]` loaded.

# `auto_boost`

Auto-boosts an object to some categories' feed.

## Examples

    iex> auto_boost([%Bonfire.Classify.Category{id: "123"}], %Post{id: "456"})
    :ok

# `drop_unreadable_quotes`

From a mix of tags (mentions, hashtags, quoted objects), drops the quoted objects the viewer in `opts` may not read, keeping the rest in order.

# `indexing_format_tags`

# `list_tags_hashtags`

# `list_tags_mentions`

# `list_tags_quote`

# `maybe_auto_boost`

Attempts to auto-boost an object to categories, based on which ones a user has permission to publish to.

## Examples

    iex> maybe_auto_boost(%User{}, [%Bonfire.Classify.Category{id: "123"}], %Post{id: "456"})
    :ok

# `maybe_boostable_categories`

Filters a list of categories, returning those that are auto-boostable for a user.

## Examples

    iex> maybe_boostable_categories(%User{}, [%Bonfire.Classify.Category{id: "123"}])
    [%Bonfire.Classify.Category{id: "123", tree: nil}]

# `maybe_cast`

Casts tags if the Bonfire.Tag module is enabled for the creator.

## Examples

    iex> maybe_cast(%Ecto.Changeset{}, %{tags: ["tag1", "tag2"]}, %User{}, [])
    %Ecto.Changeset{}

# `maybe_process`

Processes text to extract mentions, hashtags, and URLs if the Bonfire.Tag module is enabled.

## Examples

    iex> maybe_process(%User{}, "Hello @user #hashtag https://example.com", [])
    {:ok, %{text: "Hello @user #hashtag https://example.com", mentions: [], hashtags: [], urls: []}}

# `put_in_mirror_feed`

Puts an object in our copy of a remote group's feed as it is, with no boost in the group's name (it never made one) and nothing sent out, which is what the group's `Announce` would have done had it reached us. Expects `:character` loaded.

# `readable_quotes`

Keeps the quoted objects the viewer in `opts` may read, in one boundary query. A quote shows the post it quotes, so it must not show one its reader is kept out of.

# `tags_quote`

# `tags_quotes_and_hashtags`

Partitions tags into `{quotes, hashtags}` in a single pass.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
