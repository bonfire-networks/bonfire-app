# `Bonfire.Common.Localise.POAnnotator`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/po_annotator.ex#L1)

Records which pages each translatable string actually appeared on, and writes those URLs into the .po files as translator-visible comments.

A translator looking at a bare msgid like "Post" has very little to go on: the `#:` occurrence line gives a filename, which helps a developer and almost nobody else. This annotator adds a `#.` developer comment naming the real pages the string rendered on, which Transifex shows alongside the string — so the translator can open the page and see it in context.

    #. URLs: https://campground.bonfire.cafe/settings/user/extensions
    #: lib/integration.ex:11
    msgid "Posts"

## How it works

`l/4` and `lc/4` expand to include a call to `maybe_patch_pot_with_url_ast/4`, which is a no-op unless the env's own variable is set when the caller compiles: `BONFIRE_POT_URL_BASE_DEV` in `:dev` (for annotating while browsing), `BONFIRE_POT_URL_BASE` in `:test` (set by CI, so local test runs don't pay for it). When active, each render looks up the current page from the process tree (`:bonfire_current_url`) and casts to this GenServer, which batches edits and rewrites the .po file after a few seconds of inactivity (`@after_seconds_inactivity`), keeping at most `@default_max_urls` URLs per entry. Parsing and composition go through `Expo` rather than string munging, so existing entries and comments survive.

## What this means in practice

**Coverage is a side effect of browsing.** A string is only annotated if a developer, running with `BONFIRE_POT_URL_BASE` set, actually visited a page that rendered it. Strings behind rarely-visited screens, error states, or admin-only flows will have no URLs — their absence says nothing about whether the string is used. To improve coverage, browse the app with the variable set and commit the resulting .po changes.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `flush`

Writes every pending annotation to disk now, and returns once they are written.

Writes are normally delayed until a file has been quiet for a few seconds, and nothing writes the rest when the VM halts. Call this at the end of a test suite, so the annotations of the pages it rendered are not lost.

# `get_process_current_url`

Helper to get current URL from runtime context

# `init`

# `maybe_patch_pot_with_url_ast`

# `merge_annotations`

Combines several annotated copies of the same `.po` into one: each entry gets the URLs found in any copy (the first copy's first), capped at the same number as when annotating. Everything else comes from the first copy.

CI spreads the test suite over several jobs, and each annotates only the strings its own tests rendered, so their copies are merged before being pushed to translators (see `mix bonfire.localise.merge_annotations`).

# `patch_async`

Asynchronously patches POT file with URL context.

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
