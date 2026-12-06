# `Bonfire.Common.Localise.Gettext.Coverage`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/gettext_coverage.ex#L1)

How much of each language is translated, read from the `coverage.json` that `mix bonfire.localise_coverage` writes next to the catalogues.

The file's shape, how it is read and how a share is added up are in `Mix.Tasks.Bonfire.LocaliseCoverage`, which writes it and cannot depend on Bonfire. This module adds the caching, the choice of path and of the domains to count.

# `translated_label`

The words the language pickers show after a language's name about how much of it is translated, or `nil` when there is nothing to say (English, or no coverage file, see `translated_share/2`). Takes the same options.

`"not translated yet"` at 0, `"<10% translated"` below 10%, `"fully translated"` at 100%, else `"N% translated"` with N the share rounded to the nearest 10 and at most 90, so a language that is not fully translated never shows 100.

# `translated_share`

The share (a float from 0 to 1) of strings a user sees translated in `locale`.

It adds the counts of the domains of the apps the running flavour has loaded, so extensions from other flavours do not skew it. A regional locale's counts already include what falls back from its base language.

Returns `nil` for English and its variants, the language the msgids are written in, which is complete by definition (not the instance's default locale: an instance defaulting to `fr` still shows `fr`'s real share), and when there is no coverage file. A locale missing from the file, with no catalogue, is `0`.

The file is read once and kept in `:persistent_term`, as it only changes when translations are pulled.

Options: `:path` of the file (default: the app's `priv/localisation/coverage.json`) and `:apps`, the app names to count (default: `Application.loaded_applications/0`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
