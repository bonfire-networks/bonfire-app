# `mix bonfire.localise_coverage`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/localise_coverage/lib/localise_coverage.ex#L1)

Counts, per locale and domain, how many of the source strings a locale translates, and writes the counts to `<dir>/coverage.json`, for the language picker to turn into a share.

    mix bonfire.localise_coverage [--dir priv/localisation] [--source-locale en]

`--dir` holds the source catalogues (`<domain>.pot`, or `<domain>.po` for a domain with no `.pot`) and one folder per locale (`<locale>/LC_MESSAGES/<domain>.po`). `--source-locale` is the language the msgids are written in.

The total of a domain is the live entries of its source catalogue (not the obsolete `#~` ones). A string is translated when its `msgstr` is non-empty (every `msgstr[n]` for a plural) and it is not `fuzzy`, which Gettext ignores too. Keys the source no longer has are not counted, so a lagging locale file cannot push a share over 100%.

A regional locale (eg `fr_FR`) also counts the strings its base language (`fr`) translates, as the user sees them through the fallback. That is a union of keys, not a sum, so a string both translate counts once.

It runs as an escript (see `just escript_common localise_coverage`), so it needs Elixir and `expo` but not a compiled Bonfire.

# `domains`

The domains `read/1` found strings for.

# `main`

# `parent`

The base language a regional locale falls back to (`fr_FR` -> `fr`), or `nil`.

The base language is the part of the locale before the first `_`. It is kept only if `has_catalogue?` (given the base language) says it has a catalogue for the domain, and it is not the source language, the one the msgids are written in: looking a msgid up in its own language can only give the same words.

This is the one place that rule lives. `Bonfire.Common.Localise.Gettext.Fallback.chains/2` uses it at runtime and this task uses it to count what a user sees, so the share shown can't drift from what is rendered. It sits here, not in Bonfire, because an escript cannot depend on Bonfire.

# `read`

Reads a `coverage.json` this task wrote: `{:ok, %{"total" => %{domain => count}, "translated" => %{locale => %{domain => count}}}}`, or `:error` if the file is missing or is not that shape.

# `share`

The share (0 to 1) of the strings in `domains` that `locale` translates, from the result of `read/1`. A locale the file doesn't have, or domains with no strings, give 0.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
