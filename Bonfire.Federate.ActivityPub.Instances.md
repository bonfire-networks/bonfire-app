# `Bonfire.Federate.ActivityPub.Instances`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/peer/instances.ex#L1)

Federated instances
Context for `Bonfire.Data.ActivityPub.Peer`

# `add_to_allowlist`

# `blocked_domains`

Which of `domains` are already blocked in every way of `block_types` (eg. `[:ghost, :silence]`), as a `MapSet` of the domains: for the whole instance with `scope` `:instance_wide`, else by `scope` (a user) themselves. The batch form of `instance_blocked?/3`, so a big block list can leave out what is already done: one query for the domains' instance circles, then one per block type for which of them a block circle holds.

Limitations: a domain matches its instance's `display_hostname` as given (so `www.` or letter case can differ); a domain with no instance circle yet counts as not blocked; for a user, only their own blocks count, not the instance's.

# `count`

Counts all known federated instances.

# `count_instances_followed_by_local`

Counts distinct instances where local actors follow remote actors.

# `count_instances_following_local`

Counts distinct instances whose actors follow local actors.

# `count_users_by_peer_ids`

Counts users/actors from each instance via `Peered` association.
Returns a map of %{peer_id => count}.

# `federated_follows_query`

Query for instances involved in federated follows.
`:incoming` = instances whose actors follow local actors.
`:outgoing` = instances where local actors follow remote actors.

# `get`

# `get_by_domain`

# `get_by_id`

# `get_instance_circle`

# `get_instance_circles`

Batch version of `get_instance_circle/1`: returns a `%{host => circle}` map for a list of hosts (to pre-resolve allowlist circles and avoid n+1 in the MRF filter).

# `get_or_create`

The `Peer` of the instance that an actor, object or URI is on, made if it is new, as `{:ok, peer}`. Nil for the public URI, and an error for this instance's own.

# `get_or_create_instance_circle`

# `get_or_create_with_silence_circle`

As `get_or_create/1`, with the instance's `:silence_me` circle: `{:ok, {peer, circle}}`. The circle takes a query only for an instance that was known already. It is nil without the boundaries extension.

# `instance_allowlisted?`

# `instance_blocked?`

# `last_activity_by_peer_ids`

Finds the most recent activity timestamp for users from each instance.
Returns a map of %{peer_id => datetime}.

# `list`

# `list_allowlist`

# `list_by_domains`

# `list_instances_followed_by_local`

Lists distinct instances where local actors follow remote actors.

# `list_instances_following_local`

Lists distinct instances whose actors follow local actors.

# `list_paginated`

# `list_query`

# `list_unblocked_hostnames`

Returns the distinct `display_hostname`s of the known instances, leaving out those blocked instance-wide (ghosted or silenced), as Mastodon's peers list leaves out suspended domains. If the boundaries extension is absent, returns all of them.

Runs one query, plus one to get the ids of the instance-wide block circles (a few): the blocked names are a subquery, so no list of hosts is sent to the database.

Limitations: a blocked instance's circle name matches `display_hostname` as written (so `www.` or letter case can differ); a host with no instance circle counts as not blocked.

# `remove_from_allowlist`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
