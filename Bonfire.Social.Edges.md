# `Bonfire.Social.Edges`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/edges.ex#L1)

Shared helpers for modules that implemented Edges to mutate or query them, preload relevant associations, etc.

This is a shared [context](https://hexdocs.pm/phoenix/contexts.html) for `Bonfire.Data.Edges.Edge`, which has these fields:
- id: primary key which matches the related Activity
- subject: the who (eg. a user)
- table: what kind of action (eg. references Like or Follow in `Needle.Table` ...)
- object: the what (eg. a specific post)

# `batch_exists?`

Batch check which objects have edges from a given subject.
Returns a MapSet of object_ids that have the edge.

## Examples

    > batch_exists?(Like, user, ["post1", "post2", "post3"])
    #MapSet<["post1", "post3"]>

# `batch_subjects_exist?`

Batch check which subjects have edges to a given object.
Returns a MapSet of subject_ids that have the edge.

This is the reverse of `batch_exists?/3` — checks subjects instead of objects.

# `changeset`

Prepares a full changeset for the given schema, subject, verb, object, and options.

## Examples

    iex> changeset(MySchema, %User{id: 1}, :like, %Post{id: 2}, [])
    %Ecto.Changeset{}

# `changeset_base`

Prepares a basic schema, with the schema type as top-level and an Egde assoc

iex> changeset_base(Like, %User{id: 1}, %Post{id: 2}, [])
    %Ecto.Changeset{}

iex> changeset_base(Follow, %User{id: 1}, %User{id: 2}, [])
    %Ecto.Changeset{}

iex> changeset_base({Request, Follow}, %User{id: 1}, %User{id: 2}, [])
    %Ecto.Changeset{}

# `changeset_base_with_creator`

 Prepares a changeset with creator but no caretaker, which avoids the edge being deleted when subject is deleted.

## Examples

    iex> changeset_base_with_creator(MySchema, %User{id: 1}, %Post{id: 2}, [])
    %Ecto.Changeset{}

# `changeset_extra`

Prepares a changeset with Acls, Activities and FeedActivities

# `changeset_without_caretaker`

 Prepares a changeset with creator but no caretaker, which avoids the edge being deleted when subject is deleted. Also includes Acls, Activities and FeedActivities.

## Examples

    iex> changeset_without_caretaker(MySchema, %User{id: 1}, :like, %Post{id: 2}, [])
    %Ecto.Changeset{}

# `count`

Counts the edges for the given type, filters or object, and options.

## Examples

    > count(:like, %Post{id: 2}, [])
    42

# `count_for_subject`

Counts the edges for the given type, subject, object, and options.

## Examples

    > count_for_subject(:like, %User{id: 1}, %Post{id: 2}, [])
    42

# `delete_by_both`

Deletes edges by subject, type, and object.

`type` is a Pointable schema, or a table id directly, which is what an edge typed by a VERB rather than by a schema carries (eg. a join request, typed `{Request, <the :join verb id>}`).

## Examples

    iex> delete_by_both(%User{id: 1}, MySchema, %User{id: 2})
    {:ok, 1}

# `delete_by_ids`

Deletes edges by their ids.

## Examples

    iex> delete_by_ids([edge_id])
    {:ok, 1}

# `delete_by_object`

Deletes edges where the given user is the object.

## Examples

    iex> delete_by_object(%User{id: 1})
    {:ok, 1}

# `delete_by_subject`

Deletes edges where the given user is the subject.

## Examples

    iex> delete_by_subject(%User{id: 1})
    {:ok, 1}

# `edge_query`

# `edge_query`

# `exists?`

Checks if an edge exists with the given schema/context, subject, and object.

## Examples

    > exists?(MySchema, %User{id: 1}, %Post{id: 2}, [])
    true

# `exists_for_object?`

# `exists_for_subject?`

# `filters_from_opts`

TODOC

# `get`

Retrieves the edge with either:
- a schema/context, subject, and object(s)
- a schema/context, filters, and options

## Examples

    > get(MySchema, %User{id: 1}, %Post{id: 2})

    > get(MySchema, [%{subject: %User{id: 1}}], [])

# `get!`

# `insert`

Inserts a changeset with optional subject and object.

## Examples

    iex> insert(%Changeset{}, %User{id: 1}, %Post{id: 2})
    {:ok, %Edge{}}

# `insert`

Inserts a new edge with the given schema, subject, verb, and object.

## Examples

    > insert(MySchema, %User{id: 1}, :like, %Post{id: 2}, [])
    {:ok, %Edge{}}

# `insert_and_publish`

Inserts an edge of any type (a like, a boost, ...) and then publishes it: finds the object's creator, builds the feeds to publish to (the given ones, plus a notification for the creator), inserts the edge with `insert/5`, pushes it live, and federates it.

`schema` is what `insert/5` takes: the edge's schema, or `{schema, table_id}` for an edge whose `table_id` is not the schema's own.

Options (all others go on to `insert/5`):
- `:boundary` - the preset the edge is created with
- `:activity_subject` - who the activity is by, when that is not the edge's subject (default: the edge's subject)
- `:to_feeds` - feeds to publish to, besides the creator's notification (default none)
- `:object_creator` - the object's creator, if the caller has it already (default: loaded from the object)
- `:notify_creator` - whether to notify the object's creator (default true)
- `:skip_live_push` - don't push the edge to live feeds
- `:skip_federation` - don't federate, return the edge
- `:skip_delivery` - store the federated activity without sending it to anyone
- `:find_existing` - a 0-arity function which finds the subject's existing edge: when the insert fails (a clash with an existing edge), its `{:ok, edge}` is returned instead of the error. Without it, the insert's error is returned as is.

## Examples

    > insert_and_publish(Like, %User{id: 1}, :like, %Post{id: 2}, boundary: "mentions")
    {:ok, %Like{}}

# `last`

Retrieves the last edge of a given type, subject, and object from the database.

## Examples

    iex> last(MySchema, %User{id: 1}, %Post{id: 2}, [])

# `last_date`

Retrieves the date of the last edge of a given type, subject, and object from the database.

## Examples

    > last_date(:like, %User{id: 1}, %Post{id: 2}, [])
    ~N[2023-07-25 12:34:56]

# `put_edge_assoc`

# `put_edge_assoc`

# `put_edge_assoc`

# `query`

TODOC

# `query_parent`

TODOC

---

*Consult [api-reference.md](api-reference.md) for complete listing*
