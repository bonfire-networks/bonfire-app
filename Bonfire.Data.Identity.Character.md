# `Bonfire.Data.Identity.Character`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/character.ex#L1)

A username mixin that denies reuse of the same or *visually similar* usernames, even after a username has been deleted.

## Why

Each character stores a `username_hash` alongside its `username`. The hash is covered by a unique index, so it acts as a second uniqueness guarantee that:

  * survives username deletion (the row is kept, only `username` is nulled by a DB trigger), preventing a freed handle from being silently re-registered, and
  * catches *confusable* usernames — handles that look alike to a human but differ byte-for-byte (e.g. `bob1` vs `bobl`) — so they cannot be used to impersonate or squat on each other.

## How

`hash/1` builds the hash by running the username through `uniform/1` (which canonicalises confusable characters), then SHA-256 + unpadded Base64. Two usernames that `uniform/1` maps to the same string therefore share a hash and are treated as the same identity.

# `t`

```elixir
@type t() :: %Bonfire.Data.Identity.Character{
  __meta__: Ecto.Schema.Metadata.t(),
  actor: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Actor.t()) | nil,
  aliased: Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t()),
  aliases: Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t()),
  encircles: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Encircle.t()),
  extra_info: Ecto.Schema.has_one(Bonfire.Data.Identity.ExtraInfo.t()) | nil,
  feed: Ecto.Schema.has_one(Bonfire.Data.Social.Feed.t()) | nil,
  follow_count: Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil,
  followed: Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t()),
  followers: Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t()),
  id: Needle.UID.t() | nil,
  inbox: Ecto.Schema.belongs_to(Bonfire.Data.Social.Feed.t()) | nil,
  inbox_id: Needle.UID.t() | nil,
  notifications: Ecto.Schema.belongs_to(Bonfire.Data.Social.Feed.t()) | nil,
  notifications_id: Needle.UID.t() | nil,
  outbox: Ecto.Schema.belongs_to(Bonfire.Data.Social.Feed.t()) | nil,
  outbox_id: Needle.UID.t() | nil,
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  pointer: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  profile: Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil,
  tree: Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil,
  user: Ecto.Schema.has_one(Bonfire.Data.Identity.User.t()) | nil,
  username: String.t() | nil,
  username_hash: String.t() | nil
}
```

## Fields

- `pointer` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `id` (`Needle.UID.t() | nil`)
- `username` (`String.t() | nil`)
- `username_hash` (`String.t() | nil`)
- `outbox` (`Ecto.Schema.belongs_to(Feed.t()) | nil`)
- `outbox_id` (`Needle.UID.t() | nil`)
- `inbox` (`Ecto.Schema.belongs_to(Feed.t()) | nil`)
- `inbox_id` (`Needle.UID.t() | nil`)
- `notifications` (`Ecto.Schema.belongs_to(Feed.t()) | nil`)
- `notifications_id` (`Needle.UID.t() | nil`)
- `actor` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Actor.t()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `profile` (`Ecto.Schema.has_one(Bonfire.Data.Social.Profile.t()) | nil`)
- `tree` (`Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil`)
- `follow_count` (`Ecto.Schema.has_one(Bonfire.Data.Edges.EdgeTotal.t()) | nil`)
- `extra_info` (`Ecto.Schema.has_one(Bonfire.Data.Identity.ExtraInfo.t()) | nil`)
- `user` (`Ecto.Schema.has_one(Bonfire.Data.Identity.User.t()) | nil`)
- `feed` (`Ecto.Schema.has_one(Bonfire.Data.Social.Feed.t()) | nil`)
- `encircles` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Encircle.t())`)
- `aliases` (`Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t())`)
- `aliased` (`Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t())`)
- `followers` (`Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t())`)
- `followed` (`Ecto.Schema.has_many(Bonfire.Data.Edges.Edge.t())`)

# `changeset`

# `changeset_basic`

# `delete`

# `get`

# `hash`

Returns the unique hash used to deny reuse of the same or confusable usernames.

The name is canonicalised with `uniform/1` (so confusable handles collapse to the same value), then hashed with SHA-256 and Base64-encoded (unpadded).

## Examples

    iex> Bonfire.Data.Identity.Character.hash("bob") == Bonfire.Data.Identity.Character.hash("BOB")
    true

# `put`

# `uniform`

Canonicalises a username for hashing by lowercasing it and folding visually confusable characters (see `fold/1`).

## Examples

    iex> Bonfire.Data.Identity.Character.uniform("B0b_1")
    "bobl"

    iex> Bonfire.Data.Identity.Character.uniform("bob7")
    "bob7"

---

*Consult [api-reference.md](api-reference.md) for complete listing*
