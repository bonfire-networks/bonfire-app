# `Bonfire.Common.Localise`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/localise.ex#L1)

Various helpers for localisation

# `accept_language_extras`

The languages in an `Accept-Language` header value, in weight order, as the names the visitor sent. Entries ex_cldr cannot parse are left out. The first is the visitor's main language, which `put_fallback_extras/1` drops as a repeat of the current locale.

# `browser_extras_from_process`

The browser's extras that `put_fallback_extras_from_conn/1` kept in this process: what the on_mount of a guest LiveView page reads, as a guest has no session to read them from (and the first render, which is all a guest page does, runs in the process of the request).

# `default_locale`

Gets the default locale from the configuration or returns "en".

## Examples

    iex> default_locale()
    "en"

# `fallback_session_key`

The session key under which the `set_locale` plug keeps the browser's extra languages, for the LiveView on_mount to read.

# `get_locale`

Gets the current locale from the Cldr module.

## Examples

    iex> get_locale()
    Bonfire.Common.Localise.Cldr.Locale.new!("en")

# `get_locale_id`

Gets the current locale ID.

## Examples

    iex> get_locale_id()
    :en

# `html_lang`

The language of the interface text, for the `lang` of the page's root element: the Gettext locale with `-` for `_` (`fr-FR` for `fr_FR`).

# `known_locales`

Gets the known locales from both Cldr and Gettext.

## Examples

    > known_locales()
    [:en, :es, :fr]

# `known_locales_names_localised`

Returns known locales paired with their localised display names, sorted alphabetically by display name.

# `locale_name`

Converts a locale atom to its string representation.

## Examples

    iex> locale_name(:en)
    "English"
    iex> locale_name("fr")
    "français"

# `locale_options`

The languages a settings select offers, as `{locale, name}` options, each name followed by how much of the interface is translated to it when that is known (`Bonfire.Common.Localise.Gettext.Coverage.translated_label/1`). Takes a context only as `{:enum_from_fun, _}` passes one.

The name is wrapped in Unicode isolate marks (U+2068 … U+2069), as an option takes its direction from its first strong letter and a right-to-left name would reverse the share after it.

# `locales_with_names`

Returns a list of locales paired with their localised display names, sorted alphabetically by display name.

# `localisation_locales`

# `localise_object_type_names`
*macro* 

Registers the object type names for gettext extraction, at compile time.

Object type names ("post", "user", "article") are derived from the loaded schema modules rather than written out in source, so `mix gettext.extract` cannot find them by walking `l/1` call sites — they have to be enumerated and handed to `localise_strings/3` explicitly. They are looked up at runtime by `Bonfire.Common.Types.object_type_display/1`.

## Where to call this from

**A flavour extension, not the root app.** Under `AS_UMBRELLA=1` — which `just localise-extract` requires, so that extraction can see extension sources at all — `apps_path` makes the root project an umbrella *container*, and umbrella roots do not own source. Anything in the root's `lib/` is therefore never compiled during extraction, its macros never expand, and it contributes nothing. (This is why `bonfire.po` sat empty and only a handful of hand-added object types ever existed.)

A flavour extension is the right home because it is by definition the thing that depends on every extension in its build, so all sibling apps are loaded by the time it compiles — which is what `Bonfire.Common.Types.all_object_type_names/0` needs, since it enumerates via `Application.loaded_applications/0`.

    defmodule Social.Localise do
      use Bonfire.Common.Localise
      Bonfire.Common.Localise.localise_object_type_names()
    end

## Why only object types

Every other runtime-derived set belongs to the extension that declares it, and is emitted there — activity verbs by `bonfire_social`, base verb forms by `bonfire_boundaries` via plain `l/4` (they stay context-less, being the base sense). Only object types span every extension at once, so only they need a vantage point that can see them all. Emitting another extension's strings from here would also put them in the wrong gettext domain.

# `max_fallback_extras`

How many extra languages (see `put_fallback_extras/1`) a single missing string is tried in, counting only those that have a catalogue for its domain.

# `put_best_locale_match`

Sets the two languages of a request from the `desired` ones, most wanted first. The chosen language (CLDR: dates, numbers, post translation) is the best match among every compiled language, and the text language (Gettext) is the best match among those with a translation catalogue, English if none: they differ only when the chosen language has no catalogue. Then stores the rest of `desired` as extras (see `put_fallback_extras/1`). Returns `{:ok, chosen}`.

`supported` is the list of languages with a catalogue.

# `put_browser_extras_in_session`

Writes the browser's `Accept-Language` extras to the session for the LiveView on_mount of a logged-in user (which does not see request headers), without choosing a locale. Only when they differ from what the session holds, so the session cookie is not rewritten on every response. Call it only for a request that has a login: a guest must get no session write.

# `put_fallback_extras`

Stores, in the current process, the languages to try for a string that the current Gettext locale (and its base language) has not translated: the user's "Other languages I understand", the browser's `Accept-Language` extras and the instance's, in that order. `Bonfire.Common.Localise.Gettext` reads them on a miss.

Call it after the Gettext locale is set (`put_locale/1` clears them). An extra is dropped if ex_cldr does not know it, or if it has no Gettext catalogue at all, neither of its own nor for its base language (`de_CH` is kept for `de`). Then the list is deduped, left out where it repeats the current locale or its base (the base is always tried first), cut at the first English (the language of the msgids, so nothing after it can be reached) and at twice `max_fallback_extras/0`. An English current locale stores nothing. The cap is stored with the list, so a miss reads both at once.

Returns the locale names stored.

# `put_fallback_extras_from_conn`

For the `set_locale` plug, after `Cldr.Plug.SetLocale`: stores the browser's `Accept-Language` languages, then the instance's, with `put_fallback_extras/1` for the controller page, and keeps the browser's (cut at twice `max_fallback_extras/0`) in the process, for `browser_extras_from_process/0`. It never writes the session, so a guest stays cookieless: see `put_browser_extras_in_session/1` for a logged-in user.

# `put_locale`

Sets the given locale for both Cldr and Gettext.

## Examples

    iex> put_locale("es")
    nil

# `put_requested_gettext_locale`

Switches the Gettext locale to the first of the `desired` locales that has a catalogue of exactly that name, as long as it is in the same language as the `chosen` locale (the one already set from the best match), so the CLDR locale and the language picked stay as ex_cldr resolved them.

# `put_text_locale`

Sets only the Gettext locale, to the best match of the `desired` locales among those with a translation catalogue (`supported`), or English if none match, and clears the extras as `put_locale/1` does. Returns the Gettext locale name.

# `requested_gettext_locale`

Returns the requested locale as a Gettext locale name (eg. `"fr_FR"` for `"fr-FR"`) if a catalogue with exactly that name exists, otherwise `nil`.

ex_cldr resolves `fr-FR` to `fr` for Gettext because both score the same and `fr` sorts first, so the user's regional choice would otherwise never reach the regional catalogue.

# `set_locale_config`

Config for the `Cldr.Plug.SetLocale` plug

---

*Consult [api-reference.md](api-reference.md) for complete listing*
