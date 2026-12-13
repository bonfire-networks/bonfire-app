# `Bonfire.Files.AddedVersions`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/added_versions.ex#L1)

Adds the versions of another definition to a Media row that already has a stored file, so one source used as an icon and as a post image is one row.

The versions are made from the row's `max` file (see `Bonfire.Files.MaxVersion`), stored beside the others as `<media id>.<definition>-<version>.<ext>`, and listed in the locator's metadata under `<definition>:<version>` (eg. `icon:default`). Every live row that holds the same stored file gets the new keys, in one statement.

# `add`

Adds the versions of `definition` to `media`, and gives the row with its locator updated: `{:ok, media}`. A row that has the definition already, or has no `max`, is given as it is. A definition that refuses the stored file (its type or size) gives `{:error, message}` and changes nothing.

# `can_add?`

Whether the versions of a definition can be added to `media`: it holds a `max` file to make them from.

# `has_definition?`

Whether `media` has what `definition` makes: it is the definition that made the row, or the definition's versions were added to it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
