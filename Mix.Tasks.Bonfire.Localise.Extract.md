# `mix bonfire.localise.extract`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/localise/extract.ex#L1)

Extracts the `l()` strings of the app's own `lib/` and of every Mix dep that uses a `path` (the extensions and forks in `config/deps.path`), and writes each domain's template back where it is kept:

- into the app's `priv/localisation/<domain>.po`, when the app commits that file (its own domains, and extensions not moved yet)
- else into the owning dep's `priv/localisation/<domain>.pot`

Run `mix bonfire.localise.sync` first, so that every source is in `priv/localisation` as a `<domain>.pot` for Gettext to merge into.

A domain is only written when the dep it is named after was compiled in this run. Strings that a dep gives to another domain (eg. `lc("object", "article", [], :bonfire_articles)`) need that domain's own strings too, else they would replace its whole catalogue. So it always compiles every path dep, never a subset.

# `app_domains`

The domains whose catalogues the app commits in `app_dir` as `<domain>.po`, plus the app's own, even before its file exists.

# `declaration_strings`

The `l("...")` texts in settings declarations (`Settings.declare_and_get/4` and the like), each with the env of its declaration. A declaration is kept as an AST and only evaluated when the registry is built, so its `l()` never expands and Gettext never sees it.

# `object_type_strings`

Each object type name (`Bonfire.Common.Types.all_object_type_names_by_owner/0`) as `{name, domain, owner}`, in the owner's domain, where `Bonfire.Common.Types.object_type_display/1` looks it up. The names come from the loaded schemas rather than from source, so they can only be listed once every dep is compiled.

# `owners`

The domains compiled in a run, each mapped to its owner's dir: every path dep's, plus the app's own (`{app, root_dir}`).

# `path_dep_owners`

Maps each path dep's domain (its app name) to the dep's dir. Git and Hex deps are left out: their repo isn't checked out to commit to, and isn't recompiled.

# `write_back`

Writes the results of `Gettext.Extractor.pot_files/2` for each domain whose owner is in `owners`, to the app's `<domain>.po` when the domain is in `:app_domains`, else to `<owner>/priv/localisation/<domain>.pot`: a `{:changed, contents}` result, and an `:unchanged` one whose file is missing there (its contents are the `.pot` Gettext compared it with).

Other changed domains are dropped: their owner wasn't compiled, so Gettext returns them emptied, or holding only the strings other deps give them. Returns `{written, dropped}` domain names, sorted.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
