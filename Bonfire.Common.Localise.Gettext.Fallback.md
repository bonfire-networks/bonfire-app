# `Bonfire.Common.Localise.Gettext.Fallback`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/gettext_fallback.ex#L1)

Works out, from the catalogues that exist, which base language a regional locale (eg `fr_FR`) falls back to for a string it has not translated.

Gettext has no locale fallback of its own, so `Bonfire.Common.Localise.Gettext` consults the result of `chains/1` from its missing-translation callbacks. It is computed at compile time, so a miss costs one lookup at runtime.

# `chains`

Maps `{locale, domain}` to the locales to try after `locale` has missed, for every catalogue in `po_paths` (paths ending in `<locale>/LC_MESSAGES/<domain>.po`).

The only candidate is the base language, the part of the locale before the first `_`. It is kept only if it has a catalogue for the same domain, and is not the source language, the one the msgids are written in: looking a msgid up in its own language can only return the same words. That is English whatever an instance sets as its default locale, so the backend relies on the default here rather than passing its default locale, which would switch off `fr_FR` → `fr` on an instance defaulting to `fr`. Every other case gives `[]`. The chain only ever gets shorter, so following it cannot loop.

# `delete_extras`

Forgets the stored extra languages.

# `extras`

The locale names stored by `put_extras/3` in the current process.

# `extras_key`

The process dictionary key holding the extra languages stored by `put_extras/3`.

# `guard_key`

The process dictionary key that is set while an extra language is being looked up.

# `language`

The language of a locale name, eg `"fr"` for `"fr_FR"` or `"fr-FR"`.

# `put_extras`

Stores, in the current process, the languages to try for a string that the current locale of `backend` (and its base language) has not translated, for the missing-translation callbacks of `Bonfire.Common.Localise.Gettext` to read. `extras` are Gettext locale names in order of preference, `cap` is how many of them (those with a catalogue for the string's domain) a single miss tries.

An extra is kept only if it or its base language has a catalogue in `backend` at all (`de_CH` is kept for `de`). The list is cut at the first English (the language of the msgids, so nothing after it can be reached), deduped, left out where it repeats the current locale or its base (the base is always tried first), and cut at twice `cap`. An English current locale stores nothing. The cap is stored with the list, so a miss reads both with one `Process.get`.

Returns the locale names stored.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
