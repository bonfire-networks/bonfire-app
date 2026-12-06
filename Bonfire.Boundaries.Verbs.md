# `Bonfire.Boundaries.Verbs`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/verbs.ex#L1)

Verbs represent actions users can perform, such as reading a post or replying to a message. Each verb has a unique ID and are defined in configuration.

The corresponding Ecto schema is `Bonfire.Data.AccessControl.Verb` which is defined in a [seperate repo](https://github.com/bonfire-networks/bonfire_data_access_control).

# `changeset`

Returns a changeset for the given verb and attributes.

## Examples

    iex> Bonfire.Boundaries.Verbs.changeset(%{verb: :new_verb, description: "A new verb"})

# `create`

Creates a new verb with the given attributes.

## Examples

> Bonfire.Boundaries.Verbs.create(%{verb: :new_verb, description: "A new verb"})
{:ok, %Verb{id: "new_verb_id", verb: :new_verb, description: "A new verb"}}

# `get`

Retrieves a verb by its slug or ID.

## Examples

    iex> Bonfire.Boundaries.Verbs.get(:read)
    %{id: "read_id", verb: :read}

    iex> Bonfire.Boundaries.Verbs.get("read_id")
    %{id: "read_id", verb: :read}

    iex> Bonfire.Boundaries.Verbs.get("non_existent")
    nil

# `get!`

Retrieves verb details by its ID or name, raising an error if not found.

## Examples

    iex> Bonfire.Boundaries.Verbs.get!("read")
    %{id: "some_id", verb: :read}  # Example output

    iex> Bonfire.Boundaries.Verbs.get!("non_existent_id")
    ** (RuntimeError) Missing default verb: "non_existent_id"

# `get_id`

Retrieves a verb ID by its slug.

## Examples

    iex> Bonfire.Boundaries.Verbs.get_id(:read)
    "read_id"

    iex> Bonfire.Boundaries.Verbs.get_id("read")
    "read_id"

    iex> Bonfire.Boundaries.Verbs.get_id("non_existent")
    nil

# `get_id!`

Retrieves a verb ID by its slug or ID, raising an error if not found.

    iex> Bonfire.Boundaries.Verbs.get_id!(:read)
    "read_id"

    iex> Bonfire.Boundaries.Verbs.get_id!("non_existent")
    ** (RuntimeError) Missing default verb: "non_existent"

# `get_slug`

Retrieves a verb slug by its ID or name.

  ## Examples

    iex> Bonfire.Boundaries.Verbs.get_slug("read_id")
    :read

# `get_tuple`

Retrieves a verb tuple by its ID or name.

## Examples

    iex> Bonfire.Boundaries.Verbs.get_tuple("read_id")
    {:read, %{id: "read_id", verb: :read}}

    iex> Bonfire.Boundaries.Verbs.get_tuple("non_existent")
    nil

# `ids`

Retrieves the IDs of the given verbs.

    iex> Bonfire.Boundaries.Verbs.ids([:read, :write])
    ["read_id", "write_id"]

    iex> Bonfire.Boundaries.Verbs.ids(:read)
    ["read_id"]

# `list`

Lists the verbs from the specified source and key.

## Examples

    iex> Bonfire.Boundaries.Verbs.list(:db, :verb)
    %{read: %Verb{id: "read_id", verb: :read}, write: %Verb{id: "write_id", verb: :write}}

    iex> Bonfire.Boundaries.Verbs.list(:instance, :id)
    ["read_id", "write_id"]

# `list_verbs_debug`

Returns a debug list of verbs by comparing the database and code.

## Examples

    > Bonfire.Boundaries.Verbs.list_verbs_debug()
    # Example output:
    [ok: :read, error: "Code and DB have differing IDs for the same verb", ...]  

# `slugs`

Returns the list of verb slugs.

## Examples

    iex> Bonfire.Boundaries.Verbs.slugs()
    [:read, :write]

# `verb_name`

Returns the localised display name of a verb.

Use this rather than localising a verb name at the call site. Verb names are declared here (in `Bonfire.Boundaries.RuntimeConfig`), so they are extracted into the `bonfire_boundaries` gettext domain — and a gettext lookup only ever searches one domain. Calling `localise_dynamic(name, __MODULE__)` from, say, a `bonfire_ui_boundaries` component asks the *wrong* domain and silently returns the untranslated English, in every locale. Routing through this function keeps the domain with the extension that owns the string.

No `msgctxt` here, deliberately: within this domain there is no competing sense of "Boost" to disambiguate — the bare verbs *are* the permission list, and the buttons that trigger them live in other extensions' domains, which this lookup never sees. Keeping these as the bare entry also means the contextual variants used elsewhere (`"verb: action"`, `"verb: past tense"`) fall back to these translations until they are filled in.

# `verb_summary`

Returns the localised summary of a verb — the sentence explaining what the permission allows.

See `verb_name/1` for why this belongs here rather than at the call site. Summaries carry no context: they are full sentences, so there is nothing to disambiguate.

# `verbs`

Returns the list of verbs from the configuration.

# `verbs_count`

Returns the count of verbs in the configuration.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
