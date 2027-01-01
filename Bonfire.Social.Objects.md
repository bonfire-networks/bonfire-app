# `Bonfire.Social.Objects`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/objects.ex#L1)

Generic helpers for querying and mutating objects.

This module provides functions for working with social objects, including:
- Casting common associations when creating objects
- Reading and querying objects
- Deleting objects
- Publishing and setting boundaries
- Handling ActivityPub federation

# `any_sensitive?`

Whether any of these objects (or ids) is marked sensitive, with one `exists?` query on the `Sensitive` mixin rather than loading them. Eg. the groups a post is published in.

# `ap_maybe_delete`

# `ap_receive_activity`

# `as_permitted_for`

# `care_closures`

Returns the starting pointers and their recursive dependents, once each. Traversal is scoped to the supplied IDs so deleting one account does not build a closure over every pointer in the instance.

# `care_taken`

Retrieves a list of objects that are taken care of by the given caretaker IDs.

## Parameters

- `ids`: A list of caretaker IDs.

## Examples

    iex> care_taken(["caretaker1", "caretaker2"])
    [%Object{}, %Object{}]

# `cast`

Casts various attributes for an object changeset.

Handles casting:
- Creator
- Caretaker
- Threaded replies (when present)
- Tags/Mentions (when present)
- ACLs
- Activity

## Examples

    iex> cast(changeset, %{}, user, [])
    %Ecto.Changeset{}

# `cast_acl`

# `cast_caretaker`

# `cast_creator`

# `cast_creator_caretaker`

# `cast_language`

Casts the object language (locale) on a changeset, with validation.

## Examples

    iex> cast_language(%Changeset{}, "en")
    %Changeset{valid?: true}

    iex> cast_language(%Changeset{}, "xx")
    %Changeset{valid?: false}

# `cast_sensitivity`

Casts the object sensitivity on a changeset.

## Examples

    iex> cast_sensitivity(%Changeset{}, true)
    %Changeset{}

# `changeset_named`

# `delete`

Deletes an object if the current users (provided in opts) has permission to, along with related associations (such as mixins).

## Examples

    iex> delete(%Object{}, current_user: me)
    {:ok, %Object{}}

# `delete_apply_error`

# `delete_caretaken`

Deletes objects that are taken care of by the given main object(s).

This function recursively deletes caretakers and their objects, except for the original object (i.e if Alice is a user who takes care of some posts but also a group that in turn takes care of some posts or boosts, it will delete all of those except Alice herself).

## Parameters

- `main`: The main object or list of objects to start the deletion from.

## Examples

    iex> delete_caretaken(%Object{id: "main_id"})
    {:ok, [%Object{}, %Object{}]}

# `do_delete`

# `federation_module`

# `join_time_span`

Joins the object's time span (the `time_span` mixin, eg. of an event) as `:object_time_span`, once; objects without one drop out. It is joined as the object's association, so it comes loaded with the object (no extra query), which a pagination cursor on the start date reads.

# `list_paginated`

Lists objects in a paginated manner.

## Examples

    iex> list_paginated([object_types: :post], [])
    %Page{}

# `list_query`

# `maybe_filter`

# `maybe_generic_delete`

Attempts a generic deletion of an object, to be used when no specific delete function is defined for a schema.

## Parameters

- `type`: The type of the object to delete.
- `object`: The object to delete.
- `options`: A keyword list of options for the deletion.

## Examples

    iex> maybe_generic_delete(MyApp.SomeType, %MyApp.SomeType{}, [])
    {:ok, %MyApp.SomeType{}}

# `maybe_preload_activity_object`

# `object_creator`

Gets the creator of an object (if preloaded)

## Examples

    iex> object_creator(%Object{})
    %User{}

# `partition_table_types`

Takes a list of types and returns a tuple containing:
1. A list of valid table type IDs extracted from the types
2. A list of types that couldn't be converted to table IDs

This is useful when you need to process known table types and unknown types differently.

## Examples

    iex> partition_table_types([Bonfire.Data.Social.Post, "unknown_type", %{table_id: "30NF1REAPACTTAB1ENVMBER0NE"}])
    {["30NF1REP0STTAB1ENVMBER0NEE", "30NF1REAPACTTAB1ENVMBER0NE"], ["unknown_type"]}

    iex> partition_table_types(Bonfire.Data.Social.Post)
    {["30NF1REP0STTAB1ENVMBER0NEE"], []}

    iex> partition_table_types("unknown_type")
    {[], ["unknown_type"]}

    iex> partition_table_types([])
    {[], []}

# `preload_creator`

Preloads the creator for an object.

With `creator_settings: true` it also loads a local creator's `settings`, for a caller that reads them (eg. an incoming interaction asking whether the local creator federates). A remote creator's are left unloaded: `Bonfire.Social.federating?/1` doesn't read them.

## Examples

    iex> preload_creator(%Object{})
    %Object{}

# `preload_reply_creator`

Preloads the reply creator for an object.

## Examples

    iex> preload_reply_creator(%Object{})
    %Object{replied: %{reply_to: ...}}

# `prepare_object_types`

# `publish`

Publishes an object.

## Examples

    iex> publish(%User{}, :create, %Object{}, [], __MODULE__)
    {:ok, %Activity{}}

# `query_base`

Returns a basic query over undeleted pointable objects in the system,
optionally limited to one or more types.

# `query_care_closures`

Builds the scoped caretaker traversal for `care_closures/1`. The recursive union tracks only IDs, so duplicate roots, overlapping branches and cycles cannot revisit a pointer.

# `query_maybe_time_limit`

# `query_maybe_time_limit_before`

Keeps only the activities published before `x_days` ago, by activity id, the counterpart of `query_maybe_time_limit/2`. Both together select the window between the two. `nil` (or anything that is not a number of days) leaves the query as it is.

Limitations: as `query_maybe_time_limit/2`, it goes by when the activity was created (its id), not when its object was published or edited, and the cutoff has the same 12 hours of leeway, here towards older.

# `read`

Reads an object by its ID.

## Examples

    iex> read("123", [])
    {:ok, %{id: "123", activity: %{}}}

# `read_many`

Reads many objects by id, each with its create activity, as `read/2` does for one, in one query. Ids the viewer may not read are left out; the order of `ids` is kept.

# `reindex_post`

Moves a post to the search index its current audience calls for, as one narrowed from public would otherwise stay in the public index. Does nothing for other types.

# `reset_preset_boundary`

Resets the preset boundary for an object, if the user may configure it (or with `skip_boundary_check: true` in the options, for callers that have checked already, such as the system or a group's moderators).

Whatever audience the object has now is replaced. `previous_preset` only counts with a `boundaries_caretaker` (groups), whose other ACLs have to stay.

## Examples

    iex> reset_preset_boundary(%User{}, %Object{}, "public", [to_boundaries: "local"], __MODULE__)
    {:ok, %Boundary{}}

# `run_epic`

Runs an epic for a given type and options.

## Parameters

- `type`: The type of epic to run.
- `options`: A keyword list of options for the epic.
- `on`: The key in the epic's assigns to return (default: `:object`).

## Examples

    iex> run_epic(:delete, [object: %Object{}])
    {:ok, %Object{}}

# `select_preferred_language`

# `set_boundaries`

Sets boundaries for an object.

## Examples

    iex> set_boundaries(%User{}, %Object{}, [], __MODULE__)
    [boundary: "public", to_circles: [], to_feeds: []]

# `set_name`

Sets the name/title of an object.

## Examples

    iex> set_name("123", "New Name", [])
    {:ok, %Object{id: "123", named: %{name: "New Name"}}}

# `set_sensitivity`

Sets the sensitivity of an existing object.

## Examples

    iex> set_sensitivity(%Object{sensitive: %{}}, true)
    {:ok, %Object{}}

# `share`

Shares an object into a boundary and/or circles by re-publishing it as a `:boost` — extending its
visibility to whoever the target boundary/circles grant access. Only the object's own
creator/caretaker may share it.

Extracted from the LiveView `handle_event("share", ...)` so the permission + publish logic lives in
the context (the LiveView keeps socket assigns resolution + flash/redirect). `opts`:
`:to_boundaries` (the target boundary) and `:to_circles`.

NOTE (kept verbatim from the handler to preserve behavior — a follow-up TDD refactor should replace
this inline creator resolution with `object_creator/1`, guarded by these tests).

# `time_span_where`

The condition for a side of now (`:upcoming`, `:current`, `:past`, `:past_and_current`, `:current_and_upcoming`), on the time span bound as `:object_time_span` (`join_time_span/1`, or a join of the object's `:time_span` association with that name), with something with no end lasting until the end of the day it starts. For a context with its own query on a time span, eg. the events list.

# `translate`

Translates an object's translatable fields to the target language.

If given an ID, uses `read/2` to load the object (which checks permissions).
Then finds the context module for the object type and calls its `translate/3` function.

## Options
  * `:source_lang` - Optional source language code (auto-detected if not provided)
  * `:format` - `:text` or `:html` (default depends on field)
  * Other options are passed through to the translation adapter

## Examples

    iex> translate("post_id_123", "es", current_user: me)
    {:ok, %{name: "Título traducido", html_body: "<p>Contenido traducido</p>"}}

    iex> translate(%Post{}, "fr", source_lang: "en")
    {:ok, %{html_body: "Bonjour le monde"}}

# `translated_as_override`
*macro* 

# `ulid_for_x_days_ago`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
