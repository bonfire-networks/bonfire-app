# `Bonfire.Social`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/integration.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) that handles:

- Feeds / Timelines
- Activities
- Threads
- Boosting
- Liking
- Flagging
- etc

## Handy commands

## Copyright and License

Copyright (c) 2023 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `after_many`

Post-processes results from `many/3`, applying filters like keyword filtering.

## Parameters

  - results: The results from a query (paginated map with :edges, or a list)
  - opts: Options including current_user for loading user-specific settings

## Examples

    iex> results = %{edges: [%{activity: %{object_post_content: %{name: "hello"}}}]}
    iex> Bonfire.Social.after_many(results, true, [])
    %{edges: [%{activity: %{object_post_content: %{name: "hello"}}}]}

# `automod_id`

# `declared_extension`

# `federate_outgoing?`

Checks if outgoing federation is enabled for the given subject.

## Parameters

  - subject: The subject to check for federation capability (optional).

## Examples

    iex> Bonfire.Social.federate_outgoing?()
    true

    iex> Bonfire.Social.federate_outgoing?(user)
    false

# `federating?`

Checks if federation is generally enabled for the given subject.

## Parameters

  - subject: The subject to check for federation capability (optional).

## Examples

    iex> Bonfire.Social.federating?()
    true

    iex> Bonfire.Social.federating?(user)
    true

# `filter_by_keywords`

# `get_or_create_automod`

# `is_local?`

Determines if the given thing is local to the current instance.

## Parameters

  - thing: The object to check for locality.
  - opts: Additional options for the check (optional).

## Examples

    iex> Bonfire.Social.is_local?(local_user)
    true

    iex> Bonfire.Social.is_local?(remote_user)
    false

# `mailer`

Returns the configured mailer module.

# `maybe_can?`

Whether the viewer may `verb` the `object`: its creator, or anyone its boundary (`object_boundary`) permits, or anyone who may `verb` on the instance.

WARNING: The instance fallback lets through anyone holding `verb` on the instance, whatever the object's own boundary says. `instance_care` gives local users the `:contribute` role there (`:create`, `:reply`, `:tag`, `:pin`, `:describe`…), instance moderators `:moderate` (adding `:edit`, `:delete`, `:mediate`, `:block`…) and admins everything. So only use it for a verb meant to be an instance-wide power, such as `:delete` or `:edit` for moderators, never one local users hold.

# `maybe_federate`

Attempts to federate an activity based on the given parameters.

This function handles various patterns of activities and objects, attempting to
federate them according to the specified verb and options.

## Parameters

  - subject: The subject initiating the federation.
  - verb: The verb describing the activity (e.g., :create, :delete).
  - object: The object to be federated.
  - activity: The associated activity data (optional).
  - opts: Additional options for federation.

## Examples

    iex> subject = %User{id: 1}
    iex> object = %Post{id: 2, content: "Hello, world!"}
    iex> Bonfire.Social.maybe_federate(subject, :create, object)
    {:ok, %ActivityPub.Object{}}

# `maybe_federate_and_gift_wrap_activity`

Federates an activity (if enabled) and wraps it with additional metadata.

This function attempts to federate an activity and, if successful, merges the
federated activity information with the original object.

## Parameters

  - subject: The subject initiating the federation.
  - object: The object to be federated.
  - opts: Optional parameters for federation.

## Examples

    iex> subject = %User{id: 1}
    iex> object = %Post{id: 2, content: "Hello, world!"}
    iex> {:ok, wrapped_object} = Bonfire.Social.maybe_federate_and_gift_wrap_activity(subject, object)
    iex> Map.has_key?(wrapped_object, :activity)
    true

# `maybe_only_id`

# `maybe_set_pre_execute_fn`

If `select_only: :activity_id` (or similar) is set in opts, promotes it to a `pre_execute_fn` so the data layer handles the select rather than the caller.

# `repo`

Returns the configured repository module.

## Examples

    iex> Bonfire.Social.repo()
    Bonfire.Common.Repo

---

*Consult [api-reference.md](api-reference.md) for complete listing*
