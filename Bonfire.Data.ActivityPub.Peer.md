# `Bonfire.Data.ActivityPub.Peer`
[🔗](https://github.com/bonfire-networks/bonfire_data_activity_pub/blob/main/lib/peer.ex#L1)

Federated instances

# `t`

```elixir
@type t() :: %Bonfire.Data.ActivityPub.Peer{
  __meta__: Ecto.Schema.Metadata.t(),
  ap_base_uri: String.t() | nil,
  display_hostname: String.t() | nil,
  encircles: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Encircle.t()),
  fasp_peer_client:
    Ecto.Schema.has_one(Bonfire.Fasp.Provider.PeerClient.t()) | nil,
  fasp_peer_provider:
    Ecto.Schema.has_one(Bonfire.Fasp.Client.PeerProvider.t()) | nil,
  id: Needle.UID.t() | nil,
  peered: Ecto.Schema.has_many(Bonfire.Data.ActivityPub.Peered.t())
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `ap_base_uri` (`String.t() | nil`)
- `display_hostname` (`String.t() | nil`)
- `peered` (`Ecto.Schema.has_many(Peered.t())`)
- `fasp_peer_provider` (`Ecto.Schema.has_one(Bonfire.Fasp.Client.PeerProvider.t()) | nil`)
- `fasp_peer_client` (`Ecto.Schema.has_one(Bonfire.Fasp.Provider.PeerClient.t()) | nil`)
- `encircles` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Encircle.t())`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
