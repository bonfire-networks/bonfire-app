# `Bonfire.Gatherings.EventCategories`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/apactivity_events/event_categories.ex#L2)

Deprecated, until how a native event holds an FEP-8a8e category is decided (possibly as topics in a scheme): until then the `/events` category chips filter by the hashtag of the same name.

The FEP-8a8e event `category` vocabulary (controlled keys + normalisation),
shared by federation, the event APIs, indexing and the `/events` UI. Display
concerns (labels, icons, colours) live in the UI layer. See
https://w3id.org/fep/8a8e.

# `all`

All known category keys, in display order (the configured `categories`).

# `as_label?`

Whether a value is a label (what an event is about) rather than a topic (what kind of event it is), as the instance sets it (`label: true` on the category in the `categories` list of the runtime config). A topic by default.

# `events_label`

The "Events" label, made the first time it is needed.

# `events_label_id`

The id of the "Events" label, the parent of the labels of events (as "Content Moderation Labels" is of the moderation ones), under the top "Labels".

# `from_object`

Normalised, de-duplicated categories from an AS2 `Event` map (flat or nested).

# `icon`

The icon configured for a category key (a name of the compiled icon set, eg. `ph:music-notes-fill`), or nil.

# `iri`

The IRI of a category value in the FEP-8a8e vocabulary: the key a local mirror of it is found by.

    iex> Bonfire.Gatherings.EventCategories.iri("MUSIC")
    "https://w3id.org/fep/8a8e/category#MUSIC"

# `key_for_name`

The value a category's name stands for, if it is one: the value itself in any case or spelling (`"music"`, `"food-drink"`), or its name, ignoring case (`"food & drink"`). Else nil.

This is for ingest, where there is no viewer: a name matches in English (the source text) or in the instance's default language, never in the process locale.

    iex> Bonfire.Gatherings.EventCategories.key_for_name("music")
    "MUSIC"

    iex> Bonfire.Gatherings.EventCategories.key_for_name("food & drink")
    "FOOD_DRINK"

    iex> Bonfire.Gatherings.EventCategories.key_for_name("concert")
    nil

# `key_of_topic`

The category value a topic is the local mirror of (by its username, if its character is loaded), or nil.

    iex> Bonfire.Gatherings.EventCategories.key_of_topic(%{character: %{username: "music_events"}})
    "MUSIC"

    iex> Bonfire.Gatherings.EventCategories.key_of_topic(%{character: %{username: "jazz"}})
    nil

# `known?`

Whether a (normalised) key is part of the known vocabulary.

# `label`

# `normalize`

Normalise a category value to the controlled form (UPPER_SNAKE), or nil.

# `parent_key`

The value a value's topic is put under, if the instance groups them (`parent: "ARTS"` on the category in the `categories` list of the runtime config), or nil: then it is under the parent topic of all of them. Flat by default.

# `reserve_topics`

Reserves the usernames of the topics of all the values (eg. `music_events`), under the configured parent topic (`[Bonfire.Gatherings.Events, :categories_parent]`, eg. `events`), so that nobody else takes them: they are made and archived, and an event that names a value brings its topic back (`Bonfire.Classify.Categories.reserve_topics/2`). Run by a fixtures migration; can run again.

# `run`

Startup task (`Bonfire.Common.StartupTasks`, off the boot path): reserves the topics' usernames (`reserve_topics/0`), skipped once every one is held, which one query checks. Not in tests, where it would race the database sandbox at boot: a test that needs the reservation calls `reserve_topics/0`.

# `username`

The username of the local mirror of a category value.

    iex> Bonfire.Gatherings.EventCategories.username("MUSIC")
    "music_events"

---

*Consult [api-reference.md](api-reference.md) for complete listing*
