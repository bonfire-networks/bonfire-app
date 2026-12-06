# `Bonfire.API.MastoCompat.Mappers.Conversation`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/mappers/conversation.ex#L2)

Maps a GraphQL conversation (`my_conversations` or `conversation(id:)`, selected with
`Fragments.conversation_fields/0`) to a Mastodon Conversation. It only reads its input.

A Mastodon Conversation represents a DM thread with:
- id: Thread ID
- accounts: Participants in the conversation
- unread: Whether there are unseen messages
- last_status: The most recent message in the thread

# `from_graphql`

Transform a GraphQL conversation node (atom keys) into a Mastodon Conversation.

## Options

- `:current_user` - The reader, for the mentions of the last status

---

*Consult [api-reference.md](api-reference.md) for complete listing*
