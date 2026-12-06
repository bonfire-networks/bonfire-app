# `Bonfire.Social.Boosts`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/boosts.ex#L1)

Mutate, query, and federate boosts (re-sharing an activity or object).

Boosts are implemented on top of the `Bonfire.Data.Edges.Edge` schema (see `Bonfire.Social.Edges` for shared functions)

# `announce`

Federates an `Announce` of an object by a user, if both have an ActivityPub actor or object and the object is public. Anything else stays local, which isn't an error.

Options:
- `:pointer_id` - the id of the local record the announce points back at, which also dates it
- `:skip_delivery` - store the announce without sending it to anyone

## Examples

    iex> Bonfire.Social.Boosts.announce(booster, boosted, pointer_id: boost.id)
    {:ok, _activity}

# `ap_publish_activity`

Publishes a federated activity for a boost action.

## Examples

    iex> Bonfire.Social.Boosts.ap_publish_activity(subject, :create, boost)
    {:ok, _activity}

# `ap_receive_activity`

Receives and processes a federated boost activity.

## Examples

    iex> Bonfire.Social.Boosts.ap_receive_activity(creator, activity, object)
    {:ok, _boost}

# `boost`

Boosts an object for a user.

## Examples

    iex> Bonfire.Social.Boosts.boost(user, object)
    {:ok, %Bonfire.Data.Social.Boost{}}

# `boosted?`

Checks if a user has boosted an object.

## Examples

    iex> Bonfire.Social.Boosts.boosted?(user, object)
    true

# `count`

Counts boosts based on filters and options.

## Examples

    iex> Bonfire.Social.Boosts.count([subjects: user_id], [])
    5 # user made 5 boosts, across all objects

    iex> Bonfire.Social.Boosts.count(user, object)
    3 # user boosted object 3 times

    iex> Bonfire.Social.Boosts.count(object, [])
    10 # object was boosted 5 times, across all users

# `date_last_boosted`

Gets the date of the latest boost by a user for an object.

## Examples

    iex> Bonfire.Social.Boosts.date_last_boosted(user, object)
    ~U[2023-07-29 12:34:56Z]

# `duplicate?`

Whether another boost of an object by a user would be a duplicate now, by the rule `boost/3` applies: a first boost never is, a repeat is unless `can_reboost_after` allows it (never, always, or once that many seconds have passed since the last). Asked by federation (`Bonfire.Federate.ActivityPub.Adapter.activity_exists?/3`), so a boost from another instance is held to the same rule.

## Examples

    iex> Bonfire.Social.Boosts.duplicate?(user, object)
    false

# `federation_module`

# `get`

Retrieves a boost edge by subject and object.

## Examples

    iex> Bonfire.Social.Boosts.get(subject, object)
    {:ok, %Bonfire.Data.Social.Boost{}}

# `get!`

  Retrieves a boost edge, raising an error if not found.

# `list_by`

Lists boosts by a specific user.

## Examples

    iex> Bonfire.Social.Boosts.list_by(user_id)
    [%Bonfire.Data.Social.Boost{}, ...]

# `list_my`

Lists boosts by the current user.

## Examples

    iex> Bonfire.Social.Boosts.list_my(current_user: me)
    [%Bonfire.Data.Social.Boost{}, ...]

# `list_of`

Lists boosts of a specific object.

## Examples

    iex> Bonfire.Social.Boosts.list_of(object_id)
    [%Bonfire.Data.Social.Boost{}, ...]

# `list_paginated`

Lists boosts with pagination.

## Examples

    iex> Bonfire.Social.Boosts.list_paginated([subjects: user_id], [limit: 10])
    %{edges: [%Bonfire.Data.Social.Boost{}, ...], page_info: %{...}}

# `maybe_boost`

# `query`

# `query_booster_ids`

A query of the ids of who boosted `object`. Not boundarised: for a caller that composes it.

# `query_module`

# `schema_module`

# `unboost`

Removes a boost from an object for a user, if one exists

## Examples

    iex> Bonfire.Social.Boosts.unboost(user, object)
    {:ok, _}

# `unboost_by_id`

Removes one exact boost after verifying its subject and object.

The edge is locked and deleted by its recorded ID, so a later replacement boost between the same subject and object is never removed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
