# `Bonfire.Me.API.CharactersDataloader`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/api/characters_dataloader.ex#L2)

`Dataloader.KV` source: characters by id as a reader may see them (`Bonfire.Me.API.GraphQL.characters_by_ids/2`), batched per GraphQL request, so the participants and senders of a page of conversations cost one read instead of one per conversation. Mirrors `Bonfire.Poll.API.VoteStateDataloader`, whose keys also carry the reader.

# `data`

# `fetch`

Keys are `{character_id, reader}`; one request has one reader, grouped anyway. A character the reader may not see maps to nil.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
