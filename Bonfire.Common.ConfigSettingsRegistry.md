# `Bonfire.Common.ConfigSettingsRegistry`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/registry.ex#L2)

Registry for configuration and settings keys: every read site of `Bonfire.Common.Config` and `Bonfire.Common.Settings`, and every declaration (`declare_and_get/4`, `Settings.declare_key/2`, `Settings.declare_settings_category/2`), collected at compile time and put together here, one entry per key.

Keys are normalised with `Bonfire.Common.Config.keys_tree/1` (otp_app first), as reads and writes resolve them, so `[:ui, :theme, :accent]` and `[:bonfire, :ui, :theme, :accent]` are one entry. A key is a setting (rather than config) when it is declared or read with `Settings.get`, whichever macro reads it elsewhere.

Built at boot (a child in `Bonfire.Application`), or on first use when it isn't (mix tasks, a failed boot build, see `cached_data/0`), and kept in a `:persistent_term`. Declaration strings (`l("...")`) are kept untranslated, and translated when read (`declared/0`, `locate/1`, `category/1`, `format_registry/0`), so they come back in the reader's language rather than in that of whoever built the registry.

# `any_declared?`

Whether any key is declared, so a write can skip looking for declared keys when none is.

# `apps`

The apps that declare at least one setting that may be stored at `scope` and that the viewer may see (`in_app/3`'s rows), for a nav to link to their settings pages. Same options as `in_category/3`. One pass over the settings, without translating or working out defaults.

# `cached_data`

Access the cached data, or re-populate if not available

# `category`

A category's declaration, translated: the declared one, or for a category only named by declarations, a `name:` made from it.

# `category_access`

Who may open a category's instance settings page, worked out from the `access:` of the instance-scope keys in it and in every category under it, when the registry is built: `edit:` the verbs that let a role change at least one of them (`:configure` for a key that names none), `read:` those that let it see at least one. Holding one alternative is enough; an alternative may be a list of verbs, all needed, so ask each with `Bonfire.Common.Settings.instance_granted?/2`. `nil` for a category with no instance-scope key.

    category_access(:discussions)
    #=> [edit: [:configure, :mediate], read: [:configure, :mediate]]

# `category_has_rows?`

Whether a category has at least one declared setting storable at `scope` (`:user`, `:account` or `:instance`), so a scope switcher links only to pages with rows and a page knows it is empty. Checks the scope only, not what the viewer may do with the rows (`in_category/3` does), as it is about whether the page exists. Skips translating and defaults, like `apps/2`. `entries:` replaces the registry's settings, as in `in_category/3`.

    iex> entries = [{[:my_app, :limit], %{declared: [category: :posting, scopes: [:instance]]}}]
    iex> Bonfire.Common.ConfigSettingsRegistry.category_has_rows?(:posting, :instance, entries: entries)
    true
    iex> Bonfire.Common.ConfigSettingsRegistry.category_has_rows?(:posting, :user, entries: entries)
    false
    iex> Bonfire.Common.ConfigSettingsRegistry.category_has_rows?(:registration, :instance, entries: entries)
    false

# `category_in_cycle?`

Whether going up from `slug` through its parents in `tree` (shaped like `category_tree/0`) comes back to it. A category under a cycle without being in it is not. Public for the settings pages, which list an orphan category under "Other" but give one in a cycle no page: both have `path: nil`.

    iex> tree = %{a: %{parent: :b}, b: %{parent: :a}, c: %{parent: :a}, d: %{parent: :missing}}
    iex> Enum.map([:a, :c, :d], &Bonfire.Common.ConfigSettingsRegistry.category_in_cycle?(&1, tree))
    [true, false, false]

# `category_tree`

The categories as a tree, by slug: each a map with its `parent:`, its `path:` (the slugs from the root down to itself, or `nil` when it has no way up to a root) and its `children:`. Built with the registry.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `config`

Get all configuration keys and their metadata

# `declaration`

The declaration of a key (with the otp_app first, as `Bonfire.Common.Config.keys_tree/1` gives it), untranslated, or `nil`: the exact key's, else that of a pattern with `:*` segments that matches it (a `:*` matches any one segment, an atom or a string). Used on every write of a declared key, so it reads only the cached lookup.

# `declared`

The declared keys (settings and config), each with its entry, the declaration translated.

# `declared_categories`

The declared settings categories by name, untranslated (`category/1` translates one).

# `env_defaults`

The declared keys (with the otp_app first) that a read site gives an environment variable with `default_from_env:`, as `{keys, var}`. Secrets and patterns with a `:*` segment are left out: a secret is read from the variable where it is used, and a pattern has no single value to give.

# `find_registered_keys`

Every entry the modules registered at compile time (read sites and declarations), as raw ASTs with each one's env. Also read by `mix bonfire.localise.extract`.

# `format_registry`

Format the registry for display/documentation

# `hidden`

The keys a read site opts out with `declare: false` (internal, not a setting).

# `in_app`

The declared settings of an extension (the app whose modules declare them) that may be stored at `scope`, for its settings page: the rows of `in_category/3` for every key the app declares, with a category or without one. Same options, and the same `{keys, declaration, access}` rows.

# `in_category`

The declared settings of a category that may be stored at `scope` (`:user`, `:account` or `:instance`, as `Bonfire.Common.Settings.scope_allowed?/2` decides), for a settings page to render: `{keys, declaration, access}`, the declaration translated and holding the read site's default as `default:` (`nil` when read sites disagree or give none), sorted by `order:`, then `name:` (see `order_key/2`). Keys with a `:*` segment are left out: they have no single value to show.

`access` is what the viewer may do with the row: `:edit`, or `:read` to show it without a control. At `:instance` scope a row is `:edit` when the viewer holds one of its key's `access:` `edit:` verbs (`:configure` when it names none), `:read` when they hold its `read:` verb, and left out otherwise; at the other scopes every row is `:edit`, since `access:` applies at instance scope only. Options, as for `search/3`:

  * `current_user:` and `current_account:`, or `socket:` - the viewer, asked with `Bonfire.Common.Settings.instance_granted?/2`. With no viewer, an instance page has no rows.
  * `granted:` - a function of the verbs that answers for the viewer instead.
  * `skip_boundary_check: true` - every row `:edit`, for a caller that has checked already.
  * `entries:` - the settings to list instead of the registry's (`prepare_data_for_cache/1`'s `settings`, for tests).

# `in_page`

A settings page: the category's own rows and, under it, the categories below it as sections, nested as deep as the tree goes. Each is `%{slug, name, description, rows, sections}`, `rows` as `in_category/3` gives them (access included), `name` and `description` translated. Sections are sorted as rows are (see `order_key/2`).

A category declared with `page: true` has a page of its own, so its section is only `%{slug, name, description, page: true}`, to link to that page, with no rows. A section with no rows at the scope (or none the viewer may read) is left out, unless a section under it has some. Same options as `in_category/3`; `data:` is the registry's data (`prepare_data_for_cache/1`) to read the tree, categories and settings from instead of the cached one.

# `init`

# `instance_tab_access`

Who may open an instance settings tab declared with `Bonfire.Common.Settings.declare_instance_tab/2`: its `access:` as declared, or `nil` for a tab nobody declared that way.

    instance_tab_access(:flags)
    #=> [edit: :mediate]

# `instance_tabs`

The slugs of the instance settings tabs declared with `Bonfire.Common.Settings.declare_instance_tab/2`.

# `link_page?`

Whether a category links to a hand-written tab (`link:`) instead of having a generated page.

# `localise`

Translates a declaration's display strings (`name:`, `description:`, `keywords:`, a `badge:`'s `label:`, and the texts of `labels:`), kept untranslated in the registry, with `Bonfire.Common.Localise.Gettext.Helpers.localise_tree/3` and the gettext domain of the module that declared them (`declared_in:`).

# `locate`

The entry of a key (normalised with `Bonfire.Common.Config.keys_tree/1`): where it is declared and read, with its declaration translated, or `nil`.

# `nav_categories`

The categories a settings nav links to at `scope`, in three levels: a root with no keys of its own is a heading, `%{slug, name, kind: :heading, pages: [...]}` over its children; a page is `%{slug, name, kind: :page, sub_pages: [...]}` (a child of a heading, or a category under the last heading, "Other", `%{slug: :other, kind: :heading, ...}`, which holds a parentless category with keys of its own, a category whose `parent:` nobody declares and a category that only keys name); a category below a page declared with `page: true` is a sub-page link under it, `%{slug, name, kind: :sub, page: true}`. Each level is sorted by `order_key/2`. A page with no rows at the scope in its subtree is left out, unless it is a link page (`link:`) whose `scopes:` hold the scope, and a heading with no pages left. Checks the scope only, as `category_has_rows?/3` does; the page itself leaves out the rows a viewer may not read. Same options as `in_page/3`.

# `order_key`

Sort key of the settings nav, sections and rows: those with an `order:` first, then the others by translated name.

    iex> Enum.sort_by([{nil, "b"}, {2, "z"}, {nil, "a"}, {1, "y"}], fn {o, n} -> Bonfire.Common.ConfigSettingsRegistry.order_key(o, n) end)
    [{1, "y"}, {2, "z"}, {nil, "a"}, {nil, "b"}]

# `page_of`

The page a category shows on: itself if it is a root, right under a root, or declared `page: true`, else the nearest such category above it. `nil` with no way up to a root.

    iex> tree = %{look: %{path: [:look]}, identity: %{path: [:look, :identity]}, identity_name: %{path: [:look, :identity, :identity_name]}}
    iex> Bonfire.Common.ConfigSettingsRegistry.page_of(:identity_name, tree, %{})
    :identity
    iex> Bonfire.Common.ConfigSettingsRegistry.page_of(:identity, tree, %{})
    :identity
    iex> Bonfire.Common.ConfigSettingsRegistry.page_of(:identity_name, tree, %{identity_name: [page: true]})
    :identity_name

# `populate`

Rebuild the config/settings registry

# `prepare_data_for_cache`

Prepare data structure for the cache.

# `search`

The declared settings, and the categories that hold them, that match `term` and may be stored at `scope` (`:user`, `:account` or `:instance`), best match first.

    search("nest", :user)
    #=> [%{kind: :setting, keys: [:bonfire, :ui, :thread, :max_visual_depth], name: "Max nesting depth", description: "...", category: :discussions, category_path: [discussions: "Discussions"], declared_in: Bonfire.UI.Social.ThreadBranchLive}]

A result matches when every word of `term` is part of its name, keywords, description or key path, whatever the case. Results whose name matches come first, then keywords, then description, then key path, and by name within each. A category's result has `kind: :category` and no `keys:`. `category_path:` is the result's categories from the root down, each with its name, or `nil` when it has none. Strings are in the reader's language. A blank term gives `[]`.

At `:instance` scope a result is kept only when the viewer holds one of the permissions that change or read it. Options:

  * `current_user:` and `current_account:` (or a `context:` holding them) - the viewer, asked with `Bonfire.Common.Settings.instance_granted?/2`. With no viewer, nothing is found.
  * `granted:` - a function of the verbs that answers for the viewer instead, for a caller that already knows.
  * `skip_boundary_check: true` - keep everything, for a caller that has checked already.
  * `data:` - a registry build to search instead of the cached one (`prepare_data_for_cache/1`, for tests); it is translated on each call.

The cached registry's documents are translated once per language and kept (`search_index/1`), so a search translates nothing and reads no declaration.

# `secret?`

Whether the key (with the otp_app first) is declared secret.

# `secrets`

The settings keys declared secret at a read site (`Settings.get(keys, default, type: :secret, ...)`), as a map of key, with the otp_app first, to the options of the read sites. Read from the cached registry, which is built at boot, or on first use if it is not yet, so a `Settings.set` can never run before the registry knows what is secret.

# `settings`

Get all settings keys and their metadata

# `shown_to?`

Whether an `if: {Module, :fun}` holds for the viewer's `context`. Anything but `true` hides what it is declared on, as does a crash, a disabled module or a missing function. No `if:` always shows.

    iex> Bonfire.Common.ConfigSettingsRegistry.shown_to?(nil, %{})
    true
    iex> Bonfire.Common.ConfigSettingsRegistry.shown_to?({Bonfire.Common.NoSuchModule, :shown?}, %{})
    false

# `start_link`

```elixir
@spec start_link(ignored :: term()) :: GenServer.on_start()
```

# `strict_warnings`

The warnings that make `mix bonfire.settings.gaps --strict` fail: every kind but `:default_drift`, ie. a declaration that is duplicated, conflicts with a `declare: false` opt-out, or can't be enforced.

# `tracked?`

Whether `Bonfire.Common.Settings.Baseline` records that the instance overrides the key (with the otp_app first) even when no lower layer holds a value: it is declared with `track_overrides: true` at a read site, or is a secret (which implies it).

# `undeclared`

The keys nobody declares, other than those a read site opts out with `declare: false`: the gaps (`mix bonfire.settings.gaps`).

# `warnings`

What the registry found wrong when it was built: each a map with `kind:` (`:duplicate_declaration`, `:declared_and_hidden`, `:invalid_declaration`, `:unknown_type`, `:wildcard_first_segment`, `:duplicate_category`, `:category_cycle`, `:unknown_parent`, `:uncategorised_key`, `:secret_read_without_type`, `:default_drift`), the `keys:` and where (`at:`). Stored with the registry and counted, not logged.

# `within_category`

The results of `search/3` narrowed to one category: those whose `category_path` holds `slug` (a page, or a nav section above it; a category's own result holds itself). `nil` keeps them all. A pure filter, so a page can narrow the results it already has without searching again.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
