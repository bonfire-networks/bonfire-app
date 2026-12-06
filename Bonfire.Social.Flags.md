# `Bonfire.Social.Flags`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/flags.ex#L1)

Flagging functionality

This module handles flagging (reporting an activity or object to moderators and/or admins). It includes creating, querying, and managing flags, as well as handling federation through ActivityPub.

Flags are implemented on top of the `Bonfire.Data.Edges.Edge` schema (see `Bonfire.Social.Edges` for shared functions)

# `ap_publish_activity`

Publishes a flag activity to ActivityPub.

## Parameters

- `subject`: The subject (flagger) of the flag.
- `_verb`: The verb associated with the flag (unused).
- `flag`: The flag to publish.

## Returns

The result of the ActivityPub publish operation.

## Examples

    iex> subject = %Bonfire.Data.Identity.User{id: "user123"}
    iex> flag = %Bonfire.Data.Social.Flag{}
    iex> Bonfire.Social.Flags.ap_publish_activity(subject, :flag, flag)
    {:ok, %ActivityPub.Object{}}

# `ap_receive_activity`

Receives a flag activity from ActivityPub for multiple objects.

## Parameters

- `creator`: The creator of the flag.
- `activity`: The ActivityPub activity.
- `object`: An object or list of objects to be flagged.

## Returns

A tuple containing the result of the flag operation.

## Examples

    iex> creator = %Bonfire.Data.Identity.User{id: "user123"}
    iex> activity = %{data: %{"type" => "Flag"}}
    iex> objects = [%{pointer_id: "post456"}, %{pointer_id: "post789"}]
    iex> Bonfire.Social.Flags.ap_receive_activity(creator, activity, objects)
    {:ok, [%Bonfire.Data.Social.Flag{}, %Bonfire.Data.Social.Flag{}]}

# `by_flagger`

Retrieves flags created by a specific user.

## Parameters

- `subject`: The flagger to query flags for.

## Returns

A list of flags created by the subject.

## Examples

    iex> flagger = %Bonfire.Data.Identity.User{id: "user123"}
    iex> Bonfire.Social.Flags.by_flagger(flagger)
    [%Bonfire.Data.Social.Flag{}, ...]

# `federation_module`

# `flag`

Records a flag.

## Parameters

- `flagger`: The user creating the flag.
- `flagged`: The object being flagged.
- `opts`: Additional options (optional).

## Returns

A tuple containing the created flag or an error.

## Examples

    iex> flagger = %Bonfire.Data.Identity.User{id: "user123"}
    iex> flagged = %Bonfire.Data.Social.Post{id: "post456"}
    iex> Bonfire.Social.Flags.flag(flagger, flagged)
    {:ok, %Bonfire.Data.Social.Flag{}}

# `flagged?`

Checks if a user has flagged an object.

## Parameters

- `user`: The user to check.
- `object`: The object to check.

## Returns

Boolean indicating whether the user has flagged the object.

## Examples

    iex> user = %Bonfire.Data.Identity.User{id: "user123"}
    iex> object = %Bonfire.Data.Social.Post{id: "post456"}
    iex> Bonfire.Social.Flags.flagged?(user, object)
    false

# `flagged_object?`

# `get`

Retrieves a flag by subject and object.

## Parameters

- `subject`: The subject (flagger) of the flag.
- `object`: The object being flagged.
- `opts`: Additional options (optional).

## Returns

The flag if found, otherwise an error tuple.

## Examples

    iex> Bonfire.Social.Flags.get(subject, object)
    {:ok, %Bonfire.Data.Social.Flag{}}

# `get!`

  Retrieves a flag by subject and object, raising an error if not found.

# `instance_moderators`

Retrieves the users who can moderate the instance, who are told of reports: everyone who holds `:mediate` for the whole instance, through the admin circle, the mod circle, or any other role or circle the instance gave it to. Not the same as the moderators the instance declares (`Bonfire.Me.Users.list_moderators/1`), who are the members of the mod circle.

## Returns

A list of users.

## Examples

    iex> Bonfire.Social.Flags.instance_moderators()
    [%Bonfire.Data.Identity.User{}, ...]

# `list`

Lists flags based on given options.

## Parameters

- `opts`: Options for filtering and pagination.

## Returns

A paginated list of flags.

NOTE: this function doesn't seem to be used?

## Examples

    iex> Bonfire.Social.Flags.list(scope: :instance, current_user: an_admin_user)
    %{page_info: %{}, edges: [%Bonfire.Data.Social.Flag{}, ...]}

# `list_by`

Lists flags created by a specific user.

## Parameters

- `by_user`: The user or user ID to filter flags by.
- `opts`: Options for filtering and pagination (optional).

## Returns

A paginated list of flags created by the specified user.

## Examples

    iex> Bonfire.Social.Flags.list_by("user123")
    %{page_info: %{}, edges: [%Bonfire.Data.Social.Flag{}, ...]}

# `list_my`

Lists flags created by the current user.

## Parameters

- `opts`: Options for filtering and pagination.

## Returns

A paginated list of flags created by the current user.

## Examples

    iex> Bonfire.Social.Flags.list_my(current_user: %Bonfire.Data.Identity.User{id: "user123"})
    %{page_info: %{}, edges: [%Bonfire.Data.Social.Flag{}, ...]}

# `list_of`

Lists flags for a specific object.

WARNING: this should only be used by moderators/admins as it bypasses boundary checks!

## Parameters

- `object`: The object or object ID to filter flags by.
- `opts`: Options for filtering and pagination (optional).

## Returns

A paginated list of flags for the specified object.

## Examples

    iex> Bonfire.Social.Flags.list_of("post456")
    %{page_info: %{}, edges: [%Bonfire.Data.Social.Flag{}, ...]}

# `list_preloaded`

Lists flags with preloaded associations.

NOTE: this function doesn't seem to be used?

## Parameters

- `opts`: Options for filtering and pagination.

## Returns

A paginated list of flags with preloaded associations.

## Examples

    iex> Bonfire.Social.Flags.list_preloaded(scope: :instance)
    %{page_info: %{}, edges: [%Bonfire.Data.Social.Flag{object: %{created: %{creator: %{}}}}, ...]}

# `moderators`

Retrieves moderators for a given object.

## Parameters

- `object`: The object to find moderators for.

## Examples

    iex> object = %Bonfire.Data.Social.Post{id: "post456"}
    iex> Bonfire.Social.Flags.moderators(object)

# `query`

# `query_module`

# `remote_group_for_report`

The group on another instance that `object` is in, whose moderators a report about it can be sent to, or nil. A local group's moderators see reports on its moderation page already.

# `report_destination`

Where a report on `object` can go beyond this instance, for the reporter to choose (the flag form's checkboxes), as `%{group: group, to: ap_ids, audience: group_ap_id}`, or nil:

- the group it is in, when that group is hosted elsewhere: addressed to the group, whose moderators are there
- a group hosted here that has moderators on other instances: addressed to those moderators, as Lemmy's communities relay a report to every moderator's inbox

A group's moderators here see reports on its moderation page already.

# `schema_module`

# `subject_flagged_any?`

# `unflag`

Removes a flag created by a specific user on an object, if one exists.

## Parameters

- `flagger`: The user who created the flag.
- `flagged`: The flagged object or ID.

## Returns

The result of the unflag operation.

## Examples

    iex> flagger = %Bonfire.Data.Identity.User{id: "user123"}
    iex> flagged = %Bonfire.Data.Social.Post{id: "post456"}
    iex> Bonfire.Social.Flags.unflag(flagger, flagged)
    {:ok, 1}

# `unflag`

Removes `flagger`'s report of `flagged`, as `current_user` in `opts`: the reporter withdraws their own (`unflag/2`, which also withdraws it wherever it went), and a moderator dismisses someone else's, which stays here. Dismissing is for an instance moderator, or a moderator of the group the post is in, named as `context:` (`Bonfire.Classify.Categories.moderates_post_in?/3`): naming a group of one's own, which anyone can make, is not enough.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
