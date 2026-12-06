# `Bonfire.Social.Pins`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/pins.ex#L1)

Mutate or query pins (which make an activity or object appear at the beginning of feeds or other lists).

This module provides functionality to manage and query pins, including creating, deleting, and listing pins.

Pins are implemented on top of the `Bonfire.Data.Edges.Edge` schema (see `Bonfire.Social.Edges` for shared functions)

# `ap_publish_activity`

Publishes an ActivityPub activity for a pin: an `Add` (pin) or `Remove` (unpin) against the
pinner's `featured` collection (MLS-over-AP / Mastodon featured).

## Examples

    iex> Bonfire.Social.Pins.ap_publish_activity(%User{id: "user123"}, :create, %Pin{})
    {:ok, %ActivityPub.Object{}}

# `ap_receive_activity`

Receives an incoming `Add`/`Remove` to an actor's `featured` collection (MLS-over-AP / Mastodon featured) and reflects it as a (remote-originated) pin/unpin. Routed here by `incoming.ex` via the `{activity_type, "featured"}` federation_module key. `local: false` so it is not re-federated.

The pin goes to whoever owns the `target` collection, never to the sender by default: their own, or a group's when the sender is the group or one of its moderators (`Categories.listed_moderator?/2`; sharing the group's host is not enough, as the pin is applied as the activity says), as a Lemmy moderator features a post with an `Add` to the community's `featured`. Anything else is refused.

# `by_pinned`

Lists pins of a specific object.

## Parameters

  - object: The object that was pinned.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Pins.by_pinned(%Post{id: "post456"})
    [%Pin{}, ...]

# `by_pinner`

Lists pins by a specific subject.

## Parameters

  - subject: The subject (usually a user) who created the pins.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Pins.by_pinner(%User{id: "user123"})
    [%Pin{}, ...]

# `collection_items`

Member refs (pointer ids) of a user's `featured` collection — their pinned objects. Supports `limit:`/`offset:`.

# `collection_total`

`totalItems` for a `featured` collection.

# `federation_module`

# `get`

Retrieves a Pin edge between a subject and an object.

## Parameters

  - subject: The subject (usually a user) of the Pin edge.
  - object: The object that was pinned.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Pins.get(%User{id: "user123"}, %Post{id: "post456"})
    {:ok, %Pin{}}

# `get!`

  Similar to `get/3`, but raises an error if the Pin edge is not found.

# `group_pins_topics`

The topics carrying group and sidebar pin changes for a viewer: the instance's, and the viewer's own.

# `instance_pinned_object_ids`

Instance-pinned object ids, in admin order (`rank_pin(_, :instance, pos)`), unranked last.

# `instance_scope_id`

Subject id for instance-wide pins (the local instance circle, or a fallback constant).

# `list_by`

Lists pins by a specific user.

## Parameters

  - by_user: The user whose pins to list.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Pins.list_by(%User{id: "user123"})
    %{edges: [%Pin{}, ...], page_info: %{}}

# `list_instance_pins`

Lists pins for the instance.

## Parameters

  - opts: Additional options for the query.

## Examples

    iex> Bonfire.Social.Pins.list_instance_pins(limit: 10)
    %{edges: [%Pin{}, ...], page_info: %{}}

# `list_instance_pins_activities`

Lists the original activities for instance-pinned objects.

Returns full activity structs (with preloaded subject, object, etc.) suitable
for rendering with `ActivityLive`, rather than pin edge structs.

## Examples

    iex> Bonfire.Social.Pins.list_instance_pins_activities(current_user: %User{})
    %{edges: [%Activity{}, ...], page_info: %{}}

# `list_my`

Lists pins for the current user.

## Parameters

  - opts: Additional options for the query.

## Examples

    iex> Bonfire.Social.Pins.list_my(current_user: %User{id: "user123"})
    %{edges: [%Pin{}, ...], page_info: %{}}

# `list_of`

Lists pinners of a specific object or objects.

## Parameters

  - object: The object or objects to find pinners for.
  - opts: Additional options for the query (optional).

## Examples

    iex> Bonfire.Social.Pins.list_of(%Post{id: "post456"})
    %{edges: [%Pin{}, ...], page_info: %{}}

# `list_pinned_activities`

The activities pinned to `scope` (a group, topic, user, or `:instance`), in `rank_pin/3` order (unranked last, newest pin first), that the viewer may read, at most `opts[:limit]` (3).

Returns the original (create) activities, for rendering with `ActivityLive`, rather than pin edges.

# `list_spotlight_activities`

The spotlight: the instance's pinned activities that `opts[:current_user]` may see. Instance-wide data that rarely changes, so cached for 6 hours, once for guests and once for everyone signed in, each loaded as that circle (`Bonfire.Boundaries.Circles.query_as_circle/1`), so a pinned post that only local users may see never reaches a guest; the widget then drops what each viewer may not see, eg. from someone they blocked. Forgotten whenever an instance pin changes. Takes the standard `:cache` opt (eg. `cache: :reset`, which forgets both lists).

# `may_pin_in?`

Whether `pinner` may pin into (or unpin from) `scope`: their own pins (no scope, or themselves as the scope); the spotlight (`:instance`) if they hold `:mediate` on the instance; a group or topic they moderate (`:mediate` on the group, or a topic's group, through `Categories.moderates?/2`), since its members also hold `:pin`; or another scope where they hold `:pin`, such as a thread they started.

The scope becomes the pin's subject and federates as that actor's `featured` collection, so holding `:boost` on the object isn't enough: without this, anyone could pin onto someone else's profile, thread or group.

# `pin`

Creates a pin for an object.

## Parameters

  - pinner: The user creating the pin.
  - object: The object to be pinned.
  - scope: The scope of the pin (eg. `:instance`, optional).
  - opts: Additional options for creating the pin (optional).

## Examples

    iex> Bonfire.Social.Pins.pin(%User{id: "user123"}, %Post{id: "post456"})
    {:ok, %Pin{}}

    iex> Bonfire.Social.Pins.pin(%User{id: "user123"}, %Post{id: "post456"}, :instance)
    {:ok, %Pin{}}

# `pinned?`

Checks if an object is pinned by the instance.

## Parameters

  - scope: The scope to check for pinning (eg. `:instance` or a user)
  - object: The object to check for pinning.

## Examples

    iex> Bonfire.Social.Pins.pinned?(:instance, %Post{id: "post123"})
    true

    iex> Bonfire.Social.Pins.pinned?(%User{id: "user123"}, %Post{id: "post456"})
    false

# `pinned_in`

Which of `scopes` (ids or structs) `object` is pinned in, as a `MapSet` of their ids, in one query (eg. for a menu offering several places to pin it).

# `pins_topic`

The PubSub topic a scope's pin changes go out on: `:instance` for the spotlight and the groups pinned to everyone's sidebar, else the pins' subject (a group, a topic, a user). Pages that show a scope's pins subscribe to it.

# `query`

# `query_module`

# `rank_pin`

Sets the rank/position of a pinned thing within a scope (idempotent upsert).

`item` is the id you want to order and MUST match what the reader joins on — the groups sidebar
ranks by the pinned OBJECT id (`Pins.instance_pinned_object_ids/0` joins `Ranked.item_id ==
edge.object_id`), so pass the object id, not the Pin edge id.

# `schema_module`

# `sidebar_pinned_object_ids`

Ordered object ids for a user's groups sidebar, fetched in ONE query: instance-pinned groups first
(admin order via `rank_pin`), then the user's own pins (newest first). No boundary check.

# `unpin`

Removes a pin for an object.

## Parameters

  - user: The user removing the pin.
  - object: The object to be unpinned.
  - scope: The scope of the pin (eg. `:instance`, optional).

## Examples

    iex> Bonfire.Social.Pins.unpin(%User{id: "user123"}, %Post{id: "post456"})
    {:ok, nil}

    iex> Bonfire.Social.Pins.unpin(%User{id: "user123"}, %Post{id: "post456"}, :instance)
    {:ok, nil}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
