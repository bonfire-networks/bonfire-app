# `Bonfire.API.MastoCompat.Fragments`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/fragments.ex#L2)

Centralized GraphQL fragments for Mastodon API mapping.

These fragments define the GraphQL field selections used by adapters
to fetch data for Mastodon-compatible responses.

## Usage

    alias Bonfire.API.MastoCompat.Fragments

    @account_fields Fragments.account_fields()

## Available Fragments

- `actor_fields/0` - Actor (subject/creator) selection covering User + Category (groups)
- `poll_fields/0` - Poll fields (`... on Poll`)
- `object_interactions/0` - The reader's like/boost/bookmark of an object or activity
- `status_post_content/0`, `status_object/0` - A status's content and its object (post or poll)

# `account_fields`

`user_profile/0` plus the counts.

# `actor_fields`

Actor (subject/creator) fields for `Absinthe.run` masto queries — covers User + Category.

# `author_fields`

`actor_fields/0` plus the counts, for authors; mentions use `actor_fields/0`.

# `conversation_fields`

A conversation (`my_conversations`, `conversation(id:)`) for `Mappers.Conversation`, its own selection rather than the shared status ones (conversation decision 9). It leaves out what the conversations API has never shown: counts, the replied-to post, media and hashtags (conversation decision 8). Participants and sender are read with the reader's boundaries.

# `object_interactions`

Whether the reader liked, boosted, bookmarked or pinned it. Inside `... on Post`/`... on Poll` they describe the object; on an activity, that activity (on a boost or a like the two differ).

# `poll_fields`

Poll fields for `Mappers.Poll.from_question/2`: the poll endpoint selects them, and the status queries inside `... on Poll` so a poll status needs no second query.

# `status_media`

A status's media attachments, aliased to the keys `Mappers.MediaAttachment` reads.

# `status_object`

A status's object: a post or a poll, with its content, media, author and the reader's flags on it.

# `status_post_content`

A status's content, aliased to the keys `Mappers.Status` reads.

# `thread_fields`

Thread linkage and parent author for Mastodon status responses.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
