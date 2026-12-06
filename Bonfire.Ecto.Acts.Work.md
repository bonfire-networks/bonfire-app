# `Bonfire.Ecto.Acts.Work`
[🔗](https://github.com/bonfire-networks/bonfire_ecto/blob/main/lib/acts/work.ex#L1)

An act that performs queued up work in a transaction.

Work is queued up with calls to `add/2` in earlier acts and when run, this act will apply the
appropriate actions.

Only runs if there are no epic or changesets errors.

# `add`

Records that a particular key contains an `Ecto.Changeset` that needs to be processed (inserted, updated, upserted, or deleted).

Call this in earlier acts to queue work for in-transaction processing.

If you wish to delete, you must ensure you set the changeset's `:action` key to `:delete`.

## Parameters

  - `epic` - The epic struct that contains the list of acts to be executed.
  - `key` - The key representing the changeset to be processed.

## Examples

    iex> epic = %Epic{}
    iex> Bonfire.Ecto.Acts.Work.add(epic, :some_changeset)
    %Epic{assigns: %{Bonfire.Ecto.Acts.Work => [:some_changeset]}}

# `add_after`

Like `add/2`, but the changeset is processed after everything queued so far rather than before it, for a row that points at one queued earlier (an edge on the post being inserted), whose foreign key needs that row to exist first.

# `run`

Runs the queued work within a transaction if no errors are detected in the epic.

This function retrieves the list of keys scheduled for processing, validates them,
and performs the appropriate actions (`:insert`, `:update`, `:upsert`, `:delete`) in a transaction.

## Parameters

  - `epic` - The epic struct that contains the list of acts to be executed.
  - `act` - The current act being processed.

## Examples

    iex> epic = %Epic{assigns: %{Bonfire.Ecto.Acts.Work => [:some_changeset]}, errors: []}
    iex> act = %{}
    iex> Bonfire.Ecto.Acts.Work.run(epic, act)
    %Epic{assigns: %{Bonfire.Ecto.Acts.Work => [:some_changeset]}, errors: []}

    iex> epic = %Epic{assigns: %{Bonfire.Ecto.Acts.Work => [:some_changeset]}, errors: ["error"]}
    iex> act = %{}
    iex> Bonfire.Ecto.Acts.Work.run(epic, act)
    %Epic{assigns: %{Bonfire.Ecto.Acts.Work => [:some_changeset]}, errors: ["error"]}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
