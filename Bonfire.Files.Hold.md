# `Bonfire.Files.Hold`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/hold.ex#L1)

A multimixin on `Bonfire.Files.Media`: one row for each peer that was asked to store a copy of a media file. The primary key is `id` (the media's id) and `peer_id`, so there is one hold for each (media, peer). `media.holds` lists them.

- `peer_id` is the id of the AP Peer (`Bonfire.Data.ActivityPub.Peer`) of the FASP's host, which is also the `local_id` of the FASP's registration in bonfire_fasp. It is a strong pointer reference: deleting the Peer deletes its holds, and a hold for a Peer that does not exist is refused. Removing a registration removes its holds in code, through `maybe_apply` (the Peer itself stays).
- `request_id` is the id the storage request has at the FASP (whoever generated it). A unique index on (`peer_id`, `request_id`) lets a webhook find the hold from the FASP and the id it sends.
- `status` is `:enqueued` (the FASP accepted the request, which is not the same as having stored the file), `:ok` or `:rejected`, stored as a number. `reason_code` is the FASP's reason for a rejection, as it sent it.
- A hold is deleted with its media: `id` is a strong pointer, so deleting the media's pointer deletes the row.
- A hold means "a FASP we use holds this media", with no direction; a copy we hold for a client needs its own multimixin.

Limits: this instance's own copy of a media is `media.file`, and is not a hold. The table only records: it does not call a peer, and nothing here keeps `status` current.

# `t`

```elixir
@type t() :: %Bonfire.Files.Hold{
  __meta__: Ecto.Schema.Metadata.t(),
  id: Needle.UID.t() | nil,
  peer: Ecto.Schema.belongs_to(Bonfire.Data.ActivityPub.Peer.t()) | nil,
  peer_id: Needle.UID.t() | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  reason_code: String.t() | nil,
  request_id: String.t() | nil,
  status: (:enqueued | :ok | :rejected) | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `peer` (`Ecto.Schema.belongs_to(Bonfire.Data.ActivityPub.Peer.t()) | nil`)
- `peer_id` (`Needle.UID.t() | nil`)
- `request_id` (`String.t() | nil`)
- `status` (`(:enqueued | :ok | :rejected) | nil`)
- `reason_code` (`String.t() | nil`)

# `changeset`

# `delete`

# `get`

# `put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
